# Multi-Agent Boilerplate Setup Script for Windows
# Usage: Set-ExecutionPolicy -Scope Process -ExecutionPolicy Bypass; .\scripts\setup.ps1

$ErrorActionPreference = "Stop"

Write-Host ""
Write-Host "Multi-Agent Boilerplate Setup" -ForegroundColor Cyan
Write-Host "=============================" -ForegroundColor Cyan
Write-Host ""

# 1. Check Node.js
$nodeCmd = Get-Command node -ErrorAction SilentlyContinue
if (-not $nodeCmd) {
    Write-Host "FAIL  Node.js not found." -ForegroundColor Red
    Write-Host "      Install from: https://nodejs.org (v20+)" -ForegroundColor Red
    exit 1
}

$nodeVersion = node -v
$nodeMajor = [int]($nodeVersion -replace 'v(\d+)\..*', '$1')
if ($nodeMajor -lt 20) {
    Write-Host "FAIL  Node.js 20+ required. Current: $nodeVersion" -ForegroundColor Red
    exit 1
}
Write-Host "OK    Node.js $nodeVersion" -ForegroundColor Green

# 2. Check npx
$npxCmd = Get-Command npx -ErrorAction SilentlyContinue
if (-not $npxCmd) {
    Write-Host "FAIL  npx not found. Reinstall Node.js from https://nodejs.org" -ForegroundColor Red
    exit 1
}
Write-Host "OK    npx available" -ForegroundColor Green

# 3. Copy .env.local
if (-not (Test-Path ".env.local")) {
    Copy-Item ".env.example" ".env.local"
    Write-Host "OK    Created .env.local from .env.example" -ForegroundColor Green
    Write-Host "WARN  Fill in credentials in .env.local before using!" -ForegroundColor Yellow
}
else {
    Write-Host "OK    .env.local already exists" -ForegroundColor Green
}

# 4. Verify required files exist
Write-Host ""
Write-Host "Checking required files..." -ForegroundColor Cyan

$requiredFiles = @(
    ".vscode/mcp.json",
    ".vscode/settings.json",
    ".github/copilot-instructions.md",
    ".github/agents/ceo.agent.md"
)

$allGood = $true
foreach ($f in $requiredFiles) {
    if (Test-Path $f) {
        Write-Host "OK    $f" -ForegroundColor Green
    }
    else {
        Write-Host "FAIL  Missing: $f" -ForegroundColor Red
        $allGood = $false
    }
}

if (-not $allGood) {
    Write-Host ""
    Write-Host "Some required files are missing. Re-clone the repository." -ForegroundColor Red
    exit 1
}

# 5. Summarize
Write-Host ""
Write-Host "=============================" -ForegroundColor Cyan
Write-Host "Setup complete!" -ForegroundColor Green
Write-Host ""
Write-Host "Next steps:"
Write-Host ""
Write-Host "  1. Open .env.local and fill in your credentials:"
Write-Host "       GITHUB_TOKEN        github.com/settings/tokens"
Write-Host "       DATABASE_URL        your PostgreSQL connection string"
Write-Host "       JIRA_URL            https://yourorg.atlassian.net"
Write-Host "       JIRA_USERNAME       your Atlassian email"
Write-Host "       JIRA_API_TOKEN      id.atlassian.com/manage/api-tokens"
Write-Host "       FIGMA_ACCESS_TOKEN  figma.com/developers/apps"
Write-Host ""
Write-Host "  2. Restart VS Code completely (not just Reload Window)"
Write-Host ""
Write-Host "  3. Open Copilot Chat, click the agent picker, select CEO"
Write-Host ""
Write-Host "  4. Type your first request to CEO"
Write-Host ""
Write-Host "See README.md for full documentation."
Write-Host ""
