# r Command

**Quick alias for `review`** - because typing is hard.

## Usage

```bash
claude r              # Review all uncommitted changes
claude r -s           # Review staged only (short for --staged)
claude r -b main      # Review branch diff (short for --branch)
claude r -c HEAD~3    # Review last 3 commits (short for --commit)
```

## This is an alias

This command is a shorthand for `review`. All arguments are passed through.

See `review` command for full documentation.

## Quick Reference

| Short | Long | What it does |
|-------|------|--------------|
| `r` | `review` | Review changes |
| `-s` | `--staged` | Staged changes only |
| `-u` | `--unstaged` | Unstaged changes only |
| `-b <branch>` | `--branch <branch>` | Compare to branch |
| `-c <ref>` | `--commit <ref>` | From commit to HEAD |
| `-f <pattern>` | `--files <pattern>` | Filter files |

## Examples

```bash
# Before commit
claude r -s

# Before push
claude r -b main

# Last 5 commits
claude r -c HEAD~5

# Only src folder
claude r -f "src/**/*"
```
