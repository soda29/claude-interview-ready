# /cv:apply - Start New Job Application

Create a new job application folder and begin the tailoring process.

## 🔴 CRITICAL IMPLEMENTATION RULES

### 1. Temporal Awareness (Date/Time)
**ALWAYS use the system `date` command to get the real current date.**

When implementing this command:
1. Execute `date +%Y-%m-%d` using the Bash tool
2. Use the output for folder naming and metadata dates
3. NEVER invent, assume, or hardcode dates
4. NEVER use knowledge cutoff date or session date assumptions

Example:
```bash
date +%Y-%m-%d
# Output: 2025-10-01 (or whatever the real system date is)
```

### 2. Professional Honesty (from RULES.md)
**NEVER invent data not explicitly provided in the job description.**

- ❌ Don't fabricate compensation ranges ("Expected salary: $150K-$180K" when JD says "competitive")
- ❌ Don't create team sizes, reporting structures, or other details not in JD
- ❌ Don't assume technologies, methodologies, or requirements
- ✅ State clearly: "Not provided in JD" or "Unclear from context"
- ✅ Add to research questions: "Research needed: Glassdoor, Levels.fyi"
- ✅ Use ONLY information explicitly stated in the job description

**Example of WRONG behavior:**
```yaml
compensation: "Expected: $150K-$180K"  ← INVENTED, JD only said "competitive USD"
team_size: "Likely 10-15 engineers"    ← GUESSED, not stated in JD
```

**Example of RIGHT behavior:**
```yaml
compensation:
  stated: "Competitive USD"
  range_provided: false
  research_needed: "Glassdoor, Levels.fyi for Senior Director remote consulting firms"

team_size:
  stated: "Multiple engineering teams"
  specifics: "Not provided - ask during interview"
```

## Usage
```
/cv:apply <company> <role> [--url <job-url>] [--persona <em|director|ic>] [--quick]
```

## Description
Initializes a new job application by creating the folder structure, analyzing the job description, and providing match analysis with recommendations.

## Parameters
- `company` - Company name (used in folder naming)
- `role` - Role/position identifier (used in folder naming)

## Options
- `--url <job-url>` - Automatically fetch JD from URL
- `--persona <em|director|ic>` - Force specific persona (default: auto-detect)
- `--quick` - Skip detailed analysis for speed

## Process

1. **Create Application Folder**
   ```
   applications/{company}-{role}-{date}/
   ```

2. **Capture Job Description**
   - Via URL scraping (if provided)
   - Via paste prompt (default)

3. **Analyze JD**
   - Extract keywords and requirements
   - Identify technical stack
   - Detect cultural signals
   - Map to your profile

4. **Generate Match Score**
   - Keyword alignment
   - Experience relevance
   - Skill gaps identification

5. **Recommend Strategy**
   - Which persona to use
   - Key experiences to highlight
   - Keywords to incorporate
   - Potential concerns to address

## Implementation

**🔴 CRITICAL: ALWAYS use system `date` command - NEVER invent dates**

```python
def cv_apply(company, role, url=None, persona=None, quick=False):
    # 🔴 CRITICAL: Get REAL date from system using `date +%Y-%m-%d` command
    # NEVER use hardcoded dates or assumed dates
    # ALWAYS execute: bash date +%Y-%m-%d
    date = execute_bash("date +%Y-%m-%d").strip()
    folder = f"applications/{company.lower()}-{role.lower()}-{date}"
    os.makedirs(f"{folder}/interview", exist_ok=True)

    # 🔴 CRITICAL: Load source of truth FIRST
    core_profile = load_yaml("profile/core.yaml")  # Immutable work history
    achievements = load_md("profile/narrative/achievements.md")  # Verified metrics
    master_profile = load_md("profile/master-profile.md")  # Narrative

    # Extract verified data
    work_history = core_profile["experience"]  # All companies, titles, dates
    verified_metrics = extract_metrics(achievements)  # All quantifiable claims

    # Capture JD
    if url:
        jd_text = fetch_url(url)
    else:
        jd_text = prompt("Paste the job description:")

    # Analyze JD
    analysis = analyze_jd(jd_text)

    # Match against profile (using verified data)
    match_score = calculate_match(analysis, work_history, verified_metrics)

    # Determine best persona
    if not persona:
        persona = recommend_persona(analysis, profile)

    # Generate files
    save_jd(folder, jd_text)
    save_analysis(folder, analysis)
    save_metadata(folder, company, role, match_score)

    # Provide recommendations
    return {
        "match_score": match_score,
        "persona": persona,
        "key_highlights": extract_highlights(analysis, profile),
        "gaps": identify_gaps(analysis, profile),
        "strategy": generate_strategy(analysis, profile, persona)
    }
```

## Example Usage

