import { readFileSync } from "node:fs";
import JSZip from "jszip";
import { describe, expect, it } from "vitest";
import { buildCartridge, dueAtUtc, type Course } from "../src/cartridge.ts";
import { verifyCartridge } from "../src/verify.ts";

const course: Course = JSON.parse(readFileSync(new URL("../data/course.json", import.meta.url), "utf8"));
const files = async (buf: Buffer) => {
  const zip = await JSZip.loadAsync(buf);
  const out: Record<string, string> = {};
  for (const [n, f] of Object.entries(zip.files)) if (!f.dir) out[n] = await f.async("string");
  return out;
};
const settings = (f: Record<string, string>) =>
  Object.entries(f).filter(([n]) => n.endsWith("assignment_settings.xml")).map(([, v]) => v);
const one = (patch: object): Course => ({
  ...course,
  assignments: [{ ...course.assignments[0], ...patch }],
});

describe("dueAtUtc", () => {
  it("turns 11:59 pm Eastern into UTC, in winter and summer time", () => {
    expect(dueAtUtc("2027-02-05", "America/New_York")).toBe("2027-02-06T04:59:00");
    expect(dueAtUtc("2027-05-10", "America/New_York")).toBe("2027-05-11T03:59:00");
  });
});

describe("export all", () => {
  it("passes verification and holds 12 assignments and 11 rubrics", async () => {
    const buf = await buildCartridge(course);
    await expect(verifyCartridge(buf)).resolves.toEqual([]);
    const f = await files(buf);
    expect(settings(f)).toHaveLength(12);
    expect(f["course_settings/rubrics.xml"].match(/<rubric identifier=/g)).toHaveLength(11);
    expect(Object.keys(f)).toContain("imsmanifest.xml");
    expect(Object.keys(f)).toContain("course_settings/canvas_export.txt");
    expect(f["imsmanifest.xml"]).toContain("http://www.imsglobal.org/xsd/imsccv1p3/imscp_v1p1");
    expect(f["imsmanifest.xml"]).toContain('type="associatedcontent/imscc_xmlv1p1/learning-application-resource"');
  });
  it("is unpublished, pointed, and links each assignment to a rubric that exists", async () => {
    const f = await files(await buildCartridge(course));
    const ids = f["course_settings/rubrics.xml"];
    let total = 0;
    for (const s of settings(f)) {
      expect(s).toContain("<workflow_state>unpublished</workflow_state>");
      total += Number(s.match(/<points_possible>([\d.]+)</)![1]);
      expect(ids).toContain(`identifier="${s.match(/<rubric_identifierref>(\w+)</)![1]}"`);
    }
    expect(total).toBe(1000);
  });
  it("gives each criterion three rating ranges", async () => {
    const xml = (await files(await buildCartridge(course)))["course_settings/rubrics.xml"];
    expect(xml.match(/<rating>/g)).toHaveLength(48 * 3);
    expect(xml).toContain("<criterion_use_range>true</criterion_use_range>");
  });
  it("sets submission types by kind", async () => {
    const f = await files(await buildCartridge(course, { keys: ["comp1_pitch"] }));
    expect(settings(f)[0]).toContain("<submission_types>on_paper</submission_types>");
  });
  it("produces identical bytes each time", async () => {
    expect((await buildCartridge(course)).equals(await buildCartridge(course))).toBe(true);
  });
});

describe("export one", () => {
  it("holds only that assignment and its rubric, with the same ids as in the full export", async () => {
    const single = await files(await buildCartridge(course, { keys: ["founder_plan"] }));
    const all = await files(await buildCartridge(course));
    expect(settings(single)).toHaveLength(1);
    expect(single["course_settings/rubrics.xml"].match(/<rubric identifier=/g)).toHaveLength(1);
    expect(settings(all)).toContain(settings(single)[0]);
  });
});

describe("content safety and files", () => {
  it("escapes titles and strips scripts", async () => {
    const buf = await buildCartridge(one({ title: `A & <B> "C"`, instructions: "Hi <script>alert(1)</script> & bye" }));
    await expect(verifyCartridge(buf)).resolves.toEqual([]);
    const f = await files(buf);
    expect(settings(f)[0]).toContain("A &amp; &lt;B&gt;");
    expect(Object.entries(f).find(([n]) => n.endsWith(".html"))![1]).not.toContain("alert(1)");
  });
  it("packages attachments and links them from the instructions", async () => {
    const buf = await buildCartridge(one({ instructions: "[Template](attachment:my plan.pdf)".replace("my plan", "my%20plan") }), {
      attachments: { "my plan.pdf": Buffer.from("pdf") },
    });
    await expect(verifyCartridge(buf)).resolves.toEqual([]);
    const f = await files(buf);
    expect(f["web_resources/my plan.pdf"]).toBe("pdf");
    expect(Object.entries(f).find(([n]) => n.endsWith(".html"))![1]).toContain('href="$IMS-CC-FILEBASE$/my%20plan.pdf"');
  });
});

describe("validation", () => {
  it.each([
    [{ title: " " }, /title/],
    [{ rubricKey: "nope" }, /rubric/],
    [{ dueDate: "Feb 5" }, /due date/],
    [{ key: "new_thing" }, /submission type/],
    [{ instructions: "[x](attachment:gone.pdf)" }, /gone\.pdf/],
  ])("rejects %o", async (patch, message) => {
    await expect(buildCartridge(one(patch))).rejects.toThrow(message);
  });
  it("rejects an unknown key", async () => {
    await expect(buildCartridge(course, { keys: ["nope"] })).rejects.toThrow(/nope/);
  });
});

describe("verifyCartridge", () => {
  it("reports broken XML, missing files and a nested manifest", async () => {
    const zip = await JSZip.loadAsync(await buildCartridge(course, { keys: ["contrib2"] }));
    zip.remove("course_settings/rubrics.xml");
    const name = Object.keys(zip.files).find((n) => n.endsWith("assignment_settings.xml"))!;
    zip.file(name, "<assignment><oops></assignment>");
    const problems = (await verifyCartridge(await zip.generateAsync({ type: "nodebuffer" }))).join("\n");
    expect(problems).toMatch(/missing.*rubrics\.xml/);
    expect(problems).toMatch(/assignment_settings\.xml/);
    const nested = new JSZip();
    nested.file("wrap/imsmanifest.xml", "<manifest/>");
    expect((await verifyCartridge(await nested.generateAsync({ type: "nodebuffer" }))).join()).toMatch(/root/);
  });
});
