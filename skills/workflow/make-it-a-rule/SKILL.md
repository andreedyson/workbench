---
name: make-it-a-rule
description: "Turn a repeated bug or AGENTS.md rule into a lint rule, type, or ratchet test"
---

# Make It a Rule

First, read applicable project `AGENTS.md` files if present. Follow their workflow and give the closest applicable instructions precedence over this skill.

When a mistake happens twice, stop adding longer reminders to `AGENTS.md`. Convert the rule into a deterministic check so the codebase itself catches it.

## 1. Pick the tightest layer
Prefer the cheapest check that catches the exact class of bug:
1. **Architecture / type** — make the bad state unrepresentable or restrict imports at module boundaries.
2. **ESLint / static rule** — block banned syntax or imports with an error message that names the exact replacement.
3. **Ratchet baseline test** — when legacy files already violate the rule, freeze today's per-file counts in a JSON baseline and fail only on new or increased counts. Never raise the baseline to hide a new violation.
4. **Prose (`AGENTS.md`)** — keep only judgment calls that no deterministic check can express.

## 2. Measure before choosing hard error vs ratchet
- Search the repo for existing occurrences of the pattern first.
- **0 hits (or ≤ 2 trivial fixes):** make it an immediate error.
- **Many legacy hits:** freeze the current counts in a baseline JSON and block regressions. Lowering counts is encouraged.
- Scope narrow rules to the affected directories or AST selectors to avoid noisy false positives.

## 3. Write actionable errors
Every rule message must say:
- **What is forbidden**
- **What to use instead** (exact component, helper, folder, or pattern)

## 4. Verify the rule actually fires
1. Confirm the check fails on a synthetic violation (or explain how the selector/pattern matches it).
2. Confirm the full repo check passes with existing code.
3. Keep `AGENTS.md` leaner: replace duplicated multi-line prose with a one-line pointer **only after** the new check is live and passing.

## 5. Report
- **Rule & layer:** what is now enforced and why that layer fits
- **Existing debt:** hard error (`0` hits) or ratchet baseline (`N` legacy files frozen)
- **Verification:** exact check command run and whether any prose was trimmed
