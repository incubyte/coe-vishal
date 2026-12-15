# Incubyte Engineering Onboarding --- Study Summary

## Purpose of this guide

This guide summarizes the seven reference documents supplied for the
onboarding assessment:

1. Incubyte --- Independent Pods playbook
2. Incubyte --- How to Succeed at Incubyte: Values in Action
3. Industrial Logic --- Advice for Giving Feedback
4. Industrial Logic --- Rules for Receiving Feedback
5. Martin Fowler --- Extreme Programming
6. Martin Fowler --- Is Quality Worth the Cost?
7. DORA --- DORA Metrics

The documents connect around one central idea:

> Build autonomous teams, live the values through quality and ownership,
> collaborate proactively, continuously improve through feedback, practise
> disciplined engineering, and measure delivery performance.

------------------------------------------------------------------------

# 1. Incubyte --- Independent Pods

## 1.1 What is an Independent Pod?

An Independent Pod is an autonomous, self-managing team that owns an
initiative with minimal dependencies on the client's onshore team. The
playbook describes a pod as operating almost like a small business unit
within the guidelines it establishes.

A typical pod has **6--8 members** and combines complementary
capabilities:

- Product management --- understands business goals and priorities.
- Technical execution --- architecture, development, testing and
deployment.
- Quality assurance --- testing, automation and reliability.
- Operational excellence --- infrastructure, CI/CD and sustainable
operations.

These are capabilities, not necessarily rigid job titles. Team members
may cover more than one area.

## 1.2 Incubyte's purpose

The playbook describes the purpose as:

1. Bringing clients' dreams to life as trusted engineering partners.
2. Challenging offshore development stereotypes through exceptional

   quality and craftsmanship.
3. Helping clients deliver value quickly and frequently to end users.
4. Building reliable, sustainable and impactful solutions for long-term

   client success.
5. Raising the standard of software craftsmanship in the community.

The emphasis is on being a trusted engineering partner, not simply
supplying developers to complete assigned tasks.

## 1.3 Enablers of pod autonomy

| Enabler | Meaning | Example |
| --- | --- | --- |
| Clarity of goals | Understand the client's objectives and why the work matters. | Agree on the user or business problem before implementing a feature. |
| Team topology | Build a small, cross-functional team with the skills needed to deliver. | Include product, engineering, QA and operational capabilities. |
| Decision-making autonomy | Let people closest to an issue make decisions, with appropriate consultation. | An engineer proposes a technical approach and records a significant decision. |
| Accountability | Share responsibility for outcomes and quality. | The team owns production quality rather than blaming one individual. |
| Continuous feedback | Make feedback frequent, timely, multi-directional and actionable. | Peer feedback, client feedback, retrospectives and technical feedback loops. |
| Work in public | Share progress, blockers, questions and decisions openly by default. | Post a concise blocker and the help needed in a team channel. |

Autonomy does not mean making decisions in isolation. It means decisions
happen close to the work, with relevant consultation, visible rationale
and accountability.

## 1.4 Craftsmanship and technical excellence

The playbook describes craftsmanship as more than writing code. It
includes:

- **Professional excellence:** Take responsibility for work quality.
- **Boy Scout Rule:** Leave the workspace or codebase better than you
found it.
- **Balanced delivery:** Avoid both careless shortcuts and unnecessary
perfectionism.
- **Continuous growth:** Treat mistakes as learning opportunities.
- **Adaptive innovation:** Challenge assumptions and test ideas.
- **Stewardship:** Respect existing work and future maintainers.

Technical excellence includes:

- Strong technical expertise across the team's stack.
- Automated integration and deployment.
- Pair and group programming.
- Test-driven development (TDD).
- Clear, modular and maintainable code.
- Focused workflow and limits on work in progress.
- Post-mortems that help prevent recurrence.

**Example:** When changing an existing Rails service, deliver the
requested behaviour with appropriate tests. Avoid an unnecessary
rewrite, but improve nearby code when a small, safe improvement is
justified.

## 1.5 Client trust and consulting mindset

A central idea in the playbook is that pods should be **offer-makers,
not order-takers**.

An offer-maker:

