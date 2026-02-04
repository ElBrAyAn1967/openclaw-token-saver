# 📚 OpenClaw Token Saver - Guía Completa

## Tabla de Contenidos

- [Introducción](#introducción)
- [Instalación](#instalación)
- [Uso Básico](#uso-básico)
- [Perfiles Detallados](#perfiles-detallados)
- [Personalización](#personalización)
- [Troubleshooting](#troubleshooting)

## Introducción

OpenClaw Token Saver es un sistema de perfiles optimizados que te permite reducir el consumo de tokens en OpenClaw sin perder la funcionalidad esencial.

### ¿Por qué usar esto?

- 💰 **Ahorra dinero** - Reduce costos de API hasta un 85%
- ⚡ **Respuestas más rápidas** - Modelos más ligeros = menor latencia
- 🎯 **Configuración inteligente** - Perfiles optimizados para cada caso de uso
- 🔄 **Cambio instantáneo** - Switch entre modos con un solo comando

## Instalación

### Instalación Automática (Recomendada)

```bash
cd openclaw-token-saver
./install.sh
```

### Instalación Manual

1. **Copiar plugin:**
```bash
cp -r plugin/token-modes ~/.openclaw/extensions/
```

2. **Copiar perfiles:**
```bash
cp profiles/*.json ~/.openclaw/profiles/
```

3. **Habilitar plugin:**
```bash
openclaw plugins enable token-modes
openclaw gateway restart
```

### Verificar Instalación

```bash
# Ver comandos disponibles
openclaw modos

# Verificar plugin cargado
openclaw plugins list | grep token-modes
```

## Uso Básico

### Cambiar de Modo

```bash
# Modo AHORRO (recomendado para uso diario)
openclaw ahorro

# Modo NORMAL (balance entre calidad y costo)
openclaw normal

# Modo TURBO (máxima calidad para tareas complejas)
openclaw turbo

# Modo ULTRA (máximo ahorro para tareas simples)
openclaw ultra
```

### Ver Modos Disponibles

```bash
openclaw modos
```

### Verificar Configuración Actual

```bash
# Ver modelo actual
openclaw config get agents.defaults.model.primary

# Ver nivel de thinking
openclaw config get agents.defaults.thinkingDefault

# Ver tokens de contexto
openclaw config get agents.defaults.contextTokens
```

## Perfiles Detallados

### 🔥 Modo ULTRA (85% ahorro)

**Configuración:**
- Modelo: `claude-3-5-haiku-20241022`
- Thinking: `off`
- Context: `80,000 tokens`
- Poda: Cada `5 minutos`

**Ideal para:**
- Scripts simples
- Respuestas rápidas
- Consultas de documentación
- Comandos básicos

**NO recomendado para:**
- Debugging complejo
- Arquitectura de sistemas
- Code reviews extensos

### 💰 Modo AHORRO (72% ahorro) ⭐ RECOMENDADO

**Configuración:**
- Modelo: `claude-3-5-haiku-20241022`
- Fallback: `claude-sonnet-4-5-20250929`
- Thinking: `off`
- Context: `100,000 tokens`
- Poda: Cada `10 minutos`

**Ideal para:**
- Desarrollo diario (90% de casos)
- Edición de código
- Scripts y automation
- Testing
- Documentación

**Ventajas:**
- Balance perfecto funcionalidad/costo
- Suficiente para la mayoría de tareas
- Fallback a Sonnet cuando se necesita

### ⚖️ Modo NORMAL (50% ahorro)

**Configuración:**
- Modelo: `claude-sonnet-4-5-20250929`
- Thinking: `low`
- Context: `150,000 tokens`
- Poda: Cada `15 minutos`

**Ideal para:**
- Code reviews
- Refactoring
- Arquitectura de sistemas
- Debugging moderado
- Pair programming

**Ventajas:**
- Mejor razonamiento
- Mayor contexto
- Bueno para sesiones largas

### 🚀 Modo TURBO (0% ahorro - máxima calidad)

**Configuración:**
- Modelo: `claude-opus-4-5-20251101`
- Thinking: `high`
- Context: `200,000 tokens`
- Poda: Cada `30 minutos`

**Ideal para:**
- Debugging complejo
- Diseño de arquitectura
- Code reviews críticos
- Optimizaciones difíciles
- Problemas complejos

**Ventajas:**
- Máxima capacidad de razonamiento
- Mayor contexto disponible
- Mejor para problemas difíciles

## Personalización

### Editar Perfiles Existentes

Los perfiles están en `~/.openclaw/profiles/`:

```bash
# Editar perfil de ahorro
nano ~/.openclaw/profiles/ahorro.json
```

### Crear Perfil Personalizado

1. **Copiar perfil base:**
```bash
cp ~/.openclaw/profiles/ahorro.json ~/.openclaw/profiles/custom.json
```

2. **Editar configuración:**
```json
{
  "agents": {
    "defaults": {
      "model": {
        "primary": "anthropic/claude-3-5-haiku-20241022"
      },
      "thinkingDefault": "off",
      "contextTokens": 120000,
      "contextPruning": {
        "mode": "cache-ttl",
        "ttl": "12m",
        "keepLastAssistants": 2,
        "softTrimRatio": 0.5
      }
    }
  }
}
```

3. **Aplicar perfil:**
```bash
# Método 1: Copiar manualmente
cp ~/.openclaw/profiles/custom.json ~/.openclaw/openclaw.json
openclaw gateway restart

# Método 2: Usar jq para merge
jq -s '.[0] * .[1]' ~/.openclaw/openclaw.json ~/.openclaw/profiles/custom.json > /tmp/merged.json
mv /tmp/merged.json ~/.openclaw/openclaw.json
openclaw gateway restart
```

### Parámetros Configurables

| Parámetro | Descripción | Valores |
|-----------|-------------|---------|
| `model.primary` | Modelo principal | `haiku`, `sonnet`, `opus` |
| `model.fallbacks` | Modelos de respaldo | Array de modelos |
| `thinkingDefault` | Nivel de razonamiento | `off`, `low`, `high` |
| `contextTokens` | Tokens de contexto | `80000` - `200000` |
| `contextPruning.ttl` | Tiempo de poda | `5m`, `10m`, `15m`, `30m` |
| `keepLastAssistants` | Mantener últimos mensajes | `1` - `5` |

## Troubleshooting

### El comando no se encuentra

```bash
# Verificar que el plugin esté cargado
openclaw plugins list | grep token-modes

# Si no aparece, habilitarlo
openclaw plugins enable token-modes
openclaw gateway restart
```

### El modo no se aplica

```bash
# Verificar configuración actual
openclaw config get agents.defaults.model.primary

# Reiniciar gateway manualmente
openclaw gateway restart

# Verificar logs
openclaw logs --follow
```

### Error de configuración

```bash
# Ejecutar doctor
openclaw doctor --fix

# Limpiar configuración inválida
openclaw config unset tools
openclaw gateway restart
```

### Gateway no reinicia

```bash
# Ver estado del servicio
systemctl --user status openclaw-gateway

# Reiniciar manualmente
systemctl --user restart openclaw-gateway

# Ver logs del sistema
journalctl --user -u openclaw-gateway -f
```

### Perfiles desaparecen

```bash
# Reinstalar perfiles
cd openclaw-token-saver
cp profiles/*.json ~/.openclaw/profiles/
```

## Mejores Prácticas

### Workflow Recomendado

1. **Por defecto:** Usa `ahorro` para trabajo diario
2. **Para debugging:** Cambia a `normal`
3. **Problemas complejos:** Usa `turbo` temporalmente
4. **Scripts simples:** Suficiente con `ultra`

### Optimización de Costos

```bash
# Inicio del día (trabajo general)
openclaw ahorro

# Encontraste un bug difícil
openclaw turbo

# Terminaste el debugging, vuelve al modo económico
openclaw ahorro
```

### Monitoreo de Uso

```bash
# Ver sesiones activas
openclaw sessions list

# Ver estado del gateway
openclaw status

# Ver logs en tiempo real
openclaw logs --follow
```

## Comandos Útiles

```bash
# Ver todos los comandos disponibles
openclaw --help

# Ver comandos del plugin
openclaw modos

# Ver información del plugin
openclaw plugins info token-modes

# Deshabilitar temporalmente
openclaw plugins disable token-modes

# Habilitar de nuevo
openclaw plugins enable token-modes
```

## Soporte

¿Necesitas ayuda?

- 📖 [Documentación de OpenClaw](https://docs.openclaw.ai)
- 🐛 [Reportar un bug](https://github.com/tu-usuario/openclaw-token-saver/issues)
- 💬 [Discord de OpenClaw](https://discord.gg/openclaw)

---

**¡Happy saving! 💰**
