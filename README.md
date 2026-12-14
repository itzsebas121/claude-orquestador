# claude-orquestador

A Claude Code skill plus two subagents that split work by model to save Opus
tokens: Opus orchestrates, Haiku explores, Sonnet codes.

## What it is

| Role | Who | What it does |
|---|---|---|
| Orchestrator | Opus (main session, skill `orchestrate`) | Plans, assigns tasks, reviews, reports to you |
| Explorer | `explorer` agent (Haiku, read-only) | Locates and explains code |
| Coder | `coder` agent (Sonnet) | Writes and modifies code, runs tests |

## Install

```
git clone https://github.com/itzsebas121/claude-orquestador.git
```

Windows:

```
powershell -ExecutionPolicy Bypass -File .\claude-orquestador\install.ps1
```

macOS / Linux / Git Bash:

```
bash claude-orquestador/install.sh
```

This installs:

- `~/.claude/skills/orchestrate/SKILL.md`
- `~/.claude/agents/explorer.md`
- `~/.claude/agents/coder.md`

Existing files that differ are backed up as `<file>.bak` before being overwritten.
**Restart Claude Code after installing** so it loads the new skill and agents.

Migration: older versions used Spanish names (`skills/orquestar/` and
`agents/programador.md`). The installers remove those old paths automatically and
print what they removed.

## Usage

Set your session to Opus, then run `/orchestrate <task>` or just ask "orchestrate
this". The orchestrator delegates reading to `explorer` and writing to `coder`,
reviews the diff itself and reports back.

## Check that it works

- Subagent calls (`explorer`, `coder`) appear in the transcript.
- `/cost` shows usage per model, so you should see Haiku and Sonnet activity.

## When it pays off

- Big tasks that need a lot of reading or touch many files: yes.
- Tiny tasks (a few lines in files you know): no, do them directly.

The savings are an expected effect on Opus quota/cost; total tokens may be higher
because of the subagents. This has not been benchmarked.

## Update

```
cd claude-orquestador
git pull
```

then re-run the installer and restart Claude Code.

## Uninstall

Delete the three installed paths:

- `~/.claude/skills/orchestrate/`
- `~/.claude/agents/explorer.md`
- `~/.claude/agents/coder.md`

Then restart Claude Code.
