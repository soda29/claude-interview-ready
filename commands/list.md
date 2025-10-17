# /cv:list - List All Applications

Display all job applications with their current status and key information.

## Usage
```
/cv:list [--status <active|closed|all>] [--sort <date|company|status>] [--verbose]
```

## Description
Provides a quick overview of all job applications, their current status, and helps identify what needs attention.

## Options
- `--status <filter>` - Filter by status category (default: active)
  - `active`: Currently in process
  - `closed`: Completed (accepted/declined/withdrawn)
  - `all`: Everything
- `--sort <field>` - Sort by date, company, or status (default: date)
- `--verbose` - Show additional details for each application

## Implementation

```python
def cv_list(status='active', sort='date', verbose=False):
    # Load all applications
    applications = load_all_applications()

    # Filter by status category
    if status == 'active':
        filtered = filter_active(applications)
    elif status == 'closed':
        filtered = filter_closed(applications)
    else:
        filtered = applications

    # Sort applications
    sorted_apps = sort_applications(filtered, sort)

    # Format output
    if verbose:
        return format_verbose_list(sorted_apps)
    else:
        return format_concise_list(sorted_apps)
```

## Example Usage

### Standard Active List
```bash
/cv:list

📋 Active Applications (8)
━━━━━━━━━━━━━━━━━━━━━━━━━━

┌─────────────┬────────────────┬──────────────┬────────────┬─────────┐
│ Company     │ Role           │ Status       │ Updated    │ Days    │
├─────────────┼────────────────┼──────────────┼────────────┼─────────┤
│ Stripe      │ Eng Manager    │ phone-screen │ 2025-01-29 │ 2       │
│ Datadog     │ Sr Backend     │ offer        │ 2025-01-28 │ 14      │
│ Notion      │ Eng Manager    │ technical    │ 2025-01-27 │ 7       │
│ Figma       │ Eng Manager    │ applied      │ 2025-01-26 │ 3       │
│ Discord     │ Platform Eng   │ applied      │ 2025-01-25 │ 4       │
│ Vercel      │ Eng Manager    │ phone-screen │ 2025-01-24 │ 5       │
│ Linear      │ Sr Backend     │ applied      │ 2025-01-23 │ 6       │
│ Retool      │ Eng Manager    │ researching  │ 2025-01-22 │ 1       │
└─────────────┴────────────────┴──────────────┴────────────┴─────────┘

📊 Summary:
• Offers pending: 1
• In interview: 3
• Awaiting response: 3
• Preparing: 1

⚡ Needs Attention:
• Datadog: Respond to offer by Friday
• Stripe: Phone screen tomorrow 2pm
• Linear: 6 days since applied (consider follow-up)
```

### Verbose View
```bash
/cv:list --verbose

📋 Detailed Application View
━━━━━━━━━━━━━━━━━━━━━━━━━━

═══════════════════════════════════════
🏢 Stripe - Engineering Manager
═══════════════════════════════════════
Status:        phone-screen
Applied:       2025-01-27 (2 days ago)
Match Score:   85%
Next Action:   Prepare STAR stories
Contact:       Sarah Chen (recruiter)
Notes:         Focus on payments platform experience
───────────────────────────────────────

═══════════════════════════════════════
🏢 Datadog - Senior Backend Engineer
═══════════════════════════════════════
Status:        offer
Applied:       2025-01-15 (14 days ago)
Match Score:   78%
Offer:         $185k base + $50k equity
Deadline:      2025-01-31 (2 days)
Next Action:   Decide and respond
───────────────────────────────────────

[Continues for each application...]
```

