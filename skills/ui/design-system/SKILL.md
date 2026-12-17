---
name: design-system
description: >-
  Bootstrap, audit, or standardize a repository's DESIGN.md and Tailwind v4
  semantic theme tokens (surface ladder, light/dark parity, typography, status
  tints, and component invariants). Use when starting a new frontend app, fixing
  inconsistent colors/surfaces across pages, migrating to semantic tokens, or
  when a repo lacks a DESIGN.md.
---

# Design System

Establish a clean, minimal design foundation (`DESIGN.md` + semantic CSS tokens) so every screen built in the repo shares one visual language without ad-hoc hex colors or surface drift.

## 1. Audit what already exists
Before creating or editing tokens:
1. Inspect `DESIGN.md` / `DESIGN_SYSTEM.md`, `globals.css` (or theme CSS), `components.json` (if shadcn/ui), and `components/ui/`.
2. Check how the app switches themes (`next-themes`, `.dark` class, CSS custom properties) and identify the real brand primary color and font families already in use.
3. Preserve existing working tokens and brand identity unless the user explicitly asks for a rebrand.

## 2. Enforce the semantic surface ladder
Prevent flat, border-only UI by defining clear surface separation in both Light and Dark mode (using Tailwind v4 `@theme inline` + CSS variables):
- `--background`: page canvas
- `--card`: elevated primary container (visibly distinct from `--background` by fill, not border alone)
- `--surface-subtle`: quiet inset, table headers, hover rows, and secondary strips
- `--input-background`: inputs, search fields, and filter triggers
- `--popover`: menus, comboboxes, tooltips
- `--border` / `--input` / `--ring`: subtle hairline separators and clear keyboard focus rings

## 3. Semantic status & data tokens
- Define **soft status pairs** (`--success-soft` + `--success-soft-foreground`, and the same for `warning`, `info`, `destructive`) so badges and inline alerts stay calm and legible in both themes.
- Define a harmonious `--chart-1`..`--chart-5` palette matched to the brand hue (avoid default AI rainbow mixes).
- Never scatter raw Tailwind palette classes (`bg-blue-600`, `text-slate-500`) across feature code when a semantic token (`bg-primary`, `text-muted-foreground`) exists.

## 4. Author a compact `DESIGN.md`
Keep `DESIGN.md` concise and actionable (use `templates/DESIGN.md` as a starting blueprint):
1. **Visual direction:** product job, audience, tone, and focal-point rule.
2. **Surface & color tokens:** table mapping semantic tokens to roles.
3. **Typography & copy:** font roles, heading case, `tabular-nums`, active-voice CTA rule.
4. **Component invariants:** shared primitives to reuse (page headers, empty states, action triggers, domain badges) and top anti-patterns banned in this repo.
5. **Approved screen decisions:** section updated over time via `design-memory`.

Add one short pointer to `DESIGN.md` in `AGENTS.md` / `CLAUDE.md` so future agents load it automatically.

## 5. Verify & report
- Verify Light and Dark contrast on every new/modified token (surface vs canvas, foreground vs card, soft badge text vs soft badge fill, active tab/sidebar contrast).
- Run typecheck/lint if CSS or component imports changed. Report created/updated files and any hardcoded color classes still worth migrating.
