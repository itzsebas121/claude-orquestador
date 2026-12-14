#!/usr/bin/env bash
# Installs the "orchestrate" skill and the "explorer" and "coder" agents globally in ~/.claude
set -euo pipefail
SRC="$(cd "$(dirname "$0")" && pwd)"
CLAUDE="$HOME/.claude"

FILES=(
  "skills/orchestrate/SKILL.md|$CLAUDE/skills/orchestrate/SKILL.md"
  "agents/explorer.md|$CLAUDE/agents/explorer.md"
  "agents/coder.md|$CLAUDE/agents/coder.md"
)

for entry in "${FILES[@]}"; do
  rel="${entry%%|*}"
  if [ ! -f "$SRC/$rel" ]; then
    echo "Missing source file: $SRC/$rel" >&2
    exit 1
  fi
done

mkdir -p "$CLAUDE/skills/orchestrate" "$CLAUDE/agents"

for entry in "${FILES[@]}"; do
  rel="${entry%%|*}"
  dest="${entry#*|}"
  if [ -f "$dest" ] && ! cmp -s "$SRC/$rel" "$dest"; then
    cp "$dest" "$dest.bak"
    echo "Backed up existing file to $dest.bak"
  fi
  cp "$SRC/$rel" "$dest"
done

# Migration from the old Spanish names
if [ -d "$CLAUDE/skills/orquestar" ]; then
  rm -rf "$CLAUDE/skills/orquestar"
  echo "Removed old skill: $CLAUDE/skills/orquestar"
fi
if [ -f "$CLAUDE/agents/programador.md" ]; then
  rm -f "$CLAUDE/agents/programador.md"
  echo "Removed old agent: $CLAUDE/agents/programador.md"
fi

echo "Installed in $CLAUDE: skill 'orchestrate', agents 'explorer' (Haiku) and 'coder' (Sonnet)."
echo "Restart Claude Code so it loads them."
