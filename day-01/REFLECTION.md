# Day 1 Reflection: one value, one XP practice

> Draft for the CoE call. About 60 to 90 seconds when spoken. Rewrite it in
> your own words and use your own examples.

## The value: Relentless Pursuit of Quality with Pragmatism

**What it means to me:** I want to hold a high bar without gold-plating. I
want to ship the smallest thing that is properly done, meaning it is
tested, readable and easy to change, rather than something big and fragile.

**Why I picked it:** Fowler's *Is High Quality Software Worth the Cost?*
changed how I see the trade-off. Customers can't see internal quality, so
it is the first thing to be cut under pressure. But cruft slows every later
change, and he says it starts costing more than it saved within *weeks*,
not months. Quality is not something we trade against speed. It is what
keeps us fast.

**How it will show up in my work:**
- I leave each file I touch a little cleaner than I found it (the Boy
  Scout Rule from the pods playbook).
- I keep PRs small enough that someone can review them in one sitting.
- When I hit a trade-off, I say it out loud ("I'm deferring X because Y")
  rather than adding debt nobody knows about.

## The XP practice: Test-Driven Development

**What it is:** Red, green, refactor. Write one failing test, write the
least code that passes it, then clean up while the tests stay green.

**Why I picked it:** TDD is the smallest feedback loop in XP. I find out
in seconds whether my last step worked, not when QA or production tells
me days later. It also covers several other practices at once: the tests
make refactoring safe, and they let me integrate continuously.

**How it will show up in my work:**
- For Days 2 to 8 (code by hand, no AI completion), I will commit after
  every red, green and refactor cycle, so my git history shows the rhythm.
- In my Rails work, I will start each feature from a failing request or
  model spec, not from the controller.

## How the two connect

TDD is how I put the quality value into practice day to day. Small steps
with fast feedback give a low change failure rate and short lead times, so
it should also show up in the DORA numbers.

## One feedback rule I'm committing to

When I get review comments, **don't defend or explain, and ask only
clarifying questions** (Industrial Logic). My first reply to a comment
will be a question or a thank-you, not a justification.
