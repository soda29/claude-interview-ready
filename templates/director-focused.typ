// Director of Engineering Focused Template
// Emphasizes strategic leadership, organizational scale, and business alignment
// UPDATED: Following Business Panel Guidelines (hybrid format, no bloat, proper spacing)

#import "@preview/silver-dev-cv:1.0.2": *

#set document(
  author: "{{NAME}}",
  title: "{{NAME}} - Director of Engineering - {{COMPANY}} - {{DATE}}"
)

#show: cv.with(
  font-type: "PT Serif",
  continue-header: "false",
  name: "{{NAME}}",
  address: "{{LOCATION}}",
  lastupdated: "true",
  pagecount: "true",
  date: "{{DATE}}",
  contacts: (
    (text: "LinkedIn", link: "{{LINKEDIN}}"),
    (text: "{{EMAIL}}", link: "mailto:{{EMAIL}}")
  ),
)

// Director-focused summary emphasizing strategic impact
#section[Executive Summary]
#descript[
{{DIRECTOR_SUMMARY}}
]

#sectionsep

// Executive Leadership Experience - Following Panel Hybrid Format
// Format: 2-3 line paragraph + 3-4 focused bullets per role
// IMPORTANT: Description goes OUTSIDE #job() for proper line breaks
#section("Executive Leadership Experience")

#job(
  position: "{{POSITION_1}}",
  institution: [{{COMPANY_1}}],
  location: "{{LOCATION_1}}",
  date: "{{DATE_1}}",
)

{{PARAGRAPH_1}}

- {{ACHIEVEMENT_1_1}}
- {{ACHIEVEMENT_1_2}}
- {{ACHIEVEMENT_1_3}}
- {{ACHIEVEMENT_1_4}}

#job(
  position: "{{POSITION_2}}",
  institution: [{{COMPANY_2}}],
  location: "{{LOCATION_2}}",
  date: "{{DATE_2}}",
)

{{PARAGRAPH_2}}

- {{ACHIEVEMENT_2_1}}
- {{ACHIEVEMENT_2_2}}
- {{ACHIEVEMENT_2_3}}
- {{ACHIEVEMENT_2_4}}

#sectionsep

// Earlier Experience
#section("Earlier Experience")

#job(
  position: "{{POSITION_3}}",
  institution: [{{COMPANY_3}}],
  location: "{{LOCATION_3}}",
  date: "{{DATE_3}}",
)

{{EARLIER_SUMMARY}}

#sectionsep

// Optional: Minimal Core Competencies (ONLY if ATS keywords needed)
// Panel recommendation: Keep this under 3 lines total or delete entirely
#section("Core Competencies")
#descript[
{{CORE_COMPETENCIES}}
]

// Optional: Education (if relevant)
{{EDUCATION_SECTION}}
