# Design System (`DESIGN.md`)

Single source of truth for UI tokens, surfaces, components, and screen-level decisions in this repository. Project rules here take precedence over global UI skills.

## 1. Visual Direction
- **Product & audience:** <describe who uses this app and what job it does>
- **Tone:** <e.g., calm operational clarity, warm editorial, dense financial precision>
- **Focal strategy:** One clear focal point per view; supporting strips stay quieter than the primary action or data visual.

## 2. Color & Surface Ladder
Define values in `globals.css` using Tailwind v4 `@theme inline`. Every card, input, and popover must step off the page background by fill—never by border alone.

| Token | Role | Light | Dark |
| :--- | :--- | :--- | :--- |
| `--background` | Page canvas | `#f8fafc` | `#0b1120` |
| `--card` | Primary elevated surface | `#ffffff` | `#111827` |
| `--surface-subtle` | Quiet inset / hover / table header | `#f1f5f9` | `#1e293b` |
| `--input-background` | Form inputs, search, filter triggers | `#ffffff` | `#0f172a` |
| `--border` | Secondary hairline separator | `#e2e8f0` | `#1f2937` |
| `--primary` | Single primary action & active indicator | `<brand hex>` | `<brand hex>` |

Status hues (`success`, `warning`, `info`, `destructive`) use **soft translucent backgrounds (`-soft`)** with high-contrast text (`-soft-foreground`), not heavy solid fills.

## 3. Typography & Copy
- **Font family:** `<sans>` (and optional `<display>` / `<mono>` for tabular numbers).
- **Scale:** Sentence or Title case for headings, tabs, and table headers. Avoid `uppercase tracking-wider` eyebrows.
- **Numbers:** Apply `tabular-nums` on metrics, table counts, dates, and currency.
- **Voice:** Plain active-voice labels ("Save changes", not "Submit"). Action verb matches feedback toast.

## 4. Layout & Component Invariants
- **No card-in-card:** One surface per region; separate inner groups with dividers, spacing, and headings.
- **Action placement:** Frequent actions live next to the data/status they act on, not buried in overflow menus.
- **Dialogs & sheets:** Dialog body is already a surface; sticky footer actions on mobile; close button stays reachable while scrolling.
- **Responsive floor:** Zero horizontal page scroll at `360px`; buttons, badges, and tab labels stay single-line.

## 5. Approved Screen Decisions
*(Append durable, scoped decisions here via `design-memory`.)*
