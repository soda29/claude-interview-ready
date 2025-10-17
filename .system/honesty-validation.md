# Honesty Validation Protocol

## 🔴 CRITICAL: Source of Truth Hierarchy

### 1. Primary Source: `profile/core.yaml`
**Contains**: Immutable, structured, verified data
- All companies worked for (with exact names and spelling)
- All job titles (exact wording)
- All employment dates (start and end)
- All team sizes, locations, types (full-time, consulting)

**Usage**: Read this FIRST before generating any CV content

**Company Name Validation**:
- ✅ "Bitsight" (NOT BitSight, NOT Bit-Sight)
- ✅ "ThirdPartyTrust" (NOT Third Party Trust, NOT 3PT)
- ✅ "beetoken" (lowercase)
- ✅ Always verify spelling against core.yaml before using

### 2. Secondary Source: `profile/narrative/achievements.md`
**Contains**: Verified, quantifiable metrics and accomplishments
- All numerical claims (5→25 engineers, 80% reduction, etc.)
- STAR format stories with measurable outcomes
- Business impact data (cost savings, timeline improvements)

**Usage**: Reference for all metrics and achievement claims

### 3. Tertiary Source: `profile/master-profile.md`
**Contains**: Narrative, philosophy, communication style
- One-liners, elevator pitches
- Leadership philosophy
- Interview preparation templates

**Usage**: For tone, emphasis, narrative arc - NOT for facts

---

## ✅ Validation Checklist

### Before Generating ANY CV Content

**Step 1: Load Sources in Order**
```
1. Read profile/core.yaml completely (DO THIS FIRST)
2. Read profile/narrative/achievements.md (for metrics)
3. Read profile/master-profile.md (for narrative)
```

**Step 2: Extract Verified Data**
- [ ] List all companies from core.yaml `experience[]` array
- [ ] List all titles from core.yaml
- [ ] List all date ranges from core.yaml
- [ ] List all metrics from achievements.md

**Step 3: Validate Every Claim in Generated CV**
- [ ] Every company name exists in core.yaml
- [ ] Every title exists in core.yaml
- [ ] Every date range matches core.yaml EXACTLY
- [ ] Every metric exists in achievements.md
- [ ] No companies invented or assumed
- [ ] No dates rounded or approximated
- [ ] No titles upgraded or modified

---

## 🚨 Red Flags - STOP IMMEDIATELY

### Company Name Issues
- ❌ Company not listed in core.yaml → STOP, ask user
- ❌ "Toptal", "Upwork", "Independent" (unless in core.yaml) → STOP
- ❌ Combining companies with "/" (unless both verified) → STOP
- ❌ "Various clients", "Multiple startups" → STOP, list actual companies

### Title Issues
- ❌ Title not in core.yaml → STOP, ask user
- ❌ Upgrading title (Engineer → Senior Engineer) → STOP
- ❌ Generic titles ("Consultant" when core.yaml says specific) → STOP

### Date Issues
- ❌ Dates don't match core.yaml → STOP
- ❌ Rounding dates (2019-05 to "2019") → STOP
- ❌ Extending ranges to present without verification → STOP

### Metric Issues
- ❌ Metric not in achievements.md → VERIFY with user first
- ❌ Inflating numbers (80% → 90%) → STOP
- ❌ Adding metrics not documented → STOP, ask user

---

## 💡 Common Mistakes to Avoid

### Mistake 1: Assuming Consulting Platform
**Wrong**: "Toptal / Independent Clients"
**Right**: Check core.yaml - list actual companies (beetoken, Blink Salud)

### Mistake 2: Combining Roles Incorrectly
**Wrong**: "Smowtion, Medallia" (Medallia not in core.yaml)
**Right**: "Pulpo Media, Smowtion" (both verified)

### Mistake 3: Approximating Dates
**Wrong**: "2013 - 2019" (sounds professional)
**Right**: "2010 - 2014" (matches core.yaml exactly)

### Mistake 4: Upgrading Titles
**Wrong**: "Senior Backend Engineer" (sounds better)
**Right**: "Backend Engineer" (matches core.yaml exactly)

### Mistake 5: Inventing Current Status
**Wrong**: Assuming "September 2022 - Present" continues
**Right**: Check core.yaml end_date (Bitsight ended Feb 2025)

---

## 🔧 Implementation in Commands

### /cv:apply Implementation
```python
# At START of function:
core = read_yaml("profile/core.yaml")
work_history = core["experience"]

# Before saving any files:
validate_companies(cv_content, work_history)
validate_dates(cv_content, work_history)
validate_titles(cv_content, work_history)
```

### /cv:tailor Implementation
```python
# After generating CV, before saving:
violations = []

# Check companies
for company in extract_companies(cv_source):
    if company not in core_yaml_companies:
        violations.append(f"Company '{company}' not in core.yaml")

# Check dates
for date_range in extract_dates(cv_source):
    if not matches_core_yaml(date_range):
        violations.append(f"Date '{date_range}' doesn't match core.yaml")

if violations:
    print("🚨 HONESTY VIOLATIONS DETECTED:")
    for v in violations:
        print(f"  ❌ {v}")
    print("\n🔴 STOPPING: Please verify data against core.yaml")
    exit()
```

---

## 📋 Pre-Generation Checklist

**Every time BEFORE generating CV content:**

```
□ Have I read profile/core.yaml?
□ Have I extracted the complete experience[] array?
□ Have I read profile/narrative/achievements.md?
□ Do I have a list of all verified companies?
□ Do I have a list of all verified metrics?
□ Am I about to invent ANY company name? → STOP
□ Am I about to guess ANY date? → STOP
□ Am I about to upgrade ANY title? → STOP
```

**If you answer "yes" to any STOP question: ASK THE USER**

---

## ✅ Correct Workflow Example

```
User: /cv:apply stamped director

1. ✅ Read profile/core.yaml first
2. ✅ Extract experience array:
   - Blink Salud (Infrastructure Consultant, Dec 2024 - present)
   - beetoken (Technology Advisor, Jun 2024 - Sep 2025)
   - Bitsight (Director of Engineering, Sep 2022 - Feb 2025)
   - ThirdPartyTrust (VP Engineering, etc.)
   - Headway Digital (Lead Technical Architect, 2014-2018)
   - Pulpo Media (Data Engineer, 2012-2014)
   - Smowtion (Full-stack Developer, 2010-2012)

3. ✅ Read achievements.md for metrics:
   - 5→25 engineers (verified)
   - 80% error reduction (verified)
   - 50% cost reduction (verified)
   - 4-month platform (beetoken, verified)

4. ✅ Generate CV using ONLY verified data
5. ✅ Validate before saving:
   - All companies in list? YES
   - All dates match? YES
   - All titles match? YES
   - All metrics verified? YES

6. ✅ Save CV
```

---

## 🎯 Success Criteria

**CV passes honesty validation when:**
- ✅ Every company name appears in core.yaml
- ✅ Every title appears in core.yaml
- ✅ Every date matches core.yaml exactly
- ✅ Every metric appears in achievements.md
- ✅ No assumptions or inventions made
- ✅ User can defend every claim in interview

**Remember**: Better to ask the user than to guess. Honesty errors destroy credibility permanently.
