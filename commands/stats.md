# /cv:stats - Application Analytics & Metrics

View comprehensive analytics across all job applications.

## Usage
```
/cv:stats [--period <7d|30d|90d|all>] [--by <role|company|status>] [--export]
```

## Description
Analyzes all application data to provide insights on success rates, response times, effective strategies, and areas for improvement.

## Options
- `--period <timeframe>` - Analysis period (default: 30d)
- `--by <dimension>` - Group analysis by role, company type, or status
- `--export` - Export data to CSV for external analysis
- `--verbose` - Show detailed breakdowns

## Metrics Calculated

### Core Metrics
- **Response Rate**: Applications that received any response
- **Interview Rate**: Applications that led to interviews
- **Offer Rate**: Applications that resulted in offers
- **Conversion Funnel**: Rate at each stage
- **Cycle Time**: Average days per stage

### Advanced Analytics
- **Keyword Effectiveness**: Which keywords correlate with success
- **Template Performance**: Which CV variant performs best
- **Company Type Analysis**: Startup vs Enterprise success rates
- **Temporal Patterns**: Best days/times to apply
- **Persona Performance**: EM vs Director vs IC success

## Implementation

```python
def cv_stats(period='30d', by=None, export=False, verbose=False):
    # Load all applications
    applications = load_all_applications()

    # Filter by period
    filtered_apps = filter_by_period(applications, period)

    # Calculate core metrics
    metrics = {
        'total_applications': len(filtered_apps),
        'response_rate': calculate_response_rate(filtered_apps),
        'interview_rate': calculate_interview_rate(filtered_apps),
        'offer_rate': calculate_offer_rate(filtered_apps),
        'avg_response_time': calculate_avg_response_time(filtered_apps),
        'avg_cycle_time': calculate_cycle_time(filtered_apps)
    }

    # Advanced analytics
    analytics = {
        'keyword_analysis': analyze_keywords(filtered_apps),
        'funnel_analysis': build_funnel(filtered_apps),
        'pattern_analysis': find_patterns(filtered_apps),
        'success_factors': identify_success_factors(filtered_apps)
    }

    # Group by dimension if requested
    if by:
        grouped = group_applications(filtered_apps, by)
        metrics['grouped'] = grouped

    # Export if requested
    if export:
        export_to_csv(metrics, analytics)

    return format_stats_report(metrics, analytics, verbose)
```

## Example Usage

### Standard 30-Day Stats
```bash
/cv:stats

📊 Application Statistics - Last 30 Days
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

📈 Overview
───────────
Total Applications:     15
Active:                8 (53%)
Completed:             7 (47%)

🎯 Success Metrics
─────────────────
Response Rate:         40% (6/15) ↑ 10% vs previous period
Interview Rate:        27% (4/15) → 2% vs previous period
Offer Rate:           13% (2/15) ↑ 5% vs previous period

⏱️ Timeline Metrics
──────────────────
Avg Response Time:     4.2 days (industry avg: 7-14 days)
Fastest Response:      1 day (Stripe)
Slowest Response:      12 days (Amazon)
Full Cycle Time:       16 days (application → offer)

📊 Conversion Funnel
───────────────────
Applied:              15 (100%)
    ↓
Response:             6 (40%)
    ↓
Phone Screen:         5 (33%)
    ↓
Technical:            4 (27%)
    ↓
Onsite:               3 (20%)
    ↓
Offer:                2 (13%)

🔑 Success Factors
─────────────────
Keywords that correlate with responses:
• "distributed systems" → 75% response rate
• "team scaling" → 60% response rate
• "Python" → 55% response rate

Weak performers:
• "strategic planning" → 20% response rate
• "budget management" → 15% response rate

💡 Insights
──────────
✅ Strong: EM roles showing 2x better response than Director
✅ Timing: Applications on Tuesday/Wednesday get faster responses
⚠️ Improve: Add more technical keywords to Director applications
⚠️ Consider: Focus on EM roles given higher success rate
```

