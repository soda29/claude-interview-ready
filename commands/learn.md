# /cv:learn - Post-Application Learning & Analysis

Capture learnings from completed applications to improve future performance.

## Usage
```
/cv:learn <company> [--outcome <offered|declined|withdrew>] [--interview-feedback] [--update-profile]
```

## Description
Conducts a structured post-mortem of a completed application to identify what worked, what didn't, and how to improve future applications.

## Parameters
- `company` - Company name for the application to analyze

## Options
- `--outcome <type>` - Specify the outcome (offered/declined/withdrew)
- `--interview-feedback` - Include detailed interview debrief
- `--update-profile` - Automatically update profile with learnings

## Process

The learning session explores:

1. **Outcome Analysis**
   - What was the result?
   - At what stage did it end?
   - What feedback was received?

2. **Application Review**
   - Was the CV well-tailored?
   - Did keywords match effectively?
   - Was the narrative coherent?

3. **Interview Debrief** (if applicable)
   - Which questions went well?
   - Which questions were challenging?
   - What surprised you?

4. **Success Factors**
   - What specifically worked?
   - What got you to the next stage?
   - What resonated with interviewers?

5. **Improvement Areas**
   - What gaps were identified?
   - What would you do differently?
   - What skills need development?

6. **Profile Updates**
   - New stories to add?
   - Skills to highlight/remove?
   - Strategy adjustments?

## Implementation

```python
def cv_learn(company, outcome=None, interview_feedback=False, update_profile=False):
    # Load application data
    app_folder = find_application(company)
    metadata = load_metadata(app_folder)
    jd_analysis = load_analysis(app_folder)

    # Structured learning questions
    learning_prompts = {
        'outcome': "What was the final outcome?",
        'stage': "At what stage did the process end?",
        'feedback': "What specific feedback did you receive?",
        'timeline': "How long was the overall process?",
        'cv_effectiveness': "How well did your CV match their needs?",
        'interview_performance': "How did interviews go?",
        'surprises': "What surprised you?",
        'strengths': "What worked particularly well?",
        'gaps': "What gaps or weaknesses were exposed?",
        'improvements': "What would you do differently?",
        'profile_updates': "What should be added to your profile?"
    }

    # Collect responses
    learnings = {}
    for key, prompt in learning_prompts.items():
        learnings[key] = collect_response(prompt)

    # Analyze patterns
    patterns = analyze_application_patterns(metadata, learnings)

    # Generate insights
    insights = generate_insights(learnings, patterns)

    # Update profile if requested
    if update_profile:
        apply_learnings_to_profile(insights)

    # Save learnings
    save_learnings(app_folder, learnings, insights)

    return format_learning_report(company, learnings, insights)
```

## Example Usage

### Successful Offer Learning
```bash
/cv:learn stripe --outcome offered

📚 Learning Session: Stripe (Offered)
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

Let's capture what worked well.

What was the final outcome?
> Offered Engineering Manager position, $245k base + equity

What specifically resonated with them?
> Team scaling experience and platform focus were perfect match

Which of your stories landed best?
> The Kubernetes migration story - they asked follow-ups and seemed impressed

What technical topics came up?
> Distributed systems, observability, API design

What would you do differently?
> Nothing major - the preparation worked well

🎯 Success Factors Identified:
━━━━━━━━━━━━━━━━━━━━━━━━━━━━
✅ Strong match with platform team needs
✅ Quantified achievements (5→25 scaling)
✅ Technical depth despite management role
✅ Cultural fit with "move fast with stability"

📝 Insights for Future Applications:
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
1. Continue emphasizing platform experience
2. Lead with team scaling story
3. Include technical architecture discussions
4. Prepare distributed systems examples

✏️ Profile Updates Suggested:
━━━━━━━━━━━━━━━━━━━━━━━━━━━
• Add Stripe offer as validation point
• Strengthen platform team positioning
• Include API design examples
• Document negotiation outcome

Apply profile updates? (y/n): y
✅ Profile updated with learnings
```

