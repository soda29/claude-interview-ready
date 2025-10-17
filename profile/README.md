# Profile Directory

**Purpose**: Your complete professional truth—the source material for all CVs

## What Lives Here

This directory contains YOUR professional story in its entirety. Think of it as your "professional source code" that compiles into different CVs for different purposes.

### Core Files

**`core.yaml`** - Immutable facts
- Employment history (companies, titles, dates, locations)
- Education
- Certifications
- Languages

**Rules**: These facts should NEVER change between CV versions. They're verifiable truth.

**`master-profile.md`** - Your professional identity
- Who you are professionally
- Career arc and evolution
- Leadership philosophy
- Technical foundation
- What you're looking for

**Format**: Write in first person, authentically. This is private—for you and Claude.

### Narrative Subdirectory

**`narrative/achievements.md`** - STAR stories
- Your library of concrete examples
- Situation-Task-Action-Result format
- Mapped to competencies and interview questions

**`narrative/journey.md`** (optional) - Career story
- How you got into tech
- Key turning points
- Evolution of interests
- Lessons from failures

### Other Subdirectories (Create as Needed)

**`technical/`** (optional)
- Deep technical skills inventory
- Technologies and proficiency levels
- Architecture patterns you've used
- Technical philosophy

**`preferences/`** (optional)
- Culture preferences
- Red flags
- Work style
- Career goals

## Getting Started

### First Time Setup

1. **Copy example files**:
   ```bash
   cp core.yaml.example core.yaml
   cp master-profile.md.example master-profile.md
   cp narrative/achievements.md.example narrative/achievements.md
   ```

2. **Run guided setup**:
   ```
   /cv:setup
   ```

3. **Manually edit** files to add personal details example files couldn't capture

### Iteration Approach

**Don't try to fill everything at once.** Start minimal:

**Week 1**: Basic work history + 3 achievements
**Week 2-4**: Apply to jobs, discover gaps, fill them
**Month 2-3**: Profile becomes comprehensive through use
**Month 6+**: Profile is mature and powerful

## File Formats

### YAML (.yaml)
- Structured data (facts, lists, metadata)
- Easy to parse programmatically
- Use for: employment history, education, certifications

### Markdown (.md)
- Narrative content (stories, philosophy, identity)
- Human-readable and editable
- Use for: achievements, career arc, professional summary

## How Claude Uses This

When you run commands like `/cv:tailor`:

1. **Reads `core.yaml`** for factual data (dates, titles, companies)
2. **Reads `master-profile.md`** for your professional identity and emphasis
3. **Reads `achievements.md`** for concrete examples matching job requirements
4. **Generates CV** emphasizing relevant aspects for specific role

## Privacy & Version Control

### What to Commit to Git

✅ **Do commit**:
- Profile structure and format
- Your professional content (if private repo)

❌ **Don't commit** (add to .gitignore):
- Personal contact information if sharing publicly
- Salary history or expectations
- Confidential company information

### Backup Strategy

**Recommended**:
```bash
# Regular backups
tar -czf profile-backup-$(date +%Y%m%d).tar.gz profile/

# Keep last 10 backups
ls -t profile-backup-*.tar.gz | tail -n +11 | xargs rm
```

## Common Questions

### "How complete should my profile be?"

Start with:
- Basic employment history ✅
- 3-5 major achievements ✅
- Contact information ✅
- General career direction ✅

Add more as you discover gaps through applications.

### "Can I have multiple profiles?"

You could, but probably shouldn't. Instead:
- **One profile** with complete truth
- **Three personas** (EM, Director, IC) emphasize different aspects
- **Tailored CVs** select relevant pieces per job

Multiple profiles = maintenance nightmare and risk of inconsistency.

### "What if I change jobs?"

Update `core.yaml` with new employment:
```yaml
experience:
  - company: "New Company"
    title: "New Title"
    start_date: "2025-02"
    end_date: "present"
    # ... other fields
```

Update `master-profile.md` with evolved identity.

Add new achievements to `achievements.md` as you accomplish them.

### "How do I handle employment gaps?"

Be honest in `core.yaml` (show actual dates).

In `master-profile.md`, explain the gap:
```markdown
### 2020-2021: Career Break

Took 1 year off for:
- Family care responsibilities
- Learning new skills (completed 3 online courses in ML)
- Travel and personal growth

Used this time to... [be specific and positive]
```

Strategic emphasis, not fabrication.

### "What about confidential company information?"

**Never include**:
- Actual customer names (use "major e-commerce client")
- Proprietary metrics (use "significant" or ranges)
- Confidential roadmaps
- Internal-only architecture details

**Do include**:
- Generic architecture patterns (microservices, event-driven)
- Approximate metrics (team size, rough impact percentages)
- Public information (company stage, industry, market)
- Your role and contributions

When in doubt, ask: "Could I share this in a job interview?" If no, leave it out.

## Maintenance

### Weekly

After each application, run:
```
/cv:learn [application-name]
```

This identifies gaps and suggests profile improvements.

### Monthly

Review and update:
- New achievements at current job?
- Skills or technologies to add?
- Career goals evolved?
- Better way to phrase something?

### Quarterly

Deep review:
- Read entire profile
- Does it tell a coherent story?
- What's the through-line?
- What's your next chapter?

## Next Steps

1. **If starting fresh**: Run `/cv:setup` to build initial profile
2. **If profile exists**: Run `/cv:apply [company] [role]` to use it
3. **For iteration tips**: Read [PROFILE-BUILDING-GUIDE.md](../PROFILE-BUILDING-GUIDE.md)

---

**Remember**: Your profile is a living document. It grows, evolves, and improves with every application. Start small, iterate often, and trust the process.
