/** Checks a finished package. Returns a list of problems; empty means it passed. */
import JSZip from "jszip";
import { SaxesParser } from "saxes";

export async function verifyCartridge(buffer: Buffer): Promise<string[]> {
  const zip = await JSZip.loadAsync(buffer);
  if (!zip.file("imsmanifest.xml")) return ["imsmanifest.xml is not at the root of the archive"];
  const problems: string[] = [];
  const hrefs: string[] = [];
  const ids = new Set<string>();

  for (const [name, entry] of Object.entries(zip.files)) {
    if (!name.endsWith(".xml")) continue;
    const parser = new SaxesParser({ xmlns: true });
    parser.on("opentag", (tag) => {
      if (name !== "imsmanifest.xml") return;
      const identifier = tag.attributes.identifier?.value;
      if (identifier !== undefined) {
        if (ids.has(identifier)) problems.push(`duplicate identifier ${identifier}`);
        ids.add(identifier);
      }
      if (tag.name === "file") hrefs.push(tag.attributes.href?.value ?? "");
    });
    try {
      parser.write(await entry.async("string")).close();
    } catch (error) {
      problems.push(`${name}: ${(error as Error).message}`);
    }
  }
  for (const href of hrefs) if (!zip.file(href)) problems.push(`missing file listed in manifest: ${href}`);
  return problems;
}
