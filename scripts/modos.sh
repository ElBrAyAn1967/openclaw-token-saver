#!/bin/bash
# OpenClaw Token Saver - Mostrar modos disponibles

cat << "EOF"
╔════════════════════════════════════════════════════════════════╗
║              🦞 MODOS DE AHORRO DE TOKENS                      ║
╠════════════════════════════════════════════════════════════════╣
║                                                                ║
║  🔥 ULTRA    - Máximo ahorro extremo (85%)                     ║
║               Modelo: Haiku | Thinking: OFF | Context: 80k    ║
║                                                                ║
║  💰 AHORRO   - Máximo ahorro funcional (72%)  ⭐ RECOMENDADO   ║
║               Modelo: Haiku→Sonnet | Thinking: OFF | 100k     ║
║                                                                ║
║  ⚖️  NORMAL   - Balance calidad/costo (50%)                    ║
║               Modelo: Sonnet | Thinking: LOW | Context: 150k  ║
║                                                                ║
║  🚀 TURBO    - Máxima calidad (0% ahorro)                      ║
║               Modelo: Opus | Thinking: HIGH | Context: 200k   ║
║                                                                ║
╠════════════════════════════════════════════════════════════════╣
║  Uso:                                                          ║
║    oc-ahorro   - Activar modo AHORRO                           ║
║    oc-normal   - Activar modo NORMAL                           ║
║    oc-turbo    - Activar modo TURBO                            ║
║    oc-ultra    - Activar modo ULTRA                            ║
║    oc-modos    - Mostrar este menú                             ║
╚════════════════════════════════════════════════════════════════╝
EOF
