# Part 1 · Day 2: TDD in Thin Slices - Core First

**Date completed:** 2026-12-16 · **Time spent:** TODO (Vishal)

## Success criteria

| Criterion (copied from the planner) | Done? | Evidence (link or section below) |
|---|---|---|
| Splits a feature into thin vertical slices | Yes | [13 slices](#elephant-carpaccio-on-paper) in seven bands, written before any code |
| Delivers a working core slice within the time box | Yes | [Time box](#time-box-core-slice): core (slices 1–5) green in about 30 minutes of the 90 |
| Adds scope one failing test at a time | Yes | [Slices built](#slices-built): a red commit before each green one; slices 1 and 8 were already green (explained) |
| Keeps design work to the next slice only | Partly | The code grew one slice at a time ([last column](#slices-built)), but a full reference design was drafted outside the repo before coding ([AI use](#ai-use)) |

## Key learnings

### Thin vertical slices
- A slice is **small, works end to end and delivers something usable**: it
  goes through every layer (request, logic, storage, response), not one
  layer at a time.
- The Elephant Carpaccio guide aims for 10–20 slices for a feature
  that looks like 2–3 stories. Each slice should take minutes to build,
  be demo-able, and be noticeably more valuable than the one before.
- **Not a slice:** a mockup or UI alone, a data structure, or a test case.
- **Order by value:** do the legally or commercially essential part first
  (in the guide, state tax before discounts). The first slice or two can be
  for reducing risk instead (a walking skeleton).
- Short iterations tempt you to skip refactoring. TDD keeps the code
  quality up while the slices stay small.

## Exercises

### Elephant Carpaccio on paper

The feature split into 13 thin vertical slices before any code, in seven
bands from walking skeleton to concurrency: see
[Slices in the development plan](../code/refill-requests/DEVELOPMENT_PLAN.md#slices).
Slice 5 (★) ends the planner's core slice.

### Prescription refill request API (Rails, test-first)

Code: [`code/refill-requests`](../code/refill-requests) ·
[development plan](../code/refill-requests/DEVELOPMENT_PLAN.md) ·
[how to run the tests](../code/refill-requests/README.md).

Ruby 3.4, Rails 8.1 (API only), PostgreSQL, RSpec request specs, Docker
Compose. `bin/check` runs the specs, RuboCop and Brakeman; every green
commit passes it. Result at the last commit: **13 examples, 0 failures; no
RuboCop offences; no Brakeman warnings.** The two concurrency specs were run
five times each, red and green, with the same result every time.

Planned order (from the planner):
1. **Core slice:** one clinic, one patient, a refill request, and a
   duplicate refill guard: the same prescription cannot have two pending
   requests.
2. Clinician approval.
3. Refills remaining per prescription.
4. The duplicate guard holds under two requests at the same moment.

Rule: no design work beyond the next slice until the current one is green
and committed.

### Time box: core slice

| | |
|---|---|
| Started | 17:25, app generated ([`768c8b3`](https://github.com/incubyte/coe-vishal/commit/768c8b3)) |
| Core slice green and committed | 17:55, slice 5 green ([`067c917`](https://github.com/incubyte/coe-vishal/commit/067c917)) |
| Within 90 minutes? | Yes, about 30 minutes |
| Where the time went | About 28 of the 30 minutes went on tooling, not slices: a slow network made the Docker image build crawl, and `bin/brakeman` hung on its online version check. Slices 1–5 took about 2 minutes once the tooling worked. |

### Slices built

One row per slice: the failing test that drove it and the commit where it
went green.

| Slice | First failing test | Red commit | Green commit | Design decided only now |
|---|---|---|---|---|
| 1. App boots, `GET /up` 200 | health check answers 200 | none: Rails generates `/up`, so it passed first time | [`471d403`](https://github.com/incubyte/coe-vishal/commit/471d403) | Test framework: RSpec request specs |
| 2. POST answers 201 `pending` | POST returns 201 with `status: pending` | [`2bb1c14`](https://github.com/incubyte/coe-vishal/commit/2bb1c14) | [`ef9f9d6`](https://github.com/incubyte/coe-vishal/commit/ef9f9d6) | Nested `refill_requests` route; response hard-coded |
| 3. Stored and readable | GET returns the created request | [`9a40973`](https://github.com/incubyte/coe-vishal/commit/9a40973) | [`107c258`](https://github.com/incubyte/coe-vishal/commit/107c258) | Tables `clinics`, `patients`, `prescriptions`, `refill_requests` with only the columns needed |
| 4. Unknown prescription 404 | 404 with `error.code = not_found` | [`dcb5e41`](https://github.com/incubyte/coe-vishal/commit/dcb5e41) | [`f2b3e21`](https://github.com/incubyte/coe-vishal/commit/f2b3e21) | One JSON error shape for the whole API |
| 5 ★. Duplicate guard | second pending request answers 409 | [`dec26dc`](https://github.com/incubyte/coe-vishal/commit/dec26dc) | [`067c917`](https://github.com/incubyte/coe-vishal/commit/067c917) | Model validation only; race left open on purpose |
| 6. Clinician approves | approval returns `approved`, who and when | [`f0e4d0a`](https://github.com/incubyte/coe-vishal/commit/f0e4d0a) | [`82dd79a`](https://github.com/incubyte/coe-vishal/commit/82dd79a) | `clinicians` table, `decided_by_id`, `decided_at` |
| 7. Only pending can be approved | second approval answers 409, `decided_at` unchanged | [`84c58fc`](https://github.com/incubyte/coe-vishal/commit/84c58fc) | [`d95bdec`](https://github.com/incubyte/coe-vishal/commit/d95bdec) | `RefillRequest::NotPending` |
| 8. New request after approval | request after approval answers 201 | none: the slice 5 guard only counts pending, so it passed first time | [`dae4147`](https://github.com/incubyte/coe-vishal/commit/dae4147) | Nothing; the spec pins the behaviour |
| 9. Approval uses a refill | `refills_remaining` 2 → 1 | [`dfe8dce`](https://github.com/incubyte/coe-vishal/commit/dfe8dce) | [`a346dd7`](https://github.com/incubyte/coe-vishal/commit/a346dd7) | `refills_remaining` column; atomic decrement |
| 10. No refills: request refused | 422 `no_refills_remaining` | [`0236436`](https://github.com/incubyte/coe-vishal/commit/0236436) | [`fba0273`](https://github.com/incubyte/coe-vishal/commit/fba0273) | Each validation failure maps to its own status and code |
| 11. No refills: approval refused | 422, request stays pending | [`e0db97e`](https://github.com/incubyte/coe-vishal/commit/e0db97e) | [`87015fc`](https://github.com/incubyte/coe-vishal/commit/87015fc) | CHECK constraint `refills_remaining >= 0` |
| 12. Two requests at once | exactly one 201 and one 409 | [`ffafe71`](https://github.com/incubyte/coe-vishal/commit/ffafe71) | [`475d796`](https://github.com/incubyte/coe-vishal/commit/475d796) | Partial unique index on pending requests; rescue `RecordNotUnique` |
| 13. Two approvals at once | one 200, one 409, one refill used | [`9472b24`](https://github.com/incubyte/coe-vishal/commit/9472b24) | [`5b3366a`](https://github.com/incubyte/coe-vishal/commit/5b3366a) | Row lock (`with_lock`) around approval |

One refactor between slices, with everything green: the two-thread helpers
moved to `spec/support` before slice 13 reused them ([`e559def`](https://github.com/incubyte/coe-vishal/commit/e559def)).

## Reflection

> **TODO (Vishal):** what did shipping the core first change about the
> design you ended up with?

## AI use

- **Claude Code** (Opus 5.5): set up the branch and this file, fetched the
  Elephant Carpaccio guide and drafted the short key learnings from it.
- **Slicing:** I chose the bands; Claude drafted the 13 slices with me in
  the development plan. They were typed, not done on paper.
- **Up-front design:** before coding, I asked Claude for a full reference
  design (all endpoints and tables). It was kept out of the repo, but it
  existed, which is why "Keeps design work to the next slice only" is
  marked Partly.
- **Code:** the planner asks for the API to be built by hand. I asked
  Claude to write it instead: Claude wrote every spec and every line of
  code, ran `bin/check`, and made the red and green commits. I set the
  stack (Rails API, RSpec, PostgreSQL, Docker) and the standards (Ruby,
  Rails, RuboCop, Brakeman, readable and documented code).
- **What I corrected:** TODO (Vishal).

## Open questions

- TODO

## Changes after review

- _None yet._
