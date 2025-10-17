# CV Management System - Complete Documentation

## 🎯 System Overview

This is not just a CV generator. It's an **adaptive professional narrative system** that understands who you really are and helps you tell the right story for each opportunity.

## 📖 Table of Contents

1. [Core Philosophy](#core-philosophy)
2. [System Architecture](#system-architecture)
3. [Setup Process](#setup-process)
4. [Command Reference](#command-reference)
5. [Profile Management](#profile-management)
6. [Application Workflow](#application-workflow)
7. [Template System](#template-system)
8. [Best Practices](#best-practices)
9. [Tracking & Analytics](#tracking-analytics)

## Core Philosophy

### 🎭 Authentic Strategicity
We never lie, but we emphasize different truths. Your experience as a Director can be presented as "hands-on leadership" for EM roles. Each achievement is real, but the order and emphasis change based on context.

### 🤝 Know Me Honestly
The setup isn't a form - it's a deep conversation. We capture not just WHAT you've done, but WHY and HOW. We understand your real motivations (e.g., "Director title but prefer EM scope").

### 📚 Coherent Narrative
Each CV tells ONE clear story:
- **Engineering Manager**: "Leader who builds exceptional teams"
- **Director**: "Strategist who scales organizations"
- **Backend Engineer**: "Technical problem-solver with product vision"

### 📈 Continuous Evolution
Every application teaches us what works:
- Track keywords that generate responses
- Refine based on real feedback
- Build a learning system

## System Architecture

```
CVs/
├── .system/                    # System core
│   ├── README.md              # This documentation
│   ├── philosophy.md          # Detailed philosophy
│   ├── commands.md            # Command reference
│   └── setup-questions.yaml   # Setup conversation guide
│
├── profile/                   # Your complete truth
│   ├── core.yaml             # Immutable data
│   ├── narrative/            # Stories and context
│   │   ├── achievements.md   # Complete STAR stories
│   │   ├── challenges.md     # Problems solved
│   │   └── growth.md         # Professional evolution
│   ├── technical/            # Technical details
│   │   ├── stack.yaml        # Technologies and level
│   │   ├── architecture.md   # Architectural decisions
│   │   └── contributions.md  # Open source, blogs, talks
│   └── preferences/          # Your preferences
│       ├── culture.md        # What you look for
│       ├── redflags.md       # What to avoid
│       └── goals.md          # Career objectives
│
├── templates/                # Typst templates
│   ├── base.typ             # Base silver-dev template
│   ├── em-focused.typ       # Engineering Manager variant
│   ├── director-focused.typ # Director variant
│   └── ic-focused.typ       # Individual Contributor variant
│
└── applications/            # One folder per application
    └── {company}-{role}-{date}/
        ├── metadata.yaml    # Status, contacts, timeline
        ├── jd-original.md   # Original JD
        ├── jd-analysis.yaml # JD analysis
        ├── cv-source.typ    # CV in Typst
        ├── cv-final.pdf     # Compiled CV
        ├── cover-letter.md  # If applicable
        ├── interview/       # Interview prep
        │   ├── questions.md # Likely questions
        │   ├── stories.md   # Relevant STAR stories
        │   └── research.md  # Company research
        └── feedback.md      # Post-mortem
```

## Setup Process

The `/cv:setup` command initiates a structured but natural conversation:

### Phase 1: Professional Context
- "Tell me your professional journey - not the CV, the real story"
- "What's the most complex problem you've solved? How did you approach it?"
- "What has been your biggest failure and what did you learn?"
- "When did you feel most professionally fulfilled?"

### Phase 2: Skills and Strengths
Not just a list, but evidence:
- "Give me an example where your leadership changed the course"
- "When was your technical knowledge critical?"
- "What architectural decision defines your style?"

### Phase 3: Aspirations and Fit
What you're really looking for:
- "Why EM and not senior IC? Or Director?"
- "What frustrates you in a job?"
- "Startup or corporate? Why?"
- "Remote, hybrid, office? What works for you?"

### Phase 4: The Human Factor
Your unique style:
- "How do you describe your leadership style?"
- "What type of team brings out your best?"
- "What values are non-negotiable?"

## Command Reference

### Primary Commands

#### `/cv:setup`
Deep initial configuration (30-45 minute conversation)
- Generates complete profile
- Creates folder structure
- Defines preferences and goals

#### `/cv:apply {company} {role}`
Start new application
```bash
/cv:apply stripe engineering-manager
> Analyzing role... EM with focus on payments scale
> Creating application folder: stripe-em-2025-01-29/
> Paste JD or provide URL:
```

#### `/cv:tailor`
Intelligent optimization
- Keyword analysis vs profile
- Experience reordering
- Tone and language adjustment
- Match score and suggestions

#### `/cv:compile`
Generate PDF with Typst
```bash
typst compile cv-source.typ cv-final.pdf
```

#### `/cv:interview`
Complete preparation
- Likely technical questions
- Behavioral questions mapping
- Relevant STAR stories
- Company research digest

### Management Commands

#### `/cv:track {company} {status}`
Update application status
```yaml
Statuses:
- researching     # Researching the company
- tailoring      # Preparing CV
- applied        # Sent
- phone-screen   # Initial call scheduled
- interview-loop # Interview process
- offer          # Offer received
- negotiating    # Negotiating terms
- accepted       # Offer accepted
- declined       # Rejected or declined
```

#### `/cv:stats`
Metrics and learnings
- Response rate by role type
- Most effective keywords
- Average response time
- Formats that work best

#### `/cv:learn {company}`
Post-mortem analysis
- What worked?
- What failed?
- Update profile with learnings
- Refine strategies

## Profile Management

### Core Profile Structure

```yaml
# profile/core.yaml
personal:
  name: "Nicolás Alejo Reynoso"
  location: "Patagonia, Rio Negro, Argentina"
  email: "nicolas@example.com"
  linkedin: "https://linkedin.com/in/nicolasreynoso"

professional:
  current_title: "Director of Engineering"
  years_experience: 15
  years_management: 5
  preferred_roles:
    - "Engineering Manager"  # Primary target
    - "Director of Engineering"  # Selective
    - "Senior Backend Engineer"  # Alternative

expertise:
  technical:
    languages: ["Python", "SQL", "JavaScript"]
    frameworks: ["React", "Flask", "FastAPI"]
    infrastructure: ["AWS", "Kubernetes", "Docker"]
  management:
    team_size_managed: 25
    direct_reports_max: 5
    key_achievements:
      - "Scaled engineering from 5 to 25 FTEs"
      - "Led post-acquisition integration"
      - "Implemented data residency compliance"
```

### Narrative Documents

Each narrative document captures the story behind your experience:

```markdown
# achievements.md

## Scaling Engineering Organization
**Situation**: ThirdPartyTrust needed to scale from startup to enterprise
**Task**: Build engineering organization from 5 to 25 people
**Action**:
- Created first management layer
- Implemented performance management
- Transformed siloed teams into autonomous squads
**Result**: Doubled release cadence, improved retention to 95%

## Post-Acquisition Integration
**Situation**: Bitsight acquired ThirdPartyTrust
**Task**: Integrate teams and technology within 1 year
**Action**:
- Led technical integration strategy
- Maintained team morale during transition
- Balanced competing priorities
**Result**: Successful integration with zero key person loss
```

## Application Workflow

### Standard Flow

```mermaid
graph LR
    A[cv:apply] --> B[Analyze JD]
    B --> C[cv:tailor]
    C --> D[Review Match]
    D --> E[cv:compile]
    E --> F[Submit]
    F --> G[cv:track]
    G --> H[cv:interview]
    H --> I[Interview]
    I --> J[cv:learn]
```

### Adaptation Strategies

#### For Engineering Manager
```yaml
Narrative: "Technical leader who builds and scales teams"
Emphasize:
  - Mentorship and people development
  - Process and continuous improvement
  - Cross-functional collaboration
  - Hands-on when necessary
Minimize:
  - Excessive Director scope
  - Purely strategic decisions
  - Distance from code
```

#### For Director of Engineering
```yaml
Narrative: "Strategist who aligns technology with business"
Emphasize:
  - Technical vision and strategy
  - Organizational transformation
  - Stakeholder management
  - P&L and budgets
Adjust:
  - Only for exceptional opportunities
  - Companies with scale challenges
  - Appropriate compensation
```

#### For Backend Engineer
```yaml
Narrative: "Senior engineer with product perspective"
Emphasize:
  - Deep technical expertise
  - Complex problem-solving
  - Individual contributions
  - Architecture and design
Contextualize:
  - Leadership as "informal tech lead"
  - Management as "better collaboration"
```

## Template System

### Typst Configuration

The system uses the `silver-dev-cv` package with customizable templates:

```typst
#import "@preview/silver-dev-cv:1.0.2": *

#show: cv.with(
  font-type: "PT Serif",
  continue-header: "false",
  name: name-from-profile,
  address: location-from-profile,
  lastupdated: "true",
  pagecount: "true",
  date: current-date,
  contacts: contacts-from-profile,
)
```

### Template Variants

1. **base.typ**: Standard balanced template
2. **em-focused.typ**: Emphasizes people leadership
3. **director-focused.typ**: Highlights strategic impact
4. **ic-focused.typ**: Technical depth focus

## Best Practices

### ✅ DO

- **Adapt without lying**: Emphasize relevant truths
- **One clear narrative per application**: Don't mix messages
- **Quantify impact**: Always use numbers when possible
- **Customize beyond keywords**: Understand company culture
- **Save everything**: Learn from each application

### ❌ DON'T

- **Generic copy-paste**: Each application is unique
- **Exaggerate responsibilities**: Stay truthful
- **Ignore company culture**: Research matters
- **Apply without criteria**: Quality over quantity
- **Forget follow-up**: Persistence pays off

## Tracking & Analytics

### Key Metrics

```yaml
Response Rate:
  Target: >20% for targeted roles
  Calculation: responses / applications

Interview Rate:
  Target: >10% of applications
  Calculation: interviews / applications

Time to Customize:
  Target: <30 minutes per CV
  Measure: Time from JD to final PDF

Narrative Coherence:
  Target: 100% consistency
  Check: No contradictions across documents
```

### Learning System

After each application cycle:

1. **Capture**: What keywords appeared in JD?
2. **Track**: Did we get a response?
3. **Analyze**: What worked/didn't work?
4. **Update**: Refine profile and strategies
5. **Share**: Document learnings

## Advanced Features

### ATS Optimization

```yaml
Strategies:
  - Keyword density without stuffing
  - Simple format for parsers
  - Standard recognizable sections
  - Avoid complex graphics/columns
  - Use both acronyms and full terms
```

### Interview Preparation

The system generates:
- Company-specific research digest
- Role-specific technical questions
- Behavioral questions mapped to your stories
- Compensation research and negotiation points
- Red flags to watch for

### Continuous Improvement

```yaml
Weekly Review:
  - Check application status
  - Update tracking
  - Identify patterns

Monthly Analysis:
  - Calculate metrics
  - Review what's working
  - Adjust strategies

Quarterly Optimization:
  - Major profile updates
  - Strategy overhaul if needed
  - Template refinements
```

## Getting Started

1. Run `/cv:setup` for deep profile configuration
2. Complete all phases honestly and thoroughly
3. Create your first application with `/cv:apply`
4. Use `/cv:tailor` to optimize for each role
5. Track everything with `/cv:track`
6. Learn and improve with `/cv:learn`

Remember: This system knows you honestly to help you authentically present your best self for each opportunity.