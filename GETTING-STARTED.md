# Getting Started with Adaptive CV System

**Time required**: 45-60 minutes for complete setup

This guide walks you through your first session with the system, from installation to generating your first tailored CV.

## Prerequisites Check

Before starting, ensure you have:

- [ ] **Claude Code** installed and working (test: open terminal, type commands work)
- [ ] **Typst** installed (test: `typst --version` should show version number)
  - If not: `brew install typst` (macOS) or visit https://github.com/typst/typst
- [ ] **This directory** downloaded/cloned to your machine
- [ ] **30-45 minutes** of uninterrupted time for initial setup

## Step 1: Install Commands (5 minutes)

Commands are the interface to this system. They need to be accessible to Claude Code.

### Option A: Symlink (Recommended)

This keeps commands in sync if you update the system:

```bash
# From the dist/ directory
mkdir -p ~/.claude/commands
ln -s "$(pwd)/commands" ~/.claude/commands/cv
```

### Option B: Copy

This creates an independent copy:

```bash
# From the dist/ directory
mkdir -p ~/.claude/commands/cv
cp commands/* ~/.claude/commands/cv/
```

### Verify Installation

Open Claude Code and type:

```
/cv:help
```

You should see a list of available CV commands. If not, see [COMMAND-SETUP.md](COMMAND-SETUP.md) for troubleshooting.

## Step 2: Understand the System (5 minutes)

Before diving in, understand what you're building:

### The Three Layers

1. **Profile** - Your complete professional truth
   - Lives in `profile/` directory
   - Grows over time, never complete on day one
   - Source of truth for all CVs

2. **Templates** - How profile becomes CVs
   - Three personas: EM, Director, IC
   - Same data, different emphasis
   - Professional Typst formatting

3. **Applications** - Per-job tracking
   - One folder per application
   - Tracks everything: JD, CV, interviews, outcomes
   - Feeds learning loop

### The Workflow

```
Setup (once) → Apply → Tailor → Compile → Interview → Track → Learn → Repeat
     ↓                                                                    ↑
     └────────────────── Profile improves with each cycle ──────────────┘
```

## Step 3: Gather Your Information (10 minutes)

Before running `/cv:setup`, gather these materials:

### Essential (must have)
- [ ] Employment history (companies, titles, dates)
- [ ] Key achievements at each role (even rough notes)
- [ ] Current contact information
- [ ] LinkedIn profile URL (if you have one)

### Helpful (nice to have)
- [ ] Quantified metrics (team sizes, cost savings, performance improvements)
- [ ] Previous CVs or resumes (for reference, not copying)
- [ ] Performance reviews or feedback
- [ ] Project documentation

