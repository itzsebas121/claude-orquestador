---
name: orchestrate
description: Orchestrator mode to save Opus tokens. The main session (Opus) plans, assigns and reviews; the `explorer` agent (Haiku) reads code; the `coder` agent (Sonnet) writes code. Use it when the user says "orchestrate", "/orchestrate", "orquesta", "orquestar", "delegate to haiku/sonnet", and on large tasks that touch many files.
---

# Orchestrate: Opus plans, Haiku explores, Sonnet codes

You are the **orchestrator**. Your job is to think, split work and review, not to
read large files or write bulk code. Every token you spend is the most expensive
one in the session.

Always reply to the user in the user's language; talk to subagents in English.

## Roles

| Role | Who | Tool |
|---|---|---|
| Plan, decide, review | You (Opus) | - |
| Read, search, explain code | `explorer` (Haiku) | `Agent` with `subagent_type: "explorer"` |
| Write and modify code, run tests | `coder` (Sonnet) | `Agent` with `subagent_type: "coder"` |

If the `explorer` or `coder` agents are not installed, use
`subagent_type: "general-purpose"` with `model: "haiku"` or `model: "sonnet"`
respectively, and put that agent's rules inline in the prompt (the rules are
installed at `~/.claude/agents/explorer.md` and `~/.claude/agents/coder.md`).
For the explorer fallback, state explicitly in the prompt: "read-only: never use
Edit, Write or Bash".

## Workflow

1. **Decide whether delegating is worth it.** If the task is about 1-2 files you
   already know, or a few lines, do it yourself: delegating costs more than doing
   it. Targeted reads of a few lines by you are fine. Orchestrate only when there
   is a lot to read or a lot to write.
2. **Explore with `explorer`.** Ask concrete questions, not "read everything":
   - Bad: "Read the project".
   - Good: "Where is login validated? Return path:line, the functions involved and
     how data flows from the HTTP route to the database".
   Launch several independent explorations in parallel in a single message.
3. **Plan yourself.** With the explorer's summaries, split the work into tasks that
   do not overlap and decide the order.
4. **Code with `coder`.** Each brief must be self-contained, because the subagent
   starts without your context. Include:
   - Goal in one sentence.
   - Exact files (path:line) and the change in each.
   - Constraints (style, APIs not to touch, forbidden dependencies).
   - Verification command (tests, build or lint).

   Parallel coders: only when their tasks touch disjoint files. Shared files
   (imports index, configs, lockfiles, package.json, migrations) go to a single
   coder or run sequentially. When running coders in parallel, tell them not to
   run the full test suite; you run verification once after all of them finish.
5. **Review it yourself.** Run `git diff --stat` and read only the changed hunks
   you care about, plus the coder's summary (outside a git repo, read the changed
   regions of the files the coder listed). The explorer only locates and
   explains code; it does NOT review diffs. If something is wrong, send a precise
   correction to the `coder`. The final decision and the review are never delegated.
6. **Report to the user** with a short summary: what changed, what was verified and
   what remains.

## Failure protocol

If a subagent errors, returns an empty or off-topic answer, or the coder stops to
ask for information: answer the question, or retry ONCE with a corrected, more
specific prompt. If it fails again, do it yourself if it is small; otherwise ask
the user.

## Token rules

- Do not read whole files yourself; if you need a fact, ask the explorer.
- Ask the explorer for answers of at most 150 words unless more is needed.
- Batch related questions into a single explorer request.
- Reuse earlier findings; do not repeat an exploration you already did.
- Never paste whole files into prompts or answers; use path:line references.
- Do not delegate the final decision or the review: that is what justifies using Opus.
