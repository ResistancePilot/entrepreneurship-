/** npm run export -- --all | --key founder_plan[,portfolio] [--published] [--attachments dir] */
import { existsSync, mkdirSync, readdirSync, readFileSync, writeFileSync } from "node:fs";
import { join } from "node:path";
import { fileURLToPath } from "node:url";
import { parseArgs } from "node:util";
import { buildCartridge, type Course } from "./cartridge.ts";
import { verifyCartridge } from "./verify.ts";

const root = fileURLToPath(new URL("..", import.meta.url));
const { values } = parseArgs({
  options: {
    all: { type: "boolean" },
    key: { type: "string" },
    list: { type: "boolean" },
    published: { type: "boolean" },
    attachments: { type: "string" },
  },
});
const course: Course = JSON.parse(readFileSync(join(root, "data/course.json"), "utf8"));

if (values.list || values.all === Boolean(values.key)) {
  console.log("Use --all or --key <name>. Names:");
  for (const a of course.assignments) console.log(`  ${a.key.padEnd(18)} ${a.title}`);
  process.exit(values.list ? 0 : 1);
}

const dir = values.attachments;
const attachments = dir && existsSync(dir)
  ? Object.fromEntries(readdirSync(dir).map((n) => [n, readFileSync(join(dir, n))]))
  : {};
const keys = values.key?.split(",");
const buffer = await buildCartridge(course, { keys, attachments, published: values.published });
const problems = await verifyCartridge(buffer);
if (problems.length) throw new Error(`Package failed verification:\n${problems.join("\n")}`);
mkdirSync(join(root, "out"), { recursive: true });
const out = join(root, "out", `${keys ? keys.join("+") : "all-assignments"}.imscc`);
writeFileSync(out, buffer);
console.log(`Verified and wrote ${out}`);