### Group by Role Type
```bash
/cv:stats --by role

📊 Statistics by Role Type
━━━━━━━━━━━━━━━━━━━━━━━━

Engineering Manager
───────────────────
Applications:         10
Response Rate:       50% (5/10)
Interview Rate:      40% (4/10)
Offer Rate:          20% (2/10)
Avg Response Time:   3.5 days
Success Score:       ⭐⭐⭐⭐

Director of Engineering
──────────────────────
Applications:         3
Response Rate:       0% (0/3)
Interview Rate:      0% (0/3)
Offer Rate:          0% (0/3)
Avg Response Time:   N/A
Success Score:       ⭐
Note: Consider adjusting Director positioning

Senior Backend Engineer
──────────────────────
Applications:         2
Response Rate:       50% (1/2)
Interview Rate:      50% (1/2)
Offer Rate:          0% (0/2)
Avg Response Time:   5 days
Success Score:       ⭐⭐⭐
Note: Limited data, but promising initial response
```

### Detailed Verbose Output
```bash
/cv:stats --verbose

[Includes all above plus...]

📝 Application Details
─────────────────────
Stripe | Engineering Manager
• Status: phone-screen
• Days active: 5
• Match score: 85%
• Keywords matched: 42/48

Datadog | Senior Backend
• Status: offer
• Days to offer: 14
• Match score: 78%
• Keywords matched: 35/42

[... continues for all applications]

🔍 Keyword Deep Dive
───────────────────
Keyword           | Apps | Responses | Success Rate
------------------|------|-----------|-------------
distributed       | 12   | 6         | 50%
kubernetes        | 10   | 5         | 50%
team scaling      | 8    | 5         | 62%
Python           | 15   | 8         | 53%
Ruby             | 3    | 0         | 0%
strategic planning| 5    | 1         | 20%

📅 Temporal Analysis
───────────────────
Day         | Applied | Response Rate
------------|---------|---------------
Monday      | 3       | 33%
Tuesday     | 4       | 50%
Wednesday   | 5       | 60%
Thursday    | 2       | 0%
Friday      | 1       | 0%

Week of Month | Applications | Success Rate
--------------|--------------|-------------
Week 1        | 5           | 40%
Week 2        | 4           | 50%
Week 3        | 3           | 33%
Week 4        | 3           | 0%
```

### Export for External Analysis
```bash
/cv:stats --export

📊 Exporting Application Data
━━━━━━━━━━━━━━━━━━━━━━━━━━━

✅ Exported to: cv-stats-2025-01-29.csv

Includes:
• All application metadata
• Status history
• Keywords analysis
• Response times
• Match scores

You can now analyze in:
• Excel/Google Sheets
• Tableau/Power BI
• Python/R for advanced analytics
```

## Key Insights Provided

### Success Patterns
```
What's Working:
• EM roles with team scaling focus
• Tuesday/Wednesday applications
• Companies < 500 employees
• Match scores > 75%

What's Not:
• Director roles without clear scope match
• Friday applications
• Generic cover letters
• Match scores < 60%
```

### Recommendations
```
Based on your data:

1. Priority Actions:
   • Focus on EM roles (50% response vs 0% Director)
   • Apply Tuesday/Wednesday (60% vs 20% other days)
   • Target match scores >75% before applying

2. Profile Updates Needed:
   • Add more Kubernetes examples (high correlation)
   • Reduce strategic planning emphasis
   • Add quantified team scaling metrics

3. Strategy Adjustments:
   • Pause Director applications until profile stronger
   • Increase EM application volume
   • Consider contract/consulting for Director experience
```

## Trend Analysis

When run regularly, tracks:
```
Week-over-Week Changes:
• Response Rate: ↑ 5%
• Application Quality: ↑ (avg match score 72% → 78%)
• Cycle Time: ↓ 2 days
• Active Pipeline: → steady at 8

Month-over-Month:
• Total Applications: ↑ 50%
• Interview Rate: ↑ 10%
• Offer Rate: ↑ 8%
```

## Integration with Learning

Stats inform `/cv:learn`:
```
Patterns Detected:
• Rejections correlate with missing Ruby experience
• Offers correlate with platform team experience
• Phone screens more successful with quantified achievements

Suggested Profile Updates:
• Add Ruby learning plan
• Emphasize platform work
• Quantify more achievements
```

## Best Practices

1. **Review weekly** - Track trends while data is fresh
2. **Act on insights** - Adjust strategy based on data
3. **Track honestly** - Include rejections for accurate data
4. **Look for patterns** - Not just individual outcomes
5. **Export monthly** - Keep historical records

## Next Steps

Based on stats:
- Adjust application strategy
- Update profile with successful keywords
- Focus on high-performing role types
- Run `/cv:learn` on declined applications
- Optimize for patterns that work