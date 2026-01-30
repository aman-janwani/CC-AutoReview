# Install Anywhere

## Already Have Claude Code?

```bash
git clone https://github.com/anthropics/claude-code-review-setup.git
cd claude-code-review-setup
./setup-local.sh
```

That's it. Just copies the commands to `~/.claude/commands/`.

---

## Fresh Install

```bash
git clone https://github.com/anthropics/claude-code-review-setup.git
cd claude-code-review-setup
./setup-local.sh      # Installs Claude Code if needed
claude auth login     # One-time login
```

---

## Usage (Any Project, Any Folder)

```bash
cd /path/to/any/project

claude r -s          # Review staged changes
claude r -b main     # Review branch vs main
claude r             # Review all changes
```

---

## What Gets Installed

```
~/.claude/commands/review.md   # The review command
~/.claude/commands/r.md        # Short alias
~/.claude/agents/*.md          # Reviewer definitions
```

Works globally. No per-project config needed.
