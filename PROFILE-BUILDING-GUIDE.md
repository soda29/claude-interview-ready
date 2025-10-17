# Profile Building Guide: Mastering the Iteration Process

**Purpose**: Learn how to build, refine, and maintain your professional profile over time

This is the most important document in the system. Reading it carefully will save you hours of frustration and help you build an authentic, powerful professional narrative.

## Table of Contents

1. [Core Concepts](#core-concepts)
2. [The Iteration Cycle](#the-iteration-cycle)
3. [Profile Structure Deep Dive](#profile-structure-deep-dive)
4. [Writing STAR Stories](#writing-star-stories)
5. [Maintaining Honesty](#maintaining-honesty)
6. [Common Mistakes](#common-mistakes)
7. [Advanced Techniques](#advanced-techniques)

---

## Core Concepts

### What Is a Profile?

Your profile is **not** a CV. It's the complete truth about your professional life:

- **CVs are snapshots** - 1-2 pages, strategically edited
- **Profile is the album** - complete history, all stories, full context

Think of it as your "professional source code" that compiles into different "CVs" (executables) for different purposes.

### The Two Types of Content

**1. Immutable Facts** (`core.yaml`)
- Company names
- Job titles
- Employment dates
- Locations
- Education

**Why separate?** These are verifiable and shouldn't change between CV versions. They're your professional "git history."

**2. Strategic Narratives** (`master-profile.md`, `achievements.md`)
- How you describe experiences
- Which achievements you emphasize
- Your professional philosophy
- Leadership evolution

**Why separate?** These can be adapted for different contexts while staying truthful.

### The Three Personas

Your profile supports multiple valid interpretations:

**Engineering Manager Persona**
- **Emphasis**: Team building, mentorship, delivery
- **Language**: "Led team of X", "mentored Y engineers"
- **Achievements**: Team velocity, retention, psychological safety
- **Example**: "Grew team from 5 to 25 engineers while maintaining 95% retention"

**Director Persona**
- **Emphasis**: Strategy, organizational change, executive stakeholder management
- **Language**: "Architected", "transformed", "aligned org with"
- **Achievements**: Multi-team coordination, P&L impact, strategic initiatives
- **Example**: "Led organizational transformation affecting 30+ engineers across 4 teams"

**Senior IC/Staff Persona**
- **Emphasis**: Technical depth, system design, architectural decisions
- **Language**: "Designed", "implemented", "architected"
- **Achievements**: Scalability, performance, technical innovation
- **Example**: "Architected distributed system handling 10M daily requests with 99.99% uptime"

**Key insight**: These are **different views of the same reality**, not lies. The team growth happened. You can frame it as leadership (EM), organizational change (Director), or technical foundation (IC).

---

## The Iteration Cycle

### Phase 1: Minimal Start (Day 1)

**Goal**: Get basic structure in place

**What you need**:
- Employment history (companies, dates, titles)
- 3-5 major achievements (rough notes fine)
- Contact information

**What you do**:
1. Run `/cv:setup`
2. Answer questions as best you can
3. Don't overthink—rough is fine
4. Focus on facts, not polish

**Output**: Basic profile structure ready for refinement

### Phase 2: First Application (Week 1)

**Goal**: Test the system with real job

**What you do**:
1. Find a real job posting
2. Run `/cv:apply [company] [role]`
3. Review match score and gaps
4. Run `/cv:tailor` to generate CV
5. Submit application

**What you learn**:
- Which achievements are most relevant?
- What keywords matter?
- What's missing from your profile?
- Does the narrative flow well?

**Output**: Your first real-world feedback

### Phase 3: Post-Application Learning (Ongoing)

**Goal**: Systematically improve profile

**After every outcome** (interview, rejection, offer):
1. Run `/cv:learn [application]`
2. Document what worked / didn't work
3. Update profile with new insights
4. Add newly discovered STAR stories

**What improves**:
- **Achievements**: Discover stories you forgot
- **Keywords**: Learn what resonates with recruiters
- **Narrative**: Refine how you describe experiences
- **Gaps**: Identify skills to develop

### Phase 4: Continuous Growth (Months 2-6)

**Goal**: Profile becomes comprehensive

**Activities**:
- Add STAR stories as you remember them
- Refine narratives based on interview performance
- Track which personas work for which companies
- Build keyword library of effective terms
- Update with new projects and achievements

**Output**: Mature profile that produces consistently strong CVs

---

## Profile Structure Deep Dive

### `core.yaml` - The Immutable Facts

This file contains verifiable truth that shouldn't change:

```yaml
personal:
  name: "Your Name"
  email: "you@example.com"
  location: "City, Country"
  linkedin: "linkedin.com/in/yourprofile"
  github: "github.com/yourusername"  # if relevant

experience:
  - company: "TechCorp Inc."
    title: "Engineering Manager"
    location: "San Francisco, CA"
    start_date: "2020-01"
    end_date: "2023-06"
    employment_type: "Full-time"

  - company: "StartupXYZ"
    title: "Senior Software Engineer"
    location: "Remote"
    start_date: "2018-03"
    end_date: "2019-12"
    employment_type: "Full-time"

education:
  - institution: "University Name"
    degree: "BS Computer Science"
    location: "City, State"
    graduation_date: "2018"
```

**Rules**:
1. **Dates must be accurate** - Will be verified against LinkedIn
2. **Titles must match actual employment** - No inflating or changing
3. **Companies must be real** - No "Independent Consulting" unless true
4. **Locations should match** - Where you actually worked

**When to update**:
- ✅ New job started or ended
- ✅ Noticed an error in dates
- ❌ Want to make experience "sound better" (that goes in narrative)
- ❌ Want to emphasize different aspects (use personas)

### `master-profile.md` - Your Professional Identity

This is your unified narrative—the "who you are" that underlies all CVs.

**Structure**:

```markdown
# Professional Profile

## Identity
[2-3 sentences capturing your professional essence]

## Professional Summary
[3-4 paragraphs covering:]
- Current focus and expertise
- Leadership philosophy and approach
- Technical foundations and specialties
- What drives your career decisions

## Career Arc
[Narrative telling the story of your journey]
- How did you get into tech?
- Key turning points and decisions
- Evolution of interests and skills
- Where are you headed?

## Leadership Philosophy
[Your approach to leadership, if relevant]
- Core principles
- Key lessons learned
- What makes your leadership distinctive
- Examples of philosophy in action

## Technical Foundation
[Your technical expertise and approach]
- Core technical skills and depth
- Methodologies and practices
- Learning philosophy
- Technical values (simplicity, performance, etc.)
```

**Tips for writing**:

**Do**:
- ✅ Write in first person (this is private, for you and Claude)
- ✅ Be specific with examples
- ✅ Explain the "why" behind decisions
- ✅ Include failures and lessons learned
- ✅ Let your personality show

**Don't**:
- ❌ Use resume language ("proven track record", "synergistic")
- ❌ Exaggerate or inflate impact
- ❌ Copy from job descriptions
- ❌ Try to sound like someone else

**Example - Good**:
```
I became a manager by accident at 23. I had no training and made every
mistake possible. But I learned that leadership isn't about knowing
everything—it's about making others want to contribute their best work.
That principle has guided me ever since.
```

**Example - Bad**:
```
Proven leader with extensive experience managing high-performing teams
and delivering results in fast-paced environments. Track record of
success in agile methodologies.
```

### `narrative/achievements.md` - Your STAR Stories

This is your **most important file**. It's your library of concrete examples that prove your capabilities.

**Format**:

```markdown
## Achievement: [Short descriptive title]

**Context**: [What company, role, timeframe]
**Tags**: #leadership #technical #transformation

### Situation
[What was the problem or context?]
- Business/technical background
- Why did this matter?
- What were the constraints?

### Task
[What were you responsible for?]
- Your specific role
- Expected outcomes
- Success criteria

### Action
[What did you specifically do?]
- Concrete steps taken
- Decisions made
- Approaches tried

### Result
[What was the measurable impact?]
- Quantified outcomes
- Business value delivered
- Skills/lessons learned

### Interview Relevance
[When to use this story]
- Good for: [Question types]
- Demonstrates: [Competencies]
- Persona fit: [EM, Director, IC]
```

**Example**:

```markdown
## Achievement: Transformed Monolith to Microservices

**Context**: TechCorp Inc., Engineering Manager, 2021-2022
**Tags**: #technical-leadership #transformation #architecture

### Situation
Inherited a 200k-line Rails monolith with 30-minute build times and weekly
production incidents. Team of 15 engineers was blocked by deploys taking
2+ hours. Business wanted to launch 3 new features per quarter but we could
barely manage 1.

### Task
Reduce deployment friction by 80%, enable parallel feature development by
3 teams, maintain zero customer-facing downtime during migration. Timeline:
12 months. Budget: $150k in infrastructure costs.

### Action
1. Analyzed top 20 bottlenecks, prioritized by deploy frequency
2. Extracted 5 critical services (auth, payments, inventory, notifications, analytics)
3. Built team consensus through "architecture decision records" (ADRs)
4. Created migration playbook with rollback procedures
5. Deployed strangler fig pattern: gradual traffic switching
6. Trained team on k8s, service mesh, observability tools

### Result
- Deploy time: 2 hours → 15 minutes (87% reduction)
- Production incidents: 4/month → 0.5/month (87% reduction)
- Feature velocity: 1 feature/quarter → 3.5 features/quarter (250% increase)
- Team satisfaction: 6.2/10 → 8.7/10 (NPS +40 points)
- Infrastructure costs: +$80k/year (under budget)
- Zero customer-facing downtime during 12-month migration

### Interview Relevance
- **Good for**: System design, technical leadership, managing complexity
- **Demonstrates**: Incremental delivery, risk management, team enablement
- **Persona fit**:
  - EM: Focus on team impact, velocity improvement
  - Director: Focus on business outcomes, strategic planning
  - IC: Focus on architecture decisions, technical execution
```

### `narrative/journey.md` - Your Career Story

Optional but valuable—the narrative arc of your career.

**Contents**:
- How you got into tech
- Key career turning points
- Evolution of interests and skills
- Lessons learned from failures
- What shaped your current goals

**Why this matters**:
- Helps you answer "tell me about yourself"
- Provides context for career changes or gaps
- Reveals patterns in what motivates you
- Informs long-term career strategy

---

## Writing STAR Stories

STAR (Situation-Task-Action-Result) is the gold standard for achievement stories. Master this format and you'll dominate interviews.

### Why STAR?

**Problem it solves**: Most people describe achievements poorly

**Bad example**:
```
"Improved system performance and reduced costs"
```

**Why it's bad**:
- No context (improved from what?)
- No specifics (how much? how?)
- No proof (where are the numbers?)
- Can't be verified

**STAR example**:
```
Situation: System response time averaging 3 seconds, 40% of users abandoning
Task: Reduce p95 latency to <500ms within 3 months, zero downtime
Action: [Specific technical steps]
Result: P95 latency dropped to 320ms (89% improvement), abandonment 40% → 12%
```

**Why it's good**:
- Concrete baseline (3 seconds)
- Measurable goal (500ms)
- Specific actions (verifiable)
- Quantified result (89% improvement + business impact)

### The Four Components

#### 1. Situation - Set the Scene

**Purpose**: Give interviewer context to understand why this mattered

**What to include**:
- Organizational context (team size, company stage)
- Problem background (how long existed, why now)
- Business impact (cost, risk, opportunity)
- Constraints (time, budget, resources)

**Example**:
```
Our CI/CD pipeline took 45 minutes, blocking 20 engineers from deploying
30+ times per day. This created a 6-hour deploy backlog every afternoon,
causing late-night emergency deploys and engineer burnout. We'd lost 2
senior engineers in 3 months partly due to this pain.
```

**What interviewer learns**:
- Scale of problem (affects 20 people)
- Business impact (burnout, attrition)
- Urgency (losing people)

#### 2. Task - Your Specific Responsibility

**Purpose**: Clarify what YOU owned vs. team/company

**What to include**:
- Your specific role/authority
- Success criteria
- Timeline and constraints
- Who you reported to / collaborated with

**Example**:
```
As Engineering Manager, I was tasked with reducing pipeline time by 50%
within 2 months, without breaking existing workflows or requiring team
retraining. Budget: $5k/month in infrastructure costs.
```

**What interviewer learns**:
- Your authority level (could make decisions)
- Clear success metric (50% reduction)
- Constraints you worked within (time, budget, compatibility)

#### 3. Action - What You Actually Did

**Purpose**: Show HOW you solve problems (most important part!)

**What to include**:
- Specific steps taken (numbered list works great)
- Decision points and rationale
- Collaboration and influence
- Obstacles overcome
- Approaches tried (including failures)

**Example**:
```
1. Analyzed pipeline stages: 60% time in test suite, 25% in Docker builds
2. Parallelized test suite across 4 workers (Jest config changes)
3. Implemented Docker layer caching (reduced 10-min builds to 2-min)
4. Split integration tests to run in parallel with unit tests
5. Created monitoring dashboard to track pipeline performance daily
6. Ran A/B test: new pipeline vs old pipeline for 1 week to verify stability
```

**What interviewer learns**:
- Your problem-solving approach (measure, optimize biggest wins)
- Technical competence (specific tools and techniques)
- Risk management (A/B test before full rollout)
- Communication (dashboard for visibility)

#### 4. Result - Quantified Outcomes

**Purpose**: Prove it worked and mattered

**What to include**:
- Primary metric improvement (the goal)
- Secondary benefits (unexpected wins)
- Business impact (time, money, quality)
- Lessons learned
- What you'd do differently

**Example**:
```
- Pipeline time: 45min → 12min (73% reduction, exceeded 50% goal)
- Deploy frequency: 30/day → 95/day (team could ship whenever ready)
- Afternoon deploy backlog eliminated entirely
- Engineer satisfaction: +2.3 points (internal survey)
- Late-night deploys: 8/month → 0/month
- Estimated time saved: 20 engineers × 30min/day × 20 days = 200 hours/month
- Infrastructure cost: +$3.2k/month (under budget)

What I learned: Measuring first saved us from optimizing the wrong thing—
I almost started with Docker builds but tests were the real bottleneck.
```

**What interviewer learns**:
- You hit and exceeded goals (73% vs 50%)
- You track secondary impacts (satisfaction, time saved)
- You stay within budget ($3.2k vs $5k)
- You reflect and learn (measurement insight)

### Common STAR Pitfalls

#### Pitfall 1: Vague Action Section

**Bad**:
```
Action: Worked with the team to improve the system.
```

**Good**:
```
Action:
1. Facilitated 3-hour architecture workshop with 8 engineers
2. Created decision matrix: performance vs complexity vs timeline
3. Chose eventual consistency over strong consistency (rationale: 95% of
   use cases could tolerate 2-second lag)
4. Pair-programmed critical path with senior engineer to transfer knowledge
5. Documented decision in ADR for future reference
```

**Why good wins**: Specific actions are memorable and verifiable. "Pair-programmed critical path" is real; "worked with team" is filler.

#### Pitfall 2: Missing Baseline

**Bad**:
```
Result: Improved performance significantly.
```

**Good**:
```
Result: Response time dropped from 2.3s to 0.4s (83% improvement).
```

**Why good wins**: "Significantly" is meaningless. Numbers are concrete and comparable.

#### Pitfall 3: Team Accomplishment Unclear

**Bad**:
```
We reduced bugs by 50%.
```

**Good**:
```
I led the initiative to reduce bugs by 50%:
- Created bug taxonomy with team (2-hour workshop)
- Assigned DRI for each category
- Personally fixed 15% of critical bugs
- Reviewed PRs for 40% of remaining fixes
- Reported weekly progress to VP Engineering
```

**Why good wins**: Clear what YOU did vs. team did. Both roles valuable, but interviewer needs to know YOUR contribution.

#### Pitfall 4: No Business Impact

**Bad**:
```
Result: Migrated to Kubernetes successfully.
```

**Good**:
```
Result: Migrated to Kubernetes → unlocked:
- Auto-scaling reduced infrastructure costs by 35% ($12k/month)
- Zero-downtime deploys enabled daily releases (was weekly)
- 3 new engineers onboarded in 1 week (vs 1 month previously)
```

**Why good wins**: Tech accomplishments must connect to business value. Kubernetes itself doesn't matter; outcomes do.

### Building Your STAR Library

**Start with 5-10 stories covering**:
- 2-3 technical achievements
- 2-3 leadership/people achievements
- 1-2 handling failure/conflict
- 1-2 cross-functional collaboration
- 1 learning/growth example

**For each story, ask**:
- Can I explain it to a non-technical executive?
- Do I have specific numbers?
- Is my role clear (vs team's role)?
- Could someone verify this if they called my references?

**As you apply and interview**:
- Track which stories resonate
- Refine wording based on reactions
- Add new stories as you remember them
- Map stories to common question types

---

## Maintaining Honesty

This system's power comes from authenticity. Lose that and you lose everything.

### The Honesty First Protocol

**Before adding ANY content to your profile**:

1. **Is this verifiable?**
   - Could a reference confirm this?
   - Do I have evidence (emails, docs, metrics)?
   - Would colleagues agree with this framing?

2. **Are the numbers accurate?**
   - Exact if possible (45 minutes, not "45-50 minutes")
   - Ranges if uncertain (10-15%, not "~15%")
   - Never invent metrics you didn't measure

3. **Is my role clear?**
   - Did I lead this, or was I a contributor?
   - Was this my decision, or did I influence it?
   - Solo work vs. team vs. organization-wide?

4. **Is this the truth, or my wishful thinking?**
   - Did the result actually happen, or is it still in progress?
   - Was it truly a success, or mixed/failed?
   - Am I cherry-picking only the good parts?

### Common Honesty Violations

**❌ Inflating scope**:
- Reality: "Mentored 2 junior engineers"
- Inflation: "Built engineering mentorship program"

**❌ Taking team credit**:
- Reality: "Contributed to team's 50% performance improvement"
- Inflation: "Improved system performance by 50%"

**❌ Inventing metrics**:
- Reality: "Migrations usually took 6-12 months; ours took 4"
- Invention: "Delivered 3x faster than industry average"

**❌ Omitting context**:
- Reality: "Reduced costs by $100k/year (but increased headcount by $200k)"
- Omission: "Reduced costs by $100k/year"

**❌ Upgrading titles**:
- Reality: "Senior Engineer (acting as tech lead)"
- Upgrade: "Tech Lead"

### The Gray Areas

Some situations are genuinely ambiguous. Here's how to handle them:

**Scenario: Team Achievement**

You contributed significantly but didn't lead.

**Wrong**:
```
"Led team to reduce latency by 80%"
```

**Right**:
```
"As senior IC, drove initiative to reduce latency by 80% alongside
Engineering Manager and 3 other engineers. My specific contributions:
[list concrete actions]."
```

**Scenario: Project In Progress**

You started something great but left before completion.

**Wrong**:
```
"Reduced pipeline time from 45min to 12min"
```

**Right**:
```
"Initiated pipeline optimization project (45min → 25min in my tenure).
Successor completed to 12min using my architecture."
```

**Scenario: Mixed Outcome**

Project succeeded technically but failed to get adoption.

**Wrong**:
```
"Built ML recommendation system increasing revenue by 20%"
```

**Right**:
```
"Built ML recommendation system with strong technical results (A/B test
showed +20% revenue potential), but project was deprioritized before
full rollout due to business pivot."
```

**Key principle**: Include the full truth, even when it's complicated. Interviewers respect honesty about mixed outcomes.

### The "Would My References Say This?" Test

**Before submitting any CV, ask**:

"If a hiring manager called my former managers and colleagues, would they confirm what I've written here?"

If the answer is anything but "yes, absolutely," revise.

**Remember**:
- References matter more than ever
- LinkedIn shows who you worked with
- Professional world is surprisingly small
- Reputation >> any single job

---

## Common Mistakes

### Mistake 1: Waiting for Perfection

**Symptom**: "I can't run `/cv:apply` until my profile is complete"

**Why it's wrong**: Your profile will NEVER be complete. It grows through use.

**Fix**:
- Start with minimal profile (basic work history + 3 achievements)
- Apply to real jobs
- Discover gaps through process
- Fill gaps as needed

**Mindset shift**: Profile is a living document, not a one-time project.

### Mistake 2: Writing for Readers

**Symptom**: Master profile reads like a resume—stiff, formal, keyword-stuffed

**Why it's wrong**: The profile is for Claude, not recruiters. Claude needs authentic context to generate authentic CVs.

**Fix**:
- Write in first person
- Use conversational language
- Include failures and lessons
- Explain the "why" behind decisions
- Let personality show

**Example**:

**Bad (resume-like)**:
```
Proven track record of delivering high-quality software in fast-paced
environments. Strong leadership and communication skills.
```

**Good (authentic)**:
```
I thrive in early-stage chaos where requirements change daily. Give me
ambiguity and I'll ship something useful within a week. But put me in
a slow, process-heavy environment and I'll go insane.
```

The second example helps Claude understand what roles to emphasize.

### Mistake 3: Copying Between Personas

**Symptom**: EM and Director CVs say almost identical things

**Why it's wrong**: Personas should emphasize different facets of the same experiences.

**Fix - Same achievement, three framings**:

**EM Framing**:
```
Led team of 8 engineers through microservices migration. Mentored 3
junior engineers on distributed systems. Team velocity improved 150%.
```

**Director Framing**:
```
Architected organizational transformation from monolith to microservices,
coordinating 3 teams (20 engineers). Delivered $1.2M in infrastructure
savings while accelerating time-to-market by 40%.
```

**IC Framing**:
```
Designed and implemented distributed tracing system enabling microservices
migration. Architected service mesh handling 10M requests/day with 99.99%
uptime. Mentored 5 engineers on system design.
```

Same project, different lens.

### Mistake 4: Orphaned Achievements

**Symptom**: Amazing STAR stories that never appear in CVs

**Why it's wrong**: `/cv:tailor` doesn't automatically know which stories fit which roles.

**Fix**: Tag achievements clearly

```markdown
## Achievement: Built Team Culture

**Tags**: #leadership #culture #retention #team-building
**Relevant for**: EM roles, startup environments, culture-focused companies
**Personas**: EM (primary), Director (secondary)
```

This helps `/cv:tailor` select appropriately.

### Mistake 5: Ignoring the Learning Loop

**Symptom**: Never running `/cv:learn` after outcomes

**Why it's wrong**: You miss the feedback that makes the system work.

**Fix**: After EVERY outcome (response/rejection/offer):
1. Run `/cv:learn [application]`
2. Document feedback received
3. Note what worked/didn't work
4. Update profile with insights

**This is the secret sauce**. Your 10th application should be better than your 1st.

### Mistake 6: Analysis Paralysis on Keywords

**Symptom**: Spending hours optimizing keyword density, synonyms, ATS gaming

**Why it's wrong**: Authenticity > keyword optimization. Recruiters are humans, not parsers.

**Fix**:
- Include relevant keywords naturally
- Focus on clear, specific achievements
- Don't keyword-stuff
- Trust that strong content surfaces keywords organically

**Example**:

**Bad (keyword stuffing)**:
```
Led agile team using agile methodologies for agile software development
with strong agile leadership in a fast-paced agile environment.
```

**Good (natural keywords)**:
```
Led team of 8 engineers using 2-week sprints. Shipped 45 features in 12
months with 95% on-time delivery rate.
```

The second has "agile" concepts without saying "agile" 5 times.

---

## Advanced Techniques

### Technique 1: The Competency Map

Map your STAR stories to common interview competencies:

```markdown
# Competency Map

## Technical Leadership
- [Achievement: Microservices Migration]
- [Achievement: Built Observability Stack]
- [Achievement: Mentored 5 Engineers on Architecture]

## People Management
- [Achievement: Turned Around Struggling Team]
- [Achievement: Retained 95% of Team Through Acquisition]

## Strategic Thinking
- [Achievement: Defined 2-Year Technical Roadmap]
- [Achievement: Build vs Buy Analysis - Saved $500k]

## Stakeholder Management
- [Achievement: Negotiated Timeline with Product VP]
- [Achievement: Presented Technical Strategy to Board]

## Handling Failure
- [Achievement: Kubernetes Migration Rollback]
- [Achievement: Learned from $100k Outage]
```

When `/cv:interview` generates questions, you'll know exactly which stories to use.

### Technique 2: The Quantification Habit

Train yourself to think in metrics:

**Every achievement should have**:
- **Scale**: How big? (Users, requests, revenue, team size)
- **Improvement**: From X to Y (percentage or absolute)
- **Time**: How long did this take?
- **Scope**: Your role vs. team vs. org

**Template**:
```
[Action] resulting in [Primary Metric: X → Y = Z% improvement] over
[Timeframe], impacting [Scale/Scope].
```

**Example**:
```
Redesigned onboarding flow resulting in activation rate: 45% → 72%
(60% improvement) over 6 months, impacting 50k new users.
```

### Technique 3: The Persona Shift Exercise

Take one achievement and rewrite it for all three personas:

**Exercise**:
```
Pick your strongest achievement.
Write it three ways:
1. EM focus (team, people, delivery)
2. Director focus (strategy, organization, business)
3. IC focus (technical, architecture, implementation)

Each version should feel natural for that role level.
```

**This teaches you**:
- How to emphasize different aspects
- What language fits each level
- How to maintain truth while shifting focus

### Technique 4: The Reference Check Simulation

Before finalizing your profile:

**Exercise**:
1. Pick 3 former colleagues/managers
2. Imagine they receive a reference call
3. Would they confirm what you've written?
4. What stories would they tell?
5. Do those match your profile?

**If mismatch**:
- Revise your framing
- Add context you're missing
- Check for accidental exaggeration

**This keeps you honest** and ensures consistency.

### Technique 5: The Failure Catalog

Maintain a separate list of failures and learnings:

```markdown
# Failures & Lessons Learned

## Failed Launch: Real-time Chat Feature

**What happened**: Shipped chat feature with 3-second message latency.
Users hated it. Reverted after 2 weeks.

**Why it failed**:
- Didn't load-test with realistic concurrency
- Underestimated WebSocket connection overhead
- Ignored early user feedback (confirmation bias)

**What I learned**:
- Load test with 2x expected peak traffic
- Soft launch to 5% of users first
- Negative feedback is data, not criticism

**Interview value**: Great for "tell me about a failure" questions.
```

**Why maintain this?**:
- Failure questions are common
- Demonstrates self-awareness
- Shows learning and growth
- Differentiates you (most candidates hide failures)

### Technique 6: The Narrative Arc Review

Quarterly, read your entire profile and ask:

**Questions**:
- Does this tell a coherent story?
- What's the through-line in my career?
- What patterns emerge?
- What's my next logical chapter?

**This helps you**:
- Ensure consistency across experiences
- Identify career themes to emphasize
- Spot gaps in skill development
- Guide future career decisions

**Exercise**:
```
If your profile were a book, what would the chapter titles be?

Example:
- Chapter 1: The Accidental Engineer (2015-2017)
- Chapter 2: Finding My Technical Voice (2018-2019)
- Chapter 3: The Reluctant Manager (2020-2021)
- Chapter 4: Leading Through Scale (2022-2023)
- Chapter 5: [Next chapter - where are you headed?]
```

---

## Putting It All Together

### Your First 30 Days with the System

**Week 1: Foundation**
- Run `/cv:setup` (30-45 minutes)
- Apply to 1-2 real jobs
- Generate first tailored CVs
- Submit applications

**Week 2: Iteration**
- Run `/cv:learn` on any responses
- Add 2-3 more STAR stories
- Refine master profile based on feedback
- Apply to 2-3 more jobs

**Week 3: Pattern Recognition**
- Run `/cv:stats` to see trends
- Which keywords get responses?
- Which persona works for which companies?
- Where are the gaps?

**Week 4: Optimization**
- Update profile with insights
- Refine achievement wording
- Expand competency coverage
- Apply confidently to stretch roles

### Your First 90 Days

**By Month 3, you should have**:
- 10-15 complete STAR stories
- Clear persona differentiation
- Keyword library of effective terms
- Track record of what works
- Confidence in the system

**Signs you're doing it right**:
- ✅ Response rates improving over time
- ✅ Profile feels authentic, not salesly
- ✅ You can recall stories easily
- ✅ CV generation takes <10 minutes
- ✅ Interview prep feels natural

**Signs you need to adjust**:
- ❌ CVs still feel generic
- ❌ You're not running `/cv:learn`
- ❌ Profile hasn't grown since week 1
- ❌ You can't explain achievements under pressure
- ❌ References wouldn't confirm what you wrote

---

## Final Principles

### 1. Authenticity is Your Differentiator

In a world of AI-generated resumes, authentic stories stand out. Don't sanitize yourself into generic perfection.

### 2. Iteration Beats Perfection

Your 1st CV won't be great. Your 10th will be. Your 50th will be exceptional. Trust the process.

### 3. The System Gets Smarter

Every application teaches it. Every interview reveals gaps. Every outcome improves the next cycle.

### 4. You Are the Source of Truth

Claude can generate, refine, and optimize. But only you know:
- What really happened
- What you're proud of
- What you learned
- Where you want to go

Keep that authentic core and everything else follows.

---

**Next**: Apply this to real jobs and start the learning loop.

**Questions?** Re-read the section that's unclear. Most answers are already here, but might not have clicked yet.

**Ready?** Run `/cv:apply [company] [role]` and begin.
