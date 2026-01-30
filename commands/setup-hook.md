# setup-hook Command

Easily add a pre-commit hook that reviews your code before every commit.

## Usage

```bash
claude setup-hook          # Add pre-commit hook to current repo
claude setup-hook --remove # Remove the hook
```

## What This Does

When you run `claude setup-hook`:

### Step 1: Check Git Repository
```bash
# Verify we're in a git repo
git rev-parse --git-dir
```

If not in a git repo, show error and exit.

### Step 2: Create Pre-commit Hook

Create the file `.git/hooks/pre-commit` with this content:

```bash
#!/bin/bash
# AI Code Review Pre-commit Hook
# Installed by: claude setup-hook

echo "🤖 Running AI code review on staged changes..."
echo ""

# Run review on staged changes
claude review --staged

# Check exit status
if [ $? -ne 0 ]; then
    echo ""
    echo "❌ Code review found issues. Please fix them before committing."
    exit 1
fi

echo ""
echo "✅ Code review passed!"
```

### Step 3: Make Executable
```bash
chmod +x .git/hooks/pre-commit
```

### Step 4: Confirm
```
✅ Pre-commit hook installed!

Now every commit will be reviewed automatically.
To skip the hook (emergency only): git commit --no-verify
To remove the hook: claude setup-hook --remove
```

## Remove Mode

When `--remove` flag is provided:

```bash
rm .git/hooks/pre-commit
echo "✅ Pre-commit hook removed."
```

## Notes

- The hook only reviews **staged** changes (not all uncommitted changes)
- If the review finds critical issues, the commit is blocked
- Use `git commit --no-verify` to skip the hook in emergencies
- The hook is local to your machine, not shared via git

## Example

```bash
cd my-project
claude setup-hook

# Now any commit will trigger a review:
git add .
git commit -m "Add feature"  # ← Triggers AI review
```