- Asks questions and understands the client's business.
- Investigates the current state and its constraints.
- Identifies opportunities beyond the immediate request.
- Makes data-informed recommendations.
- Uses proofs of concept or technical spikes when useful.
- Follows through on proposals and measures client satisfaction.

**Example:** If a client asks for a report that takes 30 seconds to
generate, an order-taker implements the report. An offer-maker
investigates the performance problem, identifies unnecessary queries or
other bottlenecks, proposes an improvement and measures the result.

The playbook also emphasizes one-team collaboration, proactive updates,
early risk escalation, transparent communication and acknowledging
uncertainty or mistakes.

## 1.6 Mastery, growth and team health

The playbook expects people to take ownership of their learning. It
describes training budgets, onboarding and CoE training,
self-evaluation, personal learning goals, cross-functional exploration,
mentoring and knowledge sharing.

Team health is also an engineering concern:

- Respect working-hour boundaries and time off.
- Maintain a sustainable pace.
- Agree on core collaboration hours.
- Raise workload or capacity concerns.
- Build psychological safety.
- Encourage inclusive discussion and constructive conflict.
- Treat mistakes as learning opportunities rather than occasions for
blame.

## 1.7 Pod artifacts

The playbook identifies artifacts across project phases:

| Project phase | Example artifacts |
| --- | --- |
| Inception | Discovery and understanding of project goals |
| Foundation | Onboarding, process documentation, project summary and team charter |
| Realization | Monthly readout report, DevEx dashboard and learning planners |
| Expansion | Quarterly engagement review, stakeholder goal-setting, self-evaluation and team morale survey |

**Key takeaway:** A pod owns client outcomes, engineering quality,
communication, continuous improvement and team development---not just
assigned tickets.

------------------------------------------------------------------------

# 2. Incubyte --- How to Succeed at Incubyte: Values in Action

This playbook explains how Incubyte's values should show up in day-to-day
work. It separates **three Core Values** from **three Aspirational Values**.
The examples below preserve the playbook's emphasis on practical actions
across technical, product, client-facing and internal teams.

## 2.1 Core values in action

### 1. Relentless Pursuit of Quality with Pragmatism

Quality is central, and long-term success should not be sacrificed for
short-term wins. At the same time, the playbook calls for a strong bias
for action and a practical balance between ambition and delivery.

For the tech team, this means:

- Practise Test-Driven Development (TDD).
- Build and maintain robust CI/CD pipelines.
- Pair program to share knowledge and catch issues early.
- Refactor regularly without changing behaviour.
- Conduct thorough code reviews covering functionality and style.
- Use automated unit, integration and end-to-end tests.
- Keep learning and applying relevant engineering practices.

For product management, design and QA, the playbook also calls out an
MVP mindset, BDD, clear Jira tickets, user research, design systems,
comprehensive test plans and regular UX improvement based on data and
feedback.

**Practical example:** For a Rails feature, clarify expected behaviour,
write focused tests, implement the smallest useful increment, get it
reviewed, and use the CI pipeline to verify it. Avoid both untested
shortcuts and unnecessary over-engineering.

### 2. Extreme Ownership

Take complete responsibility for your work, decisions and outcomes.
Do not wait passively for instructions or make excuses when something
becomes difficult.

The tech-team examples include:

- Proactively pick up appropriate backlog work.
- Acknowledge peer and client messages promptly, even when the full
answer is not yet available.
- Understand the business context behind the work.
- Create and maintain playbooks for recurring processes and
troubleshooting.
- Own the full development lifecycle, from planning through deployment.
- Identify and address technical debt.
- Help mentor junior team members.

**Practical example:** If a deployment fails, don't stop at reporting the
failure. Investigate, communicate the impact and next update, coordinate
the fix, verify recovery, and document any useful learning.

### 3. Proactive Collaboration

Remote work is described as a team sport. People should actively create
opportunities to collaborate, avoid silos and ensure different voices
are heard.

The playbook gives examples such as:

- Keep video on during virtual meetings, as the playbook recommends.
- Contribute actively, ask thoughtful questions and share insights.
- Give regular updates without waiting to be asked.
- Work with colleagues across departments.
- Use collaborative tools to maintain transparency and alignment.
- Celebrate successes and learn collectively from failures.
- Join BDD sessions, use mob programming for complex problems or
knowledge sharing, pair with less experienced colleagues, and share
discoveries with the team.

