# AI Code Review Setup with Claude Code

## Overview

This guide sets up automated AI code review using Claude Code with MCP (Model Context Protocol) integration for GitHub and Atlassian JIRA.

### Supported Tech Stacks
- **Node.js Backend** (Express, NestJS, Fastify)
- **Android** (Kotlin/Jetpack Compose)
- **iOS** (Swift/SwiftUI)

---

## Prerequisites

1. **Claude Code CLI** installed
2. **GitHub Personal Access Token** with repo permissions
3. **Atlassian API Token** from https://id.atlassian.com/manage-profile/security/api-tokens
4. **Node.js 18+** installed (for MCP servers)

---

## Step 1: Install Claude Code

```bash
# Install Claude Code CLI
npm install -g @anthropic-ai/claude-code

# Verify installation
claude --version

# Authenticate (this will open browser)
claude auth login
```

---

## Step 2: Set Up MCP Servers

### 2.1 Install MCP Servers

```bash
# Create MCP directory
mkdir -p ~/.claude-code/mcp-servers
cd ~/.claude-code/mcp-servers

# Install GitHub MCP
npm install @modelcontextprotocol/server-github

# Install Atlassian MCP (official)
npm install @modelcontextprotocol/server-atlassian
```

### 2.2 Configure MCP Settings

Create or update `~/.claude-code/mcp_settings.json`:

```json
{
  "mcpServers": {
    "github": {
      "command": "npx",
      "args": ["-y", "@modelcontextprotocol/server-github"],
      "env": {
        "GITHUB_PERSONAL_ACCESS_TOKEN": "<YOUR_GITHUB_PAT>"
      }
    },
    "atlassian": {
      "command": "npx",
      "args": ["-y", "@modelcontextprotocol/server-atlassian", "--confluence-url", "https://YOUR_ORG.atlassian.net/wiki", "--jira-url", "https://YOUR_ORG.atlassian.net"],
      "env": {
        "ATLASSIAN_API_TOKEN": "<YOUR_ATLASSIAN_API_TOKEN>",
        "ATLASSIAN_USER_EMAIL": "<YOUR_ATLASSIAN_EMAIL>"
      }
    }
  }
}
```

### 2.3 Create Environment Variables File

Create `~/.claude-code/.env`:

```bash
# GitHub
GITHUB_PERSONAL_ACCESS_TOKEN=ghp_xxxxxxxxxxxxxxxxxxxx

# Atlassian
ATLASSIAN_API_TOKEN=ATATT3xxxxxxxxxxxxxxxxxxx
ATLASSIAN_USER_EMAIL=your-email@company.com

# Token limits (adjust based on your usage)
MAX_MCP_OUTPUT_TOKENS=50000
```

---

## Step 3: Set Up Sub-Agents

Copy the agent files from the `agents/` directory to your Claude Code config:

```bash
# Create agents directory
mkdir -p ~/.claude-code/agents

# Copy agent files
cp agents/*.md ~/.claude-code/agents/
```

### Available Agents:
- `nodejs-code-reviewer.md` - Node.js/Express/NestJS backend review
- `android-code-reviewer.md` - Kotlin/Jetpack Compose review
- `ios-code-reviewer.md` - Swift/SwiftUI review
- `code-review-dispatcher.md` - Routes to appropriate reviewer

---

## Step 4: Set Up Custom Commands

Copy the command files to your Claude Code config:

```bash
# Create commands directory
mkdir -p ~/.claude-code/commands

# Copy command files
cp commands/*.md ~/.claude-code/commands/
```

### Available Commands:
- `review-pr` - Main code review command

---

## Step 5: Usage

### Basic Usage

```bash
# Review a PR with JIRA context
claude review-pr <GITHUB_PR_NUMBER> <JIRA_ISSUE_ID> --repo <owner/repo>

# Examples:
claude review-pr 42 PROJ-123 --repo my-org/my-api
claude review-pr 15 PROJ-45 --repo my-org/my-android-app
claude review-pr 8 PROJ-12 --repo my-org/my-ios-app
```

### Review Without JIRA

```bash
claude review-pr 42 --repo my-org/my-api
```

### Review Specific Stack

```bash
claude review-pr 42 PROJ-123 --repo my-org/my-api --stack nodejs
claude review-pr 15 PROJ-45 --repo my-org/my-android-app --stack android
```

---

## Step 6: Automate with GitHub Actions (Optional)

Add `.github/workflows/ai-code-review.yml` to your repositories. See the `config/ai-code-review.yml` file for a template.

Required GitHub Secrets:
- `ANTHROPIC_API_KEY`
- `ATLASSIAN_API_TOKEN`
- `ATLASSIAN_USER_EMAIL`

---

## Troubleshooting

### MCP Connection Issues

```bash
# Test GitHub MCP
claude mcp test github

# Test Atlassian MCP
claude mcp test atlassian

# Check MCP logs
claude mcp logs
```

### Token Usage

Monitor token usage by setting:
```bash
export CLAUDE_DEBUG=true
```

### Common Issues

1. **"MCP server not found"** - Ensure npm packages are installed globally or path is correct
2. **"Authentication failed"** - Regenerate API tokens and update config
3. **"Rate limited"** - Set `MAX_MCP_OUTPUT_TOKENS` lower or add delays between reviews

---

## File Structure

```
~/.claude-code/
├── mcp_settings.json      # MCP server configuration
├── .env                   # Environment variables
├── agents/
│   ├── nodejs-code-reviewer.md
│   ├── android-code-reviewer.md
│   ├── ios-code-reviewer.md
│   └── code-review-dispatcher.md
└── commands/
    └── review-pr.md
```

---

## Next Steps

1. Set up GitHub Personal Access Token
2. Set up Atlassian API Token
3. Configure MCP settings
4. Test with a real PR
5. (Optional) Set up GitHub Actions automation

---

## Support

For issues or improvements, the workflow can be customized by modifying the agent prompts in `~/.claude-code/agents/`.
