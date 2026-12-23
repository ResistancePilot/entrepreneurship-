/** Builds a Canvas-flavored Common Cartridge 1.3 package from course data. */
import { createHash } from "node:crypto";
import JSZip from "jszip";
import { marked } from "marked";
import sanitizeHtml from "sanitize-html";
import { create } from "xmlbuilder2";

export interface Criterion { label: string; points: number; detail?: string }
export interface Rubric { key: string; title: string; criteria: Criterion[] }
export interface Assignment {
  key: string;
  title: string;
  /** YYYY-MM-DD, due at 11:59 pm in the course time zone. Omit for no due date. */
  dueDate?: string | null;
  instructions: string;
  rubricKey: string;
  submissionTypes?: string[];
}
export interface Course { timeZone: string; assignments: Assignment[]; rubrics: Rubric[] }
export interface Options {
  /** Assignment keys to export. All of them when omitted. */
  keys?: string[];
  /** Files that instructions link as `attachment:<name>` (URL-encoded). */
  attachments?: Record<string, Buffer>;
  published?: boolean;
}

const UPLOAD_OR_TEXT = ["online_upload", "online_text_entry"];
const DEFAULT_SUBMISSION: Record<string, string[]> = {
  founder_plan: UPLOAD_OR_TEXT,
  prelim_revision: UPLOAD_OR_TEXT,
  company_dossier: UPLOAD_OR_TEXT,
  final_proposal: UPLOAD_OR_TEXT,
  contrib2: UPLOAD_OR_TEXT,
  contrib3: UPLOAD_OR_TEXT,
  portfolio: UPLOAD_OR_TEXT,
  comp1_pitch: ["on_paper"],
  comp2_pitch: ["on_paper"],
  final_pitch: ["on_paper"],
  hiring1: ["online_upload"],
  hiring2: ["online_upload"],
};
const KNOWN_TYPES = ["online_upload", "online_text_entry", "online_url", "on_paper", "none"];

const CANVAS_NS = "http://canvas.instructure.com/xsd/cccv1p0";
const XSI = "http://www.w3.org/2001/XMLSchema-instance";
const CANVAS_ATTRS = {
  xmlns: CANVAS_NS,
  "xmlns:xsi": XSI,
  "xsi:schemaLocation": `${CANVAS_NS} https://canvas.instructure.com/xsd/cccv1p0.xsd`,
};
const RESOURCE_TYPE = "associatedcontent/imscc_xmlv1p1/learning-application-resource";
const FILEBASE = "$IMS-CC-FILEBASE$";
const FIXED_DATE = new Date("2000-01-01T00:00:00Z"); // keeps output byte-identical

/** Same input, same id: re-importing updates an item instead of duplicating it. */
export const id = (prefix: string, key: string) =>
  `${prefix}_${createHash("sha256").update(`${prefix}:${key}`).digest("hex").slice(0, 24)}`;

export function dueAtUtc(date: string, timeZone: string): string {
  const wall = Date.parse(`${date}T23:59:00Z`);
  if (!/^\d{4}-\d{2}-\d{2}$/.test(date) || Number.isNaN(wall)) throw new Error(`Bad due date: ${date}`);
  const format = new Intl.DateTimeFormat("sv-SE", {
    timeZone,
    year: "numeric", month: "2-digit", day: "2-digit",
    hour: "2-digit", minute: "2-digit", second: "2-digit",
  });
  const offset = Date.parse(`${format.format(wall).replace(" ", "T")}Z`) - wall;
  return new Date(wall - offset).toISOString().slice(0, 19);
}

const xml = (root: object) => create({ version: "1.0", encoding: "UTF-8" }, root).end({ prettyPrint: true });
const escapeHtml = (s: string) =>
  s.replace(/[&<>"']/g, (c) => ({ "&": "&amp;", "<": "&lt;", ">": "&gt;", '"': "&quot;", "'": "&#39;" })[c]!);

function body(a: Assignment, attachments: Record<string, Buffer>, used: Set<string>): string {
  const html = sanitizeHtml(marked.parse(a.instructions, { async: false }), {
    allowedTags: [...sanitizeHtml.defaults.allowedTags, "img"],
    allowedSchemes: ["http", "https", "mailto", "attachment"],
  });
  return html.replace(/(href|src)="attachment:([^"]*)"/g, (_, attr, ref) => {
    const name = decodeURIComponent(ref);
    if (!Object.hasOwn(attachments, name)) throw new Error(`${a.key}: attachment not provided: ${name}`);
    used.add(name);
    return `${attr}="${FILEBASE}/${encodeURIComponent(name)}"`;
  });
}

const RATING = /^Strong \(([^)]*)\): (.*) Developing \(([^)]*)\): (.*) Missing or weak \(([^)]*)\): (.*)$/s;

/** Three range ratings from a criterion's description, or full/no marks without one. */
function ratings(c: Criterion, critId: string) {
  const top = (range: string) => Number(range.split("–").pop());
  const m = c.detail?.match(RATING);
  const levels: [string, number, string?][] = m
    ? [["Strong", top(m[1]), m[2]], ["Developing", top(m[3]), m[4]], ["Missing or weak", top(m[5]), m[6]]]
    : [["Full marks", c.points], ["No marks", 0]];
  return levels.map(([description, points, long], i) => ({
    description,
    points,
    criterion_id: critId,
    ...(long ? { long_description: long } : {}),
    id: `${critId}_${i}`,
  }));
}