**Practical example:** Before implementing a business rule, collaborate
with product and QA to agree on examples and edge cases. Use those
examples to align on expected behaviour before coding.

## 2.2 Aspirational values in action

### 4. Active Pursuit of Mastery

Learning is a continuous process and part of both individual and team
growth. The playbook encourages curiosity, questions and innovation.

Actions include:

- Reserve time each week to learn or improve a skill.
- Share useful articles, videos and courses with colleagues.
- Attend relevant conferences or meetups and share what you learned.
- Take on challenging work that stretches your abilities.
- Create and track a personal learning roadmap.
- Participate in or start internal guilds and seek mentorship, both as
mentor and mentee.

**Practical example:** Choose one area such as Rails performance,
testing strategy or observability, set a learning goal, apply it to a
real task, and share the result with the team.

### 5. Give, Invite, and Act on Feedback

Feedback should be honest, actionable, timely, direct and respectful.
It should focus on behaviour rather than the person. Incubyte aims to
create a safe environment where people can both give and receive
feedback and remain accountable for standards.

The playbook specifically recommends:

- Use the Radical Candor framework when giving specific, actionable
peer feedback.
- Actively ask colleagues and managers for feedback.
- Listen openly and ask clarifying questions when receiving feedback.
- Turn feedback into a personal development plan and track progress.
- Establish regular feedback cycles and peer review.
- Use non-confrontational language, explain impact and focus on possible
solutions.
- Address recurring issues through process improvements or training.
- Discuss work quality and efficiency openly and constructively.

**Practical example:** Instead of saying, "Your PR is careless," point
out the specific missing test or unresolved review concern, explain the
risk it creates, and agree on the next step. When receiving feedback,
listen first and ask what would make the change clearer or safer.

### 6. Create Ecstatic Customers

The goal is to help clients succeed and become a trusted partner, not
merely a service provider. Understand the client's business and look
for ways to help their ideas succeed.

For client-facing teams, the playbook recommends:

- Take a consultative approach and offer solutions, not just execution
of requests.
- Identify improvements and efficiencies proactively.
- Check in with clients and gather feedback.
- Anticipate needs and propose solutions early.
- Understand the client's business and industry.
- Maintain client success plans and share relevant knowledge.
- Escalate risks early and address concerns promptly.
- Be transparent about challenges such as delayed PR approvals or
inefficient builds, and propose solutions.
- Conduct regular project health checks.

Internal teams also support customer success by treating internal
stakeholders with care, improving processes, maintaining documentation,
helping client-facing teams, monitoring issues such as build failures
and performance bottlenecks, and establishing clear escalation paths.

**Practical example:** If slow PR approvals are delaying a release,
make the impact visible, discuss the cause with the relevant people,
and propose a workable improvement rather than silently allowing the
schedule to slip.

## 2.3 How to apply the six values together

Consider a production performance issue:

1. **Quality with pragmatism:** investigate the bottleneck, add an

   appropriate regression test and choose a proportionate fix.
2. **Extreme ownership:** coordinate the investigation through

   verification and follow-up.
3. **Proactive collaboration:** keep product, QA and relevant engineers

   informed and involve them in decisions.
4. **Pursuit of mastery:** share what the incident teaches the team.
5. **Feedback:** invite feedback on the response and act on it.
6. **Customer success:** explain the impact and resolution clearly to

   the client, and look for ways to prevent recurrence.

**Key takeaway:** The values are behavioural expectations, not just
slogans. Demonstrate them through the quality of your work, ownership
of outcomes, proactive communication, continuous learning, constructive
feedback and the success of clients.

------------------------------------------------------------------------

# 3. Industrial Logic --- Advice for Giving Feedback

## 3.1 Purpose of feedback

Feedback should help people improve. It should not be an attack, a way
to express frustration or an attempt to control another person.

The article encourages the giver to prepare thoughtfully before starting
a feedback conversation.

## 3.2 Preparing to give feedback

1. **Check your emotional state.** Avoid reacting while angry or

   frustrated. Separate observations from assumptions about someone's
     intentions.
2. **Check your motivation.** Ask whether the feedback is intended to

   help and improve the working relationship.
