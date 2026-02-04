#!/bin/bash

# OpenClaw Token Saver - Verification Script
# Verifies the installation is working correctly

set -e

# Colors
GREEN='\033[0;32m'
RED='\033[0;31m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m'

echo -e "${BLUE}🔍 OpenClaw Token Saver - Installation Verification${NC}"
echo ""

ERRORS=0
WARNINGS=0

# Check OpenClaw
echo -e "${YELLOW}[1/8]${NC} Checking OpenClaw..."
if command -v openclaw &> /dev/null; then
    VERSION=$(openclaw --version 2>&1 | grep -oP '\d+\.\d+\.\d+' | head -1)
    echo -e "${GREEN}✓ OpenClaw ${VERSION} found${NC}"
else
    echo -e "${RED}✗ OpenClaw not found${NC}"
    ((ERRORS++))
fi

# Check plugin directory
echo -e "${YELLOW}[2/8]${NC} Checking plugin installation..."
if [ -d "$HOME/.openclaw/extensions/token-modes" ]; then
    echo -e "${GREEN}✓ Plugin directory exists${NC}"
else
    echo -e "${RED}✗ Plugin not installed${NC}"
    ((ERRORS++))
fi

# Check plugin files
echo -e "${YELLOW}[3/8]${NC} Checking plugin files..."
FILES=("index.ts" "openclaw.plugin.json")
for file in "${FILES[@]}"; do
    if [ -f "$HOME/.openclaw/extensions/token-modes/$file" ]; then
        echo -e "${GREEN}  ✓ $file${NC}"
    else
        echo -e "${RED}  ✗ $file missing${NC}"
        ((ERRORS++))
    fi
done

# Check profiles
echo -e "${YELLOW}[4/8]${NC} Checking profiles..."
PROFILES=("ahorro.json" "normal.json" "turbo.json" "ultra.json")
for profile in "${PROFILES[@]}"; do
    if [ -f "$HOME/.openclaw/profiles/$profile" ]; then
        echo -e "${GREEN}  ✓ $profile${NC}"
    else
        echo -e "${RED}  ✗ $profile missing${NC}"
        ((ERRORS++))
    fi
done

# Check plugin enabled
echo -e "${YELLOW}[5/8]${NC} Checking plugin status..."
if openclaw plugins list 2>&1 | grep -q "token-modes.*loaded"; then
    echo -e "${GREEN}✓ Plugin is loaded${NC}"
else
    echo -e "${RED}✗ Plugin not loaded${NC}"
    echo -e "${YELLOW}  Try: openclaw plugins enable token-modes${NC}"
    ((WARNINGS++))
fi

# Check commands available
echo -e "${YELLOW}[6/8]${NC} Checking CLI commands..."
if openclaw modos &> /dev/null; then
    echo -e "${GREEN}✓ Commands are accessible${NC}"
else
    echo -e "${RED}✗ Commands not available${NC}"
    ((ERRORS++))
fi

# Check gateway
echo -e "${YELLOW}[7/8]${NC} Checking gateway..."
if openclaw gateway status &> /dev/null; then
    echo -e "${GREEN}✓ Gateway is running${NC}"
else
    echo -e "${YELLOW}⚠ Gateway not running${NC}"
    echo -e "${YELLOW}  Try: openclaw gateway start${NC}"
    ((WARNINGS++))
fi

# Test mode switch
echo -e "${YELLOW}[8/8]${NC} Testing mode switch..."
echo -e "${BLUE}  Switching to AHORRO mode...${NC}"
if openclaw ahorro &> /dev/null; then
    echo -e "${GREEN}✓ Mode switch works${NC}"
else
    echo -e "${RED}✗ Mode switch failed${NC}"
    ((ERRORS++))
fi

# Summary
echo ""
echo -e "${BLUE}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"

if [ $ERRORS -eq 0 ] && [ $WARNINGS -eq 0 ]; then
    echo -e "${GREEN}✅ All checks passed!${NC}"
    echo ""
    echo "Your installation is working correctly."
    echo ""
    echo "Try it out:"
    echo -e "  ${BLUE}openclaw modos${NC}  - See all available modes"
    echo -e "  ${BLUE}openclaw ahorro${NC} - Switch to AHORRO mode"
    echo ""
elif [ $ERRORS -eq 0 ]; then
    echo -e "${YELLOW}⚠ Installation OK with ${WARNINGS} warning(s)${NC}"
    echo ""
    echo "Everything is installed but you may need to:"
    echo "- Start the gateway: openclaw gateway start"
    echo "- Enable the plugin: openclaw plugins enable token-modes"
else
    echo -e "${RED}❌ ${ERRORS} error(s) found${NC}"
    echo ""
    echo "Please fix the errors above and try again."
    echo ""
    echo "Reinstall: ./install.sh"
    echo "Get help: https://github.com/tu-usuario/openclaw-token-saver/issues"
fi

echo -e "${BLUE}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"

exit $ERRORS
