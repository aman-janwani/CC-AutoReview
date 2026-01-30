# Quick Reference Card

Print this and keep it handy!

## Most Common Commands

```bash
claude r -s          # Review staged changes (before commit)
claude r -b main     # Review branch vs main (before push)
claude r             # Review all uncommitted changes
```

## Local Review (No Token Needed)

| Command | What |
|---------|------|
| `claude review` | All uncommitted changes |
| `claude review --staged` or `-s` | Staged only |
| `claude review --unstaged` or `-u` | Unstaged only |
| `claude review --branch main` or `-b main` | Branch diff |
| `claude review --commit HEAD~3` or `-c HEAD~3` | Last N commits |
| `claude review --files "*.ts"` or `-f "*.ts"` | Filter files |
| `claude review --stack nodejs` | Force tech stack |

## PR Review (Needs GitHub Token)

| Command | What |
|---------|------|
| `claude review --pr 42 --repo org/repo` | Review PR |
| `claude review --pr 42 JIRA-123 --repo org/repo` | PR + JIRA context |

## Short Aliases

| Long | Short |
|------|-------|
| `review` | `r` |
| `--staged` | `-s` |
| `--unstaged` | `-u` |
| `--branch` | `-b` |
| `--commit` | `-c` |
| `--files` | `-f` |

## Workflow Cheatsheet

```bash
# Daily development
git add .
claude r -s         # Review before commit
git commit -m "..."

# Before pushing
claude r -b main    # Review branch

# After changes requested
# fix code...
claude r -s         # Review fixes
git commit --amend
```

## Severity Legend

| Icon | Level | Action |
|------|-------|--------|
| 🔴 | Critical | Must fix |
| 🟠 | High | Should fix |
| 🟡 | Medium | Fix soon |
| 🟢 | Low | Optional |

## Tech Stack Detection

| Files | Stack |
|-------|-------|
| `*.ts`, `*.js`, `package.json` | Node.js |
| `*.kt`, `build.gradle.kts` | Android |
| `*.swift`, `*.xcodeproj` | iOS |

Override with `--stack nodejs|android|ios`

## Troubleshooting

```bash
# Not found?
npm i -g @anthropic-ai/claude-code

# Auth issues?
claude auth login

# Debug mode
CLAUDE_DEBUG=true claude r

# Test MCP (for PR reviews)
claude mcp test github
```

## Pre-commit Hook

```bash
echo '#!/bin/bash
claude r -s' > .git/hooks/pre-commit
chmod +x .git/hooks/pre-commit
```

## Config Locations

```
~/.claude/commands/review.md  # Main command
~/.claude/commands/r.md       # Alias
~/.claude/agents/             # Reviewer definitions
```

## Environment Variables (PR Mode)

| Variable | Description |
|----------|-------------|
| `GITHUB_PERSONAL_ACCESS_TOKEN` | GitHub PAT with repo access |
| `ATLASSIAN_API_TOKEN` | Atlassian API token |
| `ATLASSIAN_USER_EMAIL` | Your Atlassian email |
| `CLAUDE_DEBUG` | Enable verbose logging |
