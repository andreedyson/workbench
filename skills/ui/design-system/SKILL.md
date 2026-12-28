---
name: design-system
description: "Set up or audit DESIGN.md, Tailwind theme tokens, component gallery/catalog, rejected patterns, and visual benchmarks"
---

# Design System

First, read applicable project `AGENTS.md` files if present. Follow their workflow and give the closest applicable instructions precedence over this skill.

Own the repository's entire visual contract in one place: **semantic tokens + `DESIGN.md`**, **dev-only component gallery + `CATALOG.md`**, **rejected-pattern log (`REJECTED.md`)**, and **visual benchmark screenshots (`docs/design/benchmarks/`)**.

## Modes

1. **Foundation (`init` / `audit`)** — Audit or establish Tailwind semantic Light/Dark tokens and a lean `DESIGN.md`.
2. **Gallery (`gallery`)** — Scaffold or update the dev-only visual showcase, `_examples/`, and `CATALOG.md`.
3. **Record (`lock` / `reject` / `remember`)** — Lock an approved primitive into `CATALOG.md`, log an explicitly rejected pattern into `REJECTED.md`, or record a scoped user rule in `DESIGN.md`.
4. **Benchmarks (`benchmark`)** — Capture or register golden reference screenshots (`docs/design/benchmarks/`) so redesigns and `verdict climb` calibrate against real craft rather than grading in a vacuum.
5. **Consult (before UI work)** — Read `DESIGN.md`, `CATALOG.md`, `REJECTED.md`, and relevant benchmark PNGs before proposing layouts or editing UI.

## 1. Semantic Surface & Token Foundation

Before editing tokens, inspect existing `DESIGN.md` / `DESIGN_SYSTEM.md`, `globals.css`, `components.json`, and `components/ui/`. Preserve the real brand hue and font stack unless asked to rebrand.

Enforce clear surface separation in both Light and Dark mode (Tailwind v4 `@theme inline` + CSS variables):
- `--background`: page canvas
- `--card`: elevated primary surface (steps off `--background` by fill, not border alone)
- `--surface-subtle`: quiet inset, table headers, hover rows, and secondary strips
- `--input-background`: inputs, search fields, and filter triggers
- `--popover`: menus, comboboxes, tooltips
- `--border` / `--input` / `--ring`: hairline separators and unmistakable keyboard focus rings
- **Soft semantic pairs:** `--{success,warning,info,destructive}-soft` + `*-soft-foreground` so badges and alerts stay calm and legible in both themes.
- **Chart palette:** harmonious `--chart-1`..`--chart-5` matched to the brand hue (no default AI rainbow mixes).

## 2. Lean `DESIGN.md` Contract (Keep Scannable)

Keep `DESIGN.md` concise (~100–150 lines) so every agent reads it without context bloat; move verbose component recipes into on-demand `docs/design/*.md`:
1. **Visual direction & vitality:** product job, audience, tone, focal-point rule, and where intentional color/contrast belongs (prevent washed-out grayscale drift).
2. **Surface & color tokens:** compact table mapping semantic tokens to roles.
3. **Typography & copy:** font roles, sentence/title case, `tabular-nums`, active-voice CTA rule.
4. **Component & composition boundary:** reuse shared primitives and behaviors from `CATALOG.md`, **never** treat page layouts as fixed templates to copy verbatim—composition belongs to the screen's task.
5. **Pointers:** link to `CATALOG.md`, `REJECTED.md`, `docs/design/benchmarks/`, and any automated design-guard ratchet.

Add a 1-line pointer to `DESIGN.md`, `CATALOG.md`, and `REJECTED.md` in `AGENTS.md` / `CLAUDE.md`.

## 3. Gallery, Catalog, Rejected Log & Benchmarks

Read [references/library-and-benchmarks.md](references/library-and-benchmarks.md) for the exact folder layout, dev-only route guard, `CATALOG.md` / `REJECTED.md` formats, scoped rule-recording rules, and `docs/design/benchmarks/` guide.

Key invariants:
- **Dev-only safety:** Guard any showcase route with `if (process.env.NODE_ENV !== 'development') notFound()`; never query production APIs or add it to production navigation.
- **Record only explicit decisions:** Only log patterns the user explicitly approved or rejected—never advisory review guesses. Replace superseded rules in place; never duplicate long prose between `DESIGN.md` and `CATALOG.md`.
- **Pair bans with positive anchors:** A long `REJECTED.md` without visual benchmarks drives timid, flat UI. Keep 4–6 golden PNGs (Light/Dark × desktop/`360px`) in `docs/design/benchmarks/` mixing approved internal screens and external craft references.

## 4. Verify & Report

- Check Light and Dark contrast on every new/modified token (surface vs canvas, foreground vs card, soft badge pairs, active nav/tabs).
- Run typecheck/lint (and any design-guard check) if code or CSS changed. Doc-only rule saves need no app test run.
- Report files updated, tokens/rules recorded, and any legacy hardcoded color drift worth ratcheting via `make-it-a-rule`.
