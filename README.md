# AI Code Review Agent

Review your code with AI before you commit. No GitHub token needed for local reviews.

```bash
claude review           # Review uncommitted changes
claude review --staged  # Review staged changes
claude review -b main   # Review branch vs main
```

---

## Installation

### Quick Install (Local Review Only)

```bash
git clone https://github.com/aman-janwani/CC-AutoReview.git
cd claude-code-review-setup
chmod +x setup-local.sh && ./setup-local.sh
```

Then authenticate:
```bash
claude auth login
```

**That's it!** Start reviewing your code.

---

## Usage

### Local Review (No GitHub Token!)

```bash
# Review all uncommitted changes
claude review

# Review only staged changes (before commit)
claude review --staged
claude r -s              # short version

# Review your branch against main
claude review --branch main
claude r -b main         # short version

# Review last 3 commits
claude review --commit HEAD~3
claude r -c HEAD~3       # short version

# Review specific files
claude review --files "src/**/*.ts"
```

### PR Review (Requires GitHub Token)

```bash
# Basic PR review
claude review --pr 42 --repo owner/repo

# With JIRA context
claude review --pr 42 PROJ-123 --repo owner/repo
```

For PR reviews, see [Full Setup Guide](SETUP_GUIDE.md).

---

## Recommended Workflow

```bash
# 1. Make your changes
vim src/feature.ts

# 2. Stage changes
git add .

# 3. Review before committing
claude r -s

# 4. Fix any issues, then commit
git commit -m "Add feature"

# 5. Before pushing, review the branch
claude r -b main
```

---

## What It Reviews

| Category | Checks |
|----------|--------|
| **Security** | Injection, secrets, auth issues, OWASP Top 10 |
| **Performance** | N+1 queries, memory leaks, expensive ops |
| **Code Quality** | Naming, DRY, SOLID, dead code |
| **Error Handling** | Missing catches, unhandled promises |
| **Testing** | Missing tests, edge cases |

### Severity Levels

| Icon | Level | Meaning |
|------|-------|---------|
| 🔴 | Critical | Security/data loss - must fix |
| 🟠 | High | Bugs, major issues - should fix |
| 🟡 | Medium | Code quality - fix soon |
| 🟢 | Low | Suggestions - optional |

---

## Supported Languages

| Stack | Auto-detected by |
|-------|------------------|
| **Node.js/TypeScript** | `*.ts`, `*.js`, `package.json` |
| **Android (Kotlin)** | `*.kt`, `build.gradle.kts` |
| **iOS (Swift)** | `*.swift`, `*.xcodeproj` |

Force a specific stack with `--stack`:
```bash
claude review --stack nodejs
```

---

## Command Reference

| Command | What it does |
|---------|--------------|
| `claude review` | Review uncommitted changes |
| `claude review --staged` | Staged changes only |
| `claude review --branch <base>` | Current branch vs base |
| `claude review --commit <ref>` | From ref to HEAD |
| `claude review --files <glob>` | Filter by file pattern |
| `claude review --pr <n> --repo <r>` | GitHub PR review |
| `claude r` | Alias for `review` |
| `claude r -s` | Alias for `--staged` |
| `claude r -b <branch>` | Alias for `--branch` |

---

## Pre-commit Hook (Optional)

Auto-review staged changes before every commit:

```bash
# Create hook
cat > .git/hooks/pre-commit << 'EOF'
#!/bin/bash
echo "🤖 Running AI code review..."
claude review --staged
read -p "Proceed with commit? (y/n) " -n 1 -r
echo
if [[ ! $REPLY =~ ^[Yy]$ ]]; then
    exit 1
fi
EOF

chmod +x .git/hooks/pre-commit
```

---

## GitHub Actions (Optional)

For automated PR reviews, copy `config/ai-code-review.yml` to `.github/workflows/` and add secrets:
- `ANTHROPIC_API_KEY`
- `GH_PAT` (GitHub token)

See [Full Setup Guide](SETUP_GUIDE.md) for details.

---

## Troubleshooting

| Problem | Solution |
|---------|----------|
| `claude: not found` | Run `npm i -g @anthropic-ai/claude-code` |
| Auth error | Run `claude auth login` |
| Wrong stack detected | Use `--stack nodejs/android/ios` |

Debug mode:
```bash
CLAUDE_DEBUG=true claude review
```

---

## Project Structure

```
~/.claude/
├── commands/
│   ├── review.md      # Main review command
│   └── r.md           # Short alias
└── agents/
    ├── code-review-dispatcher.md
    ├── nodejs-code-reviewer.md
    ├── android-code-reviewer.md
    └── ios-code-reviewer.md
```

---

## Adding Custom Reviewers

Create `~/.claude/agents/python-code-reviewer.md` and update the dispatcher.

---

## License

MIT
