# Canvas exporter

Turns course assignments and rubrics into a Canvas import package (`.imscc`).

    npm install
    npm run export -- --list
    npm run export -- --all
    npm run export -- --key founder_plan
    npm test

Files land in `out/`. In Canvas: course Settings, Import Course Content, content type "Canvas Course Export Package".

- Assignments import **unpublished** (add `--published` to change that).
- Due time is 11:59 pm Eastern on the date in `data/course.json`.
- `data/course.json` is a copy of the Hub's assignments plus the drafted rubric descriptions. It does not update itself.
- Ids are fixed per assignment, so importing again replaces the Canvas copy, including edits made in Canvas.
- To attach a file, link it as `[name](attachment:file.pdf)` in the instructions and pass `--attachments <folder>`.
- Quizzes are not supported (the Hub has none).

`src/cartridge.ts` uses `node:crypto` and `Buffer`; adapt those two before running it in a browser.
