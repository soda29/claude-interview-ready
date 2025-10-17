# /cv:tailor - Optimize CV for Specific Role

Intelligently adapt your CV to match a specific job description while maintaining authenticity and following Business Panel guidelines for format and impact.

## 🔴 CRITICAL: Business Panel Guidelines

**MUST follow these rules from `.system/panel-synthesis-rules.md`:**

### Format Rules (Non-Negotiable)
1. **Hybrid Format**: Each role = 2-3 line paragraph + 3-4 bullets MAX
2. **NO Bold Labels**: Never use `**Achievement:**`, `**Impact:**`, etc. in bullets
3. **Metrics First**: Lead paragraphs and bullets with quantifiable results
4. **Clean Structure**: Executive Summary → Experience → Earlier Experience → (Optional) Minimal Competencies

### Content Rules (Authenticity)
5. **NO Bloated Sections**: Do NOT generate:
   - "Strategic Impact & Business Value" sections
   - "Leadership Competencies & Technical Expertise" with 7+ categories
   - "Quantifiable Business Impact" (metrics already in roles)
6. **Complete Stories**: Each bullet must have [Metric] → [Action] → [Business Impact]
7. **Remarkable Focus**: Highlight unique differentiators (bilingual, M&A, remote leadership)

### Quality Standards
8. **Scannability**: CV must be scannable in ≤30 seconds
9. **Page Limit**: Target 1.5-2 pages maximum
10. **Zero Redundancy**: Never state same achievement in multiple places

## Usage
```
/cv:tailor [--aggressive] [--conservative] [--ats] [--preview]
```

## Description
Analyzes the job description and optimizes your CV by reordering experiences, adjusting language, incorporating keywords, and crafting a role-specific narrative while enforcing Business Panel quality standards.

## Options
- `--aggressive` - Maximum keyword optimization and adaptation
- `--conservative` - Minimal changes, preserve original voice
- `--ats` - Optimize specifically for ATS parsing
- `--preview` - Show changes before applying

## Process

1. **Load Context**
   - Current application's JD analysis
   - Your profile
   - Selected persona template

2. **Keyword Optimization**
   - Identify missing critical keywords
   - Find natural incorporation points
   - Maintain keyword density without stuffing

3. **Experience Reordering**
   - Rank experiences by relevance
   - Adjust bullet points per role
   - Emphasize matching achievements

4. **Language Adaptation**
   - Match tone (formal/casual)
   - Mirror terminology
   - Align with company culture

5. **Narrative Crafting**
   - Create cohesive story
   - Align with role level
   - Support with evidence

## Implementation

```python
def cv_tailor(aggressive=False, conservative=False, ats=False):
    # Load application context
    app_folder = get_current_application()
    jd_analysis = load_analysis(app_folder)
    profile = load_profile()
    persona = get_persona(app_folder)

    # Determine optimization level
    if aggressive:
        optimization_level = 0.9  # 90% keyword match target
    elif conservative:
        optimization_level = 0.5  # 50% adaptation
    else:
        optimization_level = 0.7  # Balanced

    # Build tailored content following Panel Guidelines
    tailored_cv = {
        "summary": craft_summary(profile, jd_analysis, persona),
        "experience": reorder_experiences(profile, jd_analysis),
        "skills": optimize_skills(profile, jd_analysis),
        "achievements": select_achievements(profile, jd_analysis)
    }

    # ✅ PANEL VALIDATION: Apply format rules during generation
    tailored_cv = enforce_panel_guidelines(tailored_cv):
        # 1. Ensure hybrid format (paragraph + bullets)
        # 2. Remove any bold labels from bullets
        # 3. Limit bullets to 3-4 per role
        # 4. Ensure metrics lead paragraphs and bullets
        # 5. Validate complete story format: [Metric] → [Action] → [Impact]

    # Keyword incorporation
    keywords_to_add = identify_missing_keywords(jd_analysis, tailored_cv)
    tailored_cv = incorporate_keywords(tailored_cv, keywords_to_add, optimization_level)

    # ATS optimization if requested
    if ats:
        tailored_cv = optimize_for_ats(tailored_cv)

    # Generate Typst source from UPDATED templates
    generate_typst(app_folder, tailored_cv, persona)

    # ⚠️ DO NOT generate bloated sections:
    # - NO "Strategic Impact & Business Value"
    # - NO "Leadership Competencies" with 7+ categories
    # - NO "Quantifiable Business Impact" (redundant)

    # 🔴 CRITICAL: Format validation before finalizing
    validate_typst_format(app_folder + "/cv-source.typ"):
        # 1. Check for problematic characters that break Typst compilation
        # 2. Replace em dashes (—) with colons (:) or regular text
        # 3. Replace en dashes (–) in dates with regular hyphens (-)
        # 4. Avoid using < or > symbols (use "under" or "over" instead)
        # 5. Check for unclosed brackets or delimiters
        # 6. Test compilation with `typst compile cv-source.typ cv-final.pdf`

    return match_report(tailored_cv, jd_analysis)
```

