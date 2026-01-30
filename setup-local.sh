#!/bin/bash

# Claude Code Review - Local Setup (No GitHub Token Required!)
# This is the minimal setup for local code review only

set -e

echo ""
echo "  ╔══════════════════════════════════════════════════════════╗"
echo "  ║       🤖 AI Code Review - Local Setup                    ║"
echo "  ║       Review your code before you commit!                ║"
echo "  ╚══════════════════════════════════════════════════════════╝"
echo ""

# Colors
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
CYAN='\033[0;36m'
BOLD='\033[1m'
NC='\033[0m'

print_step() {
    echo -e "${BLUE}▶${NC} $1"
}

print_success() {
    echo -e "${GREEN}✓${NC} $1"
}

print_warn() {
    echo -e "${YELLOW}!${NC} $1"
}

print_error() {
    echo -e "${RED}✗${NC} $1"
}

# Check prerequisites
print_step "Checking prerequisites..."

# Check Node.js
if ! command -v node &> /dev/null; then
    print_error "Node.js not found. Install from: https://nodejs.org"
    exit 1
fi

NODE_VERSION=$(node -v | cut -d'v' -f2 | cut -d'.' -f1)
if [ "$NODE_VERSION" -lt 18 ]; then
    print_error "Node.js 18+ required. Current: $(node -v)"
    exit 1
fi
print_success "Node.js $(node -v)"

# Check git
if ! command -v git &> /dev/null; then
    print_error "Git not found"
    exit 1
fi
print_success "Git $(git --version | cut -d' ' -f3)"

echo ""

# Install Claude Code CLI if not present
if ! command -v claude &> /dev/null; then
    print_step "Installing Claude Code CLI..."
    npm install -g @anthropic-ai/claude-code
    print_success "Claude Code CLI installed"
else
    print_success "Claude Code CLI already installed"
fi

echo ""

# Create config directories
print_step "Setting up configuration..."

mkdir -p ~/.claude/commands

# Get script directory
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# Copy command files
cp "$SCRIPT_DIR/commands/review.md" ~/.claude/commands/
cp "$SCRIPT_DIR/commands/r.md" ~/.claude/commands/

# Copy agent files (for reference by the commands)
mkdir -p ~/.claude/agents
cp "$SCRIPT_DIR/agents/"*.md ~/.claude/agents/

print_success "Commands installed"

echo ""
echo -e "${GREEN}══════════════════════════════════════════════════════════${NC}"
echo -e "${GREEN}                    Setup Complete!                        ${NC}"
echo -e "${GREEN}══════════════════════════════════════════════════════════${NC}"
echo ""
echo -e "${BOLD}Quick Start:${NC}"
echo ""
echo -e "  ${CYAN}claude review${NC}           Review all uncommitted changes"
echo -e "  ${CYAN}claude review --staged${NC}  Review staged changes only"
echo -e "  ${CYAN}claude review -b main${NC}   Review branch vs main"
echo ""
echo -e "  ${CYAN}claude r${NC}                Short alias for review"
echo -e "  ${CYAN}claude r -s${NC}             Short for --staged"
echo ""
echo -e "${BOLD}First time?${NC} Run: ${CYAN}claude auth login${NC}"
echo ""
echo -e "${YELLOW}Tip:${NC} Add this to your workflow:"
echo -e "  1. Make changes"
echo -e "  2. ${CYAN}git add .${NC}"
echo -e "  3. ${CYAN}claude r -s${NC}  ← Review before commit!"
echo -e "  4. ${CYAN}git commit${NC}"
echo ""
