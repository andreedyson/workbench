# PR Description Templates & Examples

Use these as structural references—always write in English and omit any section that does not apply.

## 1. UI / Behavior Change (Before → After Table + Collapsible File Map)

```markdown
## Summary
Tightens the dashboard progress card and assessment header to remove filter clutter, prevent clipped semester badges, and balance the module grid.

> [!NOTE]
> **Status:** Ready for taste check · 0 blockers · 1 minor note
> **Scope:** UI-only refactor — no API, schema, or data-fetching changes.
> **What to eyeball:** 1) **"Remind N teachers"** inline in the progress header · 2) Single-line underline tabs on narrow widths · 3) Balanced 6/6 module grid.
> **Known leftovers:** Long teacher names wrap to 2 lines on `360px` phones (non-blocking).

## What Changed

| Area | Before | After |
| :--- | :--- | :--- |
| **Progress card header** | Action button below header; narrow search | **"Remind N teachers"** inline with title; full-width search |
| **Filter bar** | 5 wrapped/scrollable pills | Single-line underline tabs (no scrollbars) |
| **Progress rows** | Dangling separator & uneven alignment | Clean typography, status dot + timestamp, segmented bar, right-aligned outline **"Remind"** button |
| **Module section** | Asymmetric 5/7 grid | Balanced 6/6 bento layout |
| **Assessments header** | Redundant summary counter + clipped badge | Removed counter; widened **Semester** selector so period + **"Active"** never clip |

<details>
<summary>Files changed (4)</summary>

- `homeroom-filling-progress.tsx` — header CTA placement, full-width search, underline tab bar
- `homeroom-filling-row.tsx` — row typography, status/timestamp layout, segmented bar, outline CTA
- `principal-dashboard.tsx` — 6/6 bento layout for module section
- `assessments-workspace.tsx` — removed summary counter, widened Semester selector

</details>

## How to Verify
- **Role / Route:** Principal → `/dashboard/principal` and `/dashboard/principal/assessments`
- **Check:**
  - Filter tabs stay single-line without scrollbars on desktop and narrow widths.
  - Semester selector displays the full period label and **"Active"** badge without truncation.
  - Progress rows align cleanly with right-aligned **"Remind"** buttons.

## Checks
- [x] **Code checks:** `pnpm check` (typecheck, lint, unit tests passed)
- [x] **Visual & stress checks:** Desktop + `360px` mobile, Light/Dark, worst-case text & counts passed
- [ ] **Remaining for reviewer:** Quick browser click-through in Light & Dark mode
```

---

## 2. Larger / Cross-Cutting Net-New Feature (Backend + DB + Frontend)

```markdown
## Summary
Adds an approval workflow for draft invoices so managers can review, approve, or reject submissions directly from the billing queue. Closes #142.

> [!IMPORTANT]
> Run `pnpm db:migrate` before testing — adds nullable approval columns to `Invoice` (`20260501_invoice_approval`).

## What Changed
- **API & Schema**
  - Added `approvedAt`, `approvedById`, and `rejectionReason` fields on `Invoice`.
  - Added `PATCH /invoices/:id/approve` and `PATCH /invoices/:id/reject` with manager-role guard and `PENDING`-only transition validation.
- **Frontend Queue**
  - Added inline **Approve** / **Reject** row actions with confirmation dialog, required rejection reason, and cache invalidation.

## Review Focus
- `services/invoice-approval.ts`: verify only `PENDING` invoices can transition (concurrent update guard).
- `routes/invoices.ts`: confirm non-manager roles receive `403`.

<details>
<summary>Files changed (6)</summary>

- `prisma/schema.prisma` & `prisma/migrations/20260501_invoice_approval/` — additive nullable approval columns
- `routes/invoices.ts` — approve/reject endpoints + manager RBAC guard
- `services/invoice-approval.ts` — status transition & audit logic
- `invoice-queue-table.tsx` — inline row actions + query invalidation
- `invoice-approval-dialog.tsx` — confirmation & rejection reason dialog

</details>

## How to Verify
- **Role / Route:** Manager (`manager_demo`) → **Billing › Invoices** (`/billing/invoices`)
- **Check:**
  - Approving a `PENDING` invoice updates status to **Approved** and persists after reload.
  - Rejecting requires a reason and shows it in the invoice detail drawer.
  - Regular member cannot see actions and receives `403` on direct API calls.

## Checks
- [x] `pnpm --filter api test` — 42/42 passed (incl. RBAC & transition tests)
- [x] `pnpm --filter web typecheck && pnpm --filter web lint`
- [ ] Manual smoke check against local Postgres after running migration
```

---

## 3. Optional Screenshots + Verdict Block (UI Redesign PRs)

Use **one** consistent visual format (annotated Before | After sheet OR a `| Before | After |` table), followed by the clean score progression with per-model details collapsed:

```markdown
## Screenshots
| Before | After |
| :---: | :---: |
| ![Before](url-before) | ![After](url-after) |

## Verdict review

**Ready for taste check** — Major upgrade over Before, matches reference bar (`~8.7/10`), 0 blockers across Gemini, GPT & Claude.

| Stage | Score (out of 10) | What changed |
| :--- | :---: | :--- |
| Before (original) | 6.5 | Baseline before redesign |
| Round 1 (first redesign) | 8.0 | New summary layout, clearer hierarchy, fixed 360px overflow |
| Round 2 | 8.7 | Tightened spacing, clearer action labels, fixed contrast |
| Final confirm (3 models) | 8.8 *(Target: ~8.7)* | Confirmed by Gemini, GPT & Claude — 0 blockers |

<details>
<summary>AI review details (per-model scores &amp; notes)</summary>

| Reviewer | Before (UX / Visual) | Final (UX / Visual) | Reference bar |
| :--- | :---: | :---: | :---: |
| Gemini 4 Neon (high) | 6.5 / 6.5 | 8.7 / 8.8 | 9.0 |
| GPT-6.3 Astra (medium) | 7.0 / 7.5 | 9.0 / 8.9 | 9.5 |
| Claude Opus 5.6 (medium) | 6.5 / 6.5 | 8.5 / 8.5 | 8.6 |

- **Verification:** Desktop + 360px, Light/Dark, worst-case text & counts passed; reviewers judged screenshots (no live click-through).

</details>
```

---

## Common Anti-Patterns to Avoid
- **Tailwind / diff dump:** `"Changed bg-muted to bg-card and added lg:w-auto lg:min-w-72"` → Describe the visual effect instead (*"Widened the selector so the Active badge no longer clips"*).
- **Commit-by-commit log:** Repeating 6 WIP commits instead of summarizing logical areas.
- **Empty boilerplate:** Leaving `## Screenshots\nN/A` or `## Breaking Changes\nNone`.
- **Untruthful checks:** Checking `[x] Tested locally` when no tests or manual verification ran.
