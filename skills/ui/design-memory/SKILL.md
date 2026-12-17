---
name: design-memory
description: >-
  Record accepted UI decisions as concise, scoped project design guidance so
  future sessions reuse them automatically. Use when asked to remember a style,
  save a UI pattern, make a layout choice the standard, or record accepted
  design decisions after visual work settles. Records decisions only; does not
  redesign code or treat unapproved agent output as a preference.
---

# Design Memory

Save the smallest durable rule that prevents the user from repeating an accepted UI decision. Work directly without spawning delegates or running a browser tour.

## 1. What to record
- Capture only explicit user preferences, corrections, and accepted examples from the current conversation or supplied references.
- Approving a screen does not make every visual detail a global rule. Record the exact decision and its intended **scope**: `component`, `screen`, `feature`, or `project`.
- Preserve qualifiers (e.g., *"only on mobile"*, *"keep this outline button for secondary actions"*). Distinguish one-off exceptions from reusable patterns.
- Never infer exact colors, spacing, or typography from an unseen screenshot; use real token and component names from targeted code reads when available.
- Treat review scores as advisory, not user acceptance. If the intended rule is unclear, ask one concise question instead of guessing.

## 2. Where and how to write
- Check repo instructions and locate the canonical design doc (`DESIGN.md`, `DESIGN_SYSTEM.md`, or linked screen notes). Update that canonical file rather than creating a competing doc.
- If no design doc exists and the user asks to save project design rules, create a compact `DESIGN.md` at the repo root and add one short pointer from `AGENTS.md` / `CLAUDE.md` if present.
- Never edit global skills or copy rules across unrelated repositories unless explicitly requested.
- Edit only the relevant section: keep each rule to 1–3 crisp bullets naming the scope, concrete rule, component/token reference, and brief reason when helpful. Use relative paths and stable symbol names, not brittle line numbers.
- Replace superseded rules in place; keep unrelated constraints intact. Record screen-specific exceptions under that screen rather than weakening project-wide invariants.

## 3. Scope, verification & report
- When paired with a design or implementation task, record decisions only after the user accepts the result. Do not edit UI code or launch a design audit as part of this skill.
- Read back the edited section and `git diff` to verify accuracy. Doc-only edits need no app test run.
- Reply briefly with the saved rule, its scope, and a link to the updated file. If there is no target repository (discussion-only), propose the wording in chat and state that nothing was saved.
