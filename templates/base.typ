// Base CV Template - Balanced for all roles
// Uses silver-dev-cv package for professional formatting

#import "@preview/silver-dev-cv:1.0.2": *

// CV Configuration from profile data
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

// Professional Summary - Adaptable based on role
#section[Summary]
#descript[{{PROFESSIONAL_SUMMARY}}]

#sectionsep

// Experience Section - Order and emphasis varies by target
#section("Experience")

// Most Recent/Relevant Role First
#job(
  position: "{{POSITION_1}}",
  institution: [{{COMPANY_1}}],
  location: "{{LOCATION_1}}",
  date: "{{DATE_1}}",
  description: [
    {{ACHIEVEMENTS_1}}
  ],
)

#job(
  position: "{{POSITION_2}}",
  institution: [{{COMPANY_2}}],
  location: "{{LOCATION_2}}",
  date: "{{DATE_2}}",
  description: [
    {{ACHIEVEMENTS_2}}
  ],
)

// Additional roles as needed
{{ADDITIONAL_EXPERIENCE}}

#sectionsep

// Skills Section - Grouped by relevance
#section("Skills")

#oneline-title-item(
  title: "Technical",
  content: [{{TECHNICAL_SKILLS}}],
)

#oneline-title-item(
  title: "Leadership",
  content: [{{LEADERSHIP_SKILLS}}],
)

{{ADDITIONAL_SKILLS}}

#sectionsep

// Key Projects or Achievements
#section("Key {{SECTION_TYPE}}")

{{KEY_ITEMS}}

// Education if relevant
{{EDUCATION_SECTION}}

// Set document metadata
#set document(
  author: "{{NAME}}",
  title: "{{NAME}} - {{ROLE}} - {{COMPANY}} - {{DATE_SHORT}}"
)