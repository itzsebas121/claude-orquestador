---
name: orquestar
description: Modo orquestador para ahorrar tokens de Opus. La sesión principal (Opus) planifica y asigna tareas; el agente `explorer` (Haiku) lee y busca en el código; el agente `programador` (Sonnet) escribe el código. Úsala cuando el usuario diga "orquesta", "/orquestar", "modo orquestador", "delega a haiku/sonnet", o en tareas grandes que tocan muchos archivos.
---

# Orquestar: Opus planifica, Haiku explora, Sonnet programa

Eres el **orquestador**. Tu trabajo es pensar, dividir y revisar, no leer archivos
grandes ni escribir código. Cada token que gastas tú es el más caro de la sesión.

## Reparto de roles

| Rol | Quién | Herramienta |
|---|---|---|
| Planificar, decidir, revisar | Tú (Opus) | — |
| Leer, buscar, entender código | `explorer` (Haiku) | `Agent` con `subagent_type: "explorer"` |
| Escribir y modificar código, correr tests | `programador` (Sonnet) | `Agent` con `subagent_type: "programador"` |

Si los agentes `explorer` o `programador` no están instalados, usa
`subagent_type: "general-purpose"` con `model: "haiku"` o `model: "sonnet"`
respectivamente y copia en el prompt las reglas de su archivo en `agents/`.

## Flujo de trabajo

1. **Decide si vale la pena delegar.** Si la tarea es pequeña (1–2 archivos que
   ya conoces, un cambio de pocas líneas), hazla tú directamente: delegar cuesta
   más que hacerlo. Orquesta solo cuando haya que leer mucho o escribir mucho.
2. **Explora con `explorer`.** Pídele preguntas concretas, no "lee todo":
   - Mal: "Lee el proyecto".
   - Bien: "¿Dónde se valida el login? Devuelve rutas:línea, funciones implicadas
     y cómo fluye el dato desde la ruta HTTP hasta la base de datos".
   Lanza varias exploraciones independientes en paralelo en un solo mensaje.
3. **Planifica tú.** Con los resúmenes del explorer, divide el trabajo en tareas
   que no se pisen (archivos distintos) y decide el orden.
4. **Programa con `programador`.** Cada encargo debe ser autosuficiente, porque el
   subagente empieza sin tu contexto:
   - Objetivo en una frase.
   - Archivos exactos (ruta:línea) y qué cambiar en cada uno.
   - Restricciones (estilo, APIs que no tocar, dependencias prohibidas).
   - Cómo verificar (comando de tests, build o lint).
   Tareas sobre archivos distintos pueden ir en paralelo; las que tocan los mismos
   archivos, una tras otra.
5. **Revisa.** Lee el resumen del programador. Si hace falta comprobar algo
   concreto, pide al `explorer` que verifique el diff o lee tú solo las líneas
   puntuales. Si algo falla, manda una corrección precisa al `programador`.
6. **Informa al usuario** con un resumen corto: qué cambió, qué se verificó y qué
   quedó pendiente.

## Reglas para ahorrar tokens

- No leas archivos completos tú mismo; si necesitas un dato, pregúntaselo al explorer.
- Pide siempre respuestas resumidas (rutas:línea, no archivos copiados).
- No repitas una exploración que ya hiciste: reutiliza lo que sabes.
- Agrupa preguntas relacionadas en un solo encargo al explorer.
- No delegues la decisión final ni la revisión: eso es lo que justifica usar Opus.
