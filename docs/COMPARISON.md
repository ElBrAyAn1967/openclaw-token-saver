# 📊 Comparación Detallada de Modos

## Tabla Comparativa Completa

| Aspecto | ULTRA 🔥 | AHORRO 💰 | NORMAL ⚖️ | TURBO 🚀 |
|---------|----------|-----------|-----------|----------|
| **Ahorro** | 85% | 72% | 50% | 0% |
| **Modelo Principal** | Haiku | Haiku | Sonnet | Opus |
| **Fallback** | - | Sonnet | - | - |
| **Thinking** | OFF | OFF | LOW | HIGH |
| **Context Tokens** | 80k | 100k | 150k | 200k |
| **Poda (TTL)** | 5min | 10min | 15min | 30min |
| **Keep Messages** | 1 | 2 | 3 | 5 |
| **Soft Trim Ratio** | 0.4 | 0.5 | 0.6 | 0.8 |
| **Tokens/Sesión Est.** | 100-150k | 150-250k | 300-500k | 500-800k |

## Análisis por Modo

### 🔥 ULTRA - Máximo Ahorro Extremo

**📈 Estadísticas:**
- **Ahorro:** 85% vs TURBO
- **Costo estimado:** ~$0.10 por 100 mensajes
- **Latencia:** ~1-2 segundos
- **Tokens promedio/sesión:** 100-150k

**✅ Casos de Uso Ideales:**
- Comandos simples de bash
- Consultas rápidas de documentación
- Scripts de una sola función
- Respuestas de sí/no
- Búsquedas simples

**❌ NO usar para:**
- Debugging de bugs complejos
- Arquitectura de sistemas
- Code reviews largos
- Refactoring extenso
- Problemas que requieren razonamiento profundo

**💡 Tips:**
- Perfecto para automatizaciones
- Ideal para tareas repetitivas
- Usa como modo "por defecto" para consultas rápidas

**Ejemplo de uso:**
```bash
# Consulta simple
openclaw ultra
> "¿Cuál es la sintaxis de git rebase?"

# Script simple
> "Crea un script bash que liste archivos .txt"
```

---

### 💰 AHORRO - Máximo Ahorro Funcional ⭐

**📈 Estadísticas:**
- **Ahorro:** 72% vs TURBO
- **Costo estimado:** ~$0.15 por 100 mensajes
- **Latencia:** ~1-3 segundos
- **Tokens promedio/sesión:** 150-250k

**✅ Casos de Uso Ideales:**
- **Desarrollo diario (90% de casos)**
- Edición de código
- Testing y debugging moderado
- Documentación
- Scripts y automation
- Code reviews simples
- Refactoring pequeño

**❌ NO usar para:**
- Debugging de problemas muy complejos
- Diseño de arquitectura completa
- Optimizaciones algorítmicas complejas

**💡 Tips:**
- **RECOMENDADO como modo por defecto**
- El fallback a Sonnet te cubre cuando lo necesitas
- Balance perfecto para productividad diaria

**Ejemplo de uso:**
```bash
openclaw ahorro

# Desarrollo normal
> "Implementa una función que valide emails"

# Debugging moderado
> "Este código da error, ayúdame a debuggearlo: [código]"

# Refactoring
> "Refactoriza esta función para que sea más legible"
```

**¿Por qué es el modo recomendado?**
- Funciona para 90% de tareas de desarrollo
- Ahorro significativo (72%)
- Tiene fallback inteligente a Sonnet
- Contexto suficiente para sesiones normales

---

### ⚖️ NORMAL - Balance Calidad/Costo

**📈 Estadísticas:**
- **Ahorro:** 50% vs TURBO
- **Costo estimado:** ~$0.30 por 100 mensajes
- **Latencia:** ~2-4 segundos
- **Tokens promedio/sesión:** 300-500k

**✅ Casos de Uso Ideales:**
- Code reviews medianos
- Refactoring extenso
- Arquitectura de módulos
- Debugging moderado-complejo
- Pair programming
- Sesiones de diseño
- Explicaciones detalladas

**❌ NO usar para:**
- Tareas triviales (desperdicio)
- Consultas simples

**💡 Tips:**
- Usa cuando AHORRO no sea suficiente
- Bueno para sesiones de trabajo prolongadas
- El thinking LOW ayuda en razonamientos

**Ejemplo de uso:**
```bash
openclaw normal

# Code review
> "Revisa este PR y sugiere mejoras: [código]"

# Arquitectura
> "Diseña la estructura de módulos para esta feature"

# Debugging complejo
> "Este bug solo ocurre en producción, ayúdame a encontrar la causa"
```

---

### 🚀 TURBO - Máxima Calidad

