---
name: ship-check
description: >-
  Pre-ship feature audit and readiness check with two focused modes: (1)
  User-Lens Audit — walk through a dev-flagged or unreleased feature as a real
  user to catch bugs, UX friction, and UI polish gaps in plain language; (2)
  Spec Matrix — reconcile agreed requirements against implementation and test
  evidence for UAT readiness. Report-only by default.
---

# Ship Check

Answer two pre-ship questions honestly without fluff: **"What breaks or frustrates a real user?"** and **"What agreed requirements are actually done and verified?"**

**Default rules:**
- Match the user's language (headings, verdict, findings, recommendations).
- **Report-only by default:** do not edit code or docs until the user specifies what to fix.
- Work in the current thread without launching extra review subagents unless asked.

## 1. Choose the mode (or run both when asked)
- **User-Lens mode** *(default for "audit this feature", "check dev-only feature", "walk through as a user", "check bugs & UX")* → read [references/user-lens-report.md](references/user-lens-report.md).
- **Spec-Matrix mode** *(default for "is this complete?", "what's missing?", "ready for UAT?", "reconcile against spec/PRD")* → read [references/spec-matrix.md](references/spec-matrix.md).
- If the user asks generally *"is this feature ready to ship?"*, run **Spec-Matrix** for requirement coverage plus a focused **User-Lens** pass for top UX/bug blockers.

## 2. Ground in the real codebase first
1. Locate the feature's routes, navigation entry, feature flag (if any), API handlers, permissions, and relevant specs/PRD/ADRs/checklists.
2. Record the branch/commit (and uncommitted changes), environment, and date.
3. Inspect actual code and runtime behavior—plans, docs, and prior agent summaries are discovery hints, **not proof**.
4. Reuse recent valid evidence from existing tests or prior journey/access checks when the underlying code and config haven't changed; mark older checks stale if affected code changed.

## 3. Bounded live verification
- If the app is running locally and browser inspection is available, perform one bounded pass across desktop and `360px` mobile (plus Dark mode and key empty/error/modal states where relevant). Do not loop screenshots.
- A status/audit question does not authorize mutating production data, sending real emails, or reseeding databases.
- **Be strictly honest about coverage:** if a dev server wasn't running, login blocked a role, or only source inspection ran, disclose that plainly under **Scope & limits**. Never present typecheck or source reading as rendered or runtime verification.

## 4. Present the report & wait
- Follow the selected reference format cleanly so every item is scannable and actionable.
- Distinguish defects, missing tests, environment blockers, and open product decisions.
- End by inviting the user to choose which items to fix (or approve next steps).
