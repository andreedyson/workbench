---
name: refine-ui
description: >-
  High-craft UI design and redesign skill combining studio-level art direction,
  a strict anti-slop ban list, and production SaaS/dashboard component patterns.
  Use when designing new screens, redesigning pages, cards, tables, dialogs,
  sheets, filters, tabs, headers, or landing sections, or when UI feels flat,
  generic, cluttered, nested (card-in-card), blended into the background,
  wrapped awkwardly, or AI-generated. Project DESIGN.md rules take precedence.
---

# Refine UI

Approach every screen like a lead product designer whose work never looks templated or AI-generated. The target is **clear hierarchy, unmistakable craft, interesting without being overwhelming, responsive down to 360px, and cohesive with the product.**

"Interesting" and "calm" reinforce each other when you **spend your boldness in one place**: one clear focal point per view, surrounded by disciplined surfaces, real data, intentional typography, and zero decorative clutter.

## 1. Ground in the product first

Before editing anything:
1. Read the repo's `DESIGN.md`, `DESIGN_SYSTEM.md`, `AGENTS.md`, `CLAUDE.md`, and shared UI folder (`components/ui`, `components/shared`, domain badges, page headers, empty states, action triggers). Reuse existing tokens and domain components.
2. **Precedence:** Explicit current user direction > repo `DESIGN.md` > this skill. If a repo has no `DESIGN.md`, note that briefly and offer to bootstrap one. If an old `DESIGN.md` rule repeatedly conflicts with the user's feedback, quote the exact rule and propose a focused edit instead of silently bypassing it.
3. Inspect 1–2 approved sibling screens so the work belongs to the same product without cloning an identical layout.
4. For **question-only** requests, give a concrete design recommendation and stop—do not edit files.
5. For major layout rethinks or when the user asks for multiple directions, propose 3–4 clickable HTML directions first (`layout-lab`) before editing app code.

## 2. Two-pass design plan (before coding)

For any new screen or structural redesign, run a fast internal 2-pass plan before touching JSX/CSS (see [references/art-direction.md](references/art-direction.md)):
1. **Plan:** Define the subject's job, one primary focal point, surface hierarchy (background vs elevated surface vs subtle inset), typography roles, and layout archetype.
2. **Kill the defaults:** Check your plan against both *AI aesthetic clichés* (warm cream + terracotta, acid-green dark mode, broadsheet hairlines, SaaS card grids, ALL-CAPS eyebrows) and *product-UI anti-patterns* below. If any part reads like a generic template you'd output for any prompt, replace it with a choice rooted in this domain.

## 3. Scope & safe rollback

- Keep global layout chrome (navbar, sidebar, shared `PageHeader`, breadcrumbs) unchanged unless explicitly asked; redesign the region requested.
- Preserve every existing feature, field, action, and user-approved styling unless told to remove it.
- On major structural rewrites (skip for tiny spacing/copy tweaks), take one fast backup copy of the target files into `.refine-ui-checkpoints/<date>/round-N/` (outside git or gitignored) so reverting never touches unrelated work with `git reset`.

## 4. Non-negotiable ban list

Read [references/ban-list.md](references/ban-list.md) for full recipes and fixes. The core bans:

1. **No card-in-card.** Never nest bordered/filled boxes inside another card, dialog, or sheet. Use dividers (`divide-y`), spacing, headings, or subtle row hover tints inside one surface.
2. **No border-only flat surfaces.** Cards, inputs, filters, and popovers must step off the page canvas by fill in both Light and Dark mode—borders are secondary.
3. **No left/top colored accent stripes** (`border-l-4`, top bar stripes).
4. **No ALL-CAPS eyebrows or wide-tracked labels.** Use clean Sentence or Title case with size/weight contrast.
5. **No glows, blur blobs, pulsing icons, gradient text, sparkles icons (`Sparkles`/✨), emoji in UI, or em-dashes in UI copy.**
6. **No default purple or AI rainbow palettes.** Use the brand hue + restrained supporting hues; status badges use soft translucent tints, not heavy solid blocks.
7. **No 2-line wrapping on controls.** Buttons, badges, tab labels, emails, and short titles stay single-line (`whitespace-nowrap`, better layout, or shorter copy). Never truncate domain names when space can be widened.
8. **No flat emptiness and no stacked equal-weight strips.** Fix flatness in order: real data visuals (charts, ranked bars, gauges), real imagery, one bold focal element, and type-size contrast—never by stacking horizontal bands or solid primary banner cards.
9. **No "big count + progress bar" headers** and **no dark brand side-panels beside forms.** Show real stages, blockers, or a clean single centered column.
10. **No wrong layout archetype, competing secondary strips, buried frequent actions, or bare tooltips.** Match layout to the job (full-width list for index pages, action-first queues for ops), keep secondary stats quieter than the hero, keep everyday actions beside the row/status they affect, and give chart tooltips real context (period, share, delta).

## 5. Production component craft & copy

Follow [references/patterns.md](references/patterns.md) for stat rows, tabs, data tables, buttons, dialogs/sheets, forms, empty states, and landing sections.

- **Typography & rhythm:** Default body line length under 80ch; apply `tabular-nums` on counts, currency, percentages, and table numbers; align heights and vertical rhythm across card rows and bento columns.
- **Copy as design:** Write in plain user language, active voice ("Save changes", not "Submit"), matching the action verb to its confirmation toast ("Publish" → "Published"). Empty states invite action truthfully; errors explain what happened and how to fix it without vague apologies.
- **Restrained motion:** Animate only purposeful feedback (disclosure, drawer/dialog, state transition) or one orchestrated entrance. No pulsing, no fade-slide-up on every section, no motion on plain tab switches. Always respect `prefers-reduced-motion`.

## 6. Responsive, theme & self-critique

- **Responsive floor:** Zero horizontal page scroll at `360px` (tables scroll internally); sticky dialog/sheet footers on mobile with reachable close buttons; popovers never clipped at viewport edges.
- **Theme parity:** Check every custom fill, hover state, icon contrast, and popover in **both Light and Dark mode**.
- **Self-review:** Audit the diff against the ban list before finishing. If a live browser preview is already running and authorized, verify layout facts first (overflow/wrapping without images), then at most one desktop + one mobile viewport capture—never loop screenshots. Report what changed, what was intentionally kept, and anything left unverified.
