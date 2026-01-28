# AI Code Review Agent

Automated PR code reviews powered by Claude AI. Supports **Node.js**, **Android**, and **iOS** projects.

---

## Quick Start (3 Steps)

### Step 1: Get a GitHub Token
1. Go to **[github.com/settings/tokens](https://github.com/settings/tokens)**
2. Click **"Generate new token (classic)"**
3. Check `repo` and `read:org` scopes
4. Copy the token

### Step 2: Run Setup
```bash
git clone https://github.com/anthropics/claude-code-review-setup.git
cd claude-code-review-setup
chmod +x setup.sh && ./setup.sh
```

### Step 3: Add Your Token
```bash
# Open the config file
nano ~/.claude-code/mcp_settings.json

# Replace <YOUR_GITHUB_PAT> with your token from Step 1
# Save and exit (Ctrl+X, then Y, then Enter)
```

**Done!** Now authenticate and start reviewing:
```bash
claude auth login
claude review-pr 123 --repo your-org/your-repo
```

---

## Usage

```bash
# Basic review
claude review-pr <PR_NUMBER> --repo <owner/repo>

# With JIRA issue context
claude review-pr <PR_NUMBER> <JIRA_KEY> --repo <owner/repo>

# Examples
claude review-pr 42 --repo facebook/react
claude review-pr 42 PROJ-123 --repo my-company/my-api
```

---

## What It Reviews

| Category | Checks |
|----------|--------|
| **Security** | OWASP Top 10, injection, secrets, auth |
| **Performance** | N+1 queries, memory leaks, caching |
| **Code Quality** | Naming, DRY, SOLID, dead code |
| **Architecture** | Patterns, separation of concerns |
| **Testing** | Coverage, edge cases, mocking |

**Severity Levels:**
- 🔴 Critical - Must fix
- 🟠 High - Should fix
- 🟡 Medium - Fix soon
- 🟢 Low - Nice to have

---

## Optional: Add JIRA Integration

To pull issue context from JIRA:

1. Get an API token from **[id.atlassian.com/manage-profile/security/api-tokens](https://id.atlassian.com/manage-profile/security/api-tokens)**

2. Update `~/.claude-code/mcp_settings.json`:
```json
"atlassian": {
  "command": "npx",
  "args": ["-y", "@modelcontextprotocol/server-atlassian",
           "--jira-url", "https://YOUR_ORG.atlassian.net"],
  "env": {
    "ATLASSIAN_API_TOKEN": "your-token-here",
    "ATLASSIAN_USER_EMAIL": "your-email@company.com"
  }
}
```

---

## Troubleshooting

| Problem | Solution |
|---------|----------|
| `claude: command not found` | Run `npm install -g @anthropic-ai/claude-code` |
| Connection errors | Check your token in `~/.claude-code/mcp_settings.json` |
| Auth failed | Run `claude auth login` again |

**Debug mode:**
```bash
export CLAUDE_DEBUG=true
claude review-pr 42 --repo my-org/my-repo
```

---

## Automate with GitHub Actions

Copy `config/ai-code-review.yml` to your repo at `.github/workflows/ai-code-review.yml`

Add these secrets in repo settings:
- `ANTHROPIC_API_KEY`
- `ATLASSIAN_API_TOKEN` (optional)
- `ATLASSIAN_USER_EMAIL` (optional)

---

## Supported Tech Stacks

| Stack | Reviewer | What It Checks |
|-------|----------|----------------|
| **Node.js** | `nodejs-code-reviewer` | Express, NestJS, Prisma, security, API design |
| **Android** | `android-code-reviewer` | Kotlin, Compose, MVVM, Play Store guidelines |
| **iOS** | `ios-code-reviewer` | Swift, SwiftUI, concurrency, App Store guidelines |

Want more stacks? Add your own reviewer in `agents/` folder!

---

## Project Structure

```
~/.claude-code/
├── mcp_settings.json     # Your tokens go here
├── agents/
│   ├── nodejs-code-reviewer.md
│   ├── android-code-reviewer.md
│   └── ios-code-reviewer.md
└── commands/
    └── review-pr.md
```

---

## Contributing

PRs welcome! You can:
- Add reviewers for Python, Go, React, etc.
- Improve review checklists
- Add GitLab/Bitbucket support

---

## License

MIT - Use freely!
