# Entrepreneurship Hub: design

Approved 2026-12-22. Source content: "Entrepreneurship Through Startup, Spring 2027 Semester Plan"
(Mr. E, Upper School F Block, January 6 to May 20, 2027, 43 meetings).

## Intent

One web app that runs the whole course. Students find the roadmap, this week, every download,
every to-do and due date, their team and its project work, and their own progress. The teacher
runs it without touching code. Neither should need to look anywhere else, except Canvas for grades.

Success: a student opening the app on a phone knows in ten seconds what to do next and by when.

## Non-goals and anti-goals

- No grades, points or gradebook for coursework. Canvas holds grades.
- No copying or imitating earlier apps in the workspace. Only Google sign-in is reused.
- No real money, legal formation, selling or outside contact features.
- Failure looks like: a generic admin dashboard; a student seeing another student's private
  rankings, feedback or resume; the teacher needing a developer to move a date.

## Constraints

- Built and hosted on Lovable (React, TypeScript, Tailwind, Lovable Cloud database, auth, storage).
- Class starts January 6, 2027. Phase I must work by then. Hiring I starts February 18.
- Students are minors: private data by default, enforced by database row-level security.
- Assessment weights and event logistics in the plan are proposed, awaiting teacher approval.
  Nothing is visible to students until the teacher publishes it.

## Approaches

1. **A Lovable app with its own database (chosen).** Submissions, teams, hiring and judging live
   in one place with per-person privacy. More to build.
2. A static course site linking to Google Drive and Forms. Fast, but no progress tracking, no
   private rankings and no judging. Fails "run everything".
3. A hub on top of Canvas or Google Classroom via their APIs. Needs school admin approval and
   cannot be ready by January.

## People and access

- Sign-in: Google only.
- Teacher: the first account to use the one-time setup screen (shown only while no teacher exists).
  Teachers can add other teachers.
- Student: teacher adds email addresses to the roster. A signed-in account not on the roster sees
  a "not on the roster yet" screen and no course data.
- Judge: no account needed. A private, revocable link per competition round opens only the
  scorecard for that round.

## The schedule is the spine

The app is always pointed at the next step. Every class, deliverable, task, competition and hiring
event hangs off the plan's calendar, and the current step is worked out from today's date (the
teacher can move dates, and everything follows).

- A student's dashboard leads with what to work on now: this class's focus and checkpoint, the
  next due date, **their own assigned tasks**, and **their teammates with what each is assigned**.
  Then what comes next.
- Task board entries name an owner and attach to a class or deliverable, so they surface at the
  right time. Unfinished ones carry forward, marked late.
- The teacher's home shows the current step first: where each startup stands on it.

## Sunsetting startups and the talent pool

- After a pitch round the teacher marks each startup **Advance** or **Sunset** (plain wording for
  students: "did not advance"; never ranked). Nothing changes until the teacher releases results,
  with a preview of who will be freed and a way to undo.
- Sunsetting ends every membership in that startup. Those people become **Available** in the
  talent pool. The startup and its work are kept, read-only, for its former members.
- Surviving startups post roles and hire from the pool. A teacher-confirmed match creates the new
  membership. The teacher can also place anyone directly.
- The teacher's home always shows who is still unplaced.

## The startup is the core record

Everything is organized around startups. People move between them; the startup's history stays.

- Phase I: each student founds a startup of one. Phase II and III: startups that advance gain
  members through hiring; members can be restructured at Hiring II.
- Membership is dated (startup, person, role, from, to). A student has one current startup.
- A startup owns its venture profile, evidence log, weekly check-ins, task board, files, team
  deliverables, hiring posts and competition results. It shows a timeline of who was on it, when.
- A startup that does not advance is sunset (above).
- Individual assignments (revision record, hiring materials, contribution records, portfolio)
  stay with the person and are shown under the startup they were on when each was due.
- Current members see the whole startup, including work from before they joined. Former members
  keep access to work from their own time there. Teacher feedback on a person's submission,
  resumes and rankings stay private to that person (and the teacher).

## Student pages

- **This Week:** next class (number, date, time, focus), how to prepare, what is due, checklist,
  announcements. Outside the semester it shows the next or final class.
