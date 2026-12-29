---
name: verdict
description: "Scored, blunt 1–10 code and UI/UX review with calibrated rubrics, latest flagship reviewers, and budget-gated UI hill-climb"
---

# Verdict (Scored Code & UI Review + Benchmarked UI Climb)

First, read applicable project `AGENTS.md` files if present. Follow their workflow and give the closest applicable instructions precedence over this skill.

Give an honest, evidence-based scored review on settled changes using focused read-only reviewers, calibrated rubrics, and strict token discipline. Match the user's language.

## 1. Pick the Scope (Plain English)

| Command | When to use | Loop & Budget |
| :--- | :--- | :--- |
| **`verdict`** *(default)* | Normal PR or settled feature review (report-only; `verdict fix` authorizes fixes) | Separate lanes, strict **2-round ceiling** |
| **`verdict quick`** | Small/medium PR or budget-tight check | 1 flagship reviewer on the primary lane |
| **`verdict mini`** | Card, section, or single-page UI redesign | **1-anchor, 1-judge mini climb** (max 1 fix + 1 re-check → Before/After handoff) |
| **`verdict climb`** | Full module or multi-screen UI redesign | **Benchmarked, blinded, gated hill-climb** (max 4 primary rounds + 1 cross-provider confirm → human taste checkpoint) |

## 2. Lanes & Latest-Flagship Reviewer Rule
| Lane | Focus |
| :--- | :--- |
| **Code** | Correctness, requirements, security/RBAC, contracts, regressions, simplicity |
| **UI — UX & flow** | Mental model, layout fit, action discoverability, copy clarity, worst-case data resilience, states, `360px` mobile ergonomics |
| **UI — Visual & craft** | Visual hierarchy, focal point & visual vitality (anti-flatness), spacing/rhythm, typography, Light/Dark contrast, `DESIGN.md` / `refine-ui` craft |

- **UI verdict** → both UI lanes. **Code verdict** → Code lane. **Bare `verdict`** → auto-select lanes from diff and state why.
- **Latest flagship models only:** Discover enabled models once per thread via the harness catalog. Assign distinct providers using **only the newest flagship model per provider** for review—never previous-generation or legacy models. Honor explicit user model choices; never silently swap an unavailable requested model.
- **Recommended reviewer roles (never review with the model that built it):**
  - **Primary UI vision judge (`verdict mini` & `verdict climb` rounds):** `gemini-4-neon` (`high`) for blunt, zero-fluff visual critique without burning Opus quota.
  - **Final cross-provider confirm (`verdict climb`):** `gpt-6.3-astra` (`medium`) when Opus built the UI, or `claude-opus-5-6` (`medium`) when Astra/Neon built it.
  - **Code & architecture lane:** `gpt-6.3-astra` (`medium`) or `claude-opus-5-6` (`medium`) on a different provider from the builder.
  - **Opus 5.6 diff guard:** Whenever `claude-opus-5-6` edited code, check `git diff --stat` and the real diff to confirm it stayed strictly inside scope and made no silent unrequested edits.

## 3. Evidence, Mechanical Gate & Worst-Case Rule
- Pin baseline revision + changed files; exclude unrelated dirty files. Capture rendered UI evidence **once per round** and share across UI reviewers.
- **Zero-token gate before calling reviewers:** Run `typecheck`, `lint`, any repo design-guard test, the repo's isolated browser verification harness (Light/Dark × desktop/`360px`) when available, and the `refine-ui` worst-case stress checklist (long names, unbreakable emails, `0`/`1`/`1,000+` counts, missing fields, `200%` zoom). Fix mechanical breaks before spending reviewer tokens.
- **If rendering is unavailable or blocked by login:** Name the exact blocker, mark UI lanes **`Incomplete`**, and **omit UI scores**—never substitute source reading or typecheck for visual approval.

