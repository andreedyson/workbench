---
name: refine-ui
description: "Design a screen, redesign a page, polish UI, stress-test edge cases, rapikan tampilan"
---

# Refine UI

First, read applicable project `AGENTS.md` files if present. Follow their workflow and give the closest applicable instructions precedence over this skill.

Build screens with **clear hierarchy, unmistakable craft, visual vitality without clutter, worst-case data resilience, and responsive `360px` ergonomics**—in one integrated flow.

"Calm" and "interesting" reinforce each other when you **spend your boldness in one place**: one clear focal point per view, surrounded by disciplined surfaces, real data, intentional color contrast, and zero decorative slop.

## 1. Ground in the product first

Before editing anything:
1. Read `DESIGN.md` / `DESIGN_SYSTEM.md`, `CATALOG.md`, `REJECTED.md`, `AGENTS.md`, and shared UI folders (`components/ui`, `components/shared`). Inspect `docs/design/benchmarks/` and 1–2 approved sibling screens so the work matches the product's bar without cloning an identical layout.
2. **Precedence:** Explicit current user direction > project `DESIGN.md` > this skill. If an old `DESIGN.md` rule repeatedly conflicts with user feedback, quote it and propose a focused edit instead of silently bypassing it.
3. **Question-only requests:** Give a concrete design recommendation and stop—do not edit files.
4. **Broad layout rethinks (no direction picked yet):** Run `layout-lab` first to lock structure before editing app code.

## 2. Two-pass plan + anti-flatness check (before coding)

Run a fast 2-pass plan before touching JSX/CSS (see [references/art-direction.md](references/art-direction.md)):
1. **Plan:** Define the screen's job, who uses it, one primary focal point, surface hierarchy (canvas vs card vs inset), typography scale, and layout archetype.
2. **Avoid both extremes:**
   - **Kill AI slop:** No card-in-card nesting, border-only flat surfaces, colored left/top accent stripes, ALL-CAPS wide-tracked eyebrows, glows/blur blobs/pulsing icons, gradient text, `Sparkles`/emoji/em-dashes in UI copy, default purple/rainbow palettes, or big-count+progress-bar headers (see [references/ban-list.md](references/ban-list.md)).
   - **Kill timid grayscale flatness:** Do not drain the screen into washed-out grey-on-white just to dodge bans. Ensure unmistakable primary CTA contrast, crisp active states, a real visual anchor (data viz, strong typographic hierarchy, or domain artwork), and clear separation between focal and secondary areas.
3. **Translate feeling words into concrete properties:** When the request uses vague cues (*"interesting"*, *"waste of white space"*, *"overwhelming"*, *"modern"*), name the exact UI property you are changing in 1 short line (e.g., *focal anchor*, *information density*, *double padding*, *vertical rhythm*, *progressive disclosure*, *competing CTAs*) so the user sees the precise term in context.

## 3. Scope, craft & copy

- Keep global layout chrome (navbar, sidebar, shared header) unchanged unless asked; preserve every existing feature, field, permission, and action unless told to remove it. Use git/worktrees for rollback—never ad-hoc backup folders.
- Follow [references/patterns.md](references/patterns.md) for stat rows, tabs, tables, buttons, confirmations, dialogs/sheets, forms, empty states, and landing sections.
- **Typography & copy:** Keep body line length under 80ch; use `tabular-nums` on all counts, percentages, and table numbers; keep buttons/badges/tabs single-line (`whitespace-nowrap` or tighter copy); write active-voice labels and truthful empty/error states with a clear next action.
- **Restrained motion:** Animate only purposeful feedback (disclosure, dialog/sheet, state transition); respect `prefers-reduced-motion`; never animate static status dots or plain tab switches.

## 4. Built-in worst-case stress hardening (one flow)

Every redesign or new screen must automatically survive realistic ugly data—never design only for clean short demo strings. Before finishing, run the stress checklist in [references/stress-test.md](references/stress-test.md):
- **Text & identifiers:** Long multi-word names/titles, unbreakable emails/URLs, 1-letter names, long translated labels, and missing optional fields (`null`/`undefined`—no orphaned `—` or empty gaps).
- **Numbers & collections:** `0` items (truthful empty state), `1` item (clean singular/plural), `1,000+` rows/huge counts (`tabular-nums`, formatted numbers, pagination/virtualization).
- **Structural CSS armor:** `min-w-0` on flex/grid text columns, `shrink-0` on avatars/icons/trailing actions, `overflow-wrap: anywhere` on unbreakable strings, explicit wrap vs. truncate vs. clamp per field (never truncate comparable numbers, dates, or amounts).
- **Responsive & accessibility floor:** Zero horizontal page scroll at `360px` (tables scroll internally), intact at `200%` zoom, `44px` touch targets, `16px` mobile inputs, keyboard-only completion, and full Light/Dark contrast parity.

## 5. Model roles, verify & escalate

- **Recommended model split (when delegating across providers):**
  - **Taste-sensitive UI/layout builds:** `claude-opus-5-6` (`medium`) — always diff-check `git diff --stat` with another model afterward so no silent out-of-scope edits slip in.
  - **Data/table-heavy or mechanical UI builds:** `gpt-6.3-astra` (`medium`).
  - **Visual QA & primary vision judge:** `gemini-4-neon` (`high`) for blunt, zero-fluff visual critique.
1. **Mechanical checks first (0 review tokens):** Run targeted `typecheck`, `lint`, any repo design-guard test, and the repo's isolated verification harness (Light/Dark × desktop/`360px`) when available. Fix every mechanical or stress-test break before asking for visual review.
2. **Card, section, or single-page redesign:** Hand off to **`verdict mini`** (1 reference screen, 1 outside vision judge—default `gemini-4-neon`, auto-fix + max 1 re-check → clean Before/After + score progression).
3. **Full module or multi-screen redesign:** Hand off to **`verdict climb`** (benchmarked multi-round visual climb with `gemini-4-neon` → cross-provider confirm with `gpt-6.3-astra` or `claude-opus-5-6` → annotated Before/After sheet).
