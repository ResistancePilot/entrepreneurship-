# Course text rewrite (Entrepreneurship Hub)

The course text lives in the app's database, not in code.

- `applied-rewrite.sql`: the updates that were run, in order.
- `restore-original.sql`: puts every changed field back to how it was before.
- `original.json`: the original text, for side-by-side reading.

Point values, rubric criterion names, score ranges, due dates and formats were not changed.
- `restore-removed-templates.sql`: puts back the 15 template entries removed at the teacher's request.
- `restore-titles.sql`: puts back the "Class #" titles. Later wording changes (the word "class" in work text) are undone by `restore-original.sql`.
