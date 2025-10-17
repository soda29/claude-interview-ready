# Distribution Package - Adaptive Professional Narrative System

**Version**: 1.0.0
**Date**: 2025-01-29
**Purpose**: Complete self-contained CV management system for sharing

---

## Package Contents

### Documentation (Start Here)

1. **README.md** - System overview, philosophy, quick start
2. **GETTING-STARTED.md** - Step-by-step first-time setup (45-60 min)
3. **PROFILE-BUILDING-GUIDE.md** - Master the iteration process (essential reading)
4. **COMMAND-SETUP.md** - Technical installation instructions
5. **DISTRIBUTION.md** (this file) - Package contents and distribution notes

### System Documentation (`.system/`)

Core philosophy and validation protocols:

- `philosophy.md` - Strategic Authenticity principles
- `honesty-validation.md` - Integrity protocol (critical!)
- `setup-questions.yaml` - Guided conversation structure
- `interview-prep-framework.md` - Interview preparation methodology
- `template-formatting-guide.md` - Typst template guidelines
- `panel-synthesis-rules.md` - Multi-expert review system
- `commands.md` - Command implementation guide
- `README.md` - System documentation overview

### Commands (`commands/`)

Nine powerful workflow commands (copy to `~/.claude/commands/cv/`):

1. **setup.md** - Build profile through guided conversation
2. **apply.md** - Start new application with JD analysis
3. **tailor.md** - Optimize CV for specific job
4. **compile.md** - Generate PDF with Typst
5. **interview.md** - Create interview prep materials
6. **track.md** - Update application status
7. **list.md** - View all applications
8. **stats.md** - Analytics and effectiveness tracking
9. **learn.md** - Post-mortem after outcomes
10. **panel-review.md** - Multi-expert CV review (advanced)
11. **help.md** - Command documentation

### Templates (`templates/`)

Professional Typst CV templates:

- `em-focused.typ` - Engineering Manager persona
- `director-focused.typ` - Director of Engineering persona
- `ic-focused.typ` - Senior IC/Staff Engineer persona
- `base.typ` - Shared base template

**Format**: Uses `silver-dev-cv:1.0.2` Typst package (auto-installs on first compile)

### Profile Structure (`profile/`)

Empty structure with examples showing expected format:

- `README.md` - Profile directory documentation
- `core.yaml.example` - Immutable facts (companies, dates, titles)
- `master-profile.md.example` - Professional identity (narrative)
- `narrative/achievements.md.example` - STAR stories

**Note**: You'll build your actual profile during setup. Examples show format.

### Applications Structure (`applications/`)

Empty structure with documentation:

- `README.md` - Applications directory documentation
- `EXAMPLE-company-role-2025-01-29/` - Complete example showing workflow output

**Note**: Grows as you apply to jobs. Each application gets its own tracked folder.

---

## What's Included

### ✅ Complete & Ready

- Full documentation suite
- All 11 commands
- Three persona templates
- System philosophy and validation protocols
- Example files showing correct format
- Comprehensive guides for setup and iteration

### ❌ Not Included (You Provide)

- Your personal profile data (you'll create during setup)
- Claude Code (required, install separately)
- Typst (required, install separately)
- Your actual applications (generated as you apply)

---

## Installation Quick Reference

**1. Prerequisites**
```bash
# Check Claude Code installed
# Check Typst installed: typst --version
```

**2. Install Commands**
```bash
cd /path/to/dist
mkdir -p ~/.claude/commands
ln -s "$(pwd)/commands" ~/.claude/commands/cv
```

**3. Verify**
```
# In Claude Code
/cv:help
```

**4. Build Profile**
```
/cv:setup
```

**5. First Application**
```
/cv:apply company role
```

Full instructions: See [GETTING-STARTED.md](GETTING-STARTED.md)

---

## File Manifest

```
dist/
├── README.md                           # Start here
├── GETTING-STARTED.md                  # Setup walkthrough
├── PROFILE-BUILDING-GUIDE.md           # Iteration mastery
├── COMMAND-SETUP.md                    # Technical setup
├── DISTRIBUTION.md                     # This file
│
├── .system/                            # System documentation
│   ├── README.md
│   ├── philosophy.md
│   ├── honesty-validation.md
│   ├── setup-questions.yaml
│   ├── interview-prep-framework.md
│   ├── template-formatting-guide.md
│   ├── panel-synthesis-rules.md
│   └── commands.md
│
├── commands/                           # Copy to ~/.claude/commands/cv/
│   ├── setup.md
│   ├── apply.md
│   ├── tailor.md
│   ├── compile.md
│   ├── interview.md
│   ├── track.md
│   ├── list.md
│   ├── stats.md
│   ├── learn.md
│   ├── panel-review.md
│   └── help.md
│
├── templates/                          # Typst CV templates
│   ├── em-focused.typ
│   ├── director-focused.typ
│   ├── ic-focused.typ
│   └── base.typ
│
├── profile/                            # Your professional story (empty)
│   ├── README.md
│   ├── core.yaml.example
│   ├── master-profile.md.example
│   └── narrative/
│       └── achievements.md.example
│
└── applications/                       # Per-job tracking (empty)
    ├── README.md
    └── EXAMPLE-company-role-2025-01-29/
```

**Total**: 40+ files, comprehensive documentation, ready to use

---

## Distribution & Sharing

### License

[To be determined - suggest MIT or similar permissive license]

### Attribution

If you improve this system, consider:
- Sharing improvements back to the community
- Crediting the original system if you distribute modified versions
- Contributing documentation improvements

### Customization

**Safe to modify**:
- ✅ Your profile content (encouraged!)
- ✅ Templates (adapt for your industry)
- ✅ Commands (extend with custom commands)
- ✅ Documentation (improve and clarify)

**Keep synchronized**:
- ⚠️ `.system/` files (philosophy, honesty protocol)
- ⚠️ Core command logic (setup, apply, tailor workflow)

### Reporting Issues

If you find problems:
1. Check documentation first (most answers are there)
2. Review [COMMAND-SETUP.md](COMMAND-SETUP.md) for troubleshooting
3. Read [PROFILE-BUILDING-GUIDE.md](PROFILE-BUILDING-GUIDE.md) for iteration help
4. Verify prerequisites (Claude Code, Typst installed)

### Improving the System

Ways to contribute:
- Better examples or templates
- Documentation clarifications
- Additional persona templates (product manager, designer, etc.)
- Translations to other languages
- Industry-specific adaptations

---

## System Requirements

### Required

- **Claude Code** (1.0+) - AI assistant that executes commands
- **Typst** (0.10+) - PDF generation
  - macOS: `brew install typst`
  - Linux: Package manager or GitHub releases
  - Windows: GitHub releases

### Optional but Recommended

- **Git** - Version control for your profile
- **Text editor** - VS Code, Sublime, etc. for editing files
- **PDF reader** - Preview compiled CVs

### Platform Support

- ✅ macOS (fully tested)
- ✅ Linux (should work, commands may need adaptation)
- ⚠️ Windows (may require adjustments, especially symlinks)
- ✅ WSL (Windows Subsystem for Linux) (treat as Linux)

---

## Version History

**1.0.0 (2025-01-29)**
- Initial distribution release
- Complete documentation suite
- 11 commands with full workflow
- Three persona templates
- Example files and guides
- Honesty-first validation protocol

---

## Quick Start Checklist

Before distributing to others, ensure:

- [ ] All documentation files present and readable
- [ ] Commands copied correctly (11 .md files)
- [ ] Templates valid (4 .typ files)
- [ ] Example files show correct format
- [ ] README.md provides clear entry point
- [ ] GETTING-STARTED.md has linear walkthrough
- [ ] No personal data in example files
- [ ] License file added (if applicable)

---

## Support & Community

**For users of this system**:
1. Read documentation thoroughly
2. Follow GETTING-STARTED.md step by step
3. Master PROFILE-BUILDING-GUIDE.md
4. Trust the iteration process

**For distributors**:
- Point users to README.md first
- Encourage reading PROFILE-BUILDING-GUIDE.md
- Emphasize honesty-first philosophy
- Remind: This is iterative, not instant

---

## Philosophy Reminder

This system is built on **Strategic Authenticity**:

> Never lie, but emphasize different truths based on target role.
> Same experience can be framed as technical leadership (IC),
> team building (EM), or strategic transformation (Director).
> Each CV tells ONE coherent story, not a scattered list of achievements.

**Core Principles**:
- Evidence over assumptions
- Adaptation is emphasis, not fabrication
- Learning compounds
- You are more than your resume

See [.system/philosophy.md](.system/philosophy.md) for complete philosophy.

---

## Next Steps for Recipients

1. **Read** [README.md](README.md) to understand the system
2. **Follow** [GETTING-STARTED.md](GETTING-STARTED.md) for installation
3. **Master** [PROFILE-BUILDING-GUIDE.md](PROFILE-BUILDING-GUIDE.md) for iteration
4. **Apply** to real jobs and let the learning loop begin

**Remember**: This isn't a magic wand—it's a learning system. Your first CV won't be perfect. Your 10th will be great. Your 50th will be exceptional.

Start imperfect. Iterate often. Trust the process.

---

**Package created**: 2025-01-29
**For**: Sharing Adaptive Professional Narrative System
**Status**: Ready for distribution ✅
