#!/bin/bash

# OpenClaw Token Saver - Installation Script
# https://github.com/tu-usuario/openclaw-token-saver

set -e

# Colors
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Banner
echo -e "${BLUE}"
cat << "EOF"
╔════════════════════════════════════════════════════════════════╗
║                                                                ║
║   🦞💰 OpenClaw Token Saver - Installation                     ║
║                                                                ║
║   Reduce token usage by up to 85%                             ║
║                                                                ║
╚════════════════════════════════════════════════════════════════╝
EOF
echo -e "${NC}"

# Check requirements
echo -e "${YELLOW}[1/6]${NC} Checking requirements..."

if ! command -v openclaw &> /dev/null; then
    echo -e "${RED}✗ OpenClaw not found${NC}"
    echo "Please install OpenClaw first: npm install -g openclaw"
    exit 1
fi

OPENCLAW_VERSION=$(openclaw --version 2>&1 | grep -oP '\d+\.\d+\.\d+' | head -1 || echo "0.0.0")
echo -e "${GREEN}✓ OpenClaw ${OPENCLAW_VERSION} detected${NC}"

# Create directories
echo -e "${YELLOW}[2/6]${NC} Creating directories..."

mkdir -p ~/.openclaw/extensions
mkdir -p ~/.openclaw/profiles

echo -e "${GREEN}✓ Directories created${NC}"

# Copy plugin
echo -e "${YELLOW}[3/6]${NC} Installing plugin..."

if [ -d "$HOME/.openclaw/extensions/token-modes" ]; then
    echo -e "${BLUE}→ Backing up existing plugin...${NC}"
    cp -r ~/.openclaw/extensions/token-modes ~/.openclaw/extensions/token-modes.backup.$(date +%Y%m%d_%H%M%S)
fi

cp -r plugin/token-modes ~/.openclaw/extensions/
echo -e "${GREEN}✓ Plugin installed${NC}"

# Copy profiles
echo -e "${YELLOW}[4/6]${NC} Installing profiles..."

for profile in profiles/*.json; do
    profile_name=$(basename "$profile")
    if [ -f "$HOME/.openclaw/profiles/$profile_name" ]; then
        echo -e "${BLUE}→ Backing up existing profile: $profile_name${NC}"
        cp "$HOME/.openclaw/profiles/$profile_name" "$HOME/.openclaw/profiles/$profile_name.backup.$(date +%Y%m%d_%H%M%S)"
    fi
    cp "$profile" ~/.openclaw/profiles/
    echo -e "${GREEN}✓ Installed: $profile_name${NC}"
done

# Enable plugin
echo -e "${YELLOW}[5/6]${NC} Enabling plugin..."

if openclaw plugins enable token-modes 2>&1 | grep -q "Enabled"; then
    echo -e "${GREEN}✓ Plugin enabled${NC}"
else
    echo -e "${YELLOW}⚠ Plugin may already be enabled${NC}"
fi

# Restart gateway
echo -e "${YELLOW}[6/6]${NC} Restarting OpenClaw gateway..."

if openclaw gateway restart &> /dev/null; then
    echo -e "${GREEN}✓ Gateway restarted${NC}"
else
    echo -e "${YELLOW}⚠ Could not restart gateway automatically${NC}"
    echo "Please restart manually: openclaw gateway restart"
fi

# Success message
echo ""
echo -e "${GREEN}"
cat << "EOF"
╔════════════════════════════════════════════════════════════════╗
║                                                                ║
║   ✅ Installation Complete!                                    ║
║                                                                ║
╚════════════════════════════════════════════════════════════════╝
EOF
echo -e "${NC}"

echo "Available commands:"
echo ""
echo -e "  ${BLUE}openclaw ahorro${NC}  - Switch to AHORRO mode (72% savings) ⭐"
echo -e "  ${BLUE}openclaw normal${NC}  - Switch to NORMAL mode (50% savings)"
echo -e "  ${BLUE}openclaw turbo${NC}   - Switch to TURBO mode (max quality)"
echo -e "  ${BLUE}openclaw ultra${NC}   - Switch to ULTRA mode (85% savings)"
echo -e "  ${BLUE}openclaw modos${NC}   - Show all available modes"
echo ""
echo "Try it now:"
echo -e "  ${GREEN}openclaw ahorro${NC}"
echo ""
echo "Documentation: ./docs/GUIDE.md"
echo ""
