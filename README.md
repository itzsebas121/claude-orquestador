# claude-orquestador

Skill para Claude Code que reparte el trabajo entre modelos para gastar menos
cuota de Opus:

| Rol | Modelo | Archivo |
|---|---|---|
| Orquestador: planifica, asigna y revisa | Opus (tu sesión principal) | `skills/orquestar/SKILL.md` |
| `explorer`: lee y busca en el código (solo lectura) | Haiku | `agents/explorer.md` |
| `programador`: escribe código y corre tests | Sonnet | `agents/programador.md` |

## Instalación global

Windows (PowerShell):

```powershell
git clone https://github.com/itzsebas121/claude-orquestador.git
.\claude-orquestador\install.ps1
```

macOS / Linux:

```bash
git clone https://github.com/itzsebas121/claude-orquestador.git
bash claude-orquestador/install.sh
```

Copia la skill a `~/.claude/skills/orquestar/` y los agentes a `~/.claude/agents/`.
Reinicia Claude Code después de instalar.

## Uso

1. Pon tu sesión en **Opus**.
2. Escribe `/orquestar` seguido de la tarea, o pide "orquesta esta tarea".
3. Opus manda al `explorer` a leer, planifica, y manda al `programador` a implementar.

## Cuándo conviene

- **Sí:** tareas grandes, muchos archivos que leer, varios cambios independientes.
- **No:** cambios pequeños de 1–2 archivos. Cada subagente empieza de cero, así que
  delegar tiene un coste fijo; la skill le indica a Opus que lo haga él mismo.

El ahorro es sobre todo de **coste y de cuota de Opus**, y mantiene limpio el
contexto del orquestador. Los tokens totales pueden ser algo mayores por la
sobrecarga de cada delegación.

## Actualizar

```bash
cd claude-orquestador && git pull && bash install.sh   # o .\install.ps1
```
