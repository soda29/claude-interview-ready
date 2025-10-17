# /cv:interview - Comprehensive Interview Preparation

Generate interview preparation materials based on the role and company.

## 🔴 CRITICAL: RULES COMPLIANCE

**BEFORE implementing this command, you MUST:**

1. **NEVER invent information not in the profile**
   - ❌ Don't fabricate current employment status
   - ❌ Don't assume job titles, companies, or timelines
   - ❌ Don't create compensation ranges without research
   - ✅ Use ONLY what's documented in `profile/master-profile.md` and `profile/narrative/`

2. **If information is missing, ASK THE USER**
   - Missing current employment? → Ask: "What's your current situation?"
   - Missing career goals? → Ask: "What are you looking for in your next role?"
   - Missing preferences? → Ask: "What's important to you in company culture?"

3. **Professional Honesty (from RULES.md)**
   - No marketing language ("blazingly fast", "magnificent")
   - No fake metrics (percentages, time estimates without evidence)
   - State what you don't know: "not provided in profile"
   - All claims must be verifiable from profile documents

4. **Read profile FIRST, implement SECOND**
   - Always start by reading `profile/master-profile.md`
   - Check `profile/narrative/achievements.md` for STAR stories
   - Reference actual documented experiences, not assumptions

**Example of WRONG behavior:**
```
"I'm currently VP of Engineering for AI platform..." ← INVENTED, not in profile
```

**Example of RIGHT behavior:**
```
Read profile → Notice missing current status → Ask user: "What's your current employment situation so I can prepare accurate 'why leaving' responses?"
```

## Usage
```
/cv:interview [--role <em|director|ic>] [--rounds <phone|onsite|final>] [--company-research]
```

## Description
Creates comprehensive interview preparation including likely questions, STAR story mapping, company research, and technical topics to review.

## Options
- `--role <type>` - Focus prep for specific level (auto-detected by default)
- `--rounds <stage>` - Prepare for specific interview round
- `--company-research` - Deep company research mode

## Process

1. **Analyze Role & Company**
   - Review JD requirements
   - Research company culture
   - Identify interviewers (if known)
   - Understand team structure

2. **Generate Questions**
   - Technical questions
   - Behavioral scenarios
   - Role-specific challenges
   - Company-specific topics

3. **Map STAR Stories**
   - Match experiences to likely questions
   - Prepare multiple examples
   - Quantify impact
   - Practice concise delivery

4. **Company Research**
   - Recent news and developments
   - Technical blog posts
   - Culture and values
   - Competition and market position

5. **Technical Preparation**
   - System design topics
   - Coding concepts (if applicable)
   - Architecture discussions
   - Tool-specific knowledge

## Implementation

```python
def cv_interview(role=None, rounds='all', company_research=False):
    # Load context
    app_folder = get_current_application()
    jd_analysis = load_analysis(app_folder)
    company = get_company_name(app_folder)
    profile = load_profile()

    # Determine role level
    if not role:
        role = detect_role_level(jd_analysis)

    # Generate question banks
    questions = {
        'technical': generate_technical_questions(jd_analysis, role),
        'behavioral': generate_behavioral_questions(role),
        'situational': generate_situational_questions(jd_analysis),
        'culture': generate_culture_questions(company)
    }

    # Map STAR stories
    star_mapping = map_star_stories(profile, questions)

    # Company research
    if company_research:
        research = deep_company_research(company)
    else:
        research = basic_company_research(company)

    # Technical prep guide
    tech_prep = identify_technical_topics(jd_analysis, profile)

    # Generate interview materials
    create_interview_prep(app_folder, questions, star_mapping, research, tech_prep)
```

## Example Usage

