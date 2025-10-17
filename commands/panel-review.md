# /cv:panel-review - Business Panel CV Validation

**Purpose**: Execute comprehensive business panel review of CV for honesty (authenticity) and formatting (clarity/impact) based on expert synthesis rules.

**Trigger**: `/cv:panel-review [application-folder]` or automatic execution during `/cv:apply` workflow

---

## Command Behavior

### 1. Locate CV Source
- **Input**: Application folder name (e.g., `coderoad-director-2025-10-11`)
- **Find**: `applications/{folder}/cv-source.typ` file
- **Validate**: File exists and is readable
- **Fallback**: If no argument, prompt user to select from available applications

### 2. Parse CV Content
Extract structured data from Typst source:
- Professional summary
- Each role section (company, title, dates, paragraph, bullets)
- Skills sections
- Education section

**Parsing Strategy**:
- Identify role blocks by pattern: `#job(...)` or similar Typst structure
- Extract paragraph text (first non-bullet content after role header)
- Extract bullets (lines starting with `•`, `-`, or bullet markers)
- Count bullets per role
- Identify bold labels within bullets (e.g., `*Achievement:*`, `*Impact:*`)

### 3. Execute Panel Review

Review CV against four validation categories from `.system/panel-synthesis-rules.md`:

#### A. Honesty Validation (Authenticity Check)
**Reference**: `profile/master-profile.md` and `profile/narrative/achievements.md`

**Check**:
- [ ] All metrics are verifiable against profile
- [ ] Scope claims match documented experience (team sizes, budget, timeline)
- [ ] Achievements are accurately attributed (owned vs team vs company)
- [ ] No exaggeration of impact or responsibility
- [ ] Gaps are framed proactively, not hidden

**Report**:
- ✅ **Authentic claims**: List achievements that match profile exactly
- ⚠️ **Unverifiable claims**: Metrics or achievements not found in profile (ask user to confirm)
- ❌ **Exaggerations detected**: Scope or impact beyond documented experience
- 📋 **Gaps identified**: Career transitions or time gaps not addressed

**Example Output**:
```
## Honesty Validation Results

✅ Authentic Claims (5):
- "25-engineer team" matches profile (Bitsight acquisition: 5→25 growth)
- "<12 months integration" matches profile (September 2022 start, August 2023 completion)
- "80% error reduction" matches achievements.md (STAR story #3)

⚠️ Unverifiable Claims (2):
- "60% user adoption" - not found in profile, please confirm source
- "$2M cost savings" - not documented in achievements, verify accuracy

❌ Exaggerations Detected (0):
No exaggerations found.

📋 Gaps Identified (1):
- Consulting gap (2020-2022) not addressed in summary—recommend proactive framing
```

---

#### B. Format Validation (Structure & Clarity)
**Reference**: Panel synthesis rules for hybrid format

**Check**:
- [ ] Each role uses hybrid format (paragraph + bullets)
- [ ] Opening paragraph is 2-3 lines maximum
- [ ] 3-4 bullets maximum per role (count bullets)
- [ ] No bold labels within bullets (scan for `*Label:*` or `**Label:**`)
- [ ] Consistent structure across all roles

**Report**:
- ✅ **Format compliance**: Roles following hybrid format correctly
- ❌ **Format violations**: Specific issues per role
- 🔧 **Suggested fixes**: How to correct each violation

**Example Output**:
```
## Format Validation Results

✅ Format Compliance (1 role):
- Bitsight role: Paragraph (3 lines) + 4 bullets, no bold labels ✓

❌ Format Violations (2 roles):
- Toptal role: 6 bullets (exceeds 4 max) + bold labels detected
  Violation 1: Too many bullets (6 found, 4 max)
  Violation 2: Bold label "*Achievement:*" in bullet 2
  Violation 3: Bold label "*Impact:*" in bullet 5

- Freelance role: No paragraph, bullets only
  Violation 1: Missing opening paragraph (needs 2-3 line context)

🔧 Suggested Fixes:
- Toptal: Remove or merge bullets 5-6, delete bold labels
- Freelance: Add opening paragraph with scope and metrics
```

---

#### C. Impact Validation (Remarkability & Story Quality)
**Reference**: Panel rules on metrics-first, complete stories, differentiation

**Check**:
- [ ] Metrics lead paragraphs and bullets
- [ ] Each bullet tells complete story: [Metric] → [Action] → [Business Impact]
- [ ] Unique differentiators are prominent (bilingual, M&A, remote)
- [ ] Achievements pass "memorable after 20 CVs" test
- [ ] Focus is on outcomes, not activities

**Report**:
- 🎯 **Strong bullets**: Examples of remarkable, complete stories
- ⚠️ **Weak bullets**: Missing metric, action, or impact
- 💡 **Improvement suggestions**: How to make bullets more remarkable