- **Roadmap:** 43 meetings grouped by stage (Individual founders, Hiring I, Startup companies,
  Hiring II, Finalist companies, Closure), with "you are here", milestones and competitions.
- **Work:** every deliverable with due date, instructions, rubric and templates, labeled as the
  startup's or your own. Submit files or links, resubmit until the teacher locks it, read
  feedback. Status: not started, in progress, submitted, needs revision, complete.
- **My Startup:** venture profile, members and roles, charter, evidence log, weekly check-in
  (one artifact, one strongest evidence, one open assumption, next action), task board (named
  owner, due date, status), contribution log, files.
- **Resources:** all downloads and guides, searchable, grouped by stage; rubrics; growth
  benchmarks; financial model worked example; judge prompts.
- **Venture:** the student's own concept, evidence/assumption log and weekly check-in
  (one artifact, one strongest evidence, one open assumption, next action).
- **Hiring:** open in hiring windows. Founders post company profile and job description;
  candidates upload a resume, apply and privately rank at least two; founders record evidence
  against criteria; teacher matches.
- **Progress:** completed, upcoming and missing work by stage. No points.

## Teacher pages

- **Startups (teacher's home):** one row per startup showing current members, stage, latest
  check-in and each deliverable as complete, waiting for review, needs revision, in progress,
  not started or missing (past due and not submitted). Individual assignments show "2 of 3" and
  expand to names. Filter by stage or "needs attention". Counts of waiting-for-review and missing
  sit above. No points.
- **Startup page:** one click from a row: venture, member timeline, submissions, check-ins,
  tasks, contributions, competition feedback.
- **Person view:** one click from any name: their startups over the semester, own assignments,
  tasks, contributions and private notes.
- **Plan editor:** edit dates, class focus, deliverables, rubrics, resources, announcements;
  publish or hide each.
- **Roster and membership:** add students, move them between startups, assign roles.
- **Review:** open submissions, comment, mark complete or needs revision.
- **Hiring:** open and close events, see rankings, propose and confirm matches.
- **Competitions:** set order and cohorts, create judge links, see averaged scores with the
  tie-break order (financial viability, feasibility, evidence), select who advances, release
  selections and private feedback when ready.
- **Private notes** per student, never visible to students.

## Competition scoring

100 points per judge: customer value and market 20, financial viability 25, feasibility and
execution 20, scalability 20, evidence and risk 10, communication 5. Averaged across judges,
sorted only after every pitch in the round is scored. This is selection, not a grade. Students
never see scores or a ranking; after release they see who advances and their own feedback.

## Privacy rules

- A student reads their own submissions, feedback, resume and rankings, plus startup items as
  described under "The startup is the core record". Nothing from startups they were never on.
- Founders see applications and resumes sent to their company, never anyone's rankings.
- Judge links expose presenter names, company names, decks the teacher shares and the rubric.
  Nothing else.
- Files are in private storage with short-lived download links.

## Look

Startup-accelerator energy: confident type, one vivid accent per stage so a student always knows
which phase they are in, a roadmap that feels like a journey. Light and dark. Phone first for
students, laptop first for the teacher's tables. WCAG AA contrast, keyboard usable.

## Resources to draft (teacher approves before publishing)

Individual venture-plan outline; financial model workbook (units, cash flow, base and downside);
evidence/assumption log; competitor comparison; prototype/validation record; pitch deck guide;
pitch scorecard; resume form; job description form; interview prompts; private ranking slip;
team charter; contribution log; final proposal checklist; portfolio template.

## Delivery order

1. By January 6: sign-in, roster, This Week, Roadmap, Work, Resources, Venture, Review,
   Startups view, Startup page, Person view, Plan editor.
2. By February 5: Competitions and judge links, Progress.
3. By February 18: Membership moves and Hiring.

All of it is built in this session if it goes smoothly; the order decides what is checked first.

## Left to the builder

Component layout, table names, exact colors and type, empty and loading states.

## Open items for the teacher (not blocking)

Actual roster and cut sizes; February 3 block time; panel date (May 12, backup May 14); which
Lovable workspace (assumed: LCS Workspace).
