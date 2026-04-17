#!/usr/bin/env bash
set -e

echo "🚀 Multi-Agent Boilerplate Setup"
echo "================================="

# Check for Node.js
if ! command -v node &> /dev/null; then
  echo "❌ Node.js not found. Install from https://nodejs.org (v20+)"
  exit 1
fi

NODE_VERSION=$(node -v | cut -d'v' -f2 | cut -d'.' -f1)
if [ "$NODE_VERSION" -lt 20 ]; then
  echo "❌ Node.js 20+ required. Current: $(node -v)"
  exit 1
fi

echo "✅ Node.js $(node -v)"

# Copy env file
if [ ! -f .env.local ]; then
  cp .env.example .env.local
  echo "✅ Created .env.local from .env.example"
  echo "⚠️  Fill in your credentials in .env.local before continuing!"
else
  echo "✅ .env.local already exists"
fi

# Install MCP packages (verify npx can access them)
echo ""
echo "📦 Verifying MCP packages..."
npx -y @modelcontextprotocol/server-github --version 2>/dev/null && echo "✅ GitHub MCP" || echo "⚠️  GitHub MCP will install on first use"
npx -y @modelcontextprotocol/server-filesystem --version 2>/dev/null && echo "✅ Filesystem MCP" || echo "⚠️  Filesystem MCP will install on first use"

echo ""
echo "✅ Setup complete!"
echo ""
echo "Next steps:"
echo "  1. Edit .env.local — fill in GITHUB_TOKEN, DATABASE_URL, JIRA_* credentials"
echo "  2. Restart VS Code to load MCP servers"
echo "  3. Open Copilot Chat → switch to Agent mode"
echo "  4. Type your first request to CEO"
echo ""
echo "See README.md for full documentation."