**Example Output**:
```
## Impact Validation Results

🎯 Strong Bullets (3):
- "80% error reduction through quality frameworks—enabled enterprise sales"
  ✓ Metric (80%), Action (quality frameworks), Impact (enterprise sales)

- "Led 25-engineer M&A integration in <12 months with zero service disruption"
  ✓ Scope (25-engineer), Speed (<12 months), Quality (zero disruption)

⚠️ Weak Bullets (2):
- "Managed engineering team and coordinated cross-functional projects"
  Missing: Metric (how many? what outcome?), Impact (what did this enable?)
  Suggestion: "[X]-person team coordination enabling [outcome/capability]"

- "Implemented CI/CD pipeline for faster deployments"
  Missing: Metric (how much faster?), Business Impact (why does speed matter?)
  Suggestion: "[X]% deployment speed increase through CI/CD—enabled [capability]"

💡 Differentiators Status:
✅ Bilingual: Mentioned in skills section
❌ Bilingual prominence: Not in title or summary (panel recommendation)
✅ M&A experience: Featured prominently in Bitsight role
✅ Remote leadership: Mentioned in Bitsight paragraph
```

---

#### D. Scannability Validation (Cognitive Load)
**Reference**: Doumont's clarity principles

**Check**:
- [ ] CV can be scanned in 30 seconds by tired executive
- [ ] Visual hierarchy is clear (titles, dates, paragraphs, bullets)
- [ ] No clutter or unnecessary elements
- [ ] Metrics are immediately visible
- [ ] Sentence structure is simple and direct

**Report**:
- ⚡ **Scan speed**: Estimated time to understand key achievements
- 🎨 **Visual clarity**: Structure and hierarchy assessment
- 🧹 **Clutter identified**: Unnecessary elements to remove

**Example Output**:
```
## Scannability Validation Results

⚡ Scan Speed: ~45 seconds (target: 30 seconds)
Issue: Too many bullets in some roles dilutes focus

🎨 Visual Clarity: Good
✓ Clear role headers with title, company, dates
✓ Consistent paragraph + bullet structure (mostly)
✓ Metrics stand out in paragraphs

🧹 Clutter Identified (3 items):
1. Bold labels in bullets (Toptal role) - remove for cleaner scan
2. Redundant bullets (bullets 5-6 in Toptal) - merge or delete
3. Skills section: Too detailed - consider condensing
```

---

### 4. Generate Panel Synthesis Report

Combine all validation results into comprehensive report with:
- **Executive Summary**: Overall compliance score and key issues
- **Detailed Findings**: All four validation categories
- **Prioritized Recommendations**: Top 3-5 fixes ordered by impact
- **Rewritten Examples**: Show before/after for weak sections

**Report Structure**:
```markdown
# Business Panel Review: [Application Name]

**CV File**: applications/{folder}/cv-source.typ
**Review Date**: {current date}
**Overall Compliance**: {percentage}% ({category scores})

---

## Executive Summary

{2-3 sentence overview of CV strengths and key issues}

**Compliance Scores**:
- Honesty (Authenticity): {score}/100
- Format (Structure): {score}/100
- Impact (Remarkability): {score}/100
- Scannability (Clarity): {score}/100

**Top 3 Recommendations**:
1. {Highest impact fix}
2. {Second priority}
3. {Third priority}

---

## Detailed Findings

### 1. Honesty Validation
{Results from section A}

### 2. Format Validation
{Results from section B}

### 3. Impact Validation
{Results from section C}

### 4. Scannability Validation
{Results from section D}

---

## Recommended Rewrites

### [Role Name] - Current Version
{Extract current role section}

### [Role Name] - Panel-Approved Version
{Rewrite following all panel rules}

**Changes Made**:
- {List specific improvements}
- {Character count: before → after}

---

## Implementation Checklist

- [ ] Fix honesty issues (verify unverifiable claims)
- [ ] Apply format fixes (remove bold labels, reduce bullets)
- [ ] Strengthen weak bullets (add metrics and impact)
- [ ] Improve scannability (simplify, declutter)
- [ ] Highlight differentiators (bilingual, M&A, remote)
- [ ] Frame gaps proactively (consulting transition)
- [ ] Re-run `/cv:panel-review` to validate fixes

---

## Panel Notes

**Drucker**: {Outcome-focused feedback}
**Collins**: {Disciplined focus feedback}
**Doumont**: {Clarity and cognitive load feedback}
**Godin**: {Remarkability and differentiation feedback}
```

---

### 5. Save Report

Write panel review report to:
- **File**: `applications/{folder}/panel-review.md`
- **Update**: `metadata.yaml` with review date and compliance score

**Metadata Update**:
```yaml
panel_review:
  date: "2025-10-11"
  compliance_score: 78
  honesty_score: 95
  format_score: 65
  impact_score: 80
  scannability_score: 72
  issues_found: 8
  critical_issues: 2
  recommendations_count: 5
```

---

## User Interaction