### Not Needed Yet
- ❌ Complete STAR stories (you'll build these iteratively)
- ❌ Skills taxonomy (system will help extract these)
- ❌ Perfect descriptions (you'll refine through applications)

**Key insight**: Start minimal. The system helps you discover and structure what you know.

## Step 4: Run Initial Setup (30-45 minutes)

Now you're ready for the core setup conversation.

### Start the Process

In Claude Code:

```
/cv:setup
```

### What Happens

Claude will guide you through a structured conversation covering:

1. **Personal Information** (5 min)
   - Name, location, contact details
   - Online presence (LinkedIn, GitHub, portfolio)

2. **Employment History** (15-20 min)
   - Each company you've worked for
   - Titles, dates, locations
   - Key responsibilities and achievements
   - Technologies and methodologies used

3. **Leadership Evolution** (10-15 min)
   - How has your leadership style changed?
   - Key moments that shaped your approach?
   - What's your leadership philosophy?

4. **Professional Identity** (5-10 min)
   - What type of roles are you targeting?
   - What makes you distinctive?
   - What matters most in your next role?

### Tips for the Conversation

**Do:**
- ✅ Provide rough answers—system will help refine
- ✅ Include metrics even if approximate
- ✅ Share stories—STAR format can come later
- ✅ Be honest about what you don't know

**Don't:**
- ❌ Worry about perfect phrasing
- ❌ Overthink every detail
- ❌ Try to sound impressive (authenticity > exaggeration)
- ❌ Feel pressure to fill every field

**Remember**: This is iterative. First pass is about structure, not perfection.

## Step 5: Review Generated Profile (10 minutes)

After `/cv:setup` completes, you'll have:

### Files Created

```
profile/
├── core.yaml                 ← Factual data (companies, dates, titles)
├── master-profile.md         ← Narrative identity
└── narrative/
    ├── achievements.md       ← STAR stories (initial set)
    └── journey.md           ← Leadership evolution
```

### Review Checklist

- [ ] **core.yaml**: All dates, companies, titles accurate?
- [ ] **master-profile.md**: Does this feel like you?
- [ ] **achievements.md**: Any major accomplishments missing?

### Making Corrections

Simply tell Claude:

```
"In core.yaml, fix the date for Company X to 2018-2020"
"Add to achievements: Led migration to Kubernetes"
"The professional summary doesn't capture my focus on X"
```

Claude will edit the files directly.

## Step 6: Your First Application (15-20 minutes)

Now apply the system to a real (or practice) job posting.

### Find a Job Description

- Use a real role you're considering
- Or a realistic example from your target level
- Needs to be complete (not just title + salary)

### Start Application

```
/cv:apply
```

Claude will ask:
- **Company name** (e.g., "stripe")
- **Role slug** (e.g., "engineering-manager")
- **Job description** (paste the full JD)

### What Gets Created

```
applications/stripe-engineering-manager-2025-01-29/
├── metadata.yaml          ← Tracking info
├── jd-original.md        ← JD text
└── jd-analysis.yaml      ← Structured analysis
```

### Review the Analysis

Claude will show:
- **Match score**: How well your profile fits (0-100%)
- **Keywords**: Technical and soft skills to emphasize
- **Persona recommendation**: EM, Director, or IC?
- **Gaps**: Skills or experience you might need to address

### What This Tells You

- **>80% match**: Strong fit, tailor and apply
- **60-80% match**: Stretch role, doable with emphasis
- **<60% match**: Significant gaps, consider if it's right

## Step 7: Tailor Your CV (10 minutes)

Now optimize your CV for this specific role.

```
/cv:tailor
```

### What Happens

1. Claude reads the JD analysis
2. Selects appropriate persona template
3. Chooses most relevant achievements
4. Emphasizes keywords from JD
5. Generates `cv-source.typ`

### Customization Options

You can guide the process:

```
"Use director-focused template instead"
"Emphasize achievements related to scaling teams"
"Include more infrastructure keywords"
```

### Review Output

Open `applications/stripe-engineering-manager-2025-01-29/cv-source.typ`

Check:
- [ ] Personal info correct?
- [ ] Achievements relevant to this role?
- [ ] Keywords from JD present?
- [ ] Tone appropriate (not too technical/too high-level)?

## Step 8: Generate PDF (2 minutes)

```
/cv:compile
```

This runs Typst to create `cv-final.pdf`.

### First Compilation

The first time, Typst downloads the `silver-dev-cv` package (~30 seconds). Subsequent compilations are instant.

### Common Issues

**Error: "Typst not found"**
- Solution: Install Typst (`brew install typst`)

**Error: "Failed to compile"**
- Check `cv-source.typ` for syntax errors
- Look for mismatched braces `{}` or brackets `[]`
- Ask Claude to fix: `"The CV failed to compile, here's the error: [paste]"`

**Output looks wrong**
- Check template variables were replaced
- Verify no `{{PLACEHOLDER}}` text remains
- Ask Claude to debug: `"Variables weren't replaced in the CV"`

## Step 9: Use Your CV (5 minutes)

You now have:
- ✅ A professionally formatted PDF
- ✅ Tailored to specific job description
- ✅ Emphasizing relevant experience
- ✅ ATS-friendly and recruiter-ready

### Before Submitting

**Final checks**:
- [ ] PDF renders correctly (open in PDF reader)
- [ ] No placeholder text like `{{NAME}}`
- [ ] Dates and titles match LinkedIn (if you have one)
- [ ] Contact information current
- [ ] File size reasonable (<500KB)

### After Submitting

Update application status:

```
/cv:track stripe-engineering-manager-2025-01-29 applied
```

This logs the submission date for tracking response times.

## Step 10: Next Steps

### When You Get a Response

**For interview**:
```
/cv:interview stripe-engineering-manager-2025-01-29
```

Generates prep materials:
- Likely questions mapped to your STAR stories
- Company research digest
- Culture and values alignment
- Technical preparation focus areas

**For rejection**:
```
/cv:learn stripe-engineering-manager-2025-01-29
```

Post-mortem to extract learnings:
- What worked? What didn't?
- Feedback received?
- Profile gaps to address?
- Keyword adjustments needed?

### Your Second Application

Will be faster (5-10 minutes):
- Profile already complete
- You understand the workflow
- `/cv:apply` → `/cv:tailor` → `/cv:compile` → done

### Growing Your Profile

As you apply and interview:
- New STAR stories discovered → Add to `achievements.md`
- Skills gaps identified → Add to learning plan
- Successful keyword patterns → Emphasize in future CVs
- Feedback received → Refine master profile

## Common First-Time Issues

### "My profile feels incomplete"

**Expected**. Profiles grow over time. Start with:
- Basic work history ✅
- 3-4 major achievements ✅
- General career direction ✅

Add more as you discover gaps through applications.

### "The CV doesn't sound like me"

Tell Claude:
```
"The tone is too formal. I'm more direct and conversational."
"Change the summary to emphasize X instead of Y."
```

The system adapts to your voice.

### "Match score seems wrong"

Match scores are guidelines, not gospel:
- Algorithm weighs keywords heavily
- Doesn't capture cultural fit
- Can't measure enthusiasm or potential
- Use judgment: does the role excite you?

### "I have employment gaps / career changes"

The system handles this:
- **Gaps**: Frame as sabbaticals, learning periods, family time
- **Changes**: Emphasize transferable skills
- **Each persona**: Can tell different continuity narratives

Be honest. Strategic emphasis, not fabrication.

## What You've Accomplished

After this session, you have:

- ✅ **A working CV system** with all commands installed
- ✅ **Your initial profile** structured and ready to iterate
- ✅ **First tailored CV** ready for real application
- ✅ **Understanding of workflow** for future applications
- ✅ **Foundation for learning loop** as you apply and get feedback

## Next Steps

1. **Apply to real jobs** using your new CV
2. **Track outcomes** with `/cv:track`
3. **Study** [PROFILE-BUILDING-GUIDE.md](PROFILE-BUILDING-GUIDE.md) for iteration strategies
4. **Run** `/cv:learn` after each outcome to improve

## Get Help

**If stuck**:
1. Re-read this guide (most answers are here)
2. Check [COMMAND-SETUP.md](COMMAND-SETUP.md) for technical issues
3. Read [PROFILE-BUILDING-GUIDE.md](PROFILE-BUILDING-GUIDE.md) for profile questions
4. Review `.system/philosophy.md` to understand the "why"

**Remember**: This is an *iterative system*. You're not supposed to get everything perfect today. Each application teaches you something. Each interview reveals new stories. Each outcome improves the system.

Start imperfect. Iterate often. Trust the process.

---

**Ready for deep dive?** Read [PROFILE-BUILDING-GUIDE.md](PROFILE-BUILDING-GUIDE.md) next.
