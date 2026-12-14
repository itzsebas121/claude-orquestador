#!/usr/bin/env bash
# Instala la skill "orquestar" y los agentes "explorer" y "programador" globalmente en ~/.claude
set -euo pipefail
SRC="$(cd "$(dirname "$0")" && pwd)"
CLAUDE="$HOME/.claude"

mkdir -p "$CLAUDE/skills/orquestar" "$CLAUDE/agents"
cp "$SRC/skills/orquestar/SKILL.md" "$CLAUDE/skills/orquestar/SKILL.md"
cp "$SRC/agents/explorer.md" "$SRC/agents/programador.md" "$CLAUDE/agents/"

echo "Instalado en $CLAUDE: skill 'orquestar', agentes 'explorer' (Haiku) y 'programador' (Sonnet)."
echo "Reinicia Claude Code para que los cargue."
