#!/bin/bash
# OpenClaw Token Saver - Modo AHORRO (72% savings)
# Usa Haiku con fallback a Sonnet

SCRIPT_DIR="$(dirname "$(readlink -f "$0")")"
PROFILES_DIR="${OPENCLAW_PROFILES:-$HOME/.openclaw/profiles}"
PROFILE="$PROFILES_DIR/ahorro.json"

# Colors
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m'

echo -e "${YELLOW}💰 Activando modo AHORRO...${NC}"

if [ ! -f "$PROFILE" ]; then
    echo -e "❌ Perfil no encontrado: $PROFILE"
    echo "   Ejecuta install.sh primero"
    exit 1
fi

# Apply profile using openclaw gateway config.patch
if command -v openclaw &> /dev/null; then
    # Read profile and apply via gateway tool
    PROFILE_CONTENT=$(cat "$PROFILE")
    
    # Use openclaw CLI to patch config
    echo "$PROFILE_CONTENT" | openclaw gateway config.patch --stdin 2>/dev/null
    
    if [ $? -eq 0 ]; then
        echo -e "${GREEN}✅ Modo AHORRO activado${NC}"
        echo ""
        echo -e "${BLUE}📊 Configuración:${NC}"
        echo "   Modelo: claude-3-5-haiku (→ sonnet fallback)"
        echo "   Thinking: OFF"
        echo "   Context: 100k tokens"
        echo "   Cache TTL: 10m"
    else
        # Fallback: direct file edit
        echo -e "${YELLOW}⚠️  Aplicando via archivo directo...${NC}"
        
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
            
            echo -e "${GREEN}✅ Perfil aplicado${NC}"
            echo -e "${YELLOW}🔄 Reinicia el gateway: openclaw gateway restart${NC}"
        fi
    fi
else
    echo "❌ OpenClaw no encontrado"
    exit 1
fi
