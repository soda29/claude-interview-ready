# /cv:track - Update Application Status

Track the status of your job applications throughout the process.

## Usage
```
/cv:track <company> <status> [--date <YYYY-MM-DD>] [--notes "text"] [--next "action"]
```

## Description
Updates and tracks the status of a job application, maintaining a history of all status changes with timestamps and notes.

## Parameters
- `company` - Company name (must match existing application folder)
- `status` - New status (see valid statuses below)

## Options
- `--date <YYYY-MM-DD>` - Date of status change (default: today)
- `--notes "text"` - Additional notes about the update
- `--next "action"` - Next action to take
- `--contact "name,email"` - Add/update contact information

## Valid Statuses
| Status | Description | Typical Next Step |
|--------|-------------|-------------------|
| `researching` | Investigating opportunity | Complete research, apply |
| `tailoring` | Preparing application | Finish CV, submit |
| `applied` | Application submitted | Wait for response |
| `acknowledged` | Application confirmed received | Wait for screening |
| `phone-screen` | Phone interview scheduled | Prepare for call |
| `technical` | Technical interview scheduled | Technical prep |
| `onsite` | Onsite/final rounds scheduled | Full interview prep |
| `completed` | All interviews done | Wait for decision |
| `offer` | Offer received | Review and decide |
| `negotiating` | In negotiation | Continue discussion |
| `accepted` | Offer accepted | Prepare for start |
| `declined` | Rejected by company | Learn and move on |
| `withdrew` | Withdrew application | Update records |
| `on-hold` | Process paused | Check back later |

## Implementation

```python
def cv_track(company, status, date=None, notes=None, next_action=None, contact=None):
    # Find application folder
    app_folder = find_application(company)
    if not app_folder:
        raise ValueError(f"No application found for {company}")

    # Load existing metadata
    metadata = load_metadata(app_folder)

    # Validate status
    if status not in VALID_STATUSES:
        raise ValueError(f"Invalid status: {status}")

    # Update status with history
    if not date:
        date = datetime.now().strftime("%Y-%m-%d")

    status_update = {
        "status": status,
        "date": date,
        "notes": notes,
        "next_action": next_action
    }

    # Add to history
    metadata['status']['history'].append(status_update)
    metadata['status']['current'] = status

    # Update contact if provided
    if contact:
        update_contact(metadata, contact)

    # Save updated metadata
    save_metadata(app_folder, metadata)

    # Generate summary
    return generate_status_summary(company, metadata)
```

## Example Usage

### Simple Status Update
```bash
/cv:track stripe applied

✅ Status Updated: Stripe
━━━━━━━━━━━━━━━━━━━━━━━
Previous: tailoring → Current: applied
Date: 2025-01-29
Application: Engineering Manager

Timeline:
• 2025-01-28: researching
• 2025-01-29: tailoring
• 2025-01-29: applied ← NOW

Next steps:
• Wait for response (typically 3-7 days)
• Prepare for potential phone screen
• Continue with other applications
```

### Update with Notes
```bash
/cv:track stripe phone-screen --date 2025-02-03 --notes "Scheduled with Sarah Chen for Tuesday 2pm" --next "Prepare STAR stories"

📞 Phone Screen Scheduled: Stripe
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
Date: 2025-02-03
Interviewer: Sarah Chen
Time: Tuesday 2pm
Next Action: Prepare STAR stories

Days since applied: 5 (fast response! 🎉)

Suggested preparation:
• Run /cv:interview --rounds phone
• Review company research
• Prepare questions to ask
```

### Offer Tracking
```bash
/cv:track datadog offer --notes "185k base, 50k equity, 20k signing" --next "Review with family, respond by Friday"

🎉 Offer Received: Datadog
━━━━━━━━━━━━━━━━━━━━━━━━
Senior Backend Engineer

Compensation:
• Base: $185,000
• Equity: $50,000
• Signing: $20,000
• Total: $235,000 + equity

Timeline:
• Applied: 2025-01-15 (14 days ago)
• Phone: 2025-01-18
• Technical: 2025-01-22
• Onsite: 2025-01-25
• Offer: 2025-01-29

Response needed by: Friday

Other active opportunities:
• Stripe: phone-screen scheduled
• Notion: technical scheduled
Consider timing if negotiating multiple offers
```

### Rejection Handling
```bash
/cv:track amazon declined --notes "Feedback: Looking for more AWS-specific experience"

Application Declined: Amazon
━━━━━━━━━━━━━━━━━━━━━━━━━
Feedback: Looking for more AWS-specific experience

Learning opportunity identified:
• Gap: AWS-specific expertise
• Action: Consider AWS certifications
• Update profile with this feedback

Don't be discouraged:
• Applied: 12
• Active: 8
• Offers: 1
• Response rate: 33% (above average!)

Run /cv:learn amazon to capture full learnings
```

## Status Analytics

When tracking, the system provides:

### Application Metrics
```
Active Applications: 5
├── Stripe: phone-screen (Day 2)
├── Datadog: offer (Day 14)
├── Notion: technical (Day 7)
├── Figma: applied (Day 1)
└── Discord: applied (Day 3)

Stage Distribution:
• Applied: 40%
• Interview: 40%
• Offer: 20%
```

### Timeline Analysis
```
Average Days by Stage:
• Application → Response: 4.5 days
• Phone → Technical: 3 days
• Technical → Onsite: 4 days
• Onsite → Offer: 3 days
• Total cycle: 14.5 days
```

## Automated Reminders

Based on status, the system suggests:

| Status | Days Passed | Reminder |
|--------|------------|----------|
| `applied` | 7 | Consider follow-up |
| `applied` | 14 | Mark as likely declined |
| `phone-screen` | -1 | Interview tomorrow! |
| `offer` | 3 | Respond soon |
| `on-hold` | 30 | Check back on status |

## Integration with Other Commands

### After Applying
```bash
/cv:track company applied
# Automatically updates metrics
# Starts response timer
```

### Before Interview
```bash
/cv:track company phone-screen
# Triggers: "Run /cv:interview for prep"
```

### After Interview
```bash
/cv:track company completed
# Triggers: "Send thank you notes"
```

## Bulk Updates

### Update Multiple
```bash
/cv:track --bulk
Select applications to update:
[1] Stripe - currently: applied
[2] Datadog - currently: phone-screen
[3] Notion - currently: applied

Enter numbers: 1,3
New status: declined
Notes: No response after 14 days

Updated 2 applications
```

## Best Practices

1. **Update immediately** - Track status changes as they happen
2. **Add context** - Notes help with later analysis
3. **Track everything** - Even rejections provide data
4. **Set next actions** - Keep momentum going
5. **Regular reviews** - Weekly status check on all applications

## Next Steps

- Use `/cv:stats` to see overall metrics
- Run `/cv:learn` after rejections or completions
- Keep pipeline full - aim for 5-10 active applications
- Analyze patterns in successful vs unsuccessful applications