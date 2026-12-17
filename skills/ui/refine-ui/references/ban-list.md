# Anti-Slop Ban List

Each entry names the visual defect, why it fails, and the concrete replacement.

## 1. Card-in-card nesting
- **Defect:** Bordered or filled boxes nested inside another card, panel, dialog, or sheet (including tinted sub-panels, header bands, or icon tiles stacked inside a card).
- **Fix:** One surface per region. Separate internal sections with hairline dividers (`divide-y`), spacing, plain headings, or subtle row hover tints. For a true bento grid, remove the outer wrapper so cards sit directly on the page canvas.

## 2. Border-only flat surfaces
- **Defect:** Cards, inputs, search fields, or filter controls sharing the exact page background fill, visible only via a border.
- **Fix:** Step the surface fill off the canvas in both Light and Dark mode (e.g., white card on subtle tinted canvas in light mode; lifted neutral card in dark mode). Keep borders secondary and ensure hover states never fade back into the canvas.

## 3. Left or top colored accent stripes
- **Defect:** `border-l-4 border-primary` or colored top stripes on cards, callouts, or alerts.
- **Fix:** Use a soft tinted surface with a small contextual icon, a subtle status dot/badge, or clean typographic emphasis.

## 4. Uppercase eyebrows and wide tracking
- **Defect:** Tracked-out `uppercase tracking-wider` eyebrow labels above titles, uppercase table headers, or uppercase badges everywhere.
- **Fix:** Use Sentence or Title case with intentional font size and weight contrast.

## 5. Glows, blur blobs, pulsing dots, gradient text
- **Defect:** Colored drop-shadow glows, corner blur blobs, pulsing status icons, `bg-clip-text` gradient headings, or heavy multi-stop banner gradients.
- **Fix:** Clean solid or very gentle surface tints, crisp SVG illustration, or real data visuals.

## 6. Sparkles icons, UI emoji, and em-dashes in UI copy
- **Defect:** `Sparkles` / ✨ icons used as generic "AI" or "highlight" decoration, emoji in product controls, or em-dashes (`—`) inside UI labels/copy.
- **Fix:** Use domain-accurate icons from the project icon set, no UI emoji, and periods/commas/colons in copy.

## 7. Default purple and AI rainbow palettes
- **Defect:** Unprompted violet/purple accents or mixing 4–5 loud hues (yellow + orange + green + blue + purple) on one screen.
- **Fix:** Stick to the project's primary hue plus 1–2 restrained supporting tones. Use soft translucent status tints (`*-soft` background + high-contrast text) rather than heavy saturated fills.

## 8. Two-line wrapping on compact controls
- **Defect:** Buttons, badges, tab labels, emails, or short identifiers wrapping onto two lines, especially at narrow widths.
- **Fix:** Adjust row layout (stack cleanly or move secondary actions), shorten labels, or apply `whitespace-nowrap` with deliberate column sizing. Widen columns rather than truncating important entity names.

## 9. Flatness solved with decoration instead of hierarchy
- **Defect:** Plain undifferentiated lists—or "fixing" them by adding icon chips to every heading, watermark icons, or tinted filler boxes.
- **Fix:** Build hierarchy in this order: (1) draw the real data (chart, ranked bar, gauge), (2) let real imagery lead, (3) give one focal element strong scale/weight, (4) ensure crisp active states.

## 10. Stacked banners and stacked horizontal strips
- **Defect:** More than one banner per area, or a detail page sliced into 5+ equal-weight horizontal bands before the actual content starts.
- **Fix:** Max one scannable banner per region (headline + 1–2 lines). Collapse redundant strips into 2–3 clear blocks, each with one job.

## 11. "Big count + progress bar" headers
- **Defect:** Leading a summary card, detail header, or sheet with a large ratio ("4 of 12 completed") stacked over a segmented/linear progress bar and filter chips.
- **Fix:** Show the actual shape of the work—stages with real owners/avatars that double as filters, concrete blockers with direct links to resolve them, or an actionable checklist. Reserve bars for true comparative data visualizations.

## 12. Solid primary banner cards & dark brand form sidebars
- **Defect:** Dropping a full-bleed `bg-primary` summary banner on top of a neutral dashboard, or putting a sticky dark/brand left sidebar (icon tile + title + stepper + trust list) beside a form card.
- **Fix:** Keep dashboard summaries on calm neutral surfaces led by display typography and real data visuals. Use a single centered column (`max-w-3xl`) for standalone forms: plain heading, concise inline reassurances, and a clean form card with its own compact stepper.

## 13. Wrong layout archetype & hidden scannable lists
- **Defect:** Putting a 2-panel split detail/create layout on a main index page, or paginating a small monitoring list into 3 rows per page so users cannot scan it at a glance.
- **Fix:** Match layout to the job—full-width scannable list/tabs for index pages, full visible rows for compact monitoring lists, and action-first defaults ("Needs action" before "Archive") for operational queues.

## 14. Competing secondary strips
- **Defect:** Supporting stats below a hero using the same display size and bold primary color as the hero focal point.
- **Fix:** Keep secondary strips visibly quieter—smaller numbers, neutral text color, compact single-row height, and quiet links that highlight only on hover.

## 15. Frequent actions buried in overflow menus
- **Defect:** Hiding everyday contextual actions inside a generic "More" dropdown far from the data or status they act on.
- **Fix:** Place frequent actions directly beside the row, status, or card they affect; reserve overflow menus strictly for rare or destructive actions.

## 16. Bare chart tooltips, uneven stat rhythm, and dead gutters
- **Defect:** Hover tooltips showing only a single raw number; stat cards in the same row with mismatched heights/padding; a narrow visual stranded in huge empty whitespace.
- **Fix:** Enrich tooltips with period/category, share of total, and delta; align every stat card in a row to one shared internal rhythm; pair wide stages with complementary live insights in a balanced 2-column layout.
