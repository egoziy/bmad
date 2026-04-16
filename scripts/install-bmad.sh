#!/bin/bash
# ============================================================
# BMAD Method - Goldbond Team Installer
# הרץ סקריפט זה בתוך כל פרויקט שרוצים להפעיל BMAD עליו
# ============================================================

set -e

# --- Colors ---
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
CYAN='\033[0;36m'
RED='\033[0;31m'
NC='\033[0m'

echo -e "${CYAN}"
echo "  ╔══════════════════════════════════════════╗"
echo "  ║   BMAD Method - Goldbond Team Installer  ║"
echo "  ╚══════════════════════════════════════════╝"
echo -e "${NC}"

# --- Check prerequisites ---
echo -e "${YELLOW}[1/4] Checking prerequisites...${NC}"

if ! command -v node &>/dev/null; then
  echo -e "${RED}✗ Node.js not found. Install Node.js v20+ from https://nodejs.org${NC}"
  exit 1
fi

NODE_VERSION=$(node -v | cut -d'v' -f2 | cut -d'.' -f1)
if [ "$NODE_VERSION" -lt 20 ]; then
  echo -e "${RED}✗ Node.js v20+ required (found v${NODE_VERSION}). Please upgrade.${NC}"
  exit 1
fi

echo -e "${GREEN}✓ Node.js $(node -v) found${NC}"

if ! command -v npx &>/dev/null; then
  echo -e "${RED}✗ npx not found. Reinstall Node.js.${NC}"
  exit 1
fi

echo -e "${GREEN}✓ npx found${NC}"

# --- Determine project directory ---
echo -e "${YELLOW}[2/4] Setting up project directory...${NC}"

PROJECT_DIR="${1:-$(pwd)}"
echo -e "${CYAN}  Installing into: ${PROJECT_DIR}${NC}"

if [ ! -d "$PROJECT_DIR" ]; then
  echo -e "${RED}✗ Directory not found: ${PROJECT_DIR}${NC}"
  exit 1
fi

# --- Run BMAD installer ---
echo -e "${YELLOW}[3/4] Installing BMAD Method (BMM module for Claude Code)...${NC}"

npx bmad-method install \
  --directory "$PROJECT_DIR" \
  --modules bmm \
  --tools claude-code \
  --communication-language Hebrew \
  --document-output-language Hebrew \
  --output-folder _bmad-output \
  --yes

echo -e "${GREEN}✓ BMAD installed successfully${NC}"

# --- Copy Goldbond customizations ---
echo -e "${YELLOW}[4/4] Applying Goldbond customizations...${NC}"

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
CUSTOMIZE_SRC="${SCRIPT_DIR}/../.bmad-customize"
CUSTOMIZE_DST="${PROJECT_DIR}/_bmad/_config/agents"

if [ -d "$CUSTOMIZE_SRC" ] && [ -d "$CUSTOMIZE_DST" ]; then
  cp -v "${CUSTOMIZE_SRC}"/*.customize.yaml "${CUSTOMIZE_DST}/" 2>/dev/null || true
  echo -e "${GREEN}✓ Goldbond customizations applied${NC}"

  # Quick update to apply customizations
  npx bmad-method install \
    --directory "$PROJECT_DIR" \
    --action quick-update \
    --yes

  echo -e "${GREEN}✓ Customizations activated${NC}"
else
  echo -e "${YELLOW}⚠ No customization files found — using BMAD defaults${NC}"
fi

# --- Done ---
echo ""
echo -e "${GREEN}════════════════════════════════════════${NC}"
echo -e "${GREEN}  ✓ BMAD is ready in: ${PROJECT_DIR}${NC}"
echo -e "${GREEN}════════════════════════════════════════${NC}"
echo ""
echo -e "${CYAN}How to use:${NC}"
echo "  1. Open this project in Claude Code"
echo "  2. Type: @bmad-master  (or any agent — see README)"
echo "  3. Type: bmad-help     (for guidance on what to do next)"
echo ""
echo -e "${CYAN}Commit BMAD to Git so the whole team has it:${NC}"
echo "  git add _bmad/ _bmad-output/"
echo "  git commit -m 'chore: add BMAD Method for AI-driven development'"
echo ""