### Closed Applications
```bash
/cv:list --status closed

📋 Closed Applications (12)
━━━━━━━━━━━━━━━━━━━━━━━━━━

┌─────────────┬────────────────┬──────────────┬────────────┬─────────┐
│ Company     │ Role           │ Outcome      │ Closed     │ Duration│
├─────────────┼────────────────┼──────────────┼────────────┼─────────┤
│ MongoDB     │ Eng Manager    │ accepted     │ 2024-12-15 │ 21 days │
│ Spotify     │ Sr Backend     │ declined     │ 2024-12-01 │ 14 days │
│ Netflix     │ Director Eng   │ declined     │ 2024-11-28 │ 7 days  │
│ Airbnb      │ Eng Manager    │ withdrew     │ 2024-11-20 │ 10 days │
│ Meta        │ Eng Manager    │ declined     │ 2024-11-15 │ 18 days │
│ Amazon      │ Sr Manager     │ declined     │ 2024-11-10 │ 25 days │
└─────────────┴────────────────┴──────────────┴────────────┴─────────┘

📊 Historical Stats:
• Offers received: 1/6 (17%)
• Withdrew: 1 (better opportunity)
• Avg duration: 16 days
```

### Sort by Status
```bash
/cv:list --sort status

📋 Applications by Status
━━━━━━━━━━━━━━━━━━━━━━━

OFFER (1)
────────
• Datadog - Sr Backend - Respond by Jan 31

INTERVIEWS (3)
──────────────
• Stripe - Eng Manager - phone tomorrow
• Notion - Eng Manager - technical Thursday
• Vercel - Eng Manager - phone Friday

APPLIED (3)
──────────
• Figma - Eng Manager - 3 days waiting
• Discord - Platform Eng - 4 days waiting
• Linear - Sr Backend - 6 days waiting

PREPARING (1)
────────────
• Retool - Eng Manager - researching
```

## Quick Actions

The list command suggests actions:

```
⚡ Suggested Actions:
━━━━━━━━━━━━━━━━━━━

URGENT:
• Datadog offer expires in 2 days
  → Run: /cv:track datadog accepted|declined

TODAY:
• Stripe phone screen tomorrow
  → Run: /cv:interview --rounds phone

THIS WEEK:
• Linear: No response after 6 days
  → Consider follow-up email
• Retool: Complete application
  → Run: /cv:apply retool eng-manager
```

## Status Categories

### Active Statuses
- `researching` - Gathering information
- `tailoring` - Preparing application
- `applied` - Submitted, awaiting response
- `phone-screen` - Phone interview scheduled
- `technical` - Technical interview scheduled
- `onsite` - Onsite/final rounds scheduled
- `completed` - Interviews done, awaiting decision
- `offer` - Offer received, deciding
- `negotiating` - In negotiation

### Closed Statuses
- `accepted` - Offer accepted ✅
- `declined` - Rejected by company ❌
- `withdrew` - Withdrew application 🚫
- `on-hold` - Paused/deferred ⏸️

## Pipeline Health Indicators

```
🟢 Healthy Pipeline:
• 5-10 active applications
• Mix of stages (not all "applied")
• Regular movement through stages
• 1-2 new applications/week

🟡 Warning Signs:
• <3 active applications
• All in same stage
• No movement in 7+ days
• No new applications in 2 weeks

🔴 Needs Attention:
• 0 active applications
• Multiple expired opportunities
• High decline rate (>80%)
• Stuck in research phase
```

## Integration

List command helps identify:
- Which applications need `/cv:track` updates
- Where to run `/cv:interview` for prep
- Which declined apps need `/cv:learn`
- Overall pipeline health for `/cv:stats`

## Best Practices

1. **Review daily** during active search
2. **Keep status current** - Update immediately when things change
3. **Maintain pipeline** - Aim for 5-10 active applications
4. **Act on suggestions** - Follow up when prompted
5. **Clean up old apps** - Archive after 30 days of inactivity

## Next Steps

Based on list output:
- Update stale statuses with `/cv:track`
- Prepare for upcoming interviews with `/cv:interview`
- Follow up on applications with no response
- Add new applications to maintain pipeline
- Review closed applications with `/cv:learn`