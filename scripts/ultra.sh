#!/bin/bash
# OpenClaw Token Saver - Modo ULTRA (85% savings)
# Usa Haiku con thinking OFF - máximo ahorro

SCRIPT_DIR="$(dirname "$(readlink -f "$0")")"
PROFILES_DIR="${OPENCLAW_PROFILES:-$HOME/.openclaw/profiles}"
PROFILE="$PROFILES_DIR/ultra.json"

# Colors
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m'

echo -e "${YELLOW}🔥 Activando modo ULTRA...${NC}"

if [ ! -f "$PROFILE" ]; then
    echo -e "❌ Perfil no encontrado: $PROFILE"
    echo "   Ejecuta install.sh primero"
    exit 1
fi

GATEWAY_CONFIG="$HOME/.openclaw/gateway.json"

if [ -f "$GATEWAY_CONFIG" ]; then
    # Backup
    cp "$GATEWAY_CONFIG" "$GATEWAY_CONFIG.backup"
    
    # Merge using jq if available, otherwise use node
    if command -v jq &> /dev/null; then
        jq -s '.[0] * .[1]' "$GATEWAY_CONFIG.backup" "$PROFILE" > "$GATEWAY_CONFIG"
    elif command -v node &> /dev/null; then
        node -e "
        const fs = require('fs');
        const base = JSON.parse(fs.readFileSync('$GATEWAY_CONFIG.backup'));
        const patch = JSON.parse(fs.readFileSync('$PROFILE'));
        const merge = (a, b) => {
            const r = {...a};
            for (const k in b) {
                if (b[k] && typeof b[k] === 'object' && !Array.isArray(b[k])) {
                    r[k] = merge(r[k] || {}, b[k]);
                } else {
                    r[k] = b[k];
                }
            }
            return r;
        };
        fs.writeFileSync('$GATEWAY_CONFIG', JSON.stringify(merge(base, patch), null, 2));
        "
    else
        echo "❌ Necesitas jq o node para aplicar el perfil"
        exit 1
    fi
    
    echo -e "${GREEN}✅ Modo ULTRA activado${NC}"
    echo ""
    echo -e "${BLUE}📊 Configuración:${NC}"
    echo "   Modelo: claude-3-5-haiku"
    echo "   Thinking: OFF"
    echo "   Context: 80k tokens"
    echo "   Cache TTL: 5m"
    echo ""
    echo -e "${YELLOW}🔄 Reiniciando gateway...${NC}"
    
    if command -v openclaw &> /dev/null; then
        openclaw gateway restart 2>/dev/null && echo -e "${GREEN}✅ Gateway reiniciado${NC}" || echo -e "${YELLOW}⚠️  Reinicia manualmente: openclaw gateway restart${NC}"
    fi
else
    echo "❌ gateway.json no encontrado en ~/.openclaw/"
    exit 1
fi