### Standard Interview Prep
```bash
/cv:interview

📚 Preparing Interview Materials - Stripe Engineering Manager
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

🎯 Role Analysis:
Level: Engineering Manager
Team size: 8-12 engineers
Focus: Platform & Infrastructure
Key themes: Scale, Reliability, Team Building

📝 Generating Question Banks...
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
✅ Technical Questions: 25 questions
✅ Behavioral Scenarios: 30 questions
✅ Stripe-Specific: 10 questions
✅ Culture Fit: 15 questions

🌟 Mapping Your STAR Stories...
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

Top 10 Stories Mapped:
1. "Scaling team 5→25" → Questions about growth, hiring, culture
2. "Kubernetes migration" → Technical leadership, risk management
3. "Post-acquisition integration" → Change management, stakeholder alignment
4. "Performance turnaround" → Difficult conversations, coaching
5. "Platform reliability improvement" → Technical excellence, metrics
[...]

🏢 Company Research Summary:
━━━━━━━━━━━━━━━━━━━━━━━━━━━
• Recent: Series I funding, $95B valuation
• Tech Stack: Ruby, Go, React, AWS
• Culture: "Move fast with stability"
• Challenges: Scale, compliance, global expansion
• Competitors: Square, Adyen, PayPal

📚 Technical Topics to Review:
━━━━━━━━━━━━━━━━━━━━━━━━━━━
Priority High:
• Distributed systems patterns
• Payment processing architecture
• Idempotency & eventual consistency

Priority Medium:
• Ruby basics (they use it heavily)
• API design principles
• Observability patterns

✅ Interview prep materials created in:
applications/stripe-em-2025-01-29/interview/
├── why-this-company.md ⭐ (CRITICAL: Your 6-part answer cheat sheet)
├── questions.md (80 categorized questions)
├── stories.md (STAR stories with practice notes)
├── research.md (Company deep dive)
├── technical-prep.md (Study guide)
└── day-of-checklist.md (Interview day prep)
```

### Phone Screen Specific
```bash
/cv:interview --rounds phone

📞 Phone Screen Preparation
━━━━━━━━━━━━━━━━━━━━━━━━

Typical Phone Screen (45 min):
• 5 min: Introductions
• 10 min: Background & motivation
• 20 min: Technical/behavioral questions
• 5 min: Your questions
• 5 min: Next steps

Key Messages to Convey:
1. Clear communication style
2. Genuine interest in company
3. Technical credibility
4. Culture fit signals

Prepared Responses:
• "Tell me about yourself" (2 min version)
• "Why Stripe?" ⭐ (use why-this-company.md 30-second version)
• "Why leaving current role?"
• "What are you looking for?"

Your Questions to Ask:
1. Team structure and dynamics
2. Current technical challenges
3. Success metrics for role
4. Interview process overview
5. ⭐ **Meta-Question (End of Interview)**: "How did I do during this interview? Is there something I could have done better or anything I should clarify?"
```

## Generated Files

### questions.md Structure
```markdown
# Interview Questions - Stripe Engineering Manager

## Your Questions to Ask Them ⭐

### During Interview
1. **Team & Role Specific**:
   - "What does success look like in this role in 6 months? 12 months?"
   - "What are the biggest challenges the team is facing right now?"
   - "How would you describe the team culture and dynamics?"

2. **Technical Direction**:
   - "What's your technical roadmap for the next year?"
   - "How do you balance technical debt with feature delivery?"
   - "What's your approach to technical decision-making?"

3. **Growth & Development**:
   - "How do you support the growth of engineering managers?"
   - "What opportunities for learning and development exist?"

### End of Interview (CRITICAL - ALWAYS ASK) ⭐
**"How did I do during this interview? Is there something I could have done better or anything I should clarify?"**

**Why This Works**:
- Shows confidence and openness to feedback
- Demonstrates genuine interest in improvement
- Makes you memorable (most candidates don't ask this)
- Gives you real-time feedback to address concerns
- Signals strong self-awareness and growth mindset
- Turns interview into two-way conversation

**How to Deliver**:
- Ask naturally at the end when they ask "any questions?"
- Genuine tone, not defensive
- Be prepared to hear constructive feedback
- If they mention concerns, address them immediately
- Shows you're not afraid of honest conversation

**Possible Responses & How to Handle**:
- **Positive**: "You did great!" → Thank them, smile, show appreciation
- **Concerns raised**: Listen carefully → Address specifically → Show how you'd handle it
- **Deflection**: "We'll discuss as a team" → "I understand. If there's anything I can clarify now, I'm happy to"
- **Specific gap**: "We were looking for X" → Share relevant experience or how you'd quickly learn

---

## Questions They'll Ask You

## Technical Leadership
1. How do you balance technical debt with feature delivery?
   - Your approach: [Prepared answer]
   - Example: [Specific story]

2. Describe a system you've scaled from 10K to 1M users
   - Your approach: [Technical details]
   - Metrics: [Quantified impact]

## People Management
1. Tell me about a time you had to let someone go
   - Situation: [Context]
   - Actions: [Steps taken]
   - Result: [Outcome]
   - Learning: [What you'd do differently]

## Company-Specific (Stripe)
1. How would you improve Stripe's API developer experience?
   - Research: [What you know about their API]
   - Ideas: [Specific suggestions]
```