3. **Get permission where appropriate.** Feedback may be requested,

   part of an agreed relationship or required by a process; otherwise
     consider asking before offering it.
4. **Consider the relationship.** Think about how the person may

   receive the message and how to communicate your intention.
5. **Give challenging feedback privately.** Avoid embarrassing someone

   in front of colleagues.
6. **Have a plan.** Use a simple structure (SBIN, below) to describe
   what you observed, without opinions or assumptions.
7. **Time is of the essence.** Give it promptly, but only once you are
   in a good state; keep preparation brief.
8. **Don't let it be all about correction.** Also say what you value
   about working with them.
9. **Make it bi-directional.** Invite feedback in return, and use the
   receiving-feedback rules when you get it.

## 3.3 SBIN framework

Use SBIN to make feedback specific and actionable:

| Element | Meaning | Example |
| --- | --- | --- |
| Situation | Where and when did it happen? | During the last two code reviews. |
| Behavior | What did you observe? | Several review comments were left unresolved before merging. |
| Impact | What was the effect? | It was difficult to verify whether the concerns had been addressed. |
| Next | What could happen next time? | Let's agree that comments are resolved or explicitly discussed before merging. |

Focus on observable behaviour rather than labelling the person.

## After the feedback is delivered

- **Allow processing time.** Do not expect an immediate response.
- **Don't assume you're entitled to change.** Feedback is information;
  the other person decides whether and how to act on it.
- **Expect slow change.** Habits take time; acknowledge effort.
- **Practice.** It feels awkward at first and improves with repetition.

**Key takeaway:** Prepare yourself, communicate specific observations
with empathy, explain the impact and invite a constructive conversation.

------------------------------------------------------------------------

# 4. Industrial Logic --- Rules for Receiving Feedback

The receiving-feedback article focuses on understanding another person's
experience before defending or explaining your own intentions.

## The six rules

1. **Listen.** Focus on what the other person experienced.
2. **No puppeteering.** Do not steer the person towards the answer you

   want.
3. **Don't defend or explain.** Resist the urge to justify your actions

   immediately.
4. **Ask clarifying questions.** Seek to understand what the person

   observed and how it affected them.
5. **Don't make promises on the spot.** Take time to consider the

   feedback before committing to action.
6. **Thank the feedback giver.** Acknowledge their willingness to

   share.

**Example**

Feedback received:

> Your implementation is difficult to maintain because the business
> logic is spread across several controllers.

A defensive response would be:

> I wrote it that way because the existing codebase is already
> structured like that.

A more constructive response would be:

> Thanks for pointing that out. Could you help me understand which parts
> are hardest to maintain? I'd like to understand your perspective.

Listen, clarify and reflect before deciding what to do.

**Key takeaway:** Receiving feedback is initially about understanding,
not defending or immediately resolving the issue.

------------------------------------------------------------------------

# 5. Martin Fowler --- Extreme Programming (XP)

## 5.1 What is XP?

Extreme Programming is an Agile software development methodology
associated with Kent Beck. Martin Fowler describes XP in terms of
**values, principles and practices**.

It is not just a list of coding techniques. The practices are connected
to the values and principles that guide the team.

## 5.2 Important engineering practices

### Test-Driven Development (TDD)

Follow the Red--Green--Refactor cycle:

1. **Red:** Write a test for the expected behaviour and see it fail.
2. **Green:** Write the smallest implementation that makes the test

   pass.
3. **Refactor:** Improve the design while keeping the tests passing.

### Continuous Integration

Integrate work frequently instead of allowing long-lived, isolated
changes to accumulate. Run automated checks and resolve integration
problems early.

### Refactoring

Improve the internal structure of code without changing its external
behaviour.

Example: Extract duplicated Rails business logic into a well-named
service while preserving the application's behaviour.

### Collaborative development

Pair or group programming can improve code quality, share knowledge and
help solve difficult problems together.

### Agile planning and incremental delivery

Break work into smaller pieces, plan iteratively and deliver useful
increments rather than waiting for a large release.

## 5.3 Practical application for a Rails engineer

- Make changes in small, reviewable increments.
- Write tests that describe expected behaviour.
- Integrate changes frequently.
- Refactor when it improves clarity and maintainability.
- Collaborate on complex problems.
- Deliver value incrementally.

