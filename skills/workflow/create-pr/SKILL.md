---
name: create-pr
description: >-
  Create or reformat a pull request with a scannable, reviewer-first description
  grounded strictly in the real branch diff: concise summary, grouped behavioral
  changes without diff noise, verification steps, and truthful checks. Use when
  asked to open a PR, create a pull request, draft a PR description, or rewrite
  an existing PR body.
---

# Create PR

Write pull requests that a reviewer can scan in under 30 seconds: **why it exists → what changed (behavior, not diff noise) → how to verify → what actually ran**.

## 1. Inspect the real branch state
1. Check `AGENTS.md` / `CLAUDE.md` and `.github/pull_request_template.md` (if present) for repo-specific PR or commit conventions.
2. Detect the base branch (`git symbolic-ref refs/remotes/origin/HEAD` or the user-specified target) and inspect:
   - `git status -sb` (stop and warn if uncommitted changes would be missed)
   - `git log --oneline <base>..HEAD`
   - `git diff --stat <base>..HEAD` (and targeted diffs for changed behavior)
3. Check if an open PR already exists for the current branch (update it instead of creating a duplicate if the user asked to reformat/update).

## 2. Choose scope & language
- **Language:** Always write the PR title and description in **English** (quote rendered UI labels in their original language only when needed so reviewers can find the exact button/heading).
- **Standard PR (≤ 5 files, single concern):** `Summary`, `What Changed`, `How to Verify`, `Checks`.
- **Larger / cross-cutting PR (> 5 files, DB/API + UI, or risky change):** Add `Review Focus` (gotchas, edge cases, order to read) and/or `Migrations & Rollout` (schema, env vars, seed, flags).
- **Omit empty sections.** Never leave `N/A`, `None`, or blank template headings.

## 3. Title & Description Rules
- **Title:** Match the repo's commit convention (default: `<type>(<scope>): <imperative lowercase summary>`, ≤ 72 chars, no trailing period). Reflect the actual diff—never exaggerate scope.
- **`## Summary`** — 1–2 sentences on the problem solved and user-facing outcome. Never open with a file list.
- **`## What Changed`** — Group by feature or UI area (not by commit), with filenames in parentheses.
  - Describe **behavioral and visual intent** (*"widened the Semester selector so the Active badge no longer clips"*).
  - **Strip diff noise:** Do not list raw Tailwind class chains (`bg-success`, `lg:min-w-72`), internal helper names, or line counts—the reviewer already has the diff.
- **`## Screenshots`** *(UI PRs only — omit if no images are available)* — Compact Before / After table. Only add a placeholder if the user explicitly asks for one.
- **`## How to Verify`** — Give the reviewer a fast path:
  - UI/feature PR: Role/account (username only, never passwords or `.env`) + route/menu path + 2–4 concrete observable checks.
  - Backend/tooling/refactor PR: 1–2 lines on how to observe the behavior (endpoint, command, or test).
- **`## Checks`** — Checkbox list:
  - `[x]` **Only** commands actually executed and verified (include exact command and concise result).
  - `[ ]` Remaining manual checks for the reviewer (e.g., browser Light/Dark or mobile check).

See [references/templates.md](references/templates.md) for ready-to-use Standard, Large/Full-Stack, and UI Before/After examples.

## 4. Open or update the PR
1. Push the branch if not yet pushed (`git push -u origin HEAD`). Never force-push unless explicitly requested.
2. Create or update the PR using the active PR tool or `gh pr create` / `gh pr edit` with a heredoc body (never inline unescaped newlines).
3. Link the PR if the environment requires PR linking, and return the PR URL + title.

## 5. Do not
- Do not fabricate test runs, lint passes, issue numbers, or screenshots.
- Do not paste raw `git diff`, full test logs, or file-by-file boilerplate that repeats the diff.
- Do not commit or push unrelated uncommitted files without asking.