### stories.md Structure
```markdown
# STAR Stories Bank

## Story 1: Scaling Engineering Team
**Situation**: ThirdPartyTrust needed to scale rapidly
**Task**: Build team from 5 to 25 while maintaining culture
**Action**:
- Implemented structured hiring process
- Created onboarding program
- Built mentorship culture
**Result**:
- Scaled successfully with 95% retention
- Maintained deployment velocity
**Questions This Answers**:
- How do you scale teams?
- How do you maintain culture during growth?
- How do you handle rapid hiring?
```

### why-this-company.md Structure (CRITICAL CHEAT SHEET)
```markdown
# Why Do You Want to Work Here? - {Company}

## 1. Lo Que Admirás de la Empresa (What You Admire)
**Specific observations about the company that genuinely resonate:**

- **Technical Excellence**: [Specific technical blog post, architecture decision, or engineering practice you admire]
- **Product Impact**: [Specific product feature or business outcome you find meaningful]
- **Company Values**: [Specific value demonstrated through actions, not marketing]
- **Industry Position**: [What makes them stand out in their market]

**Examples to Mention**:
- "I read your blog post about [specific technical topic]—your approach to [problem] resonated with my experience at [your company]"
- "Your commitment to [specific value] is evident in [concrete example]"
- "The way you handle [specific challenge] shows engineering maturity"

## 2. Lo Que Vos Podrías Aportar (What You'd Contribute)
**Direct connection between their needs and your specific capabilities:**

**From JD Analysis**:
- **Need**: [Specific requirement from JD]
  - **Your Contribution**: [Exact experience/skill you bring]
  - **Evidence**: [Quantified achievement that proves capability]

**Example Structure**:
- "You need someone to [JD requirement]—I've done exactly this at [company] where I [achievement with metrics]"
- "Your challenge with [specific problem] aligns with my experience [relevant story]"
- "I'd bring my proven approach to [skill] which helped [past company] achieve [quantified outcome]"

## 3. Cómo Encaja con Tu Desarrollo (Career Development Fit)
**How this role advances your career goals from profile/preferences/goals.md:**

**Your Goal**: [Specific goal from goals.md]
**This Role Offers**: [How this role specifically enables that goal]

**Examples**:
- "I'm focused on [career goal]—this role offers [specific opportunity at their company]"
- "Building [their product/team] would develop my [specific skill] which is key for [your career trajectory]"
- "This is the perfect next step from [your current experience] toward [your 3-year goal]"

## 4. Conexión con Tu Trayectoria (Connection to Your Journey)
**Natural progression from your professional journey:**

**Your Journey Arc**: [Brief summary from journey.md]
**This Role**: [Where it fits logically in that arc]

**Narrative**:
- "My path has been [theme from journey]—this role continues that by [specific way]"
- "I've spent 6 years [achievement], and I'm ready to [next challenge this company offers]"
- "From [past role] to [current situation], the logical next step is [this opportunity] because [specific reason]"

## 5. Mostrar Entusiasmo Auténtico (Show Authentic Enthusiasm)
**Genuine excitement signals (not generic):**

**Specific Excitement Points**:
- [ ] Technical challenge: "I'm genuinely excited about [specific technical problem]"
- [ ] Mission alignment: "Working on [their mission] matters because [personal reason]"
- [ ] Team/culture: "Your [specific cultural aspect] aligns with my belief that [your value]"
- [ ] Learning opportunity: "I'd learn [specific skill/domain] which I've wanted to develop"

**Energy Markers**:
- Use specific examples, not generic praise
- Reference actual company artifacts (blog posts, products, talks)
- Show you've done research beyond surface level
- Connect emotionally to mission/problem

## 6. Alineación Profesional (Professional Alignment)
**Holistic fit between you and opportunity:**

| Dimension | Your Need (from preferences) | What They Offer | Alignment Score |
|-----------|------------------------------|-----------------|-----------------|
| **Culture** | [Your culture.md preference] | [Their culture evidence] | ✅/⚠️/❌ |
| **Remote Work** | Remote-first from Patagonia | [Their remote policy] | ✅/⚠️/❌ |
| **Technical** | [Your stack preferences] | [Their tech stack] | ✅/⚠️/❌ |
| **Growth** | [Your goals] | [Their growth opportunity] | ✅/⚠️/❌ |
| **Impact** | [What energizes you] | [What you'd work on] | ✅/⚠️/❌ |

**Overall Assessment**: [Strong fit / Good fit with caveats / Stretch]

**Honest Gaps** (be prepared to address):
- [Any misalignment you need to explain or overcome]
- [How you'd bridge any experience/knowledge gaps]

---

## PRACTICE VERSIONS

### 30-Second Elevator Version
"I'm excited about {Company} because [1 admiration point]. I've [1 key contribution] which directly addresses your need for [JD requirement]. This role is the perfect next step in my journey from [brief arc] toward [career goal]."

### 2-Minute Compelling Version
**Hook**: [Most compelling admiration point]
**Contribution**: [Strongest match between their need and your capability with evidence]
**Fit**: [How it aligns with career development and professional journey]
**Enthusiasm**: [Most authentic excitement point]

### Conversational Natural Version
[Practice a natural, conversational flow that weaves all 6 elements without sounding rehearsed]

---

## RED FLAGS TO AVOID

❌ **Don't Say**:
- "I need a job" or desperate signals
- Generic praise ("You're a great company")
- "The compensation/benefits" as primary reason
- "I want to work remotely" without other substance
- Anything you can't back up with specifics

✅ **Do Say**:
- Specific technical or business observations
- Direct connections to your proven experience
- Natural career progression story
- Genuine mission/problem excitement
- How you'd contribute immediately

---

## PREPARATION CHECKLIST

- [ ] Research 3-5 specific things to admire (blog posts, features, values in action)
- [ ] Map JD requirements to your achievements (at least 3 direct matches)
- [ ] Articulate clear career development narrative
- [ ] Connect this role to your professional journey arc
- [ ] Identify 2-3 genuine excitement points
- [ ] Practice all three versions (30s, 2min, conversational)
- [ ] Prepare for "why are you leaving current role?" follow-up
- [ ] Ready to discuss any red flags or misalignments honestly
```

