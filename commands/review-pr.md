# review-pr Command

Review a GitHub Pull Request with AI assistance, optionally using JIRA context.

## Usage

```bash
claude review-pr <PR_NUMBER> [JIRA_ISSUE] --repo <owner/repo> [--stack <stack>]
```

## Arguments

- `PR_NUMBER` (required): GitHub PR number to review
- `JIRA_ISSUE` (optional): JIRA issue key for context (e.g., PP-123, SUK-45)
- `--repo` (required): GitHub repository in format `owner/repo`
- `--stack` (optional): Force specific stack reviewer (nodejs, android, ios)

## Examples

```bash
# Review with JIRA context
claude review-pr 42 PROJ-123 --repo your-org/your-api

# Review without JIRA
claude review-pr 15 --repo your-org/your-android-app

# Force specific stack
claude review-pr 8 PROJ-12 --repo your-org/your-ios-app --stack ios
```

## Workflow

When this command is executed, perform the following steps:

### Step 1: Validate Inputs
```
Verify PR_NUMBER is a valid number
Verify JIRA_ISSUE format if provided (PROJECT-NUMBER)
Verify repo format (owner/repo)
```

### Step 2: Fetch GitHub PR Details
Use GitHub MCP to:
```
1. Get PR metadata (title, description, author, branch)
2. Get list of changed files
3. Get the diff/patch for each changed file
4. Get existing review comments (to avoid duplicates)
5. Get commit messages
```

### Step 3: Fetch JIRA Context (if JIRA_ISSUE provided)
Use Atlassian MCP to:
```
1. Get issue summary and description
2. Get acceptance criteria (from description or subtasks)
3. Get issue type (bug, feature, task)
4. Get priority
5. Get linked issues (if any)
```

### Step 4: Detect Tech Stack
Analyze changed files to determine stack:
```
- *.ts, *.js, package.json → Node.js
- *.kt, build.gradle.kts, AndroidManifest.xml → Android
- *.swift, *.xcodeproj → iOS
```

### Step 5: Load Appropriate Reviewer Agent
Based on detected stack (or --stack flag):
```
nodejs → Load nodejs-code-reviewer.md
android → Load android-code-reviewer.md
ios → Load ios-code-reviewer.md
```

### Step 6: Perform Code Review
Using the loaded agent, review:
```
1. Code quality and standards
2. Security issues
3. Performance concerns
4. Testing coverage
5. Architecture compliance
6. Project-specific checks (VPN, subscriptions, etc.)
```

### Step 7: Check Against JIRA Acceptance Criteria
If JIRA context available:
```
1. Extract acceptance criteria
2. Check if PR addresses each criterion
3. Flag any missing implementations
```

### Step 8: Post Review to GitHub
Using GitHub MCP:
```
1. Post inline comments for specific line issues
2. Post summary comment on PR
3. Set review status (APPROVE, REQUEST_CHANGES, COMMENT)
```

## Output

The command produces:

### Inline Comments
Posted directly on specific lines in the PR:
```
🔴 CRITICAL: SQL Injection vulnerability

The query uses string concatenation instead of parameterized queries.

**Fix:**
Use parameterized query: `db.query('SELECT * FROM users WHERE id = ?', [userId])`
```

### Summary Comment
Posted as a PR comment:
```markdown
## 🤖 AI Code Review - PR #42

**JIRA:** [PROJ-123](https://your-org.atlassian.net/browse/PROJ-123) - Add server health check

### Assessment: REQUEST_CHANGES ❌

| Severity | Issues |
|----------|--------|
| 🔴 Critical | 1 |
| 🟠 High | 2 |
| 🟡 Medium | 3 |
| 🟢 Low | 1 |

### Required Actions
1. 🔴 Fix SQL injection in `userService.ts:45`
2. 🟠 Add input validation in `serverController.ts:23`
3. 🟠 Handle timeout error in `healthCheck.ts:67`

### JIRA Criteria
- ✅ Health check endpoint created
- ✅ Returns server status
- ❌ Missing: Alert on consecutive failures

### Highlights ✨
- Good use of TypeScript types
- Proper error logging implemented
```

## Subsequent Reviews

When reviewing the same PR again (after fixes):
```
1. Check existing review threads
2. Mark resolved issues as done
3. Only review new/modified code
4. Update summary with progress
```

## Error Handling

If errors occur:
```
- MCP connection failure → Suggest checking credentials
- PR not found → Verify PR number and repo
- JIRA not found → Continue without JIRA context
- Rate limit → Suggest retry later
```

## Token Management

To manage token usage:
```bash
export MAX_MCP_OUTPUT_TOKENS=50000
```

For large PRs, the command will:
1. Review in batches if needed
2. Prioritize critical files
3. Note files skipped due to limits
