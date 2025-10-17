# Adaptive Professional Narrative System

**A comprehensive CV management system that knows your complete professional story and adapts it authentically for different opportunities.**

## What Is This?

This is not just a CV generator—it's a strategic narrative system that:

- **Maintains Your Complete Truth**: Stores your entire professional history, achievements, and evolution
- **Adapts Strategically**: Emphasizes different aspects of the same experiences based on target roles
- **Learns Continuously**: Improves with each application through structured feedback loops
- **Stays Authentic**: Never lies, but tells different true stories based on what matters most

### Core Philosophy: Strategic Authenticity

> The same experience can be framed as technical leadership (IC), team building (EM), or strategic transformation (Director). Each CV tells ONE coherent story, not a scattered list of achievements.

## Who Is This For?

- **Job seekers** who apply to multiple role types (IC, EM, Director)
- **Technical leaders** who need to emphasize different skills per opportunity
- **Career changers** who want to reframe experience without fabrication
- **Anyone** who values authenticity but understands strategic emphasis

## What Does It Do?

### Three-Layer Architecture

1. **Profile Layer** (`profile/`) - Your complete truth
   - Master profile with unified professional identity
   - Narrative stories and achievements (STAR format)
   - Skills, preferences, and career goals

2. **Template Layer** (`templates/`) - Typst-based CV generation
   - Three persona templates: EM, Director, IC
   - Each emphasizes different aspects of same experiences
   - Professional, ATS-friendly formatting

3. **Application Layer** (`applications/`) - Per-job tracking
   - Job description analysis and keyword matching
   - Tailored CVs optimized for specific roles
   - Interview prep materials and feedback

### Command System

Nine powerful commands orchestrate the entire workflow:

- **`/cv:setup`** - Build your profile through guided conversation (30-45 min)
- **`/cv:apply`** - Start new application with JD analysis
- **`/cv:tailor`** - Optimize CV for specific job (keyword matching)
- **`/cv:compile`** - Generate PDF with Typst
- **`/cv:interview`** - Create interview prep materials
- **`/cv:track`** - Update application status
- **`/cv:list`** - View all applications
- **`/cv:stats`** - Analytics and effectiveness tracking
- **`/cv:learn`** - Post-mortem after outcomes

### The Learning Loop

```
Apply → Interview → Outcome → Learn → Update Profile → Apply Better
```

Every application teaches the system what works:
- Which keywords get responses?
- Which stories resonate in interviews?
- Which persona fits which companies?
- What gaps need addressing?

## Quick Start

1. **Read** [GETTING-STARTED.md](GETTING-STARTED.md) for step-by-step setup
2. **Install** commands following [COMMAND-SETUP.md](COMMAND-SETUP.md)
3. **Build** your profile using [PROFILE-BUILDING-GUIDE.md](PROFILE-BUILDING-GUIDE.md)
4. **Run** `/cv:setup` to begin

## Key Features

### Three Personas

The system supports three distinct professional narratives:

- **Engineering Manager**: "Leader who builds exceptional teams through psychological safety"
- **Director of Engineering**: "Organizational architect who delivers transformation"
- **Senior IC/Staff Engineer**: "Technical expert with leadership perspective"

### STAR Stories

All achievements stored as **Situation-Task-Action-Result** stories, making them:
- Easy to recall under pressure
- Mappable to interview questions
- Quantifiable and verifiable
- Reframable for different contexts

### Quantifiable Impact

The system emphasizes metrics throughout:
- Team growth (5→25 engineers)
- Cost savings (50% infrastructure reduction)
- Quality improvements (80% error reduction)
- Speed increases (<12 month integrations)

### Honesty First Protocol

**Critical**: This system maintains your integrity

- All facts verified in `profile/core.yaml`
- No invented companies, dates, or titles
- All metrics must exist in `achievements.md`
- When uncertain, the system asks you

See [.system/honesty-validation.md](.system/honesty-validation.md) for complete protocol.

## System Requirements

### Required

- **Claude Code** (claude.ai/code) - The AI assistant that runs commands
- **Typst** (typst.app) - For PDF generation
  - Install: `brew install typst` (macOS)
  - Or download from https://github.com/typst/typst

### Optional

- Git (for version control of your profile)
- Text editor (VS Code, Sublime, etc.)

## Directory Structure

