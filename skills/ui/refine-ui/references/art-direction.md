# Art Direction & Anti-Template Calibration

Use this reference when designing a new screen, landing page, or full-page redesign so the output has genuine identity rather than generic LLM styling.

## Ground in the subject matter
- Identify the product's **audience, domain, and primary job** before picking layout or ornament. A clinical scheduling tool, an invoice workspace, and a school portal should feel structurally different because their users do different jobs.
- Use real, domain-accurate labels, numbers, and states while designing—never lorem ipsum or programmer placeholders (`foo`, `Item 1`).

## Open with the subject's strongest moment
- **Marketing / public pages:** Lead with the single most characteristic element of the product (a clear headline paired with a live interactive preview, real product artifact, custom SVG illustration, or real photography). Avoid defaulting to "big KPI + small label + gradient accent."
- **Operational / dashboard screens:** Open directly on what needs attention or action now, not an archive buried under three filter strips.

## Calibrate against common AI-generated visual clichés
Treat these five looks as **defaults to reject unless the brief explicitly requests them**:
1. Warm cream canvas (`#F4F1EA`) + high-contrast serif display + terracotta accent (`#D97757`).
2. Near-black dark mode + single acid-green or neon vermilion accent.
3. Broadsheet newspaper grid with hairline borders everywhere and zero border-radius.
4. Identical SaaS card grids: every block wrapped in the same radius, same soft grey shadow (`rgba(0,0,0,.1)`), and decorative gradient wash.
5. Template chrome: tracked-out ALL-CAPS eyebrows above every heading, `A · B · C` meta strings, `WORD — fragment` labels with spaced em-dashes, monospace on arbitrary small labels, or `→` appended to every button/link.

## Two-pass critique before writing code
1. Draft a 4-line plan: **Core Palette** (4–6 semantic roles), **Type Pairing** (1 family or 2 clearly distinct families, clear scale), **Layout Sketch** (alignment, focal point, primary vs secondary weight), and **Differentiator** (what makes this specific to the brief).
2. Ask: *"If I swapped the product name to a random SaaS tool, would this layout still look identical?"* If yes, revise the generic part before coding.

## Restraint rule
Spend boldness in **one** place per viewport. Keep surrounding chrome quiet, aligned, and readable. Before wrapping up, look for one decorative element you can subtract without losing clarity—and remove it.
