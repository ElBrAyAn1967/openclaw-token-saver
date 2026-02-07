# 🦞💰 OpenClaw Token Saver

**Reduce tu consumo de tokens en OpenClaw hasta un 85% sin perder funcionalidad.**

Sistema de perfiles optimizados y scripts para cambiar entre modos de ahorro de tokens en OpenClaw.

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)
[![OpenClaw Compatible](https://img.shields.io/badge/OpenClaw-Compatible-blue.svg)](https://openclaw.ai)

## 🎯 ¿Qué es esto?

OpenClaw Token Saver es un conjunto de perfiles y scripts que te permiten cambiar rápidamente entre diferentes configuraciones optimizadas para ahorrar tokens.

### 📊 Modos Disponibles

| Modo | Ahorro | Modelo | Thinking | Context | Ideal para |
|------|--------|--------|----------|---------|------------|
| 🔥 **ULTRA** | 85% | Haiku | OFF | 80k | Tareas simples, máximo ahorro |
| 💰 **AHORRO** | 72% | Haiku → Sonnet | OFF | 100k | Desarrollo diario ⭐ RECOMENDADO |
| ⚖️ **NORMAL** | 50% | Sonnet | LOW | 150k | Balance calidad/costo |
| 🚀 **TURBO** | 0% | Opus | HIGH | 200k | Máxima calidad |

## 🚀 Instalación

```bash
# Clonar el repositorio
git clone https://github.com/ElBrAyAn1967/openclaw-token-saver.git
cd openclaw-token-saver

# Ejecutar instalador
chmod +x install.sh
./install.sh
```

El instalador:
- ✅ Copia los perfiles a `~/.openclaw/profiles/`
- ✅ Instala comandos `oc-*` en `~/.local/bin/`
- ✅ Crea backups de configuraciones existentes

### Agregar al PATH (si es necesario)

```bash
# Agregar a ~/.bashrc o ~/.zshrc
export PATH="$HOME/.local/bin:$PATH"

# Recargar
source ~/.bashrc
```

## 💻 Uso

### Cambiar de modo

```bash
# Activar modo AHORRO (recomendado para uso diario)
oc-ahorro

# Activar modo NORMAL (balance)
oc-normal

# Activar modo TURBO (máxima calidad)
oc-turbo

# Activar modo ULTRA (máximo ahorro)
oc-ultra
```

Cada comando:
1. Aplica el perfil de configuración
2. Hace backup de tu config actual
3. Reinicia el gateway automáticamente

### Ver modos disponibles

```bash
oc-modos
```

## 📋 Requisitos

- OpenClaw instalado (`npm install -g openclaw`)
- `jq` o `node` (para merge de JSON)
- `~/.local/bin` en tu PATH

## 🔧 Cómo Funciona

Los scripts modifican `~/.openclaw/gateway.json` con la configuración del perfil seleccionado:

```
~/.openclaw/profiles/ahorro.json  →  merge  →  ~/.openclaw/gateway.json
                                       ↓
                               openclaw gateway restart
```

### Estructura de un Perfil

```json
{
  "agents": {
    "defaults": {
      "model": {
        "primary": "anthropic/claude-3-5-haiku-latest",
        "fallbacks": ["anthropic/claude-sonnet-4-5-20250514"]
      },
      "thinkingDefault": "off",
      "contextTokens": 100000,
      "contextPruning": {
        "mode": "cache-ttl",
        "ttl": "10m"
      }
    }
  }
}
```

## 🎨 Personalización

### Editar perfiles

```bash
# Editar perfil de ahorro
nano ~/.openclaw/profiles/ahorro.json
```

### Crear perfil custom

```bash
# Copiar base
cp ~/.openclaw/profiles/ahorro.json ~/.openclaw/profiles/custom.json

# Editar
nano ~/.openclaw/profiles/custom.json

# Crear script
cp scripts/ahorro.sh scripts/custom.sh
# Editar PROFILE="$PROFILES_DIR/custom.json"
```

## 🗑️ Desinstalar

```bash
./uninstall.sh
```

O manualmente:
```bash
rm ~/.local/bin/oc-{ahorro,normal,turbo,ultra,modos}
rm ~/.openclaw/profiles/{ahorro,normal,turbo,ultra}.json
```

## 💡 Tips

- **Modo recomendado:** `oc-ahorro` funciona para 90% de casos
- **Para debugging:** Cambia a `oc-turbo` temporalmente
- **Tareas simples:** `oc-ultra` es suficiente
- **Siempre haz backup** antes de probar configuraciones nuevas

## 🤝 Contribuir

¡PRs bienvenidos!

1. Fork el proyecto
2. Crea tu branch (`git checkout -b feature/mejora`)
3. Commit (`git commit -m 'Agrega mejora'`)
4. Push (`git push origin feature/mejora`)
5. Abre un Pull Request

## 📝 Licencia

MIT License - ver [LICENSE](LICENSE)

## 🙏 Créditos

- [OpenClaw](https://openclaw.ai) - El framework
- Comunidad de OpenClaw

---

**Hecho con ❤️ para la comunidad de OpenClaw**