**Key takeaway:** XP connects disciplined engineering practices with
continuous feedback and incremental delivery.

------------------------------------------------------------------------

# 6. Martin Fowler --- Is Quality Worth the Cost?

## 6.1 The central question

Should developers spend time improving software quality, or should they
focus entirely on delivering new features?

The article challenges the assumption that higher software quality must
always make development more expensive. High internal quality can reduce
the cost of future development.

## 6.2 External and internal quality

| External quality | Internal quality |
| --- | --- |
| User interface and experience | Architecture |
| Reliability as experienced by users | Modularity |
| User-visible behaviour | Code organization |
| Defects visible to users | Maintainability |
| Accessibility and usability | Ease of changing the code |

Users directly experience external quality. Internal quality is less
visible to users, but it strongly affects how efficiently developers can
change the system.

## 6.3 Why internal quality matters

Consider two applications with the same functionality.

**Application A --- lower internal quality**

- Poorly organized code.
- Large controllers.
- Duplicated business logic.
- Unclear naming.
- Difficult dependencies.

**Application B --- stronger internal quality**

- Clear modules.
- Meaningful names.
- Well-organized business logic.
- Maintainable architecture.
- Appropriate automated tests.

Both may initially work. However, future changes are generally more
difficult and risky in Application A.

Developers may spend more time understanding code, finding dependencies,
avoiding regressions and fixing defects.

## 6.4 Technical debt and cruft

Shortcuts can save time initially but create additional work later.
Accumulated complexity and poor internal structure make future changes
more expensive.

The article discusses the importance of internal quality and the effect
it has on the cost of changing software.

**Key takeaway:** Quality is not simply extra work performed after
feature delivery. Investing in internal quality can make future feature
delivery faster and less costly.

------------------------------------------------------------------------

# 7. DORA --- Software Delivery Performance Metrics

## 7.1 What is DORA?

DORA stands for DevOps Research and Assessment. Its metrics help teams
understand software delivery performance.

The underlying idea is to measure delivery outcomes rather than treating
activity---such as lines of code or tickets completed---as a reliable
measure of engineering effectiveness.

## 7.2 The traditional four metrics

The assessment mentions four metrics. These are the traditional Four
Keys:

| Metric | Meaning | Example |
| --- | --- | --- |
| Deployment Frequency | How frequently code is deployed to production | Five production deployments per week |
| Lead Time for Changes | Time from code commit to production deployment | A change takes three hours to reach production |
| Change Failure Rate | Percentage of deployments requiring remediation | Two deployments requiring remediation out of twenty = 10% |
| Time to Restore Service | Time needed to restore service after a production failure | Service restored in thirty minutes |

### 1. Deployment Frequency

How often does the team deploy changes to production?

Frequent deployments can indicate that the team delivers smaller changes
regularly.

### 2. Lead Time for Changes

How long does it take for committed code to reach production?

Shorter lead time can indicate efficient development, review, testing
and deployment processes.

### 3. Change Failure Rate

What percentage of deployments cause production failures requiring
remediation?

Example:

- Total deployments: 20
- Deployments requiring remediation: 2
- Change failure rate: 2 / 20 × 100 = 10%

### 4. Time to Restore Service

When production fails, how long does the team take to restore service?

Shorter recovery time generally indicates better incident response and
recovery capability.

## 7.3 The current five-metric model

The current DORA guide has evolved beyond the original four-metric
model. It describes five metrics:

| Current metric | Dimension |
| --- | --- |
| Change lead time | Throughput |
| Deployment frequency | Throughput |
| Failed deployment recovery time | Throughput |
| Change fail rate | Instability |
| Deployment rework rate | Instability |

Deployment rework rate measures unplanned deployments caused by
production incidents.

The current guide uses failed deployment recovery time rather than the
older, broader time-to-restore-service terminology.

## 7.4 How to use DORA metrics

- Consider throughput and instability together.
- Use metrics to identify opportunities for improvement.
- Do not improve one metric by damaging another.
- Measure at the application or service level.
- Avoid comparing fundamentally different applications.
- Do not use metrics to create competition between teams or encourage
gaming.