function rubricNode(r: Rubric) {
  return {
    "@identifier": id("rubric", r.key),
    read_only: false,
    title: r.title,
    reusable: false,
    public: false,
    points_possible: total(r).toFixed(1),
    hide_score_total: false,
    free_form_criterion_comments: false,
    criteria: {
      criterion: r.criteria.map((c) => {
        const critId = id("crit", `${r.key}/${c.label}`);
        return {
          criterion_id: critId,
          points: c.points,
          description: c.label,
          ...(c.detail ? { criterion_use_range: true } : {}),
          ratings: { rating: ratings(c, critId) },
        };
      }),
    },
  };
}

const total = (r: Rubric) => r.criteria.reduce((sum, c) => sum + c.points, 0);

function validate(a: Assignment, rubrics: Map<string, Rubric>) {
  const fail = (why: string) => { throw new Error(`${a.key}: ${why}`); };
  if (!a.title?.trim()) fail("missing title");
  const rubric = rubrics.get(a.rubricKey) ?? fail(`no rubric named ${a.rubricKey}`);
  if (!(total(rubric) > 0)) fail("rubric has no points");
  const types = a.submissionTypes ?? DEFAULT_SUBMISSION[a.key];
  if (!types?.length || types.some((t) => !KNOWN_TYPES.includes(t))) fail("missing or unknown submission type");
  return { rubric, types };
}

export async function buildCartridge(course: Course, options: Options = {}): Promise<Buffer> {
  const { keys, attachments = {}, published = false } = options;
  const unknown = keys?.filter((k) => !course.assignments.some((a) => a.key === k)) ?? [];
  if (unknown.length) throw new Error(`No assignment named ${unknown.join(", ")}`);
  const chosen = course.assignments.filter((a) => !keys || keys.includes(a.key));
  if (!chosen.length) throw new Error("Nothing to export");
  if (new Set(chosen.map((a) => a.key)).size !== chosen.length) throw new Error("Two assignments share a key");

  const rubrics = new Map(course.rubrics.map((r) => [r.key, r]));
  const used = new Set<string>();
  const usedRubrics = new Map<string, Rubric>();
  const files = new Map<string, string | Buffer>();
  const resources: object[] = [];
  const items: object[] = [];

  for (const [position, a] of chosen.entries()) {
    const { rubric, types } = validate(a, rubrics);
    usedRubrics.set(rubric.key, rubric);
    const rid = id("res", a.key);
    const html = `${rid}/${rid}.html`;
    const settings = `${rid}/assignment_settings.xml`;
    files.set(html, `<!DOCTYPE html>
<html>
<head>
<meta charset="utf-8"/>
<title>${escapeHtml(a.title)}</title>
</head>
<body>
${body(a, attachments, used)}</body>
</html>
`);
    files.set(settings, xml({
      assignment: {
        "@identifier": rid,
        ...Object.fromEntries(Object.entries(CANVAS_ATTRS).map(([k, v]) => [`@${k}`, v])),
        title: a.title,
        ...(a.dueDate ? { due_at: dueAtUtc(a.dueDate, course.timeZone) } : {}),
        points_possible: total(rubric).toFixed(1),
        grading_type: "points",
        submission_types: types.join(","),
        rubric_identifierref: id("rubric", rubric.key),
        rubric_use_for_grading: true,
        position: position + 1,
        workflow_state: published ? "published" : "unpublished",
      },
    }));
    resources.push({
      "@identifier": rid, "@type": RESOURCE_TYPE, "@href": html,
      file: [{ "@href": html }, { "@href": settings }],
    });
    items.push({ "@identifier": id("item", a.key), "@identifierref": rid, title: a.title });
  }

  const rubricsPath = "course_settings/rubrics.xml";
  const flagPath = "course_settings/canvas_export.txt";
  files.set(rubricsPath, xml({
    rubrics: {
      ...Object.fromEntries(Object.entries(CANVAS_ATTRS).map(([k, v]) => [`@${k}`, v])),
      rubric: [...usedRubrics.values()].map(rubricNode),
    },
  }));
  // Canvas reads assignment_settings.xml and rubrics only when this marker is listed.
  files.set(flagPath, "Canvas-flavored Common Cartridge\n");
  resources.unshift({
    "@identifier": id("res", "course_settings"), "@type": RESOURCE_TYPE, "@href": flagPath,
    file: [{ "@href": rubricsPath }, { "@href": flagPath }],
  });

  for (const name of [...used].sort()) {
    if (name !== name.split(/[\\/]/).pop() || name.startsWith(".")) throw new Error(`Unsafe attachment name: ${name}`);
    const href = `web_resources/${name}`;
    files.set(href, attachments[name]);
    resources.push({ "@identifier": id("res", href), "@type": "webcontent", "@href": href, file: { "@href": href } });
  }

  const cc = "http://www.imsglobal.org/xsd/imsccv1p3";
  files.set("imsmanifest.xml", xml({
    manifest: {
      "@identifier": id("man", chosen.map((a) => a.key).join(",")),
      "@xmlns": `${cc}/imscp_v1p1`,
      "@xmlns:lom": "http://ltsc.ieee.org/xsd/imsccv1p3/LOM/resource",
      "@xmlns:lomimscc": "http://ltsc.ieee.org/xsd/imsccv1p3/LOM/manifest",
      "@xmlns:xsi": XSI,
      metadata: { schema: "IMS Common Cartridge", schemaversion: "1.3.0" },
      organizations: {
        organization: {
          "@identifier": "org_1", "@structure": "rooted-hierarchy",
          item: { "@identifier": "root", item: items },
        },
      },
      resources: { resource: resources },
    },
  }));

  const zip = new JSZip();
  for (const [path, data] of [...files].sort(([x], [y]) => (x < y ? -1 : 1))) {
    zip.file(path, data, { date: FIXED_DATE, createFolders: false });
  }
  return zip.generateAsync({ type: "nodebuffer", compression: "DEFLATE" });
}
