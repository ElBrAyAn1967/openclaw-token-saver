#!/bin/bash

# OpenClaw Token Saver - Installation Script
# https://github.com/ElBrAyAn1967/openclaw-token-saver

set -e

# Colors
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m'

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

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"

# Check requirements
echo -e "${YELLOW}[1/5]${NC} Checking requirements..."

if ! command -v openclaw &> /dev/null; then
    echo -e "${RED}✗ OpenClaw not found${NC}"
    echo "Please install OpenClaw first: npm install -g openclaw"
    exit 1
fi

echo -e "${GREEN}✓ OpenClaw detected${NC}"

# Check for jq or node (needed for merging JSON)
if ! command -v jq &> /dev/null && ! command -v node &> /dev/null; then
    echo -e "${RED}✗ jq or node required${NC}"
    echo "Install jq: sudo apt install jq"
    echo "Or use existing node installation"
    exit 1
fi
echo -e "${GREEN}✓ JSON tools available${NC}"

# Create directories
echo -e "${YELLOW}[2/5]${NC} Creating directories..."

mkdir -p ~/.openclaw/profiles
mkdir -p ~/.local/bin

echo -e "${GREEN}✓ Directories created${NC}"

# Copy profiles
echo -e "${YELLOW}[3/5]${NC} Installing profiles..."

for profile in "$SCRIPT_DIR/profiles"/*.json; do
    profile_name=$(basename "$profile")
    if [ -f "$HOME/.openclaw/profiles/$profile_name" ]; then
        echo -e "${BLUE}→ Backing up: $profile_name${NC}"
        cp "$HOME/.openclaw/profiles/$profile_name" "$HOME/.openclaw/profiles/$profile_name.backup.$(date +%Y%m%d_%H%M%S)"
    fi
    cp "$profile" ~/.openclaw/profiles/
    echo -e "${GREEN}✓ Installed: $profile_name${NC}"
done

# Install scripts
echo -e "${YELLOW}[4/5]${NC} Installing commands..."

chmod +x "$SCRIPT_DIR/scripts"/*.sh

# Create symlinks with oc- prefix
ln -sf "$SCRIPT_DIR/scripts/ahorro.sh" ~/.local/bin/oc-ahorro
ln -sf "$SCRIPT_DIR/scripts/normal.sh" ~/.local/bin/oc-normal
ln -sf "$SCRIPT_DIR/scripts/turbo.sh" ~/.local/bin/oc-turbo
ln -sf "$SCRIPT_DIR/scripts/ultra.sh" ~/.local/bin/oc-ultra
ln -sf "$SCRIPT_DIR/scripts/modos.sh" ~/.local/bin/oc-modos

echo -e "${GREEN}✓ Commands installed${NC}"

# Check PATH
echo -e "${YELLOW}[5/5]${NC} Checking PATH..."

if [[ ":$PATH:" != *":$HOME/.local/bin:"* ]]; then
    echo -e "${YELLOW}⚠️  ~/.local/bin not in PATH${NC}"
    echo ""
    echo "Add this to your ~/.bashrc or ~/.zshrc:"
    echo -e "${BLUE}  export PATH=\"\$HOME/.local/bin:\$PATH\"${NC}"
    echo ""
    echo "Then run: source ~/.bashrc"
else
    echo -e "${GREEN}✓ PATH configured${NC}"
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
echo -e "  ${BLUE}oc-ahorro${NC}  - Modo AHORRO (72% savings) ⭐ Recomendado"
echo -e "  ${BLUE}oc-normal${NC}  - Modo NORMAL (50% savings)"
echo -e "  ${BLUE}oc-turbo${NC}   - Modo TURBO (max quality)"
echo -e "  ${BLUE}oc-ultra${NC}   - Modo ULTRA (85% savings)"
echo -e "  ${BLUE}oc-modos${NC}   - Mostrar todos los modos"
echo ""
echo "Try it now:"
echo -e "  ${GREEN}oc-modos${NC}"
echo ""
