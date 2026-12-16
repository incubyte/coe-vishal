# Part 1 · Day 2: TDD in Thin Slices - Core First

**Date completed:** TODO (Vishal) · **Time spent:** TODO (Vishal)

## Success criteria

| Criterion (copied from the planner) | Done? | Evidence (link or section below) |
|---|---|---|
| Splits a feature into thin vertical slices | No | [Carpaccio on paper](#elephant-carpaccio-on-paper) |
| Delivers a working core slice within the time box | No | [Time box](#time-box-core-slice) |
| Adds scope one failing test at a time | No | [Slices built](#slices-built) and the commit history |
| Keeps design work to the next slice only | No | [Slices built](#slices-built) |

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

> **TODO (Vishal):** before writing any code, split the feature into 10 or
> more slices on paper. Photograph or scan the sheet into
> `part-1/assets/` and embed it here, then type the list below.

| # | Slice (demo-able behaviour) | Why this order |
|---|---|---|
| 1 | | |

### Prescription refill request API (Rails, test-first, by hand)

Code: [`code/refill-requests`](../code/refill-requests). How to run the
tests: TODO once the app exists.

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
| Started | TODO |
| Core slice green and committed | TODO |
| Within 90 minutes? | TODO |
| Where the time went (if overrun) | TODO |

### Slices built

One row per slice: the failing test that drove it and the commit where it
went green.

| Slice | First failing test | Red commit | Green commit | Design decided only now |
|---|---|---|---|---|
| | | | | |

## Reflection

> **TODO (Vishal):** what did shipping the core first change about the
> design you ended up with?

## AI use

- **Claude Code** (Opus 5.5): set up the branch and this file, fetched the
  Elephant Carpaccio guide and drafted the short key learnings from it.
- **Code:** written by hand, without AI completion. TODO (Vishal): confirm.
- **What I corrected:** TODO (Vishal).

## Open questions

- TODO

## Changes after review

- _None yet._
