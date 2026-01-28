# Quick Reference Card

## Common Commands

```bash
# Review a PR with JIRA context
claude review-pr <PR#> <JIRA-KEY> --repo <owner/repo>

# Review a PR without JIRA
claude review-pr <PR#> --repo <owner/repo>

# Force specific tech stack
claude review-pr <PR#> <JIRA-KEY> --repo <owner/repo> --stack nodejs
claude review-pr <PR#> <JIRA-KEY> --repo <owner/repo> --stack android
claude review-pr <PR#> <JIRA-KEY> --repo <owner/repo> --stack ios
```

## Examples

```bash
# Node.js API
claude review-pr 42 PROJ-123 --repo my-org/my-api

# Android App
claude review-pr 15 PROJ-45 --repo my-org/my-android-app

# iOS App
claude review-pr 8 PROJ-12 --repo my-org/my-ios-app

# Without JIRA issue
claude review-pr 10 --repo my-org/my-api
```

## Troubleshooting

```bash
# Test MCP connections
claude mcp test github
claude mcp test atlassian

# View MCP logs
claude mcp logs

# Check credentials
cat ~/.claude-code/.env

# Enable debug mode
export CLAUDE_DEBUG=true
```

## Branch Naming Convention

For automatic JIRA detection, name branches like:
```
feature/PROJ-123-add-new-feature
bugfix/PROJ-45-fix-crash
hotfix/PROJ-12-urgent-fix
```

## Environment Variables

| Variable | Description |
|----------|-------------|
| `GITHUB_PERSONAL_ACCESS_TOKEN` | GitHub PAT with repo access |
| `ATLASSIAN_API_TOKEN` | Atlassian API token |
| `ATLASSIAN_USER_EMAIL` | Your Atlassian email |
| `MAX_MCP_OUTPUT_TOKENS` | Token limit (default: 50000) |
| `CLAUDE_DEBUG` | Enable verbose logging |

## File Locations

```
~/.claude-code/
├── mcp_settings.json    # MCP server config
├── .env                 # Credentials
├── agents/              # Review agents
│   ├── nodejs-code-reviewer.md
│   ├── android-code-reviewer.md
│   ├── ios-code-reviewer.md
│   └── code-review-dispatcher.md
└── commands/
    └── review-pr.md
```

## Severity Levels

| Icon | Level | Action |
|------|-------|--------|
| :red_circle: | Critical | Must fix before merge |
| :orange_circle: | High | Should fix before merge |
| :yellow_circle: | Medium | Should fix, can merge |
| :green_circle: | Low | Optional improvement |
