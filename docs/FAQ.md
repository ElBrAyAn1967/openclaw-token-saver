# ❓ FAQ - Preguntas Frecuentes

## Instalación

### ¿Funciona en Windows/Mac/Linux?

Sí, el plugin es multiplataforma. Solo necesitas tener OpenClaw instalado.

### ¿Necesito permisos de administrador?

No, la instalación se hace en tu directorio home (`~/.openclaw/`).

### ¿Puedo instalar sin el script install.sh?

Sí, puedes copiar manualmente los archivos como se describe en la [Guía](GUIDE.md#instalación-manual).

## Uso

### ¿Qué modo debería usar por defecto?

**AHORRO (💰)** es el modo recomendado para 90% de casos. Ofrece excelente funcionalidad con 72% de ahorro.

### ¿Los cambios se aplican inmediatamente?

Sí, cada comando reinicia automáticamente el gateway para aplicar los cambios al instante.

### ¿Puedo cambiar de modo en medio de una conversación?

Sí, pero la nueva configuración se aplicará para mensajes futuros. Los mensajes ya en el contexto mantienen su configuración original.

### ¿Pierdo mi conversación al cambiar de modo?

No, las conversaciones se guardan en `~/.openclaw/agents/main/sessions/`.

## Configuración

### ¿Puedo personalizar los perfiles?

Sí, edita los archivos en `~/.openclaw/profiles/` y aplica los cambios reiniciando el gateway.

### ¿Puedo crear mis propios modos?

Sí, copia un perfil existente, modifícalo y aplícalo manualmente. Ve [Personalización](GUIDE.md#personalización).

### ¿Qué pasa si borro un perfil?

Puedes reinstalarlo ejecutando `./install.sh` o copiando desde `profiles/` del repositorio.

### ¿Los perfiles se sincronizan entre máquinas?

No automáticamente. Debes copiar manualmente los archivos `.json` o usar git para sincronizar.

## Costos y Ahorro

### ¿Realmente ahorro hasta 85%?

Sí, el ahorro se calcula comparando tokens usados vs TURBO (modo sin optimizaciones). El ahorro real depende de tu uso.

### ¿El ahorro afecta la calidad?

Para tareas comunes (90% de casos), AHORRO ofrece calidad suficiente. Para tareas complejas, usa NORMAL o TURBO.

### ¿Cuánto ahorro en dinero real?

Depende de tu uso. Ejemplo: 50 msgs/día pasa de ~$900/mes (TURBO) a ~$250/mes (AHORRO) = $7,800/año.

### ¿Hay costos ocultos?

No, el plugin es gratis y open source. Solo pagas por el uso de la API de Anthropic.

## Problemas Técnicos

### El comando `openclaw ahorro` no existe

1. Verifica que el plugin esté habilitado:
```bash
openclaw plugins list | grep token-modes
```

2. Si no aparece, habilítalo:
```bash
openclaw plugins enable token-modes
openclaw gateway restart
```

### El modo no se aplica

1. Reinicia el gateway manualmente:
```bash
openclaw gateway restart
```

2. Verifica la configuración:
```bash
openclaw config get agents.defaults.model.primary
```

### Error: "Config invalid"

Ejecuta el doctor:
```bash
openclaw doctor --fix
```

### El gateway no reinicia

```bash
# Ver estado
systemctl --user status openclaw-gateway

# Reiniciar manualmente
systemctl --user restart openclaw-gateway
```

### Los comandos están lentos

Esto es normal. El reinicio del gateway toma 3-5 segundos. Es un trade-off por aplicar cambios inmediatamente.

## Compatibilidad

### ¿Qué versión de OpenClaw necesito?

Mínimo **OpenClaw 2026.2.2**. Verifica tu versión:
```bash
openclaw --version
```

### ¿Funciona con otros modelos (GPT, Gemini)?

Actualmente solo soporta modelos de Anthropic (Claude). Soporte para otros modelos está en el roadmap.

### ¿Es compatible con otros plugins?

Sí, Token Saver no interfiere con otros plugins de OpenClaw.

### ¿Funciona con Docker/containers?

Sí, pero asegúrate de montar el volumen `~/.openclaw/` para persistir la configuración.

## Seguridad y Privacidad

### ¿El plugin envía datos a terceros?

No, todo funciona localmente. El plugin solo modifica tu configuración de OpenClaw.

### ¿Es seguro instalar?

Sí, el código es open source y puedes revisarlo antes de instalar. No requiere permisos elevados.

### ¿Necesito API keys especiales?

No, usa tu configuración existente de OpenClaw (setup-token o API key de Anthropic).

## Desarrollo

### ¿Puedo contribuir al proyecto?

¡Sí! Lee [DEVELOPMENT.md](DEVELOPMENT.md) para más información.

### ¿Cómo reporto un bug?

Abre un issue en GitHub con:
- Descripción del problema
- Pasos para reproducir
- Versión de OpenClaw
- Logs relevantes

### ¿Puedo sugerir nuevas features?

¡Por supuesto! Abre un issue con el tag "enhancement".

### ¿El proyecto está activamente mantenido?

Sí, el proyecto recibe updates regulares. Revisa el [CHANGELOG](../CHANGELOG.md).

## Casos de Uso Específicos

### Soy estudiante, ¿qué modo uso?

Usa **ULTRA** para consultas simples y **AHORRO** para proyectos. Maximiza tu presupuesto.

### Trabajo en una startup, ¿qué modo recomiendan?

**AHORRO** por defecto. Escala a TURBO solo para features críticas. Minimiza costos en etapa temprana.

### Soy consultor que cobra por hora, ¿importa el costo?

Usa **TURBO** o **NORMAL**. La calidad y velocidad justifican el costo si tu tiempo vale más.

### Tengo presupuesto ilimitado, ¿para qué usar esto?

Incluso con presupuesto ilimitado, AHORRO es más rápido (menos latencia) para tareas comunes.

## Troubleshooting Avanzado

### Conflicto con otro plugin

1. Deshabilita otros plugins temporalmente:
```bash
openclaw plugins disable <nombre-plugin>
```

2. Prueba Token Saver solo:
```bash
openclaw ahorro
```

3. Re-habilita plugins uno por uno para identificar el conflicto.

### Configuración corrupta

1. Restaura el backup:
```bash
cp ~/.openclaw/openclaw.json.bak ~/.openclaw/openclaw.json
```

2. Reinstala:
```bash
./install.sh
```

### Perfiles no cargan

Verifica permisos:
```bash
chmod 644 ~/.openclaw/profiles/*.json
ls -la ~/.openclaw/profiles/
```

### Error después de actualizar OpenClaw

1. Reinstala el plugin:
```bash
./uninstall.sh
./install.sh
```

2. Si persiste, espera una actualización del plugin compatible.

## Roadmap y Features Futuras

### ¿Habrá soporte para GPT-4?

Está en el roadmap. Actualmente en investigación.

### ¿Habrá un dashboard web?

Sí, está planeado para la versión 2.0.

### ¿Modo automático basado en contexto?

Sí, investigando ML para detectar complejidad y cambiar automáticamente.

### ¿Integración con herramientas de monitoreo?

Planeado. Prometheus/Grafana en consideración.

## Desinstalación

### ¿Cómo desinstalo completamente?

```bash
./uninstall.sh
```

### ¿Qué archivos quedan después de desinstalar?

Los backups (`*.backup.*`) se preservan en:
- `~/.openclaw/extensions/`
- `~/.openclaw/profiles/`

### ¿Cómo elimino también los backups?

```bash
rm ~/.openclaw/extensions/*.backup.*
rm ~/.openclaw/profiles/*.backup.*
```

### ¿Mi configuración de OpenClaw vuelve a la original?

No automáticamente. Restaura manualmente desde un backup si lo necesitas.

## Contacto y Soporte

### ¿Dónde obtengo ayuda?

1. Lee la [Guía Completa](GUIDE.md)
2. Revisa este FAQ
3. Busca en [Issues existentes](https://github.com/tu-usuario/openclaw-token-saver/issues)
4. Abre un nuevo issue si no encuentras solución

### ¿Hay un Discord/Slack?

Únete al [Discord de OpenClaw](https://discord.gg/openclaw) canal #token-saver.

### ¿Puedo contratar soporte profesional?

Contacta a los mantenedores del proyecto para consultoría personalizada.

---

**¿No encuentras tu pregunta? [Abre un issue](https://github.com/tu-usuario/openclaw-token-saver/issues/new)**