```
adaptive-cv-system/
├── README.md                  ← You are here
├── GETTING-STARTED.md         ← Next step
├── PROFILE-BUILDING-GUIDE.md  ← Detailed iteration guide
├── COMMAND-SETUP.md           ← Installation instructions
├── .system/                   ← Philosophy and validation
│   ├── philosophy.md
│   ├── honesty-validation.md
│   └── setup-questions.yaml
├── commands/                  ← Copy these to ~/.claude/commands/cv/
│   ├── setup.md
│   ├── apply.md
│   ├── tailor.md
│   └── ... (9 commands total)
├── templates/                 ← Typst CV templates
│   ├── em-focused.typ
│   ├── director-focused.typ
│   └── ic-focused.typ
├── profile/                   ← Your professional story (empty, you'll build)
│   ├── core.yaml.example
│   ├── master-profile.md.example
│   └── narrative/
│       └── achievements.md.example
└── applications/              ← Per-job tracking (empty, grows over time)
    └── EXAMPLE-company-role-date/
```

## Documentation Guide

**Start here** (in order):

1. **README.md** (this file) - Understand what this is
2. **GETTING-STARTED.md** - Install and run your first command
3. **PROFILE-BUILDING-GUIDE.md** - Master the iteration process
4. **COMMAND-SETUP.md** - Technical installation details

**Reference when needed**:

- `.system/philosophy.md` - Core principles
- `.system/honesty-validation.md` - Integrity protocol
- `.system/setup-questions.yaml` - Guided conversation structure
- Individual command files in `commands/` - How each command works

## Common Questions

### "How long does setup take?"

- Initial `/cv:setup`: 30-45 minutes
- First application: 15-20 minutes
- Subsequent applications: 5-10 minutes (gets faster as profile matures)

### "Can I use this for non-technical roles?"

Yes! The three-persona concept applies to any field:
- Personas = Different role levels (IC, Manager, Executive)
- Adapt templates and keywords for your industry
- Same strategic authenticity principles apply

### "Do I need to fill everything at once?"

**No!** This is an iterative system:
- Start with minimal information (basic work history)
- Run `/cv:setup` to structure what you have
- Apply to real jobs and learn what's missing
- `/cv:learn` identifies gaps after each outcome
- Profile grows organically over time

### "What if I have employment gaps or career changes?"

The system handles this through **strategic emphasis**:
- Frame gaps as intentional (sabbatical, learning, family)
- Highlight transferable skills across career changes
- Use STAR stories to demonstrate consistent competencies
- Each persona can emphasize different continuity narratives

### "Is this system only for Claude Code?"

Currently yes, but the principles are universal:
- Commands are markdown specifications
- Profile structure is human-readable YAML/Markdown
- Templates are standard Typst (can be adapted to LaTeX)
- You could port the logic to other AI assistants

## Philosophy

This system is built on key principles:

### Evidence Over Assumptions
- All claims must be verifiable
- Metrics come from actual achievements
- No "soft skill" fluff without concrete examples

### Adaptation Is Emphasis, Not Fabrication
- Same experience, different spotlight
- What matters to IC ≠ what matters to Director
- Authenticity preserved across all personas

### Learning Compounds
- Every application generates data
- Every interview reveals patterns
- Every outcome improves the system
- Your profile becomes more powerful over time

### You Are More Than Your Resume
- Profile captures full professional identity
- CVs are strategic snapshots, not complete stories
- Interview prep uses depth that CVs can't show
- The system "knows you honestly to help authentically"

## Next Steps

1. **Read** [GETTING-STARTED.md](GETTING-STARTED.md) for installation
2. **Install** commands following [COMMAND-SETUP.md](COMMAND-SETUP.md)
3. **Study** [PROFILE-BUILDING-GUIDE.md](PROFILE-BUILDING-GUIDE.md) for iteration approach
4. **Run** `/cv:setup` to begin building your profile

## Support & Contribution

This is an open system designed to be shared and improved:

- **Questions**: Study the documentation first, especially PROFILE-BUILDING-GUIDE.md
- **Issues**: Check `.system/honesty-validation.md` if output seems inauthentic
- **Improvements**: The command system is extensible—add your own commands!
- **Feedback**: What works? What's confusing? Help make this better.

## License

[To be determined - consider MIT or similar permissive license]

---

**Remember**: This system doesn't create a perfect CV instantly. It creates a *learning system* that improves with every application. Start small, iterate often, and trust the process.

Your professional narrative is worth the investment.
