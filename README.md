# 🦞💰 OpenClaw Token Saver

**Reduce tu consumo de tokens en OpenClaw hasta un 85% sin perder funcionalidad.**

Sistema de perfiles optimizados y comandos CLI para cambiar entre modos de ahorro de tokens en OpenClaw de forma instantánea.

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)
[![OpenClaw Compatible](https://img.shields.io/badge/OpenClaw-2026.2.2+-blue.svg)](https://openclaw.ai)

## 🎯 ¿Qué es esto?

OpenClaw Token Saver es un plugin que te permite cambiar entre diferentes perfiles de configuración optimizados para ahorrar tokens, manteniendo la funcionalidad que necesitas.

### 📊 Modos Disponibles

| Modo | Ahorro | Modelo | Thinking | Context | Ideal para |
|------|--------|--------|----------|---------|------------|
| 🔥 **ULTRA** | 85% | Haiku | OFF | 80k | Tareas simples, máximo ahorro |
| 💰 **AHORRO** | 72% | Haiku + Sonnet | OFF | 100k | Desarrollo diario ⭐ RECOMENDADO |
| ⚖️ **NORMAL** | 50% | Sonnet | LOW | 150k | Balance calidad/costo |
| 🚀 **TURBO** | 0% | Opus | HIGH | 200k | Máxima calidad |

## 🚀 Instalación Rápida

```bash
# Clonar el repositorio
git clone https://github.com/tu-usuario/openclaw-token-saver.git
cd openclaw-token-saver

# Ejecutar instalador
./install.sh
```

El instalador automáticamente:
- ✅ Copia el plugin a `~/.openclaw/extensions/`
- ✅ Copia los perfiles a `~/.openclaw/profiles/`
- ✅ Habilita el plugin
- ✅ Reinicia el gateway

## 💻 Uso

### Cambiar de modo

```bash
# Activar modo AHORRO (recomendado para uso diario)
openclaw ahorro

# Activar modo NORMAL (balance)
openclaw normal

# Activar modo TURBO (máxima calidad)
openclaw turbo

# Activar modo ULTRA (máximo ahorro)
openclaw ultra
```

Cada comando:
1. Aplica el perfil de configuración
2. Muestra la configuración actual
3. **Reinicia el gateway automáticamente** ✨

### Ver modos disponibles

```bash
openclaw modos
```

## 📋 Requisitos

- OpenClaw `>= 2026.2.2`
- Node.js `>= 22`
- Suscripción a Claude (API key o setup-token configurado)

## 🔧 Configuración Manual

Si prefieres instalar manualmente:

### 1. Copiar plugin

```bash
cp -r plugin/token-modes ~/.openclaw/extensions/
```

### 2. Copiar perfiles

```bash
cp profiles/*.json ~/.openclaw/profiles/
```

### 3. Habilitar plugin

```bash
openclaw plugins enable token-modes
openclaw gateway restart
```

## 📚 Documentación

- [Guía Completa](docs/GUIDE.md) - Documentación detallada
- [Comparación de Modos](docs/COMPARISON.md) - Análisis de cada modo
- [FAQ](docs/FAQ.md) - Preguntas frecuentes
- [Desarrollo](docs/DEVELOPMENT.md) - Guía para contribuidores

## 🎨 Personalización

Puedes editar los perfiles en `~/.openclaw/profiles/` para ajustarlos a tus necesidades:

```bash
# Editar perfil de ahorro
nano ~/.openclaw/profiles/ahorro.json
```

Campos configurables:
- `model.primary` - Modelo principal
- `model.fallbacks` - Modelos de respaldo
- `thinkingDefault` - Nivel de razonamiento (off, low, high)
- `contextTokens` - Tamaño del contexto
- `contextPruning` - Configuración de poda

## 🤝 Contribuir

¡Contribuciones son bienvenidas! Por favor:

1. Fork el proyecto
2. Crea tu feature branch (`git checkout -b feature/AmazingFeature`)
3. Commit tus cambios (`git commit -m 'Add some AmazingFeature'`)
4. Push al branch (`git push origin feature/AmazingFeature`)
5. Abre un Pull Request

## 📝 Licencia

MIT License - ve [LICENSE](LICENSE) para más detalles.

## 🙏 Agradecimientos

- [OpenClaw](https://openclaw.ai) - El framework que hace esto posible
- Inspirado por [Get Shit Done](https://github.com/glittercowboy/get-shit-done)

## 💡 Tips

- **Modo recomendado:** `ahorro` - Funciona para 90% de casos
- **Para debugging:** Usa `turbo` temporalmente
- **Para tareas simples:** `ultra` es suficiente
- **Producción balanceada:** `normal` es tu amigo

## 🐛 Reportar Issues

¿Encontraste un bug? [Abre un issue](https://github.com/tu-usuario/openclaw-token-saver/issues)

## 📈 Roadmap

- [ ] Dashboard web para visualizar uso de tokens
- [ ] Modo automático basado en tipo de tarea
- [ ] Integración con herramientas de monitoreo
- [ ] Soporte para más modelos (Gemini, GPT, etc.)
- [ ] Perfiles personalizados por proyecto

---

**Hecho con ❤️ para la comunidad de OpenClaw**
