# Day 1 Success Criteria: self-check

Each criterion has the evidence that shows it is met, plus a 30-second answer
to practise saying out loud. Details are in [SUMMARY.md](SUMMARY.md).

| # | Criterion | Evidence | Status |
|---|-----------|----------|--------|
| 1 | Explains Incubyte values and the pod model with examples | 30-second answer below; SUMMARY §1–2 | ☐ |
| 2 | Knows the rules for giving and receiving feedback | 30-second answer below; SUMMARY §3–4 | ☐ |
| 3 | Explains core XP practices and why quality lowers cost | 30-second answer below; SUMMARY §5–6 | ☐ |
| 4 | Explains the four DORA metrics | 30-second answer below; SUMMARY §7 | ☐ |
| 5 | Has Claude Code with BEE and Learn working | `claude plugin list` shows `bee@incubyte-plugins` and `learn@incubyte-plugins` enabled; `/bee` and `/learn` respond in a session | ☑ bee 0.6.0, learn 0.1.0 |
| 6 | Has a COE repository with a first pull request | [PR #1](https://github.com/vishalzambre/coe-vishal/pull/1) on the COE repo (one PR per day from here on) | ☑ |
| — | Reflection ready for the CoE call | [REFLECTION.md](REFLECTION.md) | ☐ |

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

## 2. Feedback

**Giving (Industrial Logic):** Check your emotional state → check your
motivation → make sure you have permission → consider your relationship →
talk privately → have a plan (**SBIN**: Situation, Behavior, Impact, Next)
→ give it promptly → don't make it all about correction → make it two-way.
Afterwards, give the person time to process, don't assume they owe you a
change, and expect change to be slow.

**Receiving (six rules):** 1. Listen 2. No puppeteering 3. Don't defend or
explain 4. Ask only clarifying questions 5. Don't make promises on the spot
6. Thank the person who gave it.

## 3. XP and the cost of quality

**XP** turns good practices up to the maximum: TDD, pair programming,
continuous integration, refactoring, simple design, small releases,
collective code ownership and a sustainable pace. Small steps plus fast
feedback mean that when something breaks, you know exactly which change
did it, so it is cheap to fix.

**Fowler on quality:** *External* quality (UI, defects) is visible to users.
*Internal* quality (architecture, code clarity) is not, so it gets traded
away. That is a mistake: cruft makes every future change slower. A
low-quality codebase looks faster for only a few weeks, after which
high-quality code delivers features faster and more cheaply. **High
internal quality lowers the cost of change.** It is not a cost you pay for
nothing.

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

**Rule for Days 2–8:** write all code by hand, with no AI completion.
