# Part 1 · Day 1: Incubyte Culture & Feedback & the Staff Role

**Date completed:** 2026-12-15 · **Time spent:** ~3 hours

## Success criteria

| Criterion (copied from the planner) | Done? | Evidence (link or section below) |
|---|---|---|
| Explains Incubyte values and the pod model with examples | Yes | [Values and pods](#incubyte-values-and-the-pod-model) |
| Explains how feedback is given and received at Incubyte | Yes | [Feedback](#feedback-at-incubyte) |
| Names the Staff archetypes and places own work among them | Yes | [Staff archetypes](#staff-archetypes) |
| Has Claude Code with BEE and Learn working | Yes | [Setup](#setup-claude-code-bee-and-learn): `bee@incubyte-plugins` 0.6.0 and `learn@incubyte-plugins` 0.1.0 enabled |
| Keeps the note to one page and the share to three minutes | Partly | [Note](#exercise-staff-level-impact-in-a-client-pod) is about 450 words (one page). The [share outline](#three-minute-share) is about 2.5 minutes; it will be timed in the CoE call. |

## Key learnings

### Incubyte values and the pod model
- **Core values:** Relentless Pursuit of Quality with Pragmatism, Extreme
  Ownership, Proactive Collaboration. **Aspirational values:** Active
  Pursuit of Mastery; Give, Invite and Act on Feedback; Create Ecstatic
  Customers.
- In practice: TDD and refactoring are *quality*; picking up work and dealing
  with tech debt without being asked is *ownership*; keeping your camera on
  and posting updates nobody asked for is *collaboration*; offering options
  rather than just taking orders creates *ecstatic customers*.
- **Pod:** a team of 6–8 people, cross-functional (product, engineering, QA,
  operations) and self-managing, that owns a client initiative almost like a
  small business. It runs on a team contract covering goals, decision-making
  (the person closest to the problem decides and records an ADR), shared
  accountability with no blame, feedback loops and working in public.

### Feedback at Incubyte
- **Giving:** check your emotions and motives, make sure you have permission,
  talk privately, and keep it specific with **SBIN** (Situation, Behavior,
  Impact, Next). Say what is working too, invite feedback back, and give the
  person time to change.
- **Receiving (six rules):** listen; no puppeteering; don't defend or explain;
  ask only clarifying questions; don't make promises on the spot; thank the
  person who gave it.
- **In pods:** feedback is frequent and goes in every direction (peer,
  upward, client and self). It is written into the team charter and reviewed
  in retros.

### Staff archetypes
Will Larson describes four archetypes: **Tech Lead** guides one team's
approach and execution. **Architect** owns the direction and quality of a
critical technical domain. **Solver** stays on hard, ambiguous problems until
they are resolved. **Right Hand** extends a senior leader's reach. They are
not fixed, and a career can include several.

**Where I am:** a **Tech Lead** today. I scope work into slices, unblock
the pod and keep the client aligned. I'm **growing into an Architect**,
owning the long-term direction of a client domain. The bridge between the
two is making decisions visible through ADRs and explaining trade-offs in
business terms.

### DORA metrics
| Metric | What it says about delivery health |
|---|---|
| Deployment frequency | How often we can get value to users. Frequent means small batches. |
| Lead time for changes | Time from commit to production. Short means little waiting in the process. |
| Change failure rate | % of deployments needing a hotfix or rollback. Shows how safe our changes are. |
| Time to restore service | How fast we recover from a failure. Shows how resilient we are. |

The first two measure speed and the last two measure stability; good teams
improve both together. The current guide at dora.dev lists five metrics:
it renames the last one "failed deployment recovery time" and adds
"deployment rework rate". Use them to improve a team, never to rank teams.

## Exercises

### Setup: Claude Code, BEE and Learn
Added the marketplace with `/plugin marketplace add incubyte/ai-plugins`,
then ran `/plugin install bee@incubyte-plugins` and
`/plugin install learn@incubyte-plugins`. `claude plugin list` output:

```
❯ bee@incubyte-plugins      Version: 0.6.0   Scope: user   Status: ✔ enabled
❯ learn@incubyte-plugins    Version: 0.1.0   Scope: user   Status: ✔ enabled
```

The `/bee:*` and `/learn:*` commands loaded in the session. The CoE repo is
[incubyte/coe-vishal](https://github.com/incubyte/coe-vishal), with one PR
per day.

### Exercise: Staff-level impact in a client pod

> **My answer:** Staff-level impact is not me shipping more code. It is the
> whole pod delivering faster and more safely, and the client trusting our
> judgment, in ways that continue after I step away.

**1. Make small, safe, frequent delivery normal (Tech Lead).** The pod
releases fortnightly in big, tense batches. I break work into thin slices,
get CI under 10 minutes, add feature flags and move us to trunk-based
development with TDD.
*Measure:* deployment frequency from fortnightly to daily; lead time from
days to under a day; change failure rate must stay at or below the baseline.

**2. Make the pod independent of me (Tech Lead).** If only I can release,
review the risky module or talk to the client's architect, the pod is
fragile. I pair, rotate ownership, and write the team charter, runbooks and
onboarding guide.
*Measure:* at least two people have shipped to each critical area; a new
joiner merges a PR in their first week; review wait under four hours;
decisions made without escalating to me (counted in the retro).

**3. Set direction for a client domain (growing into Architect).** The
client's integrations grew ad hoc; each new partner takes weeks and breaks
something. I propose one integration pattern, record the trade-offs in
ADRs, agree it with stakeholders and help other teams adopt it.
*Measure:* time to onboard a new integration from weeks to days; incidents
in that area per quarter; number of teams that adopt it without being pushed.

**Why these three:** each one changes how the *pod* works, not just my
output, and each has a number the client cares about. I'd take a baseline
first, review the numbers in retros rather than as a scorecard, and always
pair a speed metric with a stability metric.

### Three-minute share
Answer first (20 s), then about 40 s per example, then close (20 s): *"Staff
impact means the whole pod gets better, not me shipping more. I'm a Tech Lead
growing into an Architect. Three examples: delivery flow, measured with
DORA; pod independence, measured by bus factor and onboarding time; and
direction for a domain, measured by integration time and how widely it's
adopted. Which of these is the strongest example of Staff-level work?"*

## Reflection

What was new to me was looking at Staff-level impact beyond technical
execution. I've spent much of my career solving complex engineering
problems, improving application performance, designing integrations and
helping teams deliver. However, the idea that my success should be measured
by how independently and effectively the entire pod operates is an
important shift in perspective.

Going forward, I would focus more on making technical decisions visible
through ADRs, sharing ownership, mentoring engineers and building systems
that don't depend on a single person. In my previous projects, I've
improved API performance, addressed architectural bottlenecks and delivered
complex integrations. I now see how I could have extended that impact by
making those improvements reusable across teams and creating measurable
improvements in overall delivery.

This connects directly to my transition from Tech Lead towards Architect:
moving from being the person who solves difficult problems to the person
who creates an environment where the team can solve them consistently.

## AI use

- **Claude Code** (Opus 5.5): ran the plugin setup checks; created the repo
  structure and commits; checked the Industrial Logic, DORA and StaffEng
  pages against my notes. It also drafted the key learnings, the three
  impact examples and the share outline from my choice of archetypes (Tech
  Lead now, Architect next).
- **Checked against sources:** checking my earlier study summary against
  the articles found two missing points from the feedback article, and that
  the DORA guide now lists five metrics. Both are fixed here.
- **What I corrected:**
  - I refined the examples to focus on outcomes for the entire pod rather
    than presenting individual technical achievements.
  - I made the delivery improvement example more measurable by connecting
    it to DORA metrics and balancing delivery speed with stability.
  - I clarified that pod independence is not simply about documentation,
    but about distributing knowledge, ownership and decision-making across
    engineers.
  - For the Architect example, I shifted the focus from choosing a
    technical solution to establishing reusable integration patterns,
    documenting trade-offs through ADRs and getting stakeholder alignment.
  - I made the three-minute share more conversational and connected each
    example to measurable business outcomes that matter to the client.

## Open questions

- In a client pod, how does a Tech Lead earn Architect-level trust with the
  client's own architects without overstepping?
- Which DORA metrics do Incubyte pods actually track today, and where does
  the data come from?

## Changes after review

- _None yet._
