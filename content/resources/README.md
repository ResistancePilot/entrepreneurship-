# Student resources (drafts)

One file per resource, ready to bulk load into the LCS Entrepreneurship Hub `resources` table.

| Front matter | Hub column |
|---|---|
| `key`, `title`, `position`, `published` | same names |
| `stage` | `stage_key` |
| text below the front matter | `body` (Markdown) |
| `classes` | not stored; which class numbers use it |

**Examples:** keys are `example_<deliverable key>`, which the Hub looks for on each assignment page. That page shows a button only when the resource also has a `file_url`. Loading the body alone lists the example under Resources but leaves the assignment page saying none has been added.
