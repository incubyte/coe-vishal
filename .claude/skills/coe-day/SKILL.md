---
name: coe-day
description: Prepare, write and submit an Incubyte CoE day assignment in this repo, following the COE Submission Guidelines (part-N/day-NN-topic.md file, success-criteria table with evidence, honest AI use, one PR per day). Use when the user shares a CoE day task, planner screenshot or asks to start, update or submit a CoE day.
---

# CoE day assignment

This repo (`incubyte/coe-vishal`, track **Engineering (Staff)**, started
2026-12-15) holds every CoE day. Reviewers rate each day **Done / Partial /
Not done** against the planner's success criteria. A criterion with no
evidence counts as not done. **Short and complete beats long and generic.**

## Repo layout (fixed by the guidelines)

```
README.md                 # track, start date, index linking EVERY day file
part-<n>/
  day-<NN>-<short-topic>.md
  assets/                 # screenshots, diagrams, exported sheets for this part
code/                     # exercises, if the day writes code
```

- One Markdown file per day. No Loop, OneDrive, Word or PDF links; paste
  content into the `.md` file.
- Pictures go in `part-<n>/assets/`, embedded as `![what it shows](assets/file.png)`.
- **Never rename or move a day file once it is linked on the dashboard.**

## Workflow

1. **Read the day's task.** Copy the success criteria *word for word* from
   the planner. Ask which part number the day belongs to if it isn't clear.
   Ask before working in a section the user isn't assigned to.
2. **Branch:** `git checkout main && git pull && git checkout -b part-<n>-day-<NN>`.
3. **Fetch the reference links** and check notes against them (WebFetch).
   Never cite from memory alone.
4. **Ask the user for anything personal** before writing it: choices (for
   example an archetype or value), real examples from their work, time
   spent. Drafted examples must be clearly marked for the user to replace.
5. **Write the day file** from the template below. Commit as you go (study
   notes, exercise, criteria table) rather than in one upload commit; the
   commit history is part of the evidence.
6. **Engineering exercises:** code and tests in `code/`, linked from the day
   file with how to run them. Write the test first and commit the test and
   the code **separately** so TDD is visible. Never delete or skip failing
   tests; write failures up honestly.
7. **Update `README.md`**: add the day's row to the index.
8. **Self-check** with the "Before ticking" list below, then push and open
   one PR per day into `main`. The dashboard link must point to the file on
   `main` (`.../blob/main/part-<n>/day-<NN>-<topic>.md`), so the PR must be
   merged before the user ticks the day.

## Day file template

```markdown
# Part <n> · Day <n>: <topic from the planner>

**Date completed:** YYYY-MM-DD · **Time spent:** ~<hours>

## Success criteria

| Criterion (copied from the planner) | Done? | Evidence (link or section below) |
|---|---|---|
| <criterion 1> | Yes / Partly / No | [exercise](../code/...) · [section](#anchor) |

## Key learnings
Short notes in your own words, one heading per topic studied.

## Exercises
What you did, the actual output (code, test cases, spec, audit, screenshots),
and what happened when you ran or used it.

## Reflection
3–6 sentences in your own words: what was new, what you'd do differently,
how it connects to your past work.

## AI use
Which tools you used, for what, and what you corrected in their output.

## Open questions
Questions for your buddy or reviewer.

## Changes after review
- YYYY-MM-DD: what you changed and why
```

## Rules for Claude when writing

- **Own voice:** the user must write the **Reflection** themselves and
  confirm the **AI use** section. Leave a visible `TODO (Vishal)` with
  prompts rather than writing a reflection for them. Keep key learnings
  short (bullets, tables), not long paraphrases of the source.
- **Honest AI use:** list exactly what Claude did (drafted, checked,
  restructured, ran) in the AI use section. Never present AI output as the
  user's own analysis.
- **Honest status:** mark a criterion `Partly` or `No` when its evidence is
  incomplete (for example, a share that hasn't been timed yet). Never `Yes`
  without evidence in the file.
- **No placeholders left behind:** no `screenshot here`, empty links or
  example URLs. Every link must open for someone who isn't the user (no
  private repos or local paths).
- **Commits:** plain messages, **no `Co-Authored-By` or AI attribution
  trailers**, and no "Generated with Claude Code" line in PR descriptions.
- After review, edit the same file and add a dated line under **Changes after
  review**; don't create a new file.

## Before ticking a day (check with the user)

- [ ] The day's `.md` file is committed and pushed, with any code and assets it links to
- [ ] Every planner criterion is in the table, with evidence or an honest "Partly / No"
- [ ] Exercises show real output, not just notes about the topic
- [ ] Code runs and tests pass (or failures are written up); nothing deleted or skipped to hide them
- [ ] Reflection and AI use are in the user's own words (no `TODO` left)
- [ ] Every link opens in a private window
- [ ] The README index links the day file
- [ ] The dashboard link points to this day's file on `main`, in the section the user is assigned to
