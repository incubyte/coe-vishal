# What Staff-level impact looks like in a client pod

> **Draft: replace the examples with your own stories.** Keep it to one page
> (under about 500 words).

**My answer:** Staff-level impact is not me shipping more code. It is the
**whole pod delivering faster and more safely, and the client trusting our
judgment**, in ways that continue after I step away. Today I work as a
**Tech Lead**; I am growing into an **Architect**. My three examples follow
that path.

---

### 1. Make small, safe, frequent delivery normal (Tech Lead)
The pod releases fortnightly in big batches; every release is tense. I break
work into thin vertical slices, get the CI pipeline under 10 minutes, add
feature flags and move us to trunk-based development with TDD.

**How I'd measure it (DORA):**
- Deployment frequency: fortnightly → daily
- Lead time for changes: days → under a day
- Guardrail: change failure rate stays at or below the baseline. We must not
  get faster by breaking things.

### 2. Make the pod independent of me (Tech Lead)
If I am the only person who can release, review the risky module or talk to
the client's architect, the pod is fragile. I pair and rotate ownership,
write down how we work (team charter, runbooks, onboarding guide) and coach
others to run client demos and design discussions.

**How I'd measure it:**
- Bus factor: at least two people have shipped changes to each critical area
- A new joiner's first merged PR within their first week
- PR review wait time under four hours
- Decisions the pod makes without escalating to me (counted in the retro)

### 3. Set direction for a client domain (growing into Architect)
The client's integrations (payments, third-party APIs) have grown ad hoc;
every new partner takes weeks and breaks something. I propose a shared
integration pattern, record the trade-offs in ADRs, agree it with the
client's stakeholders and help other teams adopt it.

**How I'd measure it:**
- Time to onboard a new integration: weeks → days
- Incidents caused by integrations per quarter (change failure rate and
  failed deployment recovery time for that area)
- Adoption: number of teams or services following the pattern without being
  pushed

---

**Why these three:** each one changes how the **pod** works, not just what
I deliver. Each has a measure the client would also care about. Each reflects
an Incubyte value: *quality with pragmatism* (1), *proactive collaboration and
feedback* (2), and *extreme ownership and ecstatic customers* (3).

**How I'll keep the measures honest:** take a baseline before changing
anything, review the numbers with the pod in retros (not as a scorecard),
and always pair a speed metric with a stability metric.
