# Command Setup Guide

**Purpose**: Technical instructions for installing and configuring CV management commands

## Overview

Commands are markdown specification files that Claude Code reads and executes. They live in `~/.claude/commands/cv/` and are invoked with `/cv:commandname`.

## Quick Setup (5 minutes)

### For Most Users (Recommended)

```bash
# Navigate to the dist/ directory
cd /path/to/adaptive-cv-system/dist

# Create Claude commands directory if it doesn't exist
mkdir -p ~/.claude/commands

# Symlink the commands (keeps them in sync with updates)
ln -s "$(pwd)/commands" ~/.claude/commands/cv
```

### Verify Installation

Open Claude Code and type:

```
/cv:help
```

You should see:

```
Available CV Commands:
- /cv:setup - Build your profile through guided conversation
- /cv:apply - Start new application with JD analysis
- /cv:tailor - Optimize CV for specific job
- /cv:compile - Generate PDF with Typst
- /cv:interview - Create interview prep materials
- /cv:track - Update application status
- /cv:list - View all applications
- /cv:stats - Analytics and effectiveness tracking
- /cv:learn - Post-mortem after outcomes
```

If you see this, **setup is complete**. Skip to [Testing Your Setup](#testing-your-setup).

If you see "command not found" or similar, continue to troubleshooting below.

## Alternative Setup Methods

### Method 1: Manual Copy (for customization)

Use this if you want to modify commands independently:

```bash
# Create directory
mkdir -p ~/.claude/commands/cv

# Copy all command files
cp /path/to/adaptive-cv-system/dist/commands/* ~/.claude/commands/cv/

# Verify files copied
ls ~/.claude/commands/cv/
```

**Pros**:
- Independent of source directory
- Can modify without affecting original

**Cons**:
- Won't get updates automatically
- Must manually sync changes

### Method 2: Environment Variable (advanced)

Some Claude Code setups support custom command paths:

```bash
# Add to ~/.bashrc or ~/.zshrc
export CLAUDE_COMMANDS_PATH="$HOME/.claude/commands"

# Reload shell
source ~/.bashrc  # or source ~/.zshrc
```

Then symlink or copy commands as above.

## Installation Verification

### Step 1: Check Directory Structure

```bash
ls -la ~/.claude/commands/cv/
```

Expected output:
```
apply.md
compile.md
help.md
interview.md
learn.md
list.md
panel-review.md
setup.md
stats.md
tailor.md
track.md
```

### Step 2: Check Command Recognition

In Claude Code:

```
/cv:
```

Then press TAB. You should see autocomplete suggestions for all CV commands.

### Step 3: Test a Command

```
/cv:help
```

Should display command documentation without errors.

## Troubleshooting

### Issue: "Command not found"

**Symptom**: Typing `/cv:help` shows "command not found" or no output

**Possible causes**:

**1. Commands not in correct location**

```bash
# Check if directory exists
ls ~/.claude/commands/cv/

# If empty or doesn't exist, re-run setup
```

**2. Symlink broken**

```bash
# Check if symlink is valid
ls -la ~/.claude/commands/

# If "cv -> /path/to/nowhere" (red text), symlink is broken
# Remove and recreate:
rm ~/.claude/commands/cv
ln -s /actual/path/to/adaptive-cv-system/dist/commands ~/.claude/commands/cv
```

**3. Permissions issue**

```bash
# Ensure files are readable
chmod -R 755 ~/.claude/commands/cv/

# Check ownership
ls -la ~/.claude/commands/cv/
```

Should show your username, not root.

**4. Claude Code not recognizing commands directory**

Try restarting Claude Code:
- Close all Claude Code windows
- Restart terminal/application
- Try `/cv:help` again

### Issue: "Command exists but doesn't work"

**Symptom**: `/cv:help` shows command, but running it produces errors

**Possible causes**:

**1. Command file corrupted**

```bash
# Check file is valid markdown
head -20 ~/.claude/commands/cv/setup.md
```

Should show readable markdown, not binary garbage.

**2. Claude Code version incompatible**

Check Claude Code version:
```
/version
```

These commands require Claude Code 1.0+. Update if needed.

**3. File encoding issues**

```bash
# Check file encoding
file ~/.claude/commands/cv/setup.md
```

Should show "UTF-8 Unicode text". If not:

```bash
# Convert to UTF-8
iconv -f ISO-8859-1 -t UTF-8 ~/.claude/commands/cv/setup.md > /tmp/setup.md
mv /tmp/setup.md ~/.claude/commands/cv/setup.md
```

### Issue: "Commands work but produce wrong output"

**Symptom**: Commands run but generate incorrect or unexpected results

**Possible causes**:

**1. Old command versions**

If you copied commands instead of symlinking:

```bash
# Check file dates
ls -lt ~/.claude/commands/cv/

# If old, recopy from dist/
cp /path/to/adaptive-cv-system/dist/commands/* ~/.claude/commands/cv/
```

**2. Modified commands**

If you edited commands and broke them:

```bash
# Restore originals
rm ~/.claude/commands/cv/*
cp /path/to/adaptive-cv-system/dist/commands/* ~/.claude/commands/cv/
```

**3. Profile in wrong location**

Commands expect profile in your working directory:

```bash
# Check current directory
pwd

# Should be at project root with profile/ subdirectory
ls profile/
```

If not, either:
- Change to correct directory: `cd /path/to/your/cv/project`
- Or create profile in current location: `mkdir profile`

### Issue: "Symlink vs Copy confusion"

**When to use symlink**:
- ✅ You want to keep commands in sync with source
- ✅ You're not planning to modify commands
- ✅ Your system supports symlinks (macOS, Linux)

**When to copy**:
- ✅ You want to customize commands
- ✅ You're on Windows (symlinks may not work reliably)
- ✅ You want independence from source directory

**To check what you have**:

```bash
ls -la ~/.claude/commands/cv

# Symlink shows: cv -> /path/to/source
# Copy shows: cv/ (regular directory)
```

## Testing Your Setup

### Test 1: Help Command

```
/cv:help
```

**Expected**: List of all 9 commands with descriptions

**If fails**: Commands not installed correctly, revisit installation steps

### Test 2: Setup Command

```
/cv:setup
```

**Expected**: Claude begins guided conversation about your professional history

**If fails**: Check that you're in a directory where you want to create `profile/`

### Test 3: File Creation

After setup, check:

```bash
ls profile/
```

**Expected**: Files like `core.yaml`, `master-profile.md`, etc.

**If fails**: Permissions issue or wrong working directory

## Advanced Configuration

### Custom Command Location

If you want commands somewhere other than `~/.claude/commands/cv/`:

1. Create your preferred location:
   ```bash
   mkdir -p /custom/path/cv-commands
   ```

2. Copy or symlink commands there:
   ```bash
   ln -s /path/to/dist/commands /custom/path/cv-commands
   ```

3. Configure Claude Code (if supported):
   ```bash
   # Add to Claude config (location varies by version)
   echo "commands_path: /custom/path/cv-commands" >> ~/.claude/config.yaml
   ```

### Adding Custom Commands

You can extend the system with your own commands:

1. Create a new markdown file:
   ```bash
   touch ~/.claude/commands/cv/mystatus.md
   ```

2. Write command specification:
   ```markdown
   # /cv:mystatus - Custom status command

   ## Purpose
   Show my custom application tracking view

   ## Behavior
   1. Read all applications from applications/
   2. Display custom metrics I care about
   3. Output in my preferred format

   ## Implementation
   [Detailed instructions for Claude to follow]
   ```

3. Test it:
   ```
   /cv:mystatus
   ```

Claude will read and execute your specification.

### Disabling Specific Commands

If you don't want certain commands available:

```bash
# Rename to disable (Claude won't recognize .bak)
mv ~/.claude/commands/cv/panel-review.md ~/.claude/commands/cv/panel-review.md.bak

# Or delete entirely
rm ~/.claude/commands/cv/panel-review.md
```

## Updating Commands

### If You Used Symlink (Recommended)

```bash
# Navigate to source
cd /path/to/adaptive-cv-system/dist

# Pull updates (if using git)
git pull

# Symlink automatically reflects changes
# No additional action needed
```

### If You Copied Files

```bash
# Backup your modifications (if any)
cp ~/.claude/commands/cv/mystatus.md /tmp/mystatus.md.backup

# Copy new versions
cp /path/to/adaptive-cv-system/dist/commands/* ~/.claude/commands/cv/

# Restore your custom commands
cp /tmp/mystatus.md.backup ~/.claude/commands/cv/mystatus.md
```

### Check for Breaking Changes

After updating:

```bash
# Read changelog (if available)
cat /path/to/adaptive-cv-system/dist/CHANGELOG.md

# Test critical commands
/cv:help
/cv:apply test-company test-role
```

## Uninstalling

### Remove Commands

```bash
# If symlinked
rm ~/.claude/commands/cv

# If copied
rm -rf ~/.claude/commands/cv
```

### Keep Your Profile Data

Commands and profile are separate. Removing commands won't delete your profile:

```bash
# Your profile is safe here
ls profile/
```

To back up profile before uninstalling:

```bash
# Create backup
tar -czf cv-profile-backup-$(date +%Y%m%d).tar.gz profile/ applications/

# Verify backup
tar -tzf cv-profile-backup-*.tar.gz
```

## Platform-Specific Notes

### macOS

- Symlinks work reliably
- Use `brew install typst` for PDF generation
- Commands directory: `~/.claude/commands/cv/`

### Linux

- Symlinks work reliably
- Install Typst from package manager or GitHub
- Commands directory: `~/.claude/commands/cv/`

### Windows

- Symlinks may require admin privileges
- Use copy method instead: `robocopy dist\commands %USERPROFILE%\.claude\commands\cv /E`
- Install Typst from GitHub releases
- Commands directory: `%USERPROFILE%\.claude\commands\cv\`

### WSL (Windows Subsystem for Linux)

- Treat like Linux
- Symlinks work if within WSL filesystem
- If sharing with Windows, use copy method

## Security Considerations

### Command Execution Model

Commands are **specification files**, not executables:
- Claude reads markdown and interprets instructions
- No arbitrary code execution
- You can review all commands (they're just markdown)

### Safe Practices

**Do review commands before installation**:
```bash
# Read what a command does
cat ~/.claude/commands/cv/setup.md
```

**Do keep commands updated**:
```bash
# Check for security fixes
cd /path/to/adaptive-cv-system
git log dist/commands/
```

**Don't run commands from untrusted sources**:
- Only install commands from this distribution
- Review any custom commands before use

### Profile Data Privacy

Commands will read/write to:
- `profile/` directory (your professional history)
- `applications/` directory (per-job tracking)

**This data never leaves your machine** unless you explicitly share it.

Keep sensitive information out of profile:
- ❌ Passwords, API keys
- ❌ Social security numbers
- ❌ Confidential company data
- ✅ Professional achievements (verifiable, public-appropriate)

## Getting Help

**If setup still fails after troubleshooting**:

1. **Check documentation**:
   - Re-read this guide carefully
   - Review [GETTING-STARTED.md](GETTING-STARTED.md)
   - Check [README.md](README.md)

2. **Verify prerequisites**:
   ```bash
   # Claude Code installed?
   which claude  # or similar check

   # Typst installed?
   typst --version

   # Commands directory accessible?
   ls -la ~/.claude/commands/
   ```

3. **Collect diagnostic info**:
   ```bash
   # System info
   uname -a

   # Command setup
   ls -la ~/.claude/commands/cv/

   # Working directory
   pwd
   ls -la profile/

   # Permissions
   id
   ```

4. **Try minimal test**:
   ```bash
   # Create test command
   mkdir -p ~/.claude/commands/test
   echo "# Test Command\nThis is a test" > ~/.claude/commands/test/hello.md

   # Test in Claude
   /test:hello
   ```

If test command works but CV commands don't, issue is with CV command files specifically.

## Next Steps

Once commands are installed and verified:

1. **Read** [GETTING-STARTED.md](GETTING-STARTED.md) for first-use walkthrough
2. **Run** `/cv:setup` to build your profile
3. **Study** [PROFILE-BUILDING-GUIDE.md](PROFILE-BUILDING-GUIDE.md) for mastering the system

---

**Remember**: Command installation is a one-time setup. Once working, you'll rarely need to touch this again. The real work is building your profile and applying to jobs.
