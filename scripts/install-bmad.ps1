# ============================================================
# BMAD Method - Goldbond Team Installer (Windows / PowerShell)
# הרץ סקריפט זה בתוך כל פרויקט שרוצים להפעיל BMAD עליו
# ============================================================
# Usage: .\install-bmad.ps1 [optional-project-path]
# ============================================================

param(
    [string]$ProjectDir = (Get-Location).Path
)

$ErrorActionPreference = "Stop"

Write-Host ""
Write-Host "  ╔══════════════════════════════════════════╗" -ForegroundColor Cyan
Write-Host "  ║   BMAD Method - Goldbond Team Installer  ║" -ForegroundColor Cyan
Write-Host "  ╚══════════════════════════════════════════╝" -ForegroundColor Cyan
Write-Host ""

# --- Check prerequisites ---
Write-Host "[1/4] Checking prerequisites..." -ForegroundColor Yellow

try {
    $nodeVersion = (node -v).TrimStart('v').Split('.')[0]
    if ([int]$nodeVersion -lt 20) {
        Write-Host "✗ Node.js v20+ required (found v$nodeVersion). Please upgrade." -ForegroundColor Red
        exit 1
    }
    Write-Host "✓ Node.js $(node -v) found" -ForegroundColor Green
} catch {
    Write-Host "✗ Node.js not found. Install from https://nodejs.org" -ForegroundColor Red
    exit 1
}

try {
    npx --version | Out-Null
    Write-Host "✓ npx found" -ForegroundColor Green
} catch {
    Write-Host "✗ npx not found. Reinstall Node.js." -ForegroundColor Red
    exit 1
}

# --- Setup ---
Write-Host "[2/4] Setting up project directory..." -ForegroundColor Yellow

if (-not (Test-Path $ProjectDir)) {
    Write-Host "✗ Directory not found: $ProjectDir" -ForegroundColor Red
    exit 1
}

Write-Host "  Installing into: $ProjectDir" -ForegroundColor Cyan

# --- Run BMAD installer ---
Write-Host "[3/4] Installing BMAD Method (BMM module for Claude Code)..." -ForegroundColor Yellow

npx bmad-method install `
    --directory $ProjectDir `
    --modules bmm `
    --tools claude-code `
    --communication-language Hebrew `
    --document-output-language Hebrew `
    --output-folder _bmad-output `
    --yes

Write-Host "✓ BMAD installed successfully" -ForegroundColor Green

# --- Apply Goldbond customizations ---
Write-Host "[4/4] Applying Goldbond customizations..." -ForegroundColor Yellow

$ScriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$CustomizeSrc = Join-Path $ScriptDir "..\\.bmad-customize"
$CustomizeDst = Join-Path $ProjectDir "_bmad\\_config\\agents"

if ((Test-Path $CustomizeSrc) -and (Test-Path $CustomizeDst)) {
    Get-ChildItem "$CustomizeSrc\*.customize.yaml" | ForEach-Object {
        Copy-Item $_.FullName $CustomizeDst -Force
        Write-Host "  Copied: $($_.Name)" -ForegroundColor Gray
    }

    # Quick update to apply customizations
    npx bmad-method install `
        --directory $ProjectDir `
        --action quick-update `
        --yes

    Write-Host "✓ Goldbond customizations applied" -ForegroundColor Green
} else {
    Write-Host "⚠ No customization files found — using BMAD defaults" -ForegroundColor Yellow
}

# --- Done ---
Write-Host ""
Write-Host "════════════════════════════════════════" -ForegroundColor Green
Write-Host "  ✓ BMAD is ready in: $ProjectDir"       -ForegroundColor Green
Write-Host "════════════════════════════════════════" -ForegroundColor Green
Write-Host ""
Write-Host "How to use:" -ForegroundColor Cyan
Write-Host "  1. Open this project in Claude Code"
Write-Host "  2. Type: @bmad-master  (or any agent)"
Write-Host "  3. Type: bmad-help     (for guidance)"
Write-Host ""
Write-Host "Commit BMAD to Git so the whole team has it:" -ForegroundColor Cyan
Write-Host "  git add _bmad/ _bmad-output/"
Write-Host "  git commit -m 'chore: add BMAD Method for AI-driven development'"
Write-Host ""
