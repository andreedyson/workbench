---
name: handoff
description: >-
  Summarize a long thread's latest state and generate a ready-to-paste prompt
  for continuing the work cleanly in a brand-new thread. Use when invoked via
  /handoff, returning to an older thread, wrapping up for the day, or when a
  conversation gets long and you want to delegate the next step to a fresh
  thread without losing context.
---

# Handoff

Turn a long or paused thread into two things: a **5-second refresher** for the human, and a **single copy-paste prompt** that brings a brand-new thread up to speed immediately without context bloat.

Read-only by default: do not edit files, run builds/tests, or commit anything just to write the handoff.

## 1. Ground in real state (never rely on memory alone)

Before writing, inspect the current workspace if inside a git repository:

```bash
git branch --show-current && git log -3 --oneline && git status --short
```

Combine that with the actual conversation history to separate:
- **Done & verified** vs **done but unverified** vs **still pending**
- **Decisions already locked in** (so the next thread does not re-ask or reverse them)
- **Dead ends or gotchas discovered** (so the next thread does not repeat them)

## 2. Output format

Always return **Part 1** in the user's language (short and plain), followed by **Part 2** in a single fenced `markdown` code block ready to copy in one click.

### Part 1 — Quick Catch-Up (3–5 lines max)
A fast human refresher:
- **Goal:** What we were working on (1 sentence).
- **Latest state:** What is finished and where the branch/files sit right now.
- **Next up:** The single next thing to do in the new thread.

### Part 2 — Copy-Paste Prompt for New Thread

Wrap the entire prompt inside one ````markdown` block written directly to the next agent:

````markdown
Continue work from a previous thread.

## Goal
<1–2 sentences describing the feature, fix, or task>

## Workspace State
- **Branch:** `<branch>` (HEAD `<short-sha>` — `<commit subject>`)
- **Working tree:** clean | `<list key uncommitted/untracked files>`
- **Verification so far:** <what actually passed, failed, or has NOT been run yet>

## Done So Far
- <Concrete completed change + exact file path>

## Decisions Locked In
- <Product, UX, or technical choice already agreed — do not re-litigate>

## Next Task
1. <Immediate next step to execute>
2. <Following step, if any>

## Watch-outs / Open Questions
- <Only real blockers, known bugs, pending migrations, or unresolved user decisions; omit this section if none>

## Key Files to Read First
- `<path/to/most-important-file>` — <why it matters>
````

## 3. Quality rules

- **Tight & high-signal:** Keep the copy-paste prompt around **15–35 lines**. Enough to start working immediately, short enough not to waste the new thread's context window.
- **Exact paths & truthful state:** Use real file paths, branch names, and commit SHAs. Never claim a check passed if it was not run; mark unverified items clearly.
- **Omit empty sections:** Drop `Watch-outs / Open Questions` or `Decisions Locked In` if there are none.
- **Zero secrets:** Never copy `.env` values, tokens, passwords, or private keys into the prompt.
- **If the user gives a specific focus** (e.g., `/handoff only the UI polish part`), scope `Next Task` and `Key Files` strictly to that slice.
