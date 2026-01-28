#!/bin/bash

# Claude Code AI Review - Quick Setup Script
# Run this script to set up AI code review for your projects

set -e

echo "🤖 Claude Code AI Review Setup"
echo "==============================="
echo ""

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Check prerequisites
echo "📋 Checking prerequisites..."

# Check Node.js
if ! command -v node &> /dev/null; then
    echo -e "${RED}❌ Node.js is not installed. Please install Node.js 18+${NC}"
    exit 1
fi

NODE_VERSION=$(node -v | cut -d'v' -f2 | cut -d'.' -f1)
if [ "$NODE_VERSION" -lt 18 ]; then
    echo -e "${RED}❌ Node.js version 18+ required. Current: $(node -v)${NC}"
    exit 1
fi
echo -e "${GREEN}✅ Node.js $(node -v)${NC}"

# Check npm
if ! command -v npm &> /dev/null; then
    echo -e "${RED}❌ npm is not installed${NC}"
    exit 1
fi
echo -e "${GREEN}✅ npm $(npm -v)${NC}"

echo ""
echo "📦 Installing Claude Code CLI..."
npm install -g @anthropic-ai/claude-code

# Verify installation
if ! command -v claude &> /dev/null; then
    echo -e "${RED}❌ Claude Code CLI installation failed${NC}"
    exit 1
fi
echo -e "${GREEN}✅ Claude Code CLI installed${NC}"

echo ""
echo "📁 Setting up configuration directories..."

# Create directories
mkdir -p ~/.claude-code/mcp-servers
mkdir -p ~/.claude-code/agents
mkdir -p ~/.claude-code/commands

echo -e "${GREEN}✅ Directories created${NC}"

echo ""
echo "📦 Installing MCP servers..."

cd ~/.claude-code/mcp-servers

# Install GitHub MCP
npm install @modelcontextprotocol/server-github
echo -e "${GREEN}✅ GitHub MCP installed${NC}"

# Install Atlassian MCP
npm install @modelcontextprotocol/server-atlassian
echo -e "${GREEN}✅ Atlassian MCP installed${NC}"

echo ""
echo "📄 Copying configuration files..."

# Get the directory where this script is located
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# Copy agent files
cp "$SCRIPT_DIR/agents/"*.md ~/.claude-code/agents/
echo -e "${GREEN}✅ Agent files copied${NC}"

# Copy command files
cp "$SCRIPT_DIR/commands/"*.md ~/.claude-code/commands/
echo -e "${GREEN}✅ Command files copied${NC}"

# Copy MCP settings template
cp "$SCRIPT_DIR/config/mcp_settings.json" ~/.claude-code/
echo -e "${GREEN}✅ MCP settings template copied${NC}"

# Copy env template
cp "$SCRIPT_DIR/config/.env.template" ~/.claude-code/.env
echo -e "${GREEN}✅ Environment template copied${NC}"

echo ""
echo "==============================="
echo -e "${GREEN}✅ Setup complete!${NC}"
echo ""
echo -e "${YELLOW}⚠️  NEXT STEPS:${NC}"
echo ""
echo "1. Configure your credentials:"
echo "   Edit ~/.claude-code/.env with your tokens"
echo ""
echo "2. Update MCP settings:"
echo "   Edit ~/.claude-code/mcp_settings.json"
echo "   Replace <YOUR_GITHUB_PAT> with your GitHub token"
echo "   Replace <YOUR_ATLASSIAN_API_TOKEN> with your Atlassian token"
echo "   Replace <YOUR_EMAIL> with your Atlassian email"
echo ""
echo "3. Authenticate Claude Code:"
echo "   claude auth login"
echo ""
echo "4. Test the setup:"
echo "   claude mcp test github"
echo "   claude mcp test atlassian"
echo ""
echo "5. Run your first review:"
echo "   claude review-pr 1 --repo YourOrg/YourRepo"
echo ""
echo "For detailed instructions, see SETUP_GUIDE.md"
