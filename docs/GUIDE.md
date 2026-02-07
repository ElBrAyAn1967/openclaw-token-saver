# 📚 OpenClaw Token Saver - Guía Completa

## Tabla de Contenidos

- [Introducción](#introducción)
- [Instalación](#instalación)
- [Uso](#uso)
- [Perfiles](#perfiles)
- [Personalización](#personalización)
- [Troubleshooting](#troubleshooting)

## Introducción

OpenClaw Token Saver es un sistema de perfiles que modifica la configuración de OpenClaw para optimizar el uso de tokens según tus necesidades.

### ¿Por qué usar esto?

- 💰 **Ahorra dinero** - Reduce costos de API hasta un 85%
- ⚡ **Respuestas más rápidas** - Modelos más ligeros = menor latencia
- 🎯 **Configuración inteligente** - Perfiles optimizados
- 🔄 **Cambio instantáneo** - Un comando y listo

## Instalación

### Automática (Recomendada)

```bash
git clone https://github.com/ElBrAyAn1967/openclaw-token-saver.git
cd openclaw-token-saver
chmod +x install.sh
./install.sh
```

### Manual

```bash
# 1. Copiar perfiles
mkdir -p ~/.openclaw/profiles
cp profiles/*.json ~/.openclaw/profiles/

# 2. Instalar comandos
chmod +x scripts/*.sh
mkdir -p ~/.local/bin
ln -s $(pwd)/scripts/ahorro.sh ~/.local/bin/oc-ahorro
ln -s $(pwd)/scripts/normal.sh ~/.local/bin/oc-normal
ln -s $(pwd)/scripts/turbo.sh ~/.local/bin/oc-turbo
ln -s $(pwd)/scripts/ultra.sh ~/.local/bin/oc-ultra
ln -s $(pwd)/scripts/modos.sh ~/.local/bin/oc-modos

# 3. Agregar al PATH (si no está)
echo 'export PATH="$HOME/.local/bin:$PATH"' >> ~/.bashrc
source ~/.bashrc
```

### Verificar

```bash
oc-modos
```

## Uso

### Comandos disponibles

| Comando | Descripción |
|---------|-------------|
| `oc-ahorro` | Activa modo AHORRO (72% savings) ⭐ |
| `oc-normal` | Activa modo NORMAL (50% savings) |
| `oc-turbo` | Activa modo TURBO (max quality) |
| `oc-ultra` | Activa modo ULTRA (85% savings) |
| `oc-modos` | Muestra todos los modos |

### Workflow recomendado

```bash
# Inicio del día - modo económico
oc-ahorro

# Bug difícil - necesitas más poder
oc-turbo

# Bug resuelto - vuelve a ahorrar
oc-ahorro
```

## Perfiles

### 🔥 ULTRA (85% ahorro)

```json
{
  "model": "claude-3-5-haiku-latest",
  "thinking": "off",
  "context": "80k",
  "cache-ttl": "5m"
}
```

**Ideal para:** Scripts simples, consultas rápidas, documentación.

### 💰 AHORRO (72% ahorro) ⭐

```json
{
  "model": "claude-3-5-haiku-latest",
  "fallback": "claude-sonnet-4-5",
  "thinking": "off",
  "context": "100k",
  "cache-ttl": "10m"
}
```

**Ideal para:** 90% del trabajo diario.

### ⚖️ NORMAL (50% ahorro)

```json
{
  "model": "claude-sonnet-4-5",
  "thinking": "low",
  "context": "150k",
  "cache-ttl": "15m"
}
```

**Ideal para:** Code reviews, refactoring, debugging moderado.

### 🚀 TURBO (0% ahorro)

```json
{
  "model": "claude-opus-4-5",
  "thinking": "high",
  "context": "200k",
  "cache-ttl": "30m"
}
```

**Ideal para:** Problemas complejos, arquitectura, debugging difícil.

## Personalización

### Editar perfil existente

```bash
nano ~/.openclaw/profiles/ahorro.json
```

### Crear perfil custom

1. Copiar base:
```bash
cp ~/.openclaw/profiles/ahorro.json ~/.openclaw/profiles/mi-perfil.json
```

2. Editar:
```bash
nano ~/.openclaw/profiles/mi-perfil.json
```

3. Crear script:
```bash
cp scripts/ahorro.sh scripts/mi-perfil.sh
# Editar la línea PROFILE="$PROFILES_DIR/mi-perfil.json"
ln -s $(pwd)/scripts/mi-perfil.sh ~/.local/bin/oc-miperfil
```

### Parámetros configurables

| Parámetro | Valores |
|-----------|---------|
| `model.primary` | Cualquier modelo de Anthropic |
| `model.fallbacks` | Array de modelos backup |
| `thinkingDefault` | `off`, `low`, `high` |
| `contextTokens` | `80000` - `200000` |
| `contextPruning.ttl` | `5m`, `10m`, `15m`, `30m` |

## Troubleshooting

### "command not found"

```bash
# Verificar PATH
echo $PATH | grep -q ".local/bin" || echo "No está en PATH"

# Agregar al PATH
echo 'export PATH="$HOME/.local/bin:$PATH"' >> ~/.bashrc
source ~/.bashrc
```

### "Perfil no encontrado"

```bash
# Verificar perfiles instalados
ls ~/.openclaw/profiles/

# Reinstalar
./install.sh
```

### "gateway.json no encontrado"

OpenClaw no está configurado. Ejecuta:
```bash
openclaw configure
```

### El modo no se aplica

```bash
# Reiniciar gateway manualmente
openclaw gateway restart

# Ver logs
openclaw logs --follow
```

### Restaurar configuración

```bash
# Los scripts hacen backup automático
ls ~/.openclaw/gateway.json.backup*

# Restaurar
cp ~/.openclaw/gateway.json.backup.FECHA ~/.openclaw/gateway.json
openclaw gateway restart
```

## FAQ

**¿Puedo usar esto con otros proveedores (OpenAI, etc)?**

Sí, solo edita los perfiles y cambia los nombres de los modelos.

**¿Los cambios son permanentes?**

Sí, modifican `gateway.json`. Pero siempre se hace backup.

**¿Funciona en Windows?**

Los scripts son bash. Necesitas WSL o Git Bash.

---

¿Más preguntas? [Abre un issue](https://github.com/ElBrAyAn1967/openclaw-token-saver/issues)
