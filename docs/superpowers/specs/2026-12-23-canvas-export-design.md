# Canvas export

**Intent:** export any one or all Hub assignments, with rubrics, into Canvas.

**Approaches:** (a) standalone TypeScript module in this repo, fed by a data copy (chosen: does not disturb the site redesign); (b) build into the Hub now (changes the app mid-redesign).

**Format:** Canvas-flavored Common Cartridge 1.3, matching Canvas's exporter (instructure/canvas-lms, `lib/cc`). The pasted spec was corrected where it differed: full namespaces; `course_settings/canvas_export.txt`; Canvas resource type, not `webcontent`; `course_settings/rubrics.xml`; file links relative to `web_resources/`.

**Defaults:** unpublished; 11:59 pm Eastern; file or text for written work, on paper for pitches, upload for hiring.

**Not done:** quizzes; a button in the Hub; a trial import into a real Canvas course.
