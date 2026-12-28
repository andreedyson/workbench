---
name: layout-lab
description: "Compare layout options, interactive HTML mockups, parallel visual directions, motion prototypes, alternatif layout"
---

# Layout Lab

First, read applicable project `AGENTS.md` files if present. Follow their workflow and give the closest applicable instructions precedence over this skill.

Treat the current screen as **an early version** of the product. Propose bold, structurally distinct directions—and optional interactive or parallel HTML mocks—before touching application code. Reply in the user's language.

## 1. Ground in the real screen first
- Read the target screen/component, real data types, `DESIGN.md` / `CATALOG.md` / `REJECTED.md`, theme tokens (`globals.css`), and `docs/design/benchmarks/` (or 1–2 approved sibling screens). Never invent generic colors when project tokens exist.
- List the 3–5 specific frictions that make the current screen feel like an "early version" (duplication, noisy copy, mismatched containers, awkward action placement, flat hierarchy, buried priority items).
- Preserve all existing features, permissions, and actions unless told to remove them. **Do not modify application source files during exploration.**

## 2. Propose 3 genuinely different directions (default, low token cost)
Each direction must represent a **real structural leap**—never the same layout with minor color swaps:
- **Name & core metaphor** (e.g., exception-first inspector, editorial sheet, data-led workspace, progressive canvas).
- **What gets cut or combined** (duplication, paragraphs, nested chrome, extra clicks).
- **One signature focal point or interaction** (e.g., 1-tap preset picker, bespoke data visual, inline disclosure, adaptive action strip).
- **Trade-off & best fit** — honest about when this direction wins vs. hurts.

Respect `DESIGN.md` and `REJECTED.md`, use realistic domain data in the app's language (never lorem ipsum), and mark one direction **(Recommended)**. If the user asked for text directions first, stop here and wait for their pick.

## 3. Build visual previews (2 modes)
- **Mode A — Single unified interactive HTML switcher (default):** Build one standalone `.html` preview outside the repo (or inline via `html_preview` + `html_render`) with a Direction switcher (1/2/3 + Recommended badge), Light/Dark toggle wired to real tokens, Desktop vs `360px` mobile toggle, and key state toggles (healthy, action-needed, empty, worst-case long text). If asked to preview only one direction, render that focused preview cleanly.
- **Mode B — Parallel multi-agent mocks or motion prototype (optional, high-impact surfaces):** When multi-model delegation is available and the user wants divergent visual concepts (or a top-3 motion prototype / master-derived artwork variants), follow [references/parallel-mocks.md](references/parallel-mocks.md) to spawn 2 parallel design subagents writing distinct scratch HTML mocks, then inspect and compare both before porting.
  - Never replace an approved raster/3D hero image with a flat CSS approximation; generate matching variants from the approved master image instead.

## 4. Present a compact decision table and stop
Show a tight comparison table in chat:
- Direction name & structural angle
- Text/chrome reduction & click-count trade-off
- Best fit when…

Highlight your recommended pick, confirm that **no app code has been changed yet**, and ask which direction (or hybrid) to port via `refine-ui` (and `verdict climb` for full redesigns). Stop and wait for the choice in interactive sessions.

*(In autonomous / away runs where the fix is a clear structural defect that does not change product or data behavior, proceed directly with the **(Recommended)** direction on an isolated worktree and include the comparison table in the Draft PR.)*
