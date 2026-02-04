#!/bin/bash

# OpenClaw Token Saver - Uninstallation Script

set -e

# Colors
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m'

echo -e "${YELLOW}OpenClaw Token Saver - Uninstallation${NC}"
echo ""

read -p "Are you sure you want to uninstall? (y/N) " -n 1 -r
echo
if [[ ! $REPLY =~ ^[Yy]$ ]]; then
    echo "Cancelled."
    exit 0
fi

echo ""
echo -e "${YELLOW}[1/4]${NC} Disabling plugin..."
if openclaw plugins disable token-modes 2>&1 | grep -q "Disabled"; then
    echo -e "${GREEN}✓ Plugin disabled${NC}"
else
    echo -e "${YELLOW}⚠ Plugin may not be enabled${NC}"
fi

echo -e "${YELLOW}[2/4]${NC} Removing plugin..."
if [ -d "$HOME/.openclaw/extensions/token-modes" ]; then
    rm -rf ~/.openclaw/extensions/token-modes
    echo -e "${GREEN}✓ Plugin removed${NC}"
else
    echo -e "${YELLOW}⚠ Plugin directory not found${NC}"
fi

echo -e "${YELLOW}[3/4]${NC} Removing profiles..."
for profile in ahorro.json normal.json turbo.json ultra.json; do
    if [ -f "$HOME/.openclaw/profiles/$profile" ]; then
        rm -f "$HOME/.openclaw/profiles/$profile"
        echo -e "${GREEN}✓ Removed: $profile${NC}"
    fi
done

echo -e "${YELLOW}[4/4]${NC} Restarting gateway..."
if openclaw gateway restart &> /dev/null; then
    echo -e "${GREEN}✓ Gateway restarted${NC}"
else
    echo -e "${YELLOW}⚠ Could not restart gateway${NC}"
fi

echo ""
echo -e "${GREEN}✅ Uninstallation complete${NC}"
echo ""
echo "Note: Backup files (*.backup.*) were preserved in:"
echo "  ~/.openclaw/extensions/"
echo "  ~/.openclaw/profiles/"
echo ""
