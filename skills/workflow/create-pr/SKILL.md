---
name: create-pr
description: "Open a PR, rewrite PR description, buat PR"
---

# Create PR

First, read applicable project `AGENTS.md` files if present. Follow their workflow and give the closest applicable instructions precedence over this skill.

Write pull requests that a reviewer can scan in under 30 seconds: **why it exists → risk/scope callout → what changed (behavior, not diff noise) → how to verify → what actually ran**.

## 1. Inspect the real branch state
1. Check `AGENTS.md` / `CLAUDE.md` and `.github/pull_request_template.md` (if present) for repo-specific PR or commit conventions.
2. Detect the base branch (`git symbolic-ref refs/remotes/origin/HEAD` or the user-specified target) and inspect:
   - `git status -sb` (stop and warn if uncommitted changes would be missed)
   - `git log --oneline <base>..HEAD`
   - `git diff --stat <base>..HEAD` (and targeted diffs for changed behavior)
   - If the repo maintains a route/role feature map (e.g. `docs/feature-map/`) and routes, tabs, query params, or role access changed, verify the matching map file was updated in the same PR.
3. Check if an open PR already exists for the current branch (update it instead of creating a duplicate when asked to reformat/update).

## 2. Choose scope & language
- **Language:** Always write the PR title and description in **English** (quote rendered UI labels in their original language only when needed so reviewers can locate the exact button or heading).
- **Standard PR (≤ 5 files, single concern):** `Summary`, optional GitHub Alert, `What Changed`, collapsible `Files changed`, `How to Verify`, `Checks`.
- **Larger / cross-cutting PR (> 5 files, DB/API + UI, or risky change):** Add `Review Focus` (reading order, edge cases, gotchas) and/or `Migrations & Rollout` (schema, env vars, seed, flags).
- **Omit empty sections.** Never leave `N/A`, `None`, or blank template headings.

## 3. Title & Description Rules
- **Title:** Match the repo's commit convention (default: `<type>(<scope>): <imperative lowercase summary>`, ≤ 72 chars, no trailing period). Reflect the actual diff—never exaggerate scope.
- **`## Summary`** — 1–2 sentences on the problem solved and user-facing outcome (plus `Closes #123` or spec link if applicable). Never open with a raw file list.
- **Human Review Card (right under `## Summary`)** — Use a single GitHub Alert so the reviewer knows in 5 seconds whether it's ready and where to look:
  - `> [!NOTE]` with **Status** (`Ready for taste check` / `Ready to merge` / `Needs decision` · blocker/note count), **What to eyeball** (the 2–3 biggest changes or judgment calls), **Scope** (e.g., UI-only, no API/DB changes), and **Known leftovers** (1-line non-blocking notes, if any).
  - Use `> [!IMPORTANT]` or `> [!WARNING]` instead (or below it) when there are migrations, env vars, feature flags, or breaking changes.
- **`## What Changed`** — Pick the cleanest format for the diff:
  - **UI redesigns, refactors, or behavior changes:** Use a compact `| Area | Before | After |` table (3–6 rows) so reviewers scan the delta in seconds.
  - **Net-new features (no "Before" state):** Group concise bullets by user-facing area or layer.
  - **Strip diff noise:** Describe visual/behavioral intent—never dump raw Tailwind class chains (`bg-success`, `lg:min-w-72`), internal helper names, or line counts.
- **Collapsible file map** — Add `<details><summary>Files changed (N)</summary>` with 1-line role notes per file (or grouped by layer for large PRs) so the main body stays uncluttered.
- **`## Screenshots`** *(UI PRs only — omit if no images are provided)* — Pick **one** clean, consistent format across the PR: either one annotated Before | After comparison sheet per screen, or a simple `| Before | After |` image table. Place right above `## Verdict review`. Do not mix giant multi-screen sheets with nested closeup/overview `<details>` folders.
- **`## Verdict review`** *(when `verdict` or `verdict climb` ran)* — Include the single human-friendly verdict summary + clean score-progression table (`Before` → `Round 1` → … → `Final confirm`) from `verdict`, with per-model scores tucked inside `<details>`. Never dump `0–2` sub-score tables or round-by-round prose paragraphs.
- **`## How to Verify`** — Give the reviewer a fast path:
  - UI/feature PR: Role/account (username only, never passwords or `.env`) + exact route/menu path + 2–4 concrete observable checks (include Light/Dark, `360px` mobile, and worst-case empty/long-text states when UI changed).
  - Backend/tooling PR: 1–2 lines on how to observe the effect (endpoint, command, or test).
- **`## Checks`** — Keep it grouped into **2–4 scannable lines** (never a 10-row list of individual capture counts):
  - `[x]` **Code checks:** exact commands run & passed (typecheck, lint, tests).
  - `[x]` **Visual & stress checks:** desktop + `360px` mobile, Light/Dark, worst-case data (when UI changed).
  - `[ ]` **Remaining for reviewer:** anything not run (e.g., `pnpm build`, quick browser click-through).

See [references/templates.md](references/templates.md) for ready-to-use Before/After, Large/Full-Stack, and Screenshot examples.

## 4. Open or update the PR
1. Push the branch if not yet pushed (`git push -u origin HEAD`). Never force-push unless explicitly requested.
2. Create or update the PR using the active PR tool or `gh pr create` / `gh pr edit` with a heredoc body.
3. Link the PR if the environment requires PR linking, and return the PR URL + title.

## 5. Do not
- Do not fabricate test runs, lint passes, issue numbers, or screenshots.
- Do not paste raw `git diff`, full test logs, or file-by-file boilerplate that repeats the diff.
- Do not commit or push unrelated uncommitted files without asking.