### technical-prep.md Structure
```markdown
# Technical Preparation Guide

## Must Review (High Priority)

### Distributed Systems
- [ ] CAP theorem and trade-offs
- [ ] Consensus algorithms (Raft, Paxos basics)
- [ ] Event sourcing patterns
- [ ] Idempotency implementation

### Payment Systems
- [ ] Double-entry bookkeeping
- [ ] Transaction isolation levels
- [ ] Reconciliation patterns
- [ ] Fraud detection basics

## Good to Know (Medium Priority)

### Ruby Basics
Since Stripe uses Ruby heavily:
- [ ] Ruby syntax basics
- [ ] Rails MVC pattern
- [ ] Active Record patterns

## System Design Topics

### Expected: Payment Processing System
Components to discuss:
- API Gateway
- Transaction processor
- Ledger service
- Notification service
- Fraud detection
```

## Interview Day Checklist

Generated in `day-of-checklist.md`:
```markdown
# Interview Day Checklist

## Night Before
- [ ] Review STAR stories
- [ ] Check outfit ready
- [ ] Confirm interview time/location
- [ ] Prepare questions to ask
- [ ] Review company research

## Morning Of
- [ ] Light exercise/walk
- [ ] Healthy breakfast
- [ ] Review key messages
- [ ] Test video/audio (if virtual)
- [ ] Arrive 10 min early

## Bring/Have Ready
- [ ] Copies of CV
- [ ] Notebook and pen
- [ ] Questions list
- [ ] Water bottle
- [ ] Phone on silent

## Key Reminders
- Pause before answering
- Use STAR format for behavioral
- Ask clarifying questions
- Show enthusiasm
- ⭐ **Before leaving**: "How did I do? Anything I should clarify or could have done better?"
- Send thank you within 24h
```

## Best Practices

1. **Practice out loud** - Don't just read, actually speak answers
2. **Time yourself** - Keep stories under 2 minutes
3. **Prepare variations** - Same story, different lessons
4. **Research interviewers** - LinkedIn, blog posts, talks
5. **Mock interview** - Practice with someone if possible

## Next Steps

After interview:
1. Send thank you notes within 24 hours
2. Run `/cv:track {company} {status}` to update
3. Run `/cv:learn {company}` to capture learnings
4. Update profile with new examples if relevant