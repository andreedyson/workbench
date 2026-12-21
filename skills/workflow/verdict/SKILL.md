---
name: verdict
description: "Scored, blunt 1–10 code and UI/UX review with separate review lanes, calibrated rubrics, and a 2-round ceiling"
---

# Verdict (Scored Code & UI Review)

First, read applicable project `AGENTS.md` files if present. Follow their workflow and give the closest applicable instructions precedence over this skill.

Give the user a concise, blunt, evidence-based scored second opinion on settled changes: one coordinator, focused read-only reviewers per lane, zero debate agents, and a strict **2-round ceiling**. Match the user's language.

## 1. Lanes & reviewer assignment
| Lane | Focus |
| :--- | :--- |
| **Code** | Correctness, requirements, security, contracts, regressions, simplicity |
| **UI — UX & flow** | Mental model, layout archetype, action discoverability, copy clarity, states, `360px` mobile ergonomics |
| **UI — Visual & craft** | Visual hierarchy, focal point vs secondary strips, spacing/rhythm, typography, light/dark contrast, data viz, `DESIGN.md` / `refine-ui` craft |

- **UI verdict** → both UI lanes. **Code verdict** → Code lane. **Both** → Code + UI lanes.
- **Bare `verdict`** → auto-select relevant lanes from the diff and state why.
- **Quick (`verdict quick`)** → 1 reviewer covering the primary lane (UX/UI for UI-only; Code for code/mixed).
- **Model selection (portable):** If multi-model delegation is available in the harness, discover enabled models once per thread and assign distinct capable models across lanes (preferring a strong reasoning model for Code and vision-capable models for UI). Honor explicit user model overrides; never silently swap an unavailable requested model. If only a single model or no multi-model orchestrator is available, run isolated native subagents (or separate read-only review passes) and state the reviewer setup plainly.

## 2. Authorization, composition & token discipline
- When paired with implementation skills (such as `bind-api` or `refine-ui`), let implementation settle first; `verdict` supplies the single review phase (no duplicate reviewer).
- Standalone `"verdict this"` is **report-only**; `"make sure verdict agrees this is great"` (or similar approval) authorizes ordinary scoped fixes. Reviewers never edit files.
- Keep handoffs compact (~500 words + focused paths/diff instructions, no full-file dumps); reviewers reply bluntly with only these items (`score/10` + inline sub-scores and any triggered cap, 1-line rationale, biggest remaining gap, limits, actionable findings). If a Code finding repeats a repo rule or invariant, flag it for `make-it-a-rule`.
- Capture rendered UI evidence **once** and share across UI reviewers (no duplicate browser tours).

## 3. Evidence & rendered UI rule
- Pin baseline revision + changed/new files; exclude unrelated pre-existing dirty files.
- **UI lanes require fresh rendered evidence** of the current snapshot (desktop + `360px` mobile + affected states/dark mode if colors changed). Record route, viewport, actor/state, and snapshot revision.
- **If rendering is unavailable or blocked by login:** name the exact blocker, mark the UI lane **`Incomplete`**, and **omit its score**—never substitute typecheck/source reading for visual approval. Code lane may still proceed.

## 4. Two-round workflow (strict ceiling)
See [references/rubric-and-pr.md](references/rubric-and-pr.md) for the `/10` scale, UI `5 × (0–2)` sub-criteria, hard score caps, and PR comparison table format.

1. **Round 1 (before verdict fixes):** Run selected read-only review lanes. Coordinator verifies cited evidence, drops false positives, merges duplicates, and shows baseline scores + verified findings in chat.
2. **Fix (when authorized):** Coordinator fixes small issues directly; implementation owner handles substantial fixes.
3. **Round 2 (after fixes):** Automatically re-run the same lanes fresh on the fix delta + fresh recaptured UI evidence (new isolated review run, not an in-thread continuation). Raise any sub-score only when fresh evidence (`file:line`, test, or screenshot) proves the Round 1 defect is resolved.
4. **Stop after Round 2:** Never launch a 3rd review or chase `10/10`. If no fixes were needed in Round 1, skip Round 2 and say so.

## 5. Final output & PR description
- Show one compact **Status (`Ready` | `Needs fixes` | `Incomplete`)** + **Comparison Table** (Round 1 → Round 2 → Change) in chat, listing actual reviewers, Code & UI sub-scores, fixed/open items, verification limits, and reviewed commit/snapshot.
- If an associated PR exists (or is created in the same task), insert/update the single `## Verdict review` table section in the PR description and verify it saved. Never write review report files into the repo.
