---
name: layout-lab
description: >-
  Generate 3 to 4 genuinely distinct, interactive HTML layout mockups with Light
  and Dark mode and mobile 360px toggles before editing app code so the user can
  compare UI directions visually and pick one. Use when asked for UI iterations,
  HTML mockups, redesign options, visual directions, or before major layout
  changes.
---

# Layout Lab

Build 3–4 structurally distinct, interactive HTML directions in one shot so the user can inspect real layouts, theme parity, and mobile behavior before touching application code. Reply in the user's language.

## 1. Ground in the real screen first
- Read the target screen/component and one approved sibling screen so every real feature, role, status, and action is accounted for.
- Read the repo's `DESIGN.md` and theme CSS tokens (`globals.css` or equivalent) for exact Light and Dark surface, text, border, and primary colors. Never invent generic colors when project tokens exist.
- Preserve all existing features and actions unless told to remove them. **Do not modify application source files during this step.**

## 2. Design 3–4 genuinely different directions
- Each option must represent a **real structural choice** (layout archetype, navigation model, hierarchy, or action placement)—never the same layout with minor color swaps.
- Follow the repo's `DESIGN.md` and `refine-ui` craft rules: no card-in-card, no left/top accent stripes, no ALL-CAPS eyebrows, no count+progress headers, no buried overflow menus for frequent actions, and no truncated domain names.
- Use realistic domain data matching the app's language and audience—never lorem ipsum.

## 3. Build one self-contained interactive HTML preview
Write a single standalone `.html` file outside the repo (scratch/temp directory). If an inline HTML preview tool (such as `html_preview` + `html_render`) is available, display it directly; otherwise provide the clickable file path so the user can open it in their browser.

Include a clean top preview toolbar with:
- **Option switcher** (Option 1, 2, 3, [4]) with a 1-line rationale per option and one clearly marked **(Recommended)** pick.
- **Light / Dark mode toggle** wired to the repo's real theme tokens.
- **Viewport toggle** (Desktop vs Mobile `360px`) so wrapping, action placement, and horizontal overflow are immediately visible.
- **Relevant state or role toggles** when useful (e.g., populated vs empty state, admin vs member view, draft vs published).

## 4. Present a compact decision table and stop
Show a tight comparison table in chat:
- Option name & structural angle
- Scanability / click-count trade-off
- Best fit when…

Highlight your recommended pick, confirm that **no app code has been changed yet**, and ask which option (or hybrid) to implement. Stop and wait for the choice.
