---
name: layout-lab
description: "Compare layout options, interactive mockups, alternatif layout"
---

# Layout Lab

First, read applicable project `AGENTS.md` files if present. Follow their workflow and give the closest applicable instructions precedence over this skill.

Treat the current screen as **an early version** of the product. Imagine world-class designers redesigned it for a later version that won a major design award (adapt the bar to the product's platform and domain — e.g., Apple Design Award for calm consumer/pro tools, Material Design Award, or best-in-class web workspace). Propose bold, structurally distinct directions before touching any application code. Reply in the user's language.

## 1. Ground in the real screen first
- Read the target screen/component and one approved sibling screen so every real feature, role, status, and action is accounted for.
- Read the repo's `DESIGN.md` and theme CSS tokens (`globals.css` or equivalent) for exact Light and Dark surface, text, border, and primary colors. Never invent generic colors when project tokens exist.
- List the 3–5 specific frictions that make the current screen feel like an "early version" (duplication, noisy copy, mismatched containers, awkward action placement, buried priority items, etc.).
- Preserve all existing features and actions unless told to remove them. **Do not modify application source files during this step.**

## 2. Propose 3 genuinely different directions (text first)
Each direction must represent a **real structural leap** — never the same layout with minor color swaps:
- **Name & core metaphor** (e.g., physical pass/object, calm editorial/settings sheet, exception-first inspector, progressive canvas).
- **What gets cut or combined** (duplication, paragraphs, nested chrome, extra clicks).
- **One signature interaction or moment** (e.g., 1-tap preset picker, smooth inline disclosure, stamp/seal on commit, adaptive action strip).
- **Trade-off & best fit** — honest about when this direction wins vs. hurts.

Respect the current project's own rules (if `DESIGN.md` / `REJECTED.md` exist, honor them; otherwise follow clean fundamentals: accessible contrast, no truncation of essential names, clear hierarchy, responsive down to mobile). Use realistic domain data in the app's language — never lorem ipsum.

Mark one direction **(Recommended)**. If the user only asks to propose directions first, stop here and let them pick which one(s) to preview or build.

## 3. Build interactive HTML previews on demand (or in one shot when comparing)
When the user wants to compare visually (or invokes `layout-lab` directly for mockups), build a standalone `.html` preview outside the repo (or inline via `html_preview` + `html_render` when available). Keep it fluid and responsive:
- **Direction switcher** (Direction 1, 2, 3, [4]) with a 1-line rationale and **(Recommended)** badge.
- **Light / Dark mode toggle** wired to the project's real theme tokens (or clean semantic CSS variables).
- **Viewport toggle** (Desktop vs Mobile `360px`) when layout/wrapping differs meaningfully.
- **Key state toggles** (e.g., healthy/active vs. action-needed/incomplete vs. empty, or role differences) so the user can test every real case, including expandable rows or inline flows.

If the user asks to preview one direction at a time (e.g., "show me #2", "now show me #3"), render that focused interactive preview cleanly instead of bloating it with unrequested controls.

## 4. Present a compact decision table and stop
Show a tight comparison table in chat:
- Direction name & structural angle
- Text/chrome reduction & click-count trade-off
- Best fit when…

Highlight your recommended pick, confirm that **no app code has been changed yet**, and ask which direction (or hybrid) to implement. Stop and wait for the choice.
