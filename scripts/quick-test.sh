#!/bin/bash

# Quick test script - cycles through all modes

set -e

echo "🧪 Quick Test - Cycling through all modes"
echo ""

modes=("ultra" "ahorro" "normal" "turbo" "ahorro")
mode_names=("ULTRA 🔥" "AHORRO 💰" "NORMAL ⚖️" "TURBO 🚀" "AHORRO 💰")

for i in "${!modes[@]}"; do
    mode="${modes[$i]}"
    name="${mode_names[$i]}"

    echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
    echo "Testing: $name"
    echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"

    openclaw "$mode"

    echo ""
    echo "Current config:"
    openclaw config get agents.defaults.model.primary
    openclaw config get agents.defaults.thinkingDefault
    openclaw config get agents.defaults.contextTokens

    echo ""
    read -p "Press Enter to continue to next mode..."
    echo ""
done

echo "✅ Test complete! All modes working."
echo ""
echo "Return to AHORRO mode:"
openclaw ahorro