### After Report Generation
1. **Display Summary**: Show executive summary in terminal
2. **Prompt User**:
   - Option 1: "Review full report" → display complete findings
   - Option 2: "View recommended rewrites" → show before/after examples
   - Option 3: "Apply fixes automatically" → use Edit tool to fix format issues
   - Option 4: "Exit" → save report and return

### Auto-Fix Capability
If user selects "Apply fixes automatically":
- Remove bold labels (safe to automate)
- Format bullets consistently (safe to automate)
- **Do NOT** auto-fix content issues (metrics, achievements)—require user review

---

## Integration with Other Commands

### Called by `/cv:apply`
After initial CV generation from template:
1. Generate `cv-source.typ` from template
2. Run `/cv:panel-review` automatically
3. Display compliance score and top 3 recommendations
4. Prompt user: "Review and iterate before marking ready?"

### Called by `/cv:tailor`
After tailoring CV for specific JD:
1. Apply keyword and narrative optimizations
2. Run `/cv:panel-review` to ensure changes maintain quality
3. Report any regressions (e.g., added too many bullets)

### Called Manually
User can run anytime to validate CV changes:
```bash
/cv:panel-review coderoad-director-2025-10-11
```

---

## Examples

### Example 1: High Compliance CV
```
Executive Summary:
Your CV demonstrates strong authenticity and impact. Minor format improvements
will enhance scannability significantly.

Compliance Scores:
- Honesty: 100/100 ✅
- Format: 85/100 ⚠️ (bold labels in 1 role)
- Impact: 90/100 ✅
- Scannability: 88/100 ✅

Top 3 Recommendations:
1. Remove bold labels in Toptal role (5-min fix, +10% scannability)
2. Merge bullets 5-6 in Toptal role (focus improvement)
3. Add bilingual capability to professional summary (differentiation)
```

### Example 2: Needs Improvement
```
Executive Summary:
CV has strong achievements but formatting issues dilute impact. Recommend
restructuring bullets and adding metrics for clarity.

Compliance Scores:
- Honesty: 92/100 ✅ (2 unverifiable claims)
- Format: 55/100 ❌ (6 bullets/role, bold labels)
- Impact: 70/100 ⚠️ (weak bullets missing metrics)
- Scannability: 60/100 ⚠️ (clutter, cognitive load)

Top 3 Recommendations:
1. CRITICAL: Reduce bullets to 3-4 per role (focus and readability)
2. HIGH: Remove all bold labels (clutter reduction)
3. MEDIUM: Add metrics to weak bullets (impact and credibility)
```

---

## Error Handling

**CV file not found**:
```
❌ Error: CV source file not found at applications/{folder}/cv-source.typ

Suggestion: Run `/cv:tailor {folder}` to generate CV source first.
```

**Profile missing**:
```
⚠️ Warning: Cannot validate honesty without profile data.

Profile file not found: profile/master-profile.md

Recommendation: Run `/cv:setup` to create profile, then re-run panel review.
```

**Malformed Typst syntax**:
```
⚠️ Warning: CV source has syntax errors, review may be incomplete.

Typst parsing failed at line 45. Fix syntax and re-run panel review.
```

---

## Implementation Notes

### Parsing Typst Files
- Use regex to extract role blocks: `#job\\(.*?\\)\\{(.*?)\\}` (multiline)
- Extract paragraphs: First text block after role header, before bullets
- Extract bullets: Lines starting with `•`, `-`, or `#list(` items
- Detect bold labels: `\\*[A-Z][a-z]+:\\*` or similar patterns

### Scoring Algorithm
**Honesty Score**:
- Start at 100
- -5 per unverifiable claim (⚠️)
- -15 per exaggeration detected (❌)
- -10 per gap not addressed (📋)

**Format Score**:
- Start at 100
- -10 per role without hybrid format
- -5 per bullet over 4-bullet limit
- -8 per bold label detected
- -5 if paragraph exceeds 3 lines

**Impact Score**:
- Start at 100
- +10 per strong bullet (complete story)
- -10 per weak bullet (missing element)
- +5 if differentiators prominent
- -5 if differentiators buried

**Scannability Score**:
- Start at 100
- +20 if scan time ≤30 seconds
- -10 per clutter item identified
- -5 if visual hierarchy unclear
- -10 if sentence structure complex

**Overall Compliance**:
- Average of four category scores
- Weight: Honesty (30%), Format (25%), Impact (25%), Scannability (20%)

---

## Success Criteria

User receives:
1. **Clear Feedback**: Understand exactly what needs fixing
2. **Prioritized Actions**: Know which fixes have highest impact
3. **Examples**: See before/after rewrites following panel rules
4. **Validation**: Confidence that CV meets expert standards
5. **Iteration Support**: Easy to fix and re-validate

CV achieves:
- 90%+ overall compliance (excellent)
- 80%+ in all categories (good)
- 100% honesty score (non-negotiable)
- Clear differentiation (bilingual, M&A, remote)
- Scannability ≤30 seconds (executive-ready)