## 4. Standard Workflow (2-Round Ceiling)
See [references/rubric-and-pr.md](references/rubric-and-pr.md) for the `/10` scale, `5 × (0–2)` sub-criteria, hard score caps, and PR table format.
1. **Round 1:** Run read-only lanes on compact handoffs (~500 words + diff/paths + rendered evidence). Coordinator verifies citations, drops false positives, and reports baseline scores.
2. **Fix (when authorized):** Coordinator fixes small items directly; implementation owner handles larger fixes.
3. **Round 2:** Re-run fresh isolated reviewers on the fix delta + fresh recaptured evidence. Raise a sub-score only when fresh evidence proves the Round 1 defect is resolved. Stop after Round 2.

## 5. Small UI Redesign (`verdict mini`)
Use for a **card, section, or single-page redesign** when a full multi-model climb is overkill, but you still want it polished before showing the user:
1. **Anchor to 1 real reference:** Compare against 1 approved sibling screen in the app (or 1 benchmark PNG in `docs/design/benchmarks/`). If a single page's layout direction is unclear, run `layout-lab` first before editing app code.
2. **Build + 0-token gate:** Redesign with `refine-ui` (worst-case data, Light/Dark, desktop + `360px`) and capture Before/After screenshots.
3. **1 outside flagship vision judge + auto-fix:** Send `[Before, New, 1 Anchor]` to **1 different latest flagship vision model** (blinded). Auto-fix any verified defects, recapture screenshots, and run at most **1 re-check** (stop cleanly once 0 blockers remain).
4. **Show clean Before/After + score progression:** Present the Before/After visuals and the short `Before` → `Round 1` → `Final` score table (no sub-score tables, no jargon).

## 6. Benchmarked UI Hill-Climb (`verdict climb`)
Use for major UI redesigns so visual quality does not plateau at isolated `7.5–8/10` passes—without burning subscription quota:
1. **Anchor against real benchmarks:** Every visual review pass MUST include `[Before, Candidate, 1–2 Benchmark PNGs]` from `docs/design/benchmarks/` (or approved sibling screens) across desktop + `360px` and Light + Dark.
2. **Blind the judges & guard user familiarity:** Never tell reviewer subagents the target pass score or iteration count. Ask them to score `Before`, `Candidate`, and `Benchmark` side-by-side, explicitly checking that existing users' muscle memory (familiar nav, labels, workflows) is preserved and that scoping edits to live modules never narrows brand/login/onboarding copy.
3. **Gate by provider (token-safe):** Iterate against **1 flagship vision reviewer** (up to **3–4 rounds** max, medium effort) until `Candidate` has zero hard caps, beats `Before` by `≥ +1.5`, and lands within `0.5` of the `Benchmark`. **Only then** spawn fresh cross-provider flagship reviewer(s) for confirmation (at most 1 re-check if verified defects remain; stop cleanly once zero blockers remain rather than chasing score perfection).
4. **Annotated Before | After sheet & taste checkpoint:** Generate an **annotated Before | After comparison sheet** with **numbered pins, circles, and directional arrows** pointing directly to each changed element plus a compact per-screen numbered legend, and pause for a 1-line human taste check before merging or climbing further.

## 7. Final Output & PR Description
- Write for a human reviewer, not an AI grader: **plain English, no slash-pair delta soup (`−0.3 / −0.2`), no internal jargon (`Candidate`, `Benchmark Anchor`, `hard cap` → use `New`, `Reference bar`, `blocker`), and no round-by-round prose paragraphs**.
- Always show the **full score journey** cleanly (`Before` → `Round 1` → each follow-up round → `Final confirm` against the target/reference bar) with a 1-line note on what changed in each round so the user can follow the progression at a glance.
- Keep the `5 × (0–2)` criteria internal to calibrate judges (whole `0`, `1`, or `2` only—never fake decimals like `1.7` or `1.8`). **Do not** print the `0–2` sub-score breakdown table in PRs or chat.
- Put per-model score breakdowns and extra verification notes inside a collapsed `<details><summary>AI review details (per-model scores)</summary>` block in the PR (see [references/rubric-and-pr.md](references/rubric-and-pr.md)).
- If an associated PR exists (or is created in the same task), insert/update the single `## Verdict review` section in the PR description. Never write review report files into the repo.
