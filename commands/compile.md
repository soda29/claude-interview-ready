# /cv:compile - Generate PDF from Typst Source

Compile your tailored CV into a professional PDF using Typst.

## Usage
```
/cv:compile [--format <pdf|html|png>] [--ats] [--no-color] [--single-page]
```

## Description
Converts the Typst source file into a polished PDF (or other format) ready for submission.

## Options
- `--format <type>` - Output format: pdf (default), html, png
- `--ats` - Generate ATS-optimized version with simple formatting
- `--no-color` - Black and white version for printing
- `--single-page` - Force content to fit on one page

## Prerequisites
Requires Typst installed:
```bash
# macOS
brew install typst

# Or download from
https://github.com/typst/typst/releases
```

## Process

1. **Validate Source**
   - Check Typst syntax
   - Verify all placeholders replaced
   - Ensure required packages available

2. **Apply Template**
   - Load appropriate template (em/director/ic)
   - Apply silver-dev-cv styling
   - Set document metadata

3. **Generate Output**
   - Compile to specified format
   - Optimize for purpose (ATS, print, etc.)
   - Validate output quality

## Implementation

```python
def cv_compile(format='pdf', ats=False, no_color=False, single_page=False):
    # Get current application folder
    app_folder = get_current_application()
    source_file = f"{app_folder}/cv-source.typ"

    # Validate source exists
    if not os.path.exists(source_file):
        raise FileNotFoundError("No cv-source.typ found. Run /cv:tailor first.")

    # Prepare compilation options
    if ats:
        # Use ATS-friendly template
        template = "templates/ats-optimized.typ"
        output_name = "cv-final-ats"
    else:
        output_name = "cv-final"

    if no_color:
        # Add grayscale filter
        compile_opts = "--color=false"

    if single_page:
        # Adjust margins and spacing
        compile_opts += " --single-page"

    # Compile with Typst
    output_file = f"{app_folder}/{output_name}.{format}"
    result = subprocess.run([
        "typst", "compile",
        source_file,
        output_file,
        compile_opts
    ])

    # Validate output
    if result.returncode == 0:
        validate_output(output_file, format)
        return output_file
    else:
        handle_compilation_error(result)
```

## Example Usage

### Standard PDF Generation
```bash
/cv:compile

📄 Compiling CV to PDF
━━━━━━━━━━━━━━━━━━━━

🔍 Validating source...
✅ Syntax check passed
✅ All placeholders replaced
✅ Template loaded: em-focused.typ

⚙️ Compiling with Typst...
[########################################] 100%

✅ PDF generated successfully!
━━━━━━━━━━━━━━━━━━━━━━━━━━━
📄 File: cv-final.pdf
📏 Pages: 2
📊 Size: 84 KB
🎨 Format: Professional with subtle color

📋 Next steps:
1. Review the PDF for any issues
2. Submit through application portal
3. Run /cv:track to update status
```

### ATS-Optimized Version
```bash
/cv:compile --ats

🤖 Generating ATS-Optimized Version
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

Applying ATS optimizations:
• Simple layout (no columns)
• Standard fonts only
• No graphics or icons
• Plain section headers
• Standard date formats

✅ ATS version generated: cv-final-ats.pdf

💡 Tips for ATS submission:
• Upload PDF (not Word) when possible
• Copy-paste into text fields as backup
• Check parsing at jobscan.co
```

### Multiple Formats
```bash
/cv:compile --format html

🌐 Generating HTML Version
━━━━━━━━━━━━━━━━━━━━━━━
✅ Generated: cv-final.html
Use for: Portfolio websites, email viewing

/cv:compile --format png

🖼️ Generating PNG Version
━━━━━━━━━━━━━━━━━━━━━━━
✅ Generated: cv-final.png
Use for: Social media, preview images
```

## Typst Source Structure

Your `cv-source.typ` should follow this structure:
```typst
#import "@preview/silver-dev-cv:1.0.2": *

#show: cv.with(
  font-type: "PT Serif",
  name: "Your Name",
  address: "Location",
  contacts: (
    (text: "LinkedIn", link: "https://linkedin.com/..."),
    (text: "email@example.com", link: "mailto:...")
  ),
)

#section[Summary]
#descript[Your tailored summary...]

#section("Experience")
#job(
  position: "Title",
  institution: [Company],
  date: "Date Range",
  description: [
    - Achievement 1
    - Achievement 2
  ],
)
```

## Troubleshooting

### Common Issues

**Error: "Package not found: silver-dev-cv"**
```bash
# Install the package
typst packages install @preview/silver-dev-cv:1.0.2
```

**Error: "Compilation failed"**
```bash
# Check syntax
typst compile cv-source.typ --diagnostic-format=human

# Common fixes:
- Escape special characters: & → \&
- Close all brackets
- Remove non-UTF8 characters
```

**Warning: "Content overflow"**
```bash
# Content too long for page
/cv:compile --single-page
# Or edit cv-source.typ to reduce content
```

## Quality Checks

After compilation, the system checks:
1. **Page count** - Warns if >2 pages for most roles
2. **File size** - Warns if >500KB (may have issues uploading)
3. **Text extraction** - Ensures text is selectable (not image)
4. **Link validation** - Checks that links are clickable

## Output Files

Standard compilation creates:
- `cv-final.pdf` - Main submission version
- `cv-final-ats.pdf` - ATS-optimized (if requested)
- `cv-final-print.pdf` - Print-friendly (if requested)

## Best Practices

1. **Always review** the PDF before submitting
2. **Test links** - Ensure email and LinkedIn links work
3. **Check formatting** - Look for orphaned lines, bad breaks
4. **Verify data** - Ensure all info is current and accurate
5. **Keep copies** - Save each version submitted

## Next Steps

After compilation:
1. Review the generated PDF carefully
2. Submit through the appropriate channel
3. Run `/cv:track {company} applied` to update status
4. Save a copy with the application name for records