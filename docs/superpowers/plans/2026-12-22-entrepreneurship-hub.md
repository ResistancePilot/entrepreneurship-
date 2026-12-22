# Entrepreneurship Hub Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: superpowers:executing-plans. The app code is written
> by Lovable's agent; we send it one task at a time and verify before the next.

**Goal:** Build the course hub described in the spec, on Lovable.

**Architecture:** One new Lovable project with Lovable Cloud (database, Google sign-in, storage).
Course content is kept in this repo as data and loaded with SQL, so dates and wording are not
retyped by a model. Privacy is enforced by row-level security.

**Tech Stack:** Lovable (React, TypeScript, Tailwind, shadcn/ui), Postgres. Python for content
and templates.

**Spec:** `docs/superpowers/specs/2026-12-22-entrepreneurship-hub-design.md`

## Global Constraints

- New project in LCS Workspace. No code, design or data from other projects; Google sign-in only.
- No grades or coursework points stored or entered. Canvas holds grades. Rubrics are shown as text.
- Everything course-content is hidden from students until published.
- All dates are school-local calendar dates; never shift them by time zone.
- Phone first for students; WCAG AA; light and dark.
- Do not publish (deploy) the app without the teacher's say-so.

## Review Focus

1. A Google account not on the roster signs in: sees the "not on the roster" screen, zero course rows.
2. A student queries another student's submission, check-in, resume or ranking: zero rows.
3. A revoked or wrong judge link: a plain "link no longer works" page, no names.
4. Today is before January 6, a break day, or after May 20: This Week shows the next or last class.
5. A student changes startups: they keep their own work and tenure; the startup keeps its history.

## Tasks

### Task 1: Course content as data

**Files:** Create `content/build_content.py`, `content/course.json`, `content/seed.sql` (generated
after Task 3 fixes column names), `content/test_content.py`.

**Produces:** `course.json` with `stages`, `sessions` (number, date, weekday, stage, focus,
checkpoint), `deliverables` (title, due, stage, scope, instructions), `rubrics`.

- [ ] Tests: 43 sessions numbered 1-43; each printed weekday matches its ISO date; first is
  2027-01-06, last 2027-05-20; competition criteria total 100.
- [ ] Generate from the plan document; run `pytest content/`; commit.

### Task 2: Downloadable templates

**Files:** Create `content/build_templates.py`, `content/templates/*` (the 15 items listed in the
spec; `financial-model.xlsx` with live formulas, the rest `.docx`).

- [ ] Check: the workbook's founder-stage example gives profit 50,000 and break-even 286 orders;
  growth example gives 200,000. Recalculate with LibreOffice and assert no formula errors.
- [ ] Commit.

### Task 3: Foundation in Lovable

- [ ] Create the project: Google sign-in, roles teacher/student, roster by email, one-time
  teacher setup, stages/sessions/deliverables/rubrics/resources/announcements tables with a
  `published` flag, row-level security, visual system, app shell. Core tables: `startups` and dated
      `memberships` (startup, person, role, from, to); startup-scoped work hangs off `startups`.
- [ ] Verify with `query_database`: RLS enabled on every public table; no grade or score column
  outside competition tables.

### Task 4: Content, schedule-driven dashboard (with assigned tasks and teammates), Roadmap

- [ ] Load `seed.sql`. Verify 43 session rows.
- [ ] Ask for This Week and Roadmap, including Review Focus 4.

### Task 5: Work, Resources, My Startup, Review, Startups view, Startup page, Person view, Plan editor

- [ ] Ask for these pages; attach the templates for Resources. "Missing" = due date before
      today and not submitted or complete.
- [ ] Verify RLS policies on submissions, feedback, check-ins and storage (Review Focus 2).

### Task 6: Competitions, Progress

- [ ] Ask for judge links, scorecards, averaging with tie-break (viability, feasibility, evidence),
  no sorting until every pitch is scored, release controls (Review Focus 3).

### Task 7: Membership moves and Hiring

- [ ] Ask for Advance/Sunset with preview and undo, the talent pool, membership moves, postings, resumes, private rankings,
  matching (Review Focus 2 and 5).

### Task 8: Verification

- [ ] Read the RLS policies; walk each Review Focus line; screenshot phone and desktop.
- [ ] Run a security review of the Lovable code; report what was and was not checked.
