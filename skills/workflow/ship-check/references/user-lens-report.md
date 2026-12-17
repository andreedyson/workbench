# User-Lens Audit Mode

Walk through the feature from a **real user's perspective** and report bugs, UX friction, and visual polish gaps in plain, jargon-free language.

## What to inspect
1. **Bugs & broken flows:** Dead buttons, missing pending/submit locks (double submit), stale lists after save/refresh, missing empty/error states, broken back/navigation links, obvious role or visibility leaks.
2. **UX friction:** Wrong layout archetype (e.g., split detail layout on a main index page), everyday actions buried in overflow menus, archive-first queues instead of action-first, small monitoring lists hidden behind tiny pagination, ambiguous labels, missing confirmation on destructive actions.
3. **Visual & responsive polish:** Violations of the project's `DESIGN.md` or `refine-ui` rules (card-in-card, flat border-only surfaces, competing secondary strips, bare tooltips, truncated names), `360px` mobile overflow/2-line wraps, and Light/Dark contrast.

## Report format
Skip internal hook/component names unless needed as a short pointer. Talk in terms of the real users of this product.

1. **Header summary:** Feature name, flag/status, roles checked, and verdict (`Not ready` | `Ready after quick fixes` | `Looks solid`).
2. **Grouped numbered list** (omit empty groups):
   - **Must fix before shipping** — bugs, broken flows, data/permission risks.
   - **UX friction** — confusing flows, unnecessary clicks, unclear copy/feedback.
   - **Visual polish** — hierarchy, clutter, mobile wrapping, dark mode.
3. **Keep every numbered item to 3 tight lines:**
   - **What's wrong:** plain words + exact screen/area.
   - **If not fixed:** concrete consequence for real users.
   - **Suggested fix:** clear next step, tagged `Quick fix`, `Layout rethink`, or `UI polish`.
4. **Scope & limits (1–2 lines):** live verified vs code-only, plus any unchecked roles/states.
5. **Next step:** invite the user to pick item numbers to fix.
