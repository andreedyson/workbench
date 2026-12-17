---
name: tanstack-data-ui
description: >-
  Opinionated patterns for data-heavy React UI built with TanStack Query,
  TanStack Table, React Hook Form, and Zod: hierarchical query key factories,
  mutation invalidation, server-side pagination/sorting/filtering tables,
  validated forms, and complete loading/empty/error states. Use when building
  dashboards, CRUD pages, data tables, filter toolbars, or forms.
---

# TanStack Data UI

Build crisp, bug-free data screens using **TanStack Query + TanStack Table + React Hook Form + Zod** where caches stay fresh, tables stay scannable, and forms give immediate, honest feedback.

## 1. TanStack Query discipline
- **Key factories:** Define one hierarchical key object per feature (`all`, `lists()`, `list(filters)`, `details()`, `detail(id)`) so prefix invalidation is reliable and impossible to typo.
- **Filter parity:** Include every active filter, search query, sort column/direction, and page/pageSize inside `queryKey`.
- **Dependent queries:** Gate queries on required IDs or context (`enabled: Boolean(id)`). Never fire requests with `undefined` in the URL.
- **Stale vs fresh:** Keep previous list rows visible during pagination/filter transitions (`placeholderData: keepPreviousData`) so the table doesn't flicker to a skeleton on every page click; show a subtle fetching indicator instead.
- **Mutations & invalidation:** Always invalidate every query affected by a mutation (lists, detail view, dashboard/badge counts). Bind submit buttons to `isPending` to prevent double-submits; reset forms and close dialogs in `onSuccess`.

## 2. TanStack Table patterns
- **Server-side by default for growing lists:** Wire `manualPagination`, `manualSorting`, and `manualFiltering` to URL or local query state and pass `rowCount` from the API pagination metadata. Use client-side mode only for genuinely small, bounded datasets.
- **Toolbar ergonomics:** Keep search (debounced ~250–350ms), active filter chips (displaying human labels, never raw IDs), clear-filters reset, and primary/export actions in one tidy toolbar.
- **Column clarity:** Define columns outside render (or `useMemo`) with explicit widths/truncation strategy. Never truncate key entity names unnecessarily; right-align numbers with `tabular-nums`; keep horizontal overflow strictly inside the table wrapper.
- **Truthful states:** Clearly distinguish *initial loading* (content-shaped row skeletons), *no records exist yet* (invite to create), *no results match current filters* (offer "Reset filters"), and *load error* (inline retry button).

## 3. React Hook Form + Zod forms
- Define one Zod schema per form (reusing shared `packages/types` schemas where available) and wire it with `zodResolver`.
- Provide explicit `defaultValues` for every field (never switch inputs from uncontrolled `undefined` to controlled strings).
- Mirror server constraints (min/max, formats, required conditional fields) so users see inline errors before submitting; map server `400` field errors back into `form.setError(field, { message })` when returned.
- Reset form state cleanly when opening an edit dialog/sheet for a different record (`useEffect` or keyed component remount).
- Require confirmation dialogs before destructive or irreversible state transitions.

## 4. Verification
Check type safety (`tsc --noEmit`), verify mutation → list/count refresh + page reload persistence, test empty/filtered/error states, and confirm `360px` mobile table scrolling without page-wide horizontal overflow.
