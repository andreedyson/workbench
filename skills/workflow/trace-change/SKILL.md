---
name: trace-change
description: "Trace how code works, why it exists, and what a change could break before editing"
---

# Trace Change

First, read applicable project `AGENTS.md` files if present. Follow their workflow and give the closest applicable instructions precedence over this skill.

Read-only by default. Use this before editing unfamiliar code, refactoring, or approving a small change you don't fully trust.

## 1. How — trace the real path
Follow the code that actually runs, not filenames or assumptions:
- Entry point → validation / auth / boundary checks → core logic → persistence / external call → returned shape → consumer / UI state.
- Note exact `file:line` references for every branch that matters.
- Separate what is **shared** (helpers, types, DB tables, caches, feature flags) from what is local to one screen or route.

## 2. Why — uncover intentional constraints
Check why the code is shaped this way before "cleaning it up":
- Run targeted `git log -S` / `git log -L` or `git blame` on the non-obvious block.
- Read nearby comments, tests, ADRs, and decision logs referenced by `AGENTS.md`.
- Flag load-bearing workarounds, invariants, or compatibility rules that must not be casually removed.

## 3. Impact — find what could break beyond the diff
Grep finds direct callers; look for breakage grep misses:
- Shared DB columns, enums, snapshots, cache keys, or serialized JSON shapes read elsewhere.
- Role/permission/scope boundaries and feature flags shared across routes.
- Ordering, timing, timezone, or empty/null edge cases that callers assume.

## 4. Prove the key fact
A convincing writeup is not proof. For the 1–2 facts the change's safety depends on, state the highest proof level reached:
- `ran` — verified by running a targeted test or script
- `traced` — walked the exact lines in code (`file:line`)
- `assumed` — could not verify; call it out plainly

## 5. Output (aim for ≤ 200 words)
- **How it works:** 3–5 concise bullets tracing the real path (`file:line`)
- **Why it's shaped this way:** key constraint/history found (or "no special constraint found")
- **What could break:** 1–3 concrete risks beyond the edited lines
- **Proof level:** `ran` / `traced` / `assumed` for each safety-critical fact