### Panel Guideline Enforcement

**During CV Generation:**
1. **Read** panel rules from `.system/panel-synthesis-rules.md`
2. **Validate** each role section:
   - Has opening paragraph (2-3 lines)
   - Has 3-4 bullets maximum
   - No bold labels in bullets
   - Metrics lead each section
3. **Block** generation of bloated sections
4. **Report** any violations before finalizing

**Quality Checklist Before Saving:**
- [ ] All roles use hybrid format
- [ ] No bold labels anywhere
- [ ] 3-4 bullets per role (not 5, not 6)
- [ ] Metrics visible in first sentence of paragraphs
- [ ] No redundant sections generated
- [ ] Bilingual capability prominent (if relevant)
- [ ] CV length ≤2 pages
- [ ] Scannability ≤30 seconds

## Example Usage

### Standard Tailoring
```bash
/cv:tailor

🎯 Tailoring CV for Stripe - Engineering Manager
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

📊 Current Match: 72% → Target: 85%

🔄 Optimizations Applied:
─────────────────────────
✅ Summary rewritten to emphasize team building
✅ Reordered experiences (payments work now first)
✅ Added 12 keywords naturally:
   • "cross-functional" → added to TPT experience
   • "stakeholder management" → added to Bitsight role
   • "agile delivery" → incorporated in achievements

📝 Experience Adjustments:
─────────────────────────
Before:
1. Director of Engineering, Bitsight
2. VP Engineering, ThirdPartyTrust
3. Senior Engineer, Previous

After:
1. Engineering Leader, Bitsight (payments platform team)
2. VP Engineering, ThirdPartyTrust (team scaling focus)
3. [Previous role minimized]

🎨 Tone Adjustments:
─────────────────────
• Shifted from "organizational scope" to "team impact"
• Replaced "strategic initiatives" with "technical leadership"
• Emphasized collaboration over hierarchy

📈 New Match Score: 85%
────────────────────────
Keywords: 42/48 matched
Experience relevance: 90%
Cultural fit: 88%

✅ CV tailored successfully!
📄 Generated: cv-source.typ
📋 Run /cv:compile to generate PDF
```

### Aggressive Optimization
```bash
/cv:tailor --aggressive

⚡ Aggressive Optimization Mode
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
Target: 95% keyword match

⚠️ High optimization may reduce authenticity
Continue? (y/n): y

Applying maximum adaptations...
• Incorporating 95% of JD language
• Restructuring all descriptions
• Adding keyword variations

✅ Match Score: 94%
Note: Review carefully to ensure authenticity
```

### ATS Optimization
```bash
/cv:tailor --ats

🤖 ATS Optimization Mode
━━━━━━━━━━━━━━━━━━━━━━
Simplifying format for parsers...

Changes applied:
• Removed special characters
• Simplified section headers
• Standard date formats
• Spelled out abbreviations
• Added keyword variations

✅ ATS-optimized version created
```

## Tailoring Strategies

### Engineering Manager Focus
```yaml
narrative: "Team builder and technical leader"
emphasize:
  - People development
  - Process improvements
  - Technical mentorship
  - Delivery excellence
minimize:
  - Individual contributions
  - Strategic planning
reframe:
  - "Led organization" → "Built high-performing team"
  - "Strategic initiative" → "Team-driven innovation"
```

### Director Focus
```yaml
narrative: "Organizational architect"
emphasize:
  - Strategic vision
  - Stakeholder management
  - Budget ownership
  - Transformation
minimize:
  - Day-to-day coding
  - Individual contributions
```

### Backend Engineer Focus
```yaml
narrative: "Technical expert with leadership experience"
emphasize:
  - Technical depth
  - Architecture decisions
  - Code contributions
  - Problem solving
reframe:
  - "Managed team" → "Technical leadership"
  - "Organizational scope" → "System-wide impact"
```

## Generated Output

Creates `cv-source.typ` with:
- Tailored summary
- Reordered experiences
- Optimized descriptions
- Keyword integration
- Role-appropriate emphasis

## Match Report

After tailoring, you receive:
```
Match Analysis:
━━━━━━━━━━━━━
Keywords:        42/48 (87%)
Requirements:    8/10 (80%)
Nice-to-haves:   5/8 (62%)
Overall:         85%

Missing keywords (consider adding if authentic):
- Ruby (no experience - address in cover letter)
- Stripe API (no direct experience)

Strong matches:
✓ Distributed systems
✓ Team scaling
✓ Platform engineering
✓ Remote management
```

## Best Practices

1. **Review changes** - Ensure all adaptations remain truthful
2. **Preserve voice** - Don't lose your authentic communication style
3. **Check readability** - Keywords shouldn't disrupt flow
4. **Version control** - Keep original for comparison
5. **Test ATS** - Use online ATS checkers for validation

## Next Steps
After `/cv:tailor`:
1. Review generated `cv-source.typ`
2. Run `/cv:compile` to create PDF
3. Do final review of PDF
4. Submit application
5. Run `/cv:track` to update status