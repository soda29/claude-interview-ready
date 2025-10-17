# Template Formatting Guide

**Last Updated**: October 11, 2025

## Critical Formatting Rules

### ❌ WRONG (Old Way - Causes Inline Text)
```typst
#job(
  position: "Director of Engineering",
  institution: [*Company*],
  location: "Remote, Argentina",
  date: "Sep 2022 – Feb 2025",
  description: [
    Paragraph text here...

    • Bullet 1
    • Bullet 2
  ],
)
```

**Problem**: Text renders inline with the date, creating cramped, unreadable layout.

---

### ✅ CORRECT (New Way - Proper Line Breaks)
```typst
#job(
  position: "Director of Engineering",
  institution: [*Company*],
  location: "Remote, Argentina",
  date: "Sep 2022 – Feb 2025",
)

Paragraph text here...

- Bullet 1
- Bullet 2
```

**Benefits**:
- Clean separation between job header and description
- Proper line breaks and spacing
- Professional, scannable appearance

---

## Format Standards

### Position Titles
- ✅ Short and clean: "Director of Engineering"
- ❌ Too long: "Director of Engineering | Acquisition Integration & Stakeholder Management"

### Location
- ✅ Concise: "Remote, Argentina"
- ❌ Verbose: "Patagonia, Argentina (Remote)"

### Dates
- ✅ Abbreviated: "Sep 2022 – Feb 2025"
- ❌ Verbose: "September 2022 – February 2025 | 2 years 6 months"

### Bullet Points
- Use simple dash markers: `-`
- Keep to 3-4 bullets maximum per role
- Each bullet: [Metric] → [Action] → [Business Impact]

---

## Panel Guidelines Compliance

1. **Hybrid Format**: 2-3 line paragraph + 3-4 bullets per role
2. **NO Bold Labels**: Never use `**Achievement:**` in bullets
3. **Metrics First**: Lead with quantifiable results
4. **Clean Structure**: Only Summary → Experience → Earlier Experience
5. **NO Bloated Sections**: No "Strategic Impact," "Leadership Competencies" (7+ categories)
6. **Proper Spacing**: Description goes OUTSIDE `#job()` function
7. **Scannability**: CV must be readable in ≤30 seconds
8. **Page Limit**: Target 1.5-2 pages maximum

---

## Updated Templates

Both templates now follow this format:

- ✅ [templates/director-focused.typ](../templates/director-focused.typ)
- ✅ [templates/em-focused.typ](../templates/em-focused.typ)

**Key Changes**:
- Description text moved outside `#job()` function
- Proper line breaks between sections
- Clean, scannable layout
- No bloated skill sections

---

## Testing Checklist

When generating new CVs, verify:

- [ ] Job header renders on its own section
- [ ] Paragraph starts on new line after header
- [ ] Bullets are properly separated with line breaks
- [ ] No text runs inline with dates
- [ ] Position titles are concise (<50 characters)
- [ ] Dates are abbreviated (3-letter months)
- [ ] Location format is consistent
- [ ] No bloated sections generated
- [ ] 3-4 bullets maximum per role
- [ ] Total length ≤2 pages

---

## Common Mistakes to Avoid

1. ❌ Using `description: [...]` parameter in `#job()`
2. ❌ Long descriptive position titles
3. ❌ Verbose date formats with duration
4. ❌ Location with redundant info (city + "Remote")
5. ❌ More than 4 bullets per role
6. ❌ Creating "Strategic Impact" or "Leadership Competencies" sections
7. ❌ Using bullet markers inside `description` parameter

---

## Future-Proofing

All CVs generated from updated templates will automatically:
- ✅ Have proper spacing and line breaks
- ✅ Follow panel guidelines
- ✅ Be clean and scannable
- ✅ Avoid bloated sections
- ✅ Use abbreviated formats

**No manual fixes needed for future applications!** 🎉
