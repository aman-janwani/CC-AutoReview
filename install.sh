#!/bin/bash
# One-liner installer for AI Code Review
# curl -fsSL https://raw.githubusercontent.com/.../install.sh | bash

set -e

REPO_URL="https://github.com/anthropics/claude-code-review-setup.git"
INSTALL_DIR="${HOME}/.claude-code-review"

echo "🤖 Installing AI Code Review..."

# Clone or update repo
if [ -d "$INSTALL_DIR" ]; then
    cd "$INSTALL_DIR" && git pull -q
else
    git clone -q "$REPO_URL" "$INSTALL_DIR"
fi

# Run local setup
cd "$INSTALL_DIR"
chmod +x setup-local.sh
./setup-local.sh

echo ""
echo "🎉 Done! Run 'claude auth login' if this is your first time."
