---
name: flow-check
description: >-
  Verify a complete user journey end-to-end and catch broken handoffs between
  screens, roles, API calls, persisted state, and refreshed UI. Use when
  testing a full workflow, checking whether a feature works end-to-end, or
  verifying mutations and role handoffs after implementation. Focuses on
  runtime behavior and integration, not visual design or general code review.
---

# Flow Check

Verify that a real user can reach the intended outcome end-to-end—not just that individual components compile. Work in the current thread without spawning extra review agents by default.

## 1. Derive the journey
- Identify the actor/role, starting screen, key actions, and observable end state from the user's request and repo docs. If no specific journey is named, check the changed feature's primary path and state that assumption.
- Read the touched routes, API handlers, authorization guards, and client state/invalidation hooks.
- Trace the complete chain: **navigation → user action → request → auth & persistence → response → immediate visible UI → refresh/revisit → downstream role/screen handoff**.

## 2. Select high-signal checks
Check the main happy path plus 1–2 relevant failure/edge paths tied to the change (e.g., invalid input, empty list, failed mutation, double-submit/retry, denied role, or stale UI after save). Do not enumerate every permutation.

Consult [references/regression-patterns.md](references/regression-patterns.md) for candidate checks matching the changed behavior—treat them as targeted prompts, not a mandatory suite.

For mutation journeys:
1. Observe immediate UI update after saving (list, count, status, detail).
2. Reload/revisit to confirm actual persistence.
3. Inspect the downstream screen or receiving actor whenever a handoff exists.

## 3. Exercise the real boundary
- Use existing automated tests, API calls, or bounded browser interaction based on what is available locally. When a rendered app is running, prefer DOM/accessibility snapshots and action outcomes over repeated screenshots.
- Use local/test accounts and fixtures only. Never trigger real external notifications, live payments, or destructive resets without explicit permission.
- Record revision/working-tree snapshot, environment, actor, and fixture so results are reusable.
- If a step cannot be exercised at runtime, source-trace it and mark the gap explicitly—**never report a source trace or passing typecheck as a runtime pass.**

## 4. Findings & scoped fixes
- Standalone invocations are **report-only**.
- When asked to check and fix, apply minimal scoped fixes and rerun only the failed step plus directly affected nearby behavior. Stop after one fix-and-recheck cycle and report remaining gaps.
- Report concrete breaks with: step, expected outcome, observed outcome, user impact, and file/evidence location. Distinguish reproduced runtime failures from source-based concerns.

## 5. Output (aim for ≤ 200 words)
- **Journey:** actor and start → outcome
- **Result:** `Passed` | `Failed` | `Partially verified` *(use `Passed` only when the main path actually ran; source-only is at best `Partially verified`)*
- **Evidence:** exact revision/snapshot, environment, and checks executed or reused
- **Gaps / Fixes:** broken steps (expected vs observed), fixes applied, and steps not exercised
