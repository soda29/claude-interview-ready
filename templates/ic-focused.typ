// Individual Contributor (Backend Engineer) Focused Template
// Emphasizes technical depth, problem-solving, and hands-on contributions

#import "@preview/silver-dev-cv:1.0.2": *

#show: cv.with(
  font-type: "PT Serif",
  continue-header: "false",
  name: "{{NAME}}",
  address: "{{LOCATION}}",
  lastupdated: "true",
  pagecount: "true",
  date: "{{DATE}}",
  contacts: (
    (text: "GitHub", link: "{{GITHUB}}"),
    (text: "LinkedIn", link: "{{LINKEDIN}}"),
    (text: "{{EMAIL}}", link: "mailto:{{EMAIL}}")
  ),
)

// IC-focused summary emphasizing technical expertise
#section[Technical Profile]
#descript[{{IC_SUMMARY}}
// Example: "Senior backend engineer with deep expertise in distributed systems and cloud architecture.
// Passionate about building scalable, maintainable solutions to complex problems. My leadership experience
// provides unique perspective on technical decisions' organizational impact, enabling me to design
// solutions that balance technical excellence with business pragmatism."
]

#sectionsep

// Technical Experience - focus on hands-on contributions
#section("Technical Experience")

#job(
  position: "{{TITLE}} (Technical Leadership Track)",
  institution: [{{COMPANY}}],
  location: "{{LOCATION}}",
  date: "{{DATE}}",
  description: [
    // Emphasize technical contributions and architecture
    - Architected {{SYSTEM}} handling {{SCALE}} with {{PERFORMANCE}}
    - {{TECHNICAL_ACHIEVEMENT}} using {{TECHNOLOGIES}}
    - Led technical design for {{PROJECT}} improving {{METRIC}} by {{PERCENTAGE}}
    - Mentored engineers on {{TECHNICAL_AREA}} and conducted architecture reviews
    - {{OPEN_SOURCE_OR_INNOVATION}}
  ],
)

{{PREVIOUS_TECHNICAL_ROLES}}

#sectionsep

// Technical Skills - comprehensive and specific
#section("Technical Expertise")

#oneline-title-item(
  title: "Languages",
  content: [{{LANGUAGES_WITH_PROFICIENCY}} // e.g., "Python (Expert), Go (Proficient), JavaScript (Proficient)"],
)

#oneline-title-item(
  title: "Backend & APIs",
  content: [{{BACKEND_TECH}} // e.g., "FastAPI, Django, GraphQL, REST, gRPC, WebSockets"],
)

#oneline-title-item(
  title: "Data & Storage",
  content: [{{DATA_TECH}} // e.g., "PostgreSQL, Redis, Elasticsearch, Kafka, DynamoDB"],
)

#oneline-title-item(
  title: "Infrastructure",
  content: [{{INFRA_TECH}} // e.g., "AWS, Kubernetes, Docker, Terraform, CI/CD"],
)

#oneline-title-item(
  title: "Architecture",
  content: [Microservices, Event-Driven, CQRS, Domain-Driven Design, High Availability],
)

#sectionsep

// Key Technical Projects - detailed implementation focus
#section("Notable Technical Projects")

#project(
  title: [{{PROJECT_NAME_1}}],
  date: [{{DATE}}],
  description: [
    - *Problem*: {{TECHNICAL_CHALLENGE}}
    - *Solution*: {{TECHNICAL_APPROACH}}
    - *Technologies*: {{TECH_STACK_USED}}
    - *Impact*: {{TECHNICAL_METRICS}} // e.g., "Reduced latency by 60%, scaled to 1M requests/sec"
    - *Code*: {{GITHUB_LINK_IF_PUBLIC}}
  ]
)

#project(
  title: [{{PROJECT_NAME_2}}],
  date: [{{DATE}}],
  description: [
    - *Context*: {{BUSINESS_CONTEXT}}
    - *Technical Design*: {{ARCHITECTURE_DECISIONS}}
    - *Implementation*: {{KEY_TECHNICAL_DETAILS}}
    - *Results*: {{PERFORMANCE_IMPROVEMENTS}}
  ]
)

#sectionsep

// System Design & Architecture Examples
#section("System Design & Architecture")

#descript[
{{ARCHITECTURE_PHILOSOPHY}}
// Example: "Designed and implemented multiple distributed systems handling millions of daily transactions.
// Strong focus on observability, resilience, and maintainability. Experience with event-driven architectures,
// CQRS patterns, and microservice orchestration. Deep understanding of CAP theorem trade-offs and
// distributed consensus algorithms."
]

Key Designs:
- {{SYSTEM_1}}: {{BRIEF_DESCRIPTION_AND_SCALE}}
- {{SYSTEM_2}}: {{BRIEF_DESCRIPTION_AND_CHALLENGE}}
- {{SYSTEM_3}}: {{BRIEF_DESCRIPTION_AND_INNOVATION}}

#sectionsep

// Technical Contributions & Learning
#section("Technical Leadership & Contributions")

#oneline-title-item(
  title: "Open Source",
  content: [{{OPEN_SOURCE_CONTRIBUTIONS}}],
)

#oneline-title-item(
  title: "Technical Writing",
  content: [{{BLOG_POSTS_OR_DOCUMENTATION}}],
)

#oneline-title-item(
  title: "Mentorship",
  content: [Tech talks, code review leadership, architecture committee participation],
)

// Optional: Include if relevant
{{CERTIFICATIONS_TECHNICAL}}
{{EDUCATION_CS}}

#set document(
  author: "{{NAME}}",
  title: "{{NAME}} - Senior Backend Engineer - {{COMPANY}} - {{DATE}}"
)