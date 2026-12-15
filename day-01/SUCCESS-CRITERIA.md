# Day 1 Success Criteria: self-check

Each criterion has the evidence that shows it is met, plus a 30-second answer
to practise saying out loud. Details are in [SUMMARY.md](SUMMARY.md).

| # | Criterion | Evidence | Status |
|---|-----------|----------|--------|
| 1 | Explains Incubyte values and the pod model with examples | 30-second answer below; SUMMARY §1–2; buddy session in the CoE call | ☐ |
| 2 | Explains how feedback is given and received at Incubyte | 30-second answer below; SUMMARY §2.2 (value 5), §3–4 | ☐ |
| 3 | Names the Staff archetypes and places own work among them | [STAFF-ARCHETYPES.md](STAFF-ARCHETYPES.md): Tech Lead today, growing into Architect | ☐ |
| 4 | Has Claude Code with BEE and Learn working | `claude plugin list` shows `bee@incubyte-plugins` and `learn@incubyte-plugins` enabled; `/bee` and `/learn` respond in a session | ☑ bee 0.6.0, learn 0.1.0 |
| 5 | Keeps the note to one page and the share to three minutes | [STAFF-IMPACT-NOTE.md](STAFF-IMPACT-NOTE.md) (under about 500 words); [REFLECTION.md](REFLECTION.md) (about 380 words, timed run under 3:00) | ☐ |

**Other Day 1 tasks**

| Task | Evidence | Status |
|---|---|---|
| Study the four DORA metrics | §4 below; SUMMARY §7 | ☐ |
| One GitHub repo for all CoE work, one PR per day | [PR #1](https://github.com/incubyte/coe-vishal/pull/1) | ☑ |
| Exercise: one-page note on Staff-level impact in a client pod | [STAFF-IMPACT-NOTE.md](STAFF-IMPACT-NOTE.md): replace the drafted examples with your own | ☐ |

---

## 1. Values and the pod model

**Three core values:** Relentless Pursuit of Quality with Pragmatism ·
Extreme Ownership · Proactive Collaboration.
**Three aspirational values:** Active Pursuit of Mastery · Give, Invite and
Act on Feedback · Create Ecstatic Customers.

Examples of each, in action:
- *Quality:* TDD, CI/CD, refactoring, careful code review.
- *Ownership:* pick up work from the backlog without waiting to be asked;
  acknowledge messages quickly; deal with tech debt before someone asks.
- *Collaboration:* keep your camera on; post updates nobody asked for; pair
  and mob on hard problems.
- *Mastery:* keep a personal learning roadmap; protect weekly learning time.
- *Feedback:* timely, direct, about the behaviour and not the person.
- *Ecstatic customers:* offer options rather than just taking orders; raise
  problems early.

**Pod model:** a small (6–8 people), cross-functional, self-managing team
that owns a client initiative with few outside dependencies, almost a
small business unit. It combines four skill areas: product, technical
execution, QA and operations. The team agrees its own **Team Contract**
covering goals, decision-making (the person closest to the problem decides
and records an ADR), accountability (shared, with no blame), feedback loops
and working in public (open channels by default, avoid DMs). On top of
that sit craftsmanship (TDD, pairing, CI/CD, the Boy Scout Rule) and
client trust (we are one team with the client and act as consultants).

## 2. Feedback at Incubyte

**The value:** "Give, Invite and Act on Feedback". Feedback should be
timely, direct and respectful, and about the behaviour, not the person
(Radical Candor). Seek it out actively, listen openly and ask clarifying
questions, then turn it into a development plan.
**In pods:** continuous feedback loops that are frequent, go in every
direction (peer, upward, client and self), are specific and actionable, and
match our values. They are written into the team charter and reviewed in
retros. The playbook points to REACH Feedback for giving it with empathy.

**Giving (Industrial Logic):** Check your emotional state → check your
motivation → make sure you have permission → consider your relationship →
talk privately → have a plan (**SBIN**: Situation, Behavior, Impact, Next)
→ give it promptly → don't make it all about correction → make it two-way.
Afterwards, give the person time to process, don't assume they owe you a
change, and expect change to be slow.

**Receiving (six rules):** 1. Listen 2. No puppeteering 3. Don't defend or
explain 4. Ask only clarifying questions 5. Don't make promises on the spot
6. Thank the person who gave it.

## 3. Staff archetypes

Four archetypes (Will Larson): **Tech Lead** (guides one team's approach
and execution), **Architect** (direction and quality for a critical domain),
**Solver** (stays on hard, ambiguous problems until they're resolved) and
**Right Hand** (extends a senior leader's reach). **Me:** a Tech Lead today,
growing into an Architect. The bridge is making my decisions visible
through ADRs and explaining trade-offs in business terms.

## 4. DORA metrics

| Metric | Measures | Healthy signal |
|---|---|---|
| Deployment frequency | How often we deploy to production (throughput) | Many small deployments |
| Lead time for changes | Time from commit to running in production (throughput) | Hours, not weeks |
| Change failure rate | % of deployments that need a hotfix or rollback (stability) | Low |
| Time to restore service | How fast we recover from a failure (stability) | Minutes or hours |

Speed and stability go together; elite teams are good at both. *Bonus:*
the current dora.dev guide has **five** metrics. It renames time to restore
as *failed deployment recovery time* and adds *deployment rework rate*.
Use the metrics to improve your own team, never to compare or rank teams.

## 5. Setup commands

```
/plugin marketplace add incubyte/ai-plugins
/plugin install bee@incubyte-plugins
/plugin install learn@incubyte-plugins
```