**Key takeaway:** DORA helps teams understand both how quickly they
deliver and how reliably they deliver.

**Assessment note:** Learn the original four metrics because the success
criterion explicitly requests four. Also understand the current
five-metric model so you can explain the evolution accurately.

------------------------------------------------------------------------

# 8. How the documents connect

The six documents describe different parts of one engineering culture.

1. **Independent Pods establish ownership.** The team understands the

   client's goals and takes responsibility for outcomes.
2. **Feedback improves collaboration.** Team members give and receive

   feedback constructively.
3. **XP provides engineering discipline.** TDD, continuous integration,

   refactoring and incremental delivery support reliable development.
4. **Software quality reduces future change cost.** Maintainable

   internal structure makes ongoing development easier.
5. **DORA measures delivery performance.** The team evaluates

   throughput and instability and uses the results to improve.

### Example: Delivering a payment integration

An Independent Pod owns the outcome of a payment integration.

- It understands the business need before selecting an implementation.
- It discusses design choices openly and records significant
decisions.
- Engineers give and receive feedback constructively.
- The team uses tests, continuous integration and refactoring.
- The implementation is kept maintainable so future changes are
easier.
- The team observes delivery and production metrics to identify
improvement opportunities.

This illustrates how autonomy, communication, engineering practices,
quality and measurement reinforce one another.

------------------------------------------------------------------------

# 9. Quick revision sheet

| Topic | Remember |
| --- | --- |
| Independent Pod | Autonomous, cross-functional, self-managing team; typically 6--8 people |
| Incubyte purpose | Trusted engineering partnership, craftsmanship and client success |
| Offer-maker | Proactively identifies and proposes improvements |
| Work in public | Share progress, blockers and decisions transparently |
| SBIN | Situation, Behavior, Impact, Next |
| Giving feedback | Prepare, focus on observable behaviour, explain impact and be constructive |
| Receiving feedback | Listen, don't defend, clarify, don't promise immediately and thank |
| XP | Values, principles and practices |
| TDD | Red, Green, Refactor |
| Continuous Integration | Integrate changes frequently |
| Refactoring | Improve code structure without changing behaviour |
| Internal quality | Architecture, modularity and maintainability |
| Technical debt | Future cost created by shortcuts and accumulated complexity |
| Traditional DORA | Four metrics |
| Current DORA | Five metrics: three throughput and two instability metrics |

------------------------------------------------------------------------

# 10. Self-assessment questions

Use these questions to check your understanding:

1. What makes an Independent Pod different from a traditional

   outsourced development team?
2. What does it mean to be an offer-maker rather than an order-taker?
3. What does SBIN stand for, and how would you use it in a code review

   conversation?
4. What are the six rules for receiving feedback?
5. Explain the Red--Green--Refactor cycle.
6. What is the difference between continuous integration and

   refactoring?
7. Why can investing in internal software quality reduce the cost of

   future changes?
8. What is technical debt?
9. Explain the four traditional DORA metrics.
10. What are the five metrics in the current DORA model, and how are

    they grouped?

------------------------------------------------------------------------

# 11. Source references

- Incubyte --- Independent Pods playbook (uploaded PDF)
- Incubyte --- How to Succeed at Incubyte: Values in Action (uploaded PDF)
- [Advice for Giving Feedback --- Industrial
Logic](https://www.industriallogic.com/blog/advice-for-giving-feedback/)
- [Rules for Receiving Feedback --- Industrial
Logic](https://www.industriallogic.com/blog/rules-for-receiving-feedback/)
- [Extreme Programming --- Martin
Fowler](https://martinfowler.com/bliki/ExtremeProgramming.html)
- [Is Quality Worth the Cost? --- Martin
Fowler](https://martinfowler.com/articles/is-quality-worth-cost.html)
- [DORA Metrics --- DORA](https://dora.dev/guides/dora-metrics/)

------------------------------------------------------------------------

## Final message

The overall expectation is to be an engineer who takes ownership,
communicates with empathy, continuously improves, practises disciplined
software engineering, protects long-term quality and uses delivery data
to improve outcomes.

The practical onboarding criteria---Claude Code with BEE and Learn, and
a first pull request to the COE repository---are separate execution
deliverables and are not covered by these reading summaries.
