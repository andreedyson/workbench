# PR Description Templates & Examples

Use these as structural references—always write in English and omit any section that does not apply.

## 1. Standard PR (Focused UI or Feature Change)

```markdown
## Summary
Tightens the dashboard progress card and assessment header to remove filter clutter, prevent clipped semester badges, and balance the module grid.

## What Changed
- **Homeroom Progress card** (`homeroom-filling-progress.tsx`, `homeroom-filling-row.tsx`)
  - Moved the **"Remind N teachers"** action into the card header and made the search input full-width.
  - Replaced the 5 filter pills with a single-line underline tab bar without scrollbars.
  - Cleaned up row alignment: status dot + last-updated timestamp, segmented progress bar, and right-aligned outline **"Remind"** button.
- **Module Bento** (`principal-dashboard.tsx`)
  - Rebalanced the module section from a 5/7 split to a 6/6 bento layout.
- **Assessment Header** (`assessments-workspace.tsx`)
  - Removed the redundant summary counter and widened the **Semester** selector so the period label and **Active** badge do not clip on desktop.

## How to Verify
- **Role / Route:** Principal → Dashboard & Assessments (`/dashboard`, `/assessments`)
- **Check:**
  - Filter tabs remain single-line without horizontal/vertical scrollbars on desktop and narrow widths.
  - Semester selector displays the full period label and **Active** badge without truncation.
  - Progress rows align cleanly with right-aligned **Remind** buttons.

## Checks
- [x] `pnpm check` — typecheck, lint, and unit tests passed
- [ ] Visual check in browser (Light & Dark mode)
```

---

## 2. Larger / Cross-Cutting PR (Backend + DB + Frontend)

```markdown
## Summary
Adds approval workflow support for draft invoices so managers can review, approve, or reject submissions without leaving the queue.

## What Changed
- **API & Schema** (`prisma/schema.prisma`, `routes/invoices.ts`, `services/invoice-approval.ts`)
  - Added `approvedAt`, `approvedById`, and `rejectionReason` fields on `Invoice`.
  - Added `PATCH /invoices/:id/approve` and `PATCH /invoices/:id/reject` with manager-role guard and status transition validation.
- **Frontend Queue** (`invoice-queue-table.tsx`, `invoice-approval-dialog.tsx`)
  - Added inline **Approve** / **Reject** row actions with confirmation dialog, required rejection reason, and optimistic cache invalidation.

## Review Focus
- `services/invoice-approval.ts`: verify only `PENDING` invoices can transition to `APPROVED` or `REJECTED` (concurrent update guard).
- `routes/invoices.ts`: confirm non-manager roles receive `403`.

## Migrations & Rollout
- Additive Prisma migration `20260501_invoice_approval` (nullable columns, safe to deploy before app rollout).
- No new environment variables or feature flags.

## How to Verify
- **Role / Route:** Manager (`manager_demo`) → **Billing › Invoices** (`/billing/invoices`)
- **Check:**
  - Approving a `PENDING` invoice updates status to **Approved** and persists after reload.
  - Rejecting requires a reason and displays it in the invoice detail drawer.
  - Logging in as a regular member hides the actions and rejects direct API calls with `403`.

## Checks
- [x] `pnpm --filter api test` — 42/42 passed (incl. RBAC & transition tests)
- [x] `pnpm --filter web typecheck && pnpm --filter web lint`
- [ ] Manual smoke check against local Postgres after running migration
```

---

## 3. Optional Screenshots Block (UI PRs)

Include only when actual screenshots are provided:

```markdown
## Screenshots
| Before | After |
| :---: | :---: |
| ![Before](url-before) | ![After](url-after) |
```

---

## Common Anti-Patterns to Avoid
- **Tailwind / diff dump:** `"Changed bg-muted to bg-card and added lg:w-auto lg:min-w-72"` → Describe the visual effect instead (*"Widened the selector so the Active badge no longer clips"*).
- **Commit-by-commit log:** Repeating 6 WIP commits instead of grouping into 2–3 logical areas.
- **Empty boilerplate:** Leaving `## Screenshots\nN/A` or `## Breaking Changes\nNone`.
- **Untruthful checks:** Checking `[x] Tested locally` when no tests or manual verification ran.