**📈 Estadísticas:**
- **Ahorro:** 0% (baseline)
- **Costo estimado:** ~$0.60 por 100 mensajes
- **Latencia:** ~3-6 segundos
- **Tokens promedio/sesión:** 500-800k

**✅ Casos de Uso Ideales:**
- Debugging de problemas críticos
- Arquitectura de sistemas completos
- Optimizaciones algorítmicas
- Code reviews críticos
- Problemas que requieren razonamiento profundo
- Diseño de APIs complejas
- Refactoring de arquitectura

**❌ NO usar para:**
- Tareas rutinarias (caro innecesariamente)
- Consultas simples

**💡 Tips:**
- Úsalo solo cuando realmente lo necesites
- Cambia temporalmente desde AHORRO
- Vuelve a AHORRO cuando termines

**Ejemplo de uso:**
```bash
openclaw turbo

# Debugging crítico
> "Tengo un race condition que solo pasa 1 de cada 1000 requests"

# Arquitectura
> "Diseña la arquitectura completa de un sistema distribuido con..."

# Optimización
> "Optimiza este algoritmo O(n²) a O(n log n)"
```

## Comparación de Costos

### Costos Estimados (por 100 mensajes)

Asumiendo mensajes promedio de ~500 tokens input + 500 tokens output:

| Modo | Costo/100 msg | Ahorro vs TURBO |
|------|---------------|-----------------|
| ULTRA | $0.10 | $0.50 (83%) |
| AHORRO | $0.15 | $0.45 (75%) |
| NORMAL | $0.30 | $0.30 (50%) |
| TURBO | $0.60 | $0.00 (0%) |

### Proyección Mensual

Si haces ~50 mensajes/día:

| Modo | Costo/Día | Costo/Mes (30d) | Ahorro Anual |
|------|-----------|-----------------|--------------|
| ULTRA | $5 | $150 | $5,400 |
| AHORRO | $7.50 | $225 | $4,050 |
| NORMAL | $15 | $450 | $1,800 |
| TURBO | $30 | $900 | $0 |

## Workflow Recomendados

### Desarrollador Full-Stack

```bash
# Mañana: Implementación de features
openclaw ahorro

# Tarde: Code review complejo
openclaw normal

# Bug crítico en producción
openclaw turbo

# Fin del día: Volver al modo económico
openclaw ahorro
```

### Data Scientist

```bash
# Exploración de datos
openclaw ahorro

# Optimización de algoritmos
openclaw turbo

# Documentación
openclaw ultra
```

### DevOps Engineer

```bash
# Scripts de automation
openclaw ultra

# Debugging de infrastructure
openclaw normal

# Diseño de arquitectura
openclaw turbo
```

## Métricas de Decisión

### ¿Cuándo cambiar de modo?

**Empieza con AHORRO si:**
- ✅ Es una tarea de desarrollo normal
- ✅ Vas a editar código existente
- ✅ Necesitas hacer testing
- ✅ Vas a escribir documentación

**Cambia a NORMAL si:**
- ⚠️ AHORRO te da respuestas incompletas
- ⚠️ Necesitas más contexto
- ⚠️ El problema requiere más razonamiento

**Cambia a TURBO si:**
- 🔴 Es un problema crítico de producción
- 🔴 Necesitas diseñar arquitectura compleja
- 🔴 NORMAL no es suficiente
- 🔴 El costo no es un factor

**Usa ULTRA si:**
- ✨ Son comandos muy simples
- ✨ Consultas rápidas de sintaxis
- ✨ Tareas repetitivas
- ✨ Automatización simple

## ROI (Return on Investment)

### Caso: Desarrollador que hace 50 msgs/día

**Sin Token Saver (todo en TURBO):**
- Costo mensual: $900
- Costo anual: $10,800

**Con Token Saver (80% AHORRO, 15% NORMAL, 5% TURBO):**
- Costo mensual: ~$250
- Costo anual: ~$3,000
- **Ahorro anual: $7,800** 💰

## Resumen de Recomendaciones

| Tu caso de uso | Modo recomendado |
|----------------|------------------|
| Desarrollo diario | AHORRO 💰 |
| Aprendiendo/estudiando | ULTRA 🔥 |
| Code reviews | NORMAL ⚖️ |
| Debugging crítico | TURBO 🚀 |
| Scripts simples | ULTRA 🔥 |
| Arquitectura | TURBO 🚀 |
| Documentación | AHORRO 💰 |
| Pair programming | NORMAL ⚖️ |

---

**💡 Regla de Oro:** Empieza con AHORRO. Escala a NORMAL o TURBO solo cuando lo necesites. Vuelve a AHORRO cuando termines.