### Standard Application
```bash
/cv:apply stripe engineering-manager

📋 Creating application: stripe-engineering-manager-2025-01-29
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

Please paste the job description (end with ---):
> [Paste JD here]
> ---

🔍 Analyzing Job Description...

✅ Match Analysis Complete
─────────────────────────
📊 Match Score: 82%

Strengths:
• ✓ Team scaling experience (5→25 engineers)
• ✓ Distributed systems expertise
• ✓ Python proficiency
• ✓ Remote team management

Gaps:
• ⚠ No Ruby experience mentioned
• ⚠ Limited fintech domain knowledge
• ⚠ No Stripe API experience

📎 Recommended Persona: Engineering Manager
📝 Suggested Narrative: "Technical leader who builds scalable teams"

Key Experiences to Emphasize:
1. Scaling engineering org at ThirdPartyTrust
2. Post-acquisition team integration at Bitsight
3. Kubernetes migration and platform reliability
4. Building first management layer

Keywords to Incorporate:
• distributed systems (already strong)
• Add: "cross-functional collaboration"
• Add: "stakeholder management"
• Consider mentioning any payments/financial experience

📁 Application folder created: applications/stripe-engineering-manager-2025-01-29/
📄 Files generated:
  • jd-original.md
  • jd-analysis.yaml
  • metadata.yaml

Next step: Run /cv:tailor to optimize your CV for this role
```

### Quick Application with URL
```bash
/cv:apply datadog senior-backend --url https://careers.datadog.com/detail/5819204 --quick

⚡ Quick Apply Mode
━━━━━━━━━━━━━━━━━━
Fetching JD from URL...
Analyzing requirements...

✅ Quick Analysis: 75% match
Persona: Backend Engineer
Folder: applications/datadog-senior-backend-2025-01-29/

Run /cv:tailor when ready to customize CV
```

### Forced Persona
```bash
/cv:apply netflix engineering-manager --persona director

⚠️ Using Director persona as requested
  (Auto-detect suggested: Engineering Manager)

[Continues with Director-focused analysis...]
```

## Generated Files

### metadata.yaml
```yaml
application:
  company: Stripe
  position: Engineering Manager
  status: tailoring
  match_score: 82
  persona: em

match_analysis:
  strengths: [...]
  gaps: [...]
  keywords_matched: [...]
```

### jd-analysis.yaml
```yaml
requirements:
  must_have: [...]
  nice_to_have: [...]

keywords:
  technical: [...]
  leadership: [...]

cultural_signals: [...]
```

## Integrated Panel Review

After generating initial CV from template, `/cv:apply` now includes **automatic panel review** to ensure quality and authenticity.

### Panel Review Integration Steps

**Step 1: Initial CV Generation**
- Generate `cv-source.typ` from appropriate persona template
- Apply basic JD-specific customizations (keywords, narrative)

**Step 2: Automatic Panel Review** (NEW)
- Execute `/cv:panel-review {folder}` automatically
- Analyze CV against four categories:
  1. **Honesty** (authenticity, verifiable claims)
  2. **Format** (hybrid structure, bullet count, no bold labels)
  3. **Impact** (metrics-first, complete stories, differentiation)
  4. **Scannability** (cognitive load, visual clarity)

**Step 3: Present Review Results**
```
🔍 Business Panel Review Complete
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

Overall Compliance: 78% (Good, needs minor improvements)

Category Scores:
• Honesty (Authenticity): 95% ✅
• Format (Structure): 65% ⚠️
• Impact (Remarkability): 80% ✅
• Scannability (Clarity): 72% ⚠️

Top 3 Recommendations:
1. MEDIUM: Reduce bullets to 3-4 per role (currently 6 in Toptal role)
2. LOW: Remove bold labels (found in 2 roles)
3. LOW: Add bilingual capability to summary (differentiation)

📄 Full report: applications/{folder}/panel-review.md
```

**Step 4: User Interaction Prompt**
```
What would you like to do?
1. Review full panel report
2. View recommended rewrites (before/after examples)
3. Apply automatic fixes (format issues only)
4. Iterate manually and re-review
5. Skip review and continue (not recommended)
```

**Step 5: Iteration Loop** (if user chooses options 1-4)
- Allow user to review, edit, and validate
- Re-run panel review after changes
- Continue until compliance ≥80% or user confirms satisfaction

**Step 6: Mark Ready**
- Update `metadata.yaml` with panel review results:
  ```yaml
  panel_review:
    date: "2025-10-11"
    compliance_score: 85
    honesty_score: 100
    format_score: 78
    impact_score: 88
    scannability_score: 84
    status: "approved"
    iterations: 2
  ```

### Enhanced Application Status Flow

**Before Panel Review Integration**:
```
tailoring → ready → applied → phone-screen → ...
```

**After Panel Review Integration**:
```
tailoring → panel-review → iterating → approved → ready → applied → ...
          ↑______________|
          (loop until ≥80% compliance or user override)
```

### User Override Option

If user wants to skip panel review:
```bash
/cv:apply stripe em --skip-review
```

**Warning displayed**:
```
⚠️ Warning: Skipping panel review
This CV has not been validated against business panel standards.
Recommend running `/cv:panel-review stripe-em-2025-10-11` before applying.

Proceeding without review...
```

### Benefits of Integration

1. **Quality Assurance**: Every CV reviewed before submission
2. **Consistency**: All CVs follow expert-validated format
3. **Learning**: Panel feedback improves understanding over time
4. **Confidence**: Know your CV meets professional standards
5. **Efficiency**: Automatic validation reduces manual review time

---

## Next Steps
After `/cv:apply` with integrated panel review:
1. Review match analysis and panel review recommendations
2. Iterate on CV if compliance <80% (recommended)
3. Run `/cv:compile` to generate PDF when satisfied
4. Use `/cv:track` to update status after applying

## Notes
- Each application gets a unique folder with date stamp
- All analysis is saved for future learning
- Match scores help prioritize which roles to pursue
- Gap analysis helps identify skills to develop or address in cover letter