# CV Management System - Command Reference

## Quick Start Commands

| Command | Purpose | Example |
|---------|---------|---------|
| `/cv:setup` | Initial deep profile configuration | `/cv:setup` |
| `/cv:apply` | Start new job application | `/cv:apply stripe engineering-manager` |
| `/cv:tailor` | Optimize CV for specific JD | `/cv:tailor` |
| `/cv:compile` | Generate PDF from Typst | `/cv:compile` |
| `/cv:interview` | Prepare for interview | `/cv:interview` |

## Complete Command Reference

### Core Commands

#### `/cv:setup`
**Purpose**: Deep profile configuration through guided conversation

**Usage**: `/cv:setup`

**Process**:
1. Initiates 30-45 minute conversational interview
2. Explores professional journey, skills, aspirations
3. Creates complete profile structure
4. Generates initial templates

**Output**:
- `profile/` directory with all personal data
- Configured templates for three personas
- Ready-to-use CV system

**Options**:
- `--quick`: Shorter 15-minute version (less comprehensive)
- `--update`: Update existing profile with new information
- `--section [name]`: Update specific section only

---

#### `/cv:apply {company} {role}`
**Purpose**: Create new job application folder and begin tailoring process

**Usage**: `/cv:apply google senior-backend-engineer`

**Process**:
1. Creates application folder: `applications/google-sbe-2025-01-29/`
2. Prompts for job description (paste or URL)
3. Analyzes JD against your profile
4. Identifies key requirements and keywords
5. Suggests which persona to use (EM/Director/IC)
6. Recommends specific experiences to highlight

**Output**:
- New application folder with structure
- `jd-original.md` with the job description
- `jd-analysis.yaml` with extracted requirements
- `metadata.yaml` with application tracking
- Initial match score and recommendations

**Options**:
- `--url [job-url]`: Fetch JD from URL automatically
- `--persona [em|director|ic]`: Force specific persona
- `--quick`: Skip detailed analysis

---

#### `/cv:tailor`
**Purpose**: Optimize CV for specific job description

**Usage**: `/cv:tailor` (run from application directory)

**Process**:
1. Analyzes JD keywords vs your profile
2. Reorders experiences by relevance
3. Adjusts language to match JD tone
4. Emphasizes relevant achievements
5. Optimizes for ATS compatibility
6. Generates role-specific narrative

**Features**:
- **Keyword Optimization**: Ensures critical keywords present
- **Experience Ranking**: Most relevant experiences first
- **Achievement Selection**: Picks most relevant STAR stories
- **Tone Matching**: Formal/casual based on company culture
- **Length Optimization**: Adjusts to ideal length (usually 2 pages)

**Output**:
- `cv-source.typ` with tailored Typst source
- Match score report
- Suggestions for improvement
- Missing keywords alert

**Options**:
- `--aggressive`: Maximum keyword optimization
- `--conservative`: Minimal changes from base
- `--ats`: Optimize specifically for ATS parsing

---

#### `/cv:compile`
**Purpose**: Generate PDF from Typst source

**Usage**: `/cv:compile` (from application directory)

**Process**:
1. Validates Typst syntax
2. Applies template styling
3. Generates PDF output
4. Optionally generates multiple formats

**Output**:
- `cv-final.pdf` - Primary PDF output
- `cv-final-ats.pdf` - ATS-optimized version (optional)
- `cv-final-print.pdf` - Print-friendly version (optional)

**Options**:
- `--format [pdf|html|docx]`: Output format
- `--ats`: Generate ATS-friendly version
- `--no-color`: Black and white version
- `--single-page`: Force single page

---

#### `/cv:interview`
**Purpose**: Comprehensive interview preparation

**Usage**: `/cv:interview` (from application directory)

**Process**:
1. Analyzes company and role
2. Generates likely questions
3. Maps your STAR stories to questions
4. Researches company culture and values
5. Prepares technical topics to review
6. Creates interview day checklist

**Output Structure**:
```
interview/
├── questions.md          # Categorized likely questions
├── stories.md           # Your STAR stories mapped to questions
├── research.md          # Company research digest
├── technical-prep.md    # Technical topics to review
├── culture-fit.md       # Culture and values alignment
└── day-of.md           # Interview day checklist
```

**Question Categories**:
- Technical deep-dives
- Behavioral (leadership, conflict, failure)
- System design
- Culture fit
- Role-specific scenarios

**Options**:
- `--role [em|director|ic]`: Focus prep for specific level
- `--rounds [phone|onsite|final]`: Specific round prep
- `--company-research`: Deep company research mode

---

### Management Commands

#### `/cv:track {company} {status}`
**Purpose**: Update application status and track progress

**Usage**: `/cv:track stripe phone-screen`

**Statuses**:
- `researching` - Researching the company
- `tailoring` - Preparing CV
- `applied` - Application submitted
- `phone-screen` - Phone interview scheduled
- `technical` - Technical interview scheduled
- `onsite` - Onsite/final rounds scheduled
- `interview-loop` - In interview process
- `offer` - Offer received
- `negotiating` - Negotiating terms
- `accepted` - Offer accepted
- `declined` - Declined by company
- `withdrew` - Withdrew application

**Additional Data** (optional):
- `--date [YYYY-MM-DD]`: Date of status change
- `--notes "text"`: Add notes about the update
- `--next-step "text"`: Document next action
- `--contact "name,email"`: Add recruiter/contact info

---

#### `/cv:stats`
**Purpose**: View metrics and analytics across all applications

**Usage**: `/cv:stats [--period 30d]`

**Metrics Displayed**:
```yaml
Overall:
  Total Applications: 15
  Response Rate: 26.7% (4/15)
  Interview Rate: 20% (3/15)
  Offer Rate: 6.7% (1/15)

By Role Type:
  Engineering Manager: 40% response (4/10)
  Director: 0% response (0/3)
  Backend Engineer: 50% response (1/2)

By Company Type:
  Startup: 50% response
  Enterprise: 10% response

Timeline:
  Average Response Time: 5.2 days
  Average Process Length: 21 days

Keywords Analysis:
  Most Successful: ["distributed systems", "team leadership", "Python"]
  Least Successful: ["blockchain", "gaming"]
```

**Options**:
- `--period [7d|30d|90d|all]`: Time period
- `--by [role|company|keyword]`: Group analysis
- `--export`: Export to CSV

---

#### `/cv:learn {company}`
**Purpose**: Post-mortem analysis to improve future applications

**Usage**: `/cv:learn stripe`

**Prompts**:
1. What was the outcome?
2. What feedback did you receive?
3. What questions stumped you?
4. What would you do differently?
5. What worked well?

**Updates**:
- Profile with new learnings
- Keywords effectiveness data
- Interview question bank
- Strategy refinements

**Output**:
- `feedback.md` in application folder
- Updated profile insights
- Refined strategy recommendations

---

#### `/cv:list`
**Purpose**: List all applications with current status

**Usage**: `/cv:list [--status active]`

**Output Format**:
```
Active Applications:
┌──────────────┬──────────────┬─────────────┬────────────┐
│ Company      │ Role         │ Status      │ Updated    │
├──────────────┼──────────────┼─────────────┼────────────┤
│ Stripe       │ Eng Manager  │ phone-screen│ 2025-01-28 │
│ Datadog      │ Sr Backend   │ applied     │ 2025-01-25 │
│ Notion       │ Eng Manager  │ onsite      │ 2025-01-20 │
└──────────────┴──────────────┴─────────────┴────────────┘
```

**Options**:
- `--status [active|closed|all]`: Filter by status
- `--sort [date|company|status]`: Sort order
- `--verbose`: Show additional details

---

### Utility Commands

#### `/cv:validate`
**Purpose**: Validate CV for common issues

**Checks**:
- ATS compatibility
- Keyword density
- Length appropriateness
- Contact info present
- No typos or grammar issues
- Consistent formatting
- All placeholders replaced

---

#### `/cv:compare {company1} {company2}`
**Purpose**: Compare two job applications to identify patterns

**Analysis**:
- Common keywords
- Similar requirements
- Different emphasis
- Success patterns

---

#### `/cv:export`
**Purpose**: Export profile or applications for backup

**Options**:
- `--profile`: Export profile only
- `--applications`: Export all applications
- `--format [zip|tar|json]`: Export format

---

#### `/cv:import`
**Purpose**: Import profile or applications from backup

**Usage**: `/cv:import backup.zip`

---

### Advanced Commands

#### `/cv:simulate {company} {role}`
**Purpose**: Simulate application without creating folders

**Usage**: `/cv:simulate meta senior-engineer`

**Output**: Match score and recommendations without file creation

---

#### `/cv:batch [file]`
**Purpose**: Process multiple applications from a list

**File Format**:
```yaml
applications:
  - company: Google
    role: Engineering Manager
    url: https://careers.google.com/...
  - company: Meta
    role: Senior Engineer
    url: https://metacareers.com/...
```

---

#### `/cv:ai-review`
**Purpose**: Get AI feedback on your CV

**Analysis**:
- Clarity and impact of achievements
- Narrative coherence
- Keyword optimization
- ATS compatibility
- Suggested improvements

---

## Workflow Examples

### Standard Application Flow
```bash
# 1. Start new application
/cv:apply stripe engineering-manager

# 2. Paste job description when prompted
# 3. Review match score and suggestions

# 4. Tailor CV to the JD
/cv:tailor

# 5. Generate PDF
/cv:compile

# 6. Update status after applying
/cv:track stripe applied

# 7. Prepare for interview when scheduled
/cv:interview

# 8. Track through process
/cv:track stripe phone-screen
/cv:track stripe onsite

# 9. Learn from experience
/cv:learn stripe
```

### Quick Application
```bash
# For roles very similar to your experience
/cv:apply company role --quick
/cv:compile
/cv:track company applied
```

### Batch Processing
```bash
# Process multiple similar roles
/cv:batch tech-companies.yaml
# Reviews all, generates tailored CVs
```

## Tips & Best Practices

### For Best Results
1. **Complete Setup Thoroughly**: The better the system knows you, the better the output
2. **Track Everything**: Every data point helps improve future applications
3. **Learn from Rejections**: Use `/cv:learn` even for rejections
4. **Update Profile Regularly**: New achievements, skills, and experiences
5. **Review Stats Weekly**: Identify what's working and what's not

### Common Patterns
- **Response Rate Low?**: Check keyword match scores
- **No Interviews?**: Review narrative coherence
- **Late-Stage Rejections?**: Update interview prep approach
- **Wrong Level Matches?**: Adjust persona emphasis

### Troubleshooting

**Issue**: "CV too long"
**Solution**: `/cv:tailor --aggressive` to trim less relevant content

**Issue**: "Not enough keywords"
**Solution**: Review JD analysis, update profile with missing skills

**Issue**: "Conflicting narratives"
**Solution**: Choose one primary persona per application

**Issue**: "ATS rejection suspected"
**Solution**: `/cv:compile --ats` for simplified format

Remember: The goal isn't to get any job, but to find the right match where your authentic self aligns with what they need.