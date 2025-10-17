# /cv:setup - Deep Profile Configuration

Initialize your CV management system with a comprehensive profile building conversation.

## Usage
```
/cv:setup [--quick] [--update] [--section <name>]
```

## Description
Conducts a 30-45 minute guided conversation to deeply understand your professional identity, creating a complete profile that serves as the foundation for all CV adaptations.

## Process

The setup follows 5 phases:

1. **Professional Journey** - Your real story, not the LinkedIn version
2. **Technical Depth** - How you actually work and solve problems
3. **Leadership Style** - How you lead and collaborate
4. **Career Aspirations** - What you're really looking for
5. **Personal Context** - The human behind the professional

## Options
- `--quick` - 15-minute abbreviated version (less comprehensive)
- `--update` - Update existing profile with new information
- `--section <name>` - Update specific section only (journey|technical|leadership|aspirations|personal)

## Implementation

```python
# Phase 1: Professional Journey
print("Let's start with your story. I want to understand your real journey, not the LinkedIn version.")

questions = {
    "origin": "Take me back to the beginning. What originally drew you to technology?",
    "progression": "Walk me through your career - but not the titles. Tell me about the moments that defined you.",
    "challenges": "Tell me about a time when you were genuinely out of your depth. How did you handle it?",
    "failure": "What's your most instructive failure? Not a humble-brag, but something that genuinely didn't work."
}

# Capture responses with follow-ups
for key, question in questions.items():
    response = ask(question)
    # Dynamic follow-ups based on response
    if "team" in response:
        ask("When did you realize you wanted to lead people?")
    if "technical" in response:
        ask("What problem were you trying to solve?")
```

## Output Structure

Creates the following profile structure:
```
profile/
├── core.yaml                 # Immutable facts and data
├── narrative/
│   ├── achievements.md       # STAR stories
│   ├── challenges.md         # Problems solved
│   └── growth.md            # Evolution story
├── technical/
│   ├── stack.yaml           # Technologies
│   ├── architecture.md      # Design philosophy
│   └── contributions.md     # Open source, talks
└── preferences/
    ├── culture.md           # What you seek
    ├── redflags.md         # Deal breakers
    └── goals.md            # Objectives
```

## First Run Example

```bash
/cv:setup

🎯 CV Management System - Deep Profile Setup
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
This conversation will take 30-45 minutes.
We'll explore your professional identity to build a foundation for targeted CVs.

Ready? Let's begin.

📖 Phase 1: Professional Journey
────────────────────────────────
Take me back to the beginning. What originally drew you to technology?

> [Your response here...]

Interesting! What problem were you trying to solve at that time?

> [Your response...]

[Continues through all phases...]

✅ Profile Complete!
────────────────────
Created comprehensive profile in profile/
You can now use /cv:apply to start job applications.
```

## Update Example

```bash
/cv:setup --update --section technical

🔧 Updating Technical Profile
─────────────────────────────
Let's update your technical capabilities.
What new technologies or skills have you developed recently?

> [Your response...]

[Focused update of specific section]

✅ Technical profile updated!
```

## Philosophy

This command embodies the system's core principle: **Know Me Honestly**

We ask not just WHAT you've done, but WHY and HOW. We explore:
- Motivations behind career moves
- Learning from failures
- Leadership philosophy
- True preferences (not what sounds good)
- Non-negotiables and boundaries

The depth of this setup enables the system to later create authentic, targeted narratives for different roles while maintaining complete honesty.

## Next Steps

After setup:
1. Review generated profile in `profile/` directory
2. Start first application with `/cv:apply`
3. System will use profile to intelligently adapt CVs

## Notes
- All information is stored locally
- Profile can be updated anytime with `--update`
- The more honest and detailed your responses, the better the CV adaptations