# review Command

**The universal code review command** - works locally or with GitHub PRs.

## Usage

```bash
# LOCAL REVIEW (no GitHub needed!)
claude review                     # Review all uncommitted changes
claude review --staged            # Review only staged changes
claude review --branch main       # Review current branch vs main
claude review --commit HEAD~3     # Review last 3 commits

# PR REVIEW (requires GitHub token)
claude review --pr 42 --repo owner/repo
claude review --pr 42 JIRA-123 --repo owner/repo
```

## Arguments

### Local Mode (default)
- `--staged` - Review only staged changes (`git diff --cached`)
- `--unstaged` - Review only unstaged changes (`git diff`)
- `--branch <base>` - Review current branch against base branch
- `--commit <ref>` - Review from commit ref to HEAD (e.g., `HEAD~3`, `abc123`)
- `--files <pattern>` - Only review matching files (e.g., `src/**/*.ts`)
- `--stack <stack>` - Force tech stack (nodejs, android, ios, auto)

### PR Mode
- `--pr <number>` - GitHub PR number (switches to PR mode)
- `--repo <owner/repo>` - GitHub repository
- `JIRA_ISSUE` - Optional JIRA issue key for context

## Examples

```bash
# Before committing - review what you're about to commit
claude review --staged

# Before pushing - review your feature branch
claude review --branch main

# Quick review of recent work
claude review --commit HEAD~5

# Review only TypeScript files
claude review --files "**/*.ts"

# Full PR review with JIRA context
claude review --pr 42 PROJ-123 --repo acme/api
```

## Workflow

### Local Mode Workflow

When running in local mode:

#### Step 1: Detect Review Scope
```
If --staged: git diff --cached
If --unstaged: git diff
If --branch <base>: git diff <base>...HEAD
If --commit <ref>: git diff <ref>..HEAD
Default (no flags): git diff HEAD (all uncommitted)
```

#### Step 2: Get Changed Files
```bash
# Get list of changed files based on scope
git diff --name-only [scope]

# Get the actual diff content
git diff [scope]
```

#### Step 3: Read Full File Content
For each changed file, read the current content:
```bash
# Read each file to understand full context
cat <file_path>
```

#### Step 4: Detect Tech Stack
Analyze changed files:
```
*.ts, *.js, package.json → Node.js
*.kt, build.gradle.kts → Android
*.swift, *.xcodeproj → iOS
```

#### Step 5: Load Reviewer Agent
Based on detected stack, mentally load the appropriate reviewer:
```
nodejs → nodejs-code-reviewer guidelines
android → android-code-reviewer guidelines
ios → ios-code-reviewer guidelines
```

#### Step 6: Perform Review
Review each file for:
```
1. Code quality and standards
2. Security vulnerabilities
3. Performance issues
4. Error handling
5. Testing gaps
6. Architecture concerns
```

#### Step 7: Output Review
Print a formatted review to terminal:

```markdown
## 🤖 Code Review

**Scope:** [staged changes / branch diff / etc.]
**Files Changed:** X files, +Y/-Z lines
**Tech Stack:** [detected stack]

---

### Issues Found

#### 🔴 Critical
- **file.ts:42** - SQL injection vulnerability
  ```typescript
  // Problem
  const query = `SELECT * FROM users WHERE id = ${id}`;

  // Fix
  const query = 'SELECT * FROM users WHERE id = ?';
  ```

#### 🟠 High
- **file.ts:67** - Missing error handling
  ...

#### 🟡 Medium
- ...

#### 🟢 Suggestions
- ...

---

### Summary
- ✅ Good: [positive observations]
- ⚠️ Action needed: [X critical, Y high issues]
- 💡 Tip: [optional improvement suggestion]
```

### PR Mode Workflow

When `--pr` flag is provided, follow the PR review workflow:
1. Fetch PR details via GitHub MCP
2. Get diff and changed files
3. Fetch JIRA context if provided
4. Run appropriate reviewer
5. Post review to GitHub

## Output Formats

### Terminal Output (Local Mode)
Review is printed directly to terminal with:
- Color-coded severity levels
- Code snippets with line numbers
- Suggested fixes
- Summary statistics

### GitHub Comments (PR Mode)
- Inline comments on specific lines
- Summary comment on PR
- Review status (APPROVE/REQUEST_CHANGES)

## Smart Features

### Auto-detect Mode
If you run `claude review` in a git repo:
1. Checks if there are uncommitted changes
2. If yes → reviews uncommitted changes
3. If no changes → reviews current branch vs default branch

### File Filtering
```bash
# Only review source files
claude review --files "src/**/*"

# Only TypeScript
claude review --files "**/*.ts"

# Exclude tests
claude review --files "!**/*.test.ts"
```

### Quick Pre-commit Hook
Add to `.git/hooks/pre-commit`:
```bash
#!/bin/bash
claude review --staged --quick
```

## Severity Levels

| Level | Icon | Meaning | Action |
|-------|------|---------|--------|
| Critical | 🔴 | Security/data loss risk | Must fix |
| High | 🟠 | Bugs, major issues | Should fix |
| Medium | 🟡 | Code quality issues | Fix soon |
| Low | 🟢 | Style, minor improvements | Optional |

## Tips

- Run `claude review --staged` before every commit
- Run `claude review --branch main` before pushing
- Use `--files` to focus on specific areas
- Add `--stack` if auto-detection picks wrong stack

## No GitHub Token Needed!

Local mode works entirely with git commands:
- No API tokens required
- No network calls (except to Claude)
- Works offline (if Claude is available)
- Fast and private