### Rejection Learning
```bash
/cv:learn amazon --outcome declined --interview-feedback

📚 Learning Session: Amazon (Declined)
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

Let's understand what happened and learn from it.

At what stage were you declined?
> After the onsite loop

What feedback did you receive?
> "Strong technical and people skills, but looking for more AWS-specific experience and larger scale (100+ engineers)"

Interview Debrief
─────────────────
Which questions challenged you?
> - AWS service selection deep dive
> - Managing 100+ engineer org structure
> - Multi-region deployment strategies

What surprised you?
> The depth of AWS-specific knowledge expected, even for management role

What gaps were identified?
> - Limited AWS certification/expertise
> - Haven't managed >30 engineers
> - No multi-region operational experience

🔍 Gap Analysis:
━━━━━━━━━━━━━━━
Critical Gaps:
• AWS expertise (mentioned 5 times)
• Scale beyond 30 engineers
• Multi-region operations

Addressable:
• AWS certification (3-6 months)
• Document any 50+ indirect reports
• Study multi-region patterns

Not Immediately Addressable:
• Direct experience with 100+ engineers

💡 Strategic Insights:
━━━━━━━━━━━━━━━━━━━
1. Amazon requires deep AWS knowledge even for managers
2. Scale requirements are rigid (100+ is different from 25)
3. Consider AWS certification for credibility
4. Target companies with 20-50 engineer teams

📝 Action Items:
━━━━━━━━━━━━━━
• Start AWS Solutions Architect certification
• Document indirect report experience if any
• Study Amazon engineering blog for patterns
• Adjust target to companies needing 20-50 scale

✅ Learnings captured in: applications/amazon-em-2025-01-20/feedback.md
```

### Interview Deep Dive
```bash
/cv:learn datadog --interview-feedback

📚 Interview Debrief: Datadog
━━━━━━━━━━━━━━━━━━━━━━━━━━━

Let's review each interview round:

Phone Screen
────────────
Interviewer: Recruiter (Sarah)
Duration: 30 min
Your rating: 8/10
What went well?
> Clear communication about experience

Could improve?
> More specific Datadog product knowledge

Technical Round 1
─────────────────
Interviewer: Senior Engineer (James)
Topic: System Design
Your rating: 7/10
Question: Design a monitoring system
What went well?
> Good architecture discussion

Struggled with?
> Time-series database specifics

Technical Round 2
─────────────────
Interviewer: EM (Maria)
Topic: People & Process
Your rating: 9/10
Best moment?
> Team scaling discussion

Behavioral Round
────────────────
Interviewer: Director (Alex)
Your rating: 8/10
Key questions:
> - Handling difficult team member
> - Technical vs business priority
> - Failure and recovery

🎯 Interview Patterns:
━━━━━━━━━━━━━━━━━━━━
Strong Areas:
✅ People management scenarios
✅ Architecture discussions
✅ Communication clarity

Development Areas:
⚠️ Domain-specific knowledge (monitoring)
⚠️ Time management in system design
⚠️ More recent technical examples

📝 Interview Prep Improvements:
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
1. Study domain before interviews
2. Practice timed system design
3. Prepare 2-3 recent technical wins
4. Research interviewers on LinkedIn

✅ Interview feedback saved for future reference
```

## Learning Reports

### Generated Files

`feedback.md` structure:
```markdown
# Post-Mortem: Company Name

## Outcome
- Result: [Offered/Declined/Withdrew]
- Stage reached: [Phone/Technical/Onsite/Offer]
- Timeline: X days total

## What Worked
- CV matched X% of requirements
- Story Y resonated strongly
- Technical preparation adequate

## What Didn't Work
- Gap in X technology
- Struggled with Y question type
- Cultural fit concern about Z

## Key Learnings
1. [Specific learning]
2. [Actionable improvement]
3. [Strategic insight]

## Profile Updates Needed
- Add: [New story or skill]
- Emphasize: [Successful element]
- De-emphasize: [Unsuccessful element]

## Strategy Adjustments
- Target companies with [characteristic]
- Avoid companies with [characteristic]
- Develop [skill] before similar applications
```

## Aggregate Learning

After multiple learns:
```
Common Patterns Detected:
━━━━━━━━━━━━━━━━━━━━━━━━

Success Patterns:
• Team scaling stories → 80% success rate
• Platform experience → 75% positive response
• Quantified metrics → Always well received

Failure Patterns:
• Director roles → 0% success rate
• Missing domain knowledge → 60% rejections
• Companies >1000 employees → Low culture fit

Recommended Adjustments:
1. Focus exclusively on EM roles
2. Target 50-500 employee companies
3. Add domain research to prep
4. Quantify everything possible
```

## Integration with Stats

Learning feeds into `/cv:stats`:
```
Updated Success Factors:
• "Platform team" keyword → +15% response rate
• Team size 20-50 → Sweet spot identified
• Removed "strategic planning" → -10% response rate
```

## Best Practices

1. **Learn from everything** - Successes and failures
2. **Be specific** - Vague learnings don't help
3. **Update immediately** - Fresh memory is more accurate
4. **Look for patterns** - Single data points can mislead
5. **Apply learnings** - Update profile and strategy

## Next Steps

After learning:
1. Update profile with new insights
2. Adjust CV templates if needed
3. Refine target company criteria
4. Develop identified skill gaps
5. Share learnings in next applications