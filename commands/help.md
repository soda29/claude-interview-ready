# /cv:help - CV Management System Help

Display help and usage information for the CV management system.

## Usage
```
/cv:help [command]
```

## Description
Shows comprehensive help for the CV management system, including available commands, workflows, and best practices.

## Quick Reference

### Core Commands
| Command | Purpose | When to Use |
|---------|---------|-------------|
| `/cv:setup` | Initial profile configuration | First time setup or major updates |
| `/cv:apply` | Start new application | Found a job opportunity |
| `/cv:tailor` | Optimize CV for role | After creating application |
| `/cv:compile` | Generate PDF | Ready to submit |
| `/cv:interview` | Interview preparation | Interview scheduled |

### Tracking Commands
| Command | Purpose | When to Use |
|---------|---------|-------------|
| `/cv:track` | Update application status | Status changes |
| `/cv:list` | View all applications | Daily review |
| `/cv:stats` | Analytics and metrics | Weekly analysis |
| `/cv:learn` | Post-mortem analysis | After rejection/completion |

## Complete Workflow

```mermaid
graph LR
    A[cv:setup] -->|One time| B[Profile Created]
    B --> C[cv:apply]
    C --> D[cv:tailor]
    D --> E[cv:compile]
    E --> F[Submit]
    F --> G[cv:track]
    G --> H{Interview?}
    H -->|Yes| I[cv:interview]
    H -->|No| J[cv:learn]
    I --> K[Interview]
    K --> L{Outcome}
    L -->|Offer| M[Accept/Decline]
    L -->|Rejected| J
    J --> N[Update Profile]
    N --> C
```

## Standard Application Flow

### 1. First Time Setup
```bash
/cv:setup
# 30-45 minute guided conversation
# Creates complete profile
# Generates templates
```

### 2. New Application
```bash
/cv:apply stripe engineering-manager
# Creates application folder
# Analyzes job description
# Provides match score
```

### 3. Tailor Your CV
```bash
/cv:tailor
# Optimizes for specific JD
# Incorporates keywords
# Adjusts narrative
```

### 4. Generate PDF
```bash
/cv:compile
# Creates professional PDF
# Optional: ATS version
```

### 5. Track Progress
```bash
/cv:track stripe applied
# Updates status
# Maintains history
```

### 6. Prepare for Interview
```bash
/cv:interview
# Generates questions
# Maps STAR stories
# Company research
```

### 7. Learn from Experience
```bash
/cv:learn stripe
# Captures what worked
# Identifies improvements
# Updates profile
```

## Command Details

### Setup Commands
```bash
/cv:setup                    # Full setup
/cv:setup --quick           # 15-minute version
/cv:setup --update          # Update existing
/cv:setup --section technical # Update specific section
```

### Application Commands
```bash
/cv:apply company role                # Standard
/cv:apply company role --url [link]   # Auto-fetch JD
/cv:apply company role --persona em   # Force persona
/cv:apply company role --quick        # Skip analysis
```

### Optimization Commands
```bash
/cv:tailor                  # Standard optimization
/cv:tailor --aggressive     # Maximum keyword match
/cv:tailor --conservative   # Minimal changes
/cv:tailor --ats           # ATS-specific
```

### Compilation Commands
```bash
/cv:compile                      # Standard PDF
/cv:compile --ats               # ATS-optimized
/cv:compile --format html       # HTML version
/cv:compile --no-color          # B&W for print
```

### Tracking Commands
```bash
/cv:track company status                           # Update status
/cv:track company status --date 2025-01-29        # Specific date
/cv:track company status --notes "Had call"       # Add notes
/cv:track company offer --notes "185k base"       # Track offer
```

### Analysis Commands
```bash
/cv:stats                    # Last 30 days
/cv:stats --period all      # All time
/cv:stats --by role         # Group by role
/cv:stats --export          # Export to CSV
```

## System Philosophy

### Core Principles

1. **Know Me Honestly**
   - Deep understanding of your real experience
   - Capture context, not just facts
   - Understand motivations and preferences

2. **Strategic Authenticity**
   - Never lie, but emphasize different truths
   - Same experience, different framing
   - Adapt narrative to audience

3. **Continuous Learning**
   - Every application teaches something
   - Track what works and what doesn't
   - Evolve strategy based on data

### Three Personas

**Engineering Manager**
- Focus: Team building and leadership
- Narrative: "Leader who builds exceptional teams"
- Emphasize: People, process, collaboration

**Director of Engineering**
- Focus: Strategy and scale
- Narrative: "Strategist who scales organizations"
- Emphasize: Vision, transformation, business alignment

**Backend Engineer**
- Focus: Technical excellence
- Narrative: "Problem solver with product vision"
- Emphasize: Technical depth, architecture, code

## Best Practices

### Do's ✅
- Complete thorough setup - invest the time
- Track everything - data drives improvement
- Apply strategically - quality over quantity
- Learn from rejections - they're valuable data
- Maintain pipeline - 5-10 active applications

### Don'ts ❌
- Rush the setup - foundation matters
- Ignore rejections - learning opportunities
- Over-optimize - maintain authenticity
- Apply blindly - target >75% match
- Forget follow-ups - persistence matters

## Tips for Success

### Application Strategy
```
Optimal Pipeline:
• 5-10 active applications
• Mix of "reach" and "match" roles
• Apply Tuesday-Thursday
• Morning submissions get faster response
• Follow up after 7 days
```

### Interview Success
```
Preparation Keys:
• Practice STAR stories out loud
• Research interviewers on LinkedIn
• Prepare 10 questions to ask
• Review company's recent news
• Mock interview if possible
```

### Negotiation Readiness
```
When Offers Come:
• Know your worth (research salaries)
• Consider total compensation
• Negotiate respectfully
• Get offers in writing
• Use multiple offers as leverage
```

## Troubleshooting

### Common Issues

**"No responses to applications"**
- Check match scores (aim >75%)
- Review keyword optimization
- Consider different roles/companies
- Ensure ATS compatibility

**"Failing at interview stage"**
- More interview prep needed
- Practice STAR stories
- Research company deeper
- Get mock interview practice

**"Profile doesn't capture me"**
- Run `/cv:setup --update`
- Be more specific in responses
- Add recent achievements
- Include soft skills and culture

## File Structure

```
CVs/
├── .system/              # System documentation
├── profile/              # Your complete profile
├── templates/            # CV templates (Typst)
└── applications/         # Individual applications
    └── company-role-date/
        ├── metadata.yaml      # Tracking info
        ├── jd-original.md    # Job description
        ├── jd-analysis.yaml  # Analysis
        ├── cv-source.typ     # Tailored CV
        ├── cv-final.pdf      # Generated PDF
        └── interview/        # Prep materials
```

## Getting More Help

### Specific Command Help
```bash
/cv:help setup      # Detailed setup help
/cv:help apply      # Application help
/cv:help tailor     # Tailoring help
# etc...
```

### View Documentation
```bash
cat .system/README.md           # Full documentation
cat .system/philosophy.md       # System philosophy
cat .system/commands.md         # Command reference
```

### Quick Start
```bash
# Minimal setup to get started
/cv:setup --quick
/cv:apply company role
/cv:tailor
/cv:compile
```

## Version & Updates

Current Version: 1.0.0
Last Updated: 2025-01-29

The system continuously improves based on:
- User feedback
- Success patterns
- Market changes
- New best practices

Remember: The goal isn't just to get any job, but to find the right match where your authentic self aligns with what they need.