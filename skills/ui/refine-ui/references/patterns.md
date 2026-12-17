# Production UI Component Patterns

Implement these using the repository's own design tokens and component primitives.

## Stat strips & KPI rows
- Prefer **one shared surface** split by hairline vertical dividers on desktop (2x2 grid or horizontal dividers on mobile) over 4 floating heavy cards.
- Keep every metric cell on one shared rhythm: small contextual icon (or clean label), tabular value (`tabular-nums`), and optional quiet sub-caption.
- If KPI cells double as filters, give the active cell an unmistakable tint + weight and default to the highest-priority operational status.
- Remove KPI strips that merely duplicate counts already visible in tabs/filters directly below.

## Tabs
- Underline active indicator, left-aligned, no bulky pill container behind the entire tab bar.
- High-contrast active label/icon in both Light and Dark mode.
- Mobile: sticky below the header when useful, horizontally scrollable with a subtle fade or thin scrollbar hint; switch to a clean select control only when tab count is very high.
- Minimal transition (quick opacity/underline shift only).

## Data tables & toolbars
- Toolbar order: clearly recognizable search input (icon + realistic placeholder, comfortable fixed width) → contextual filters with visible active states (showing human labels, never raw IDs; searchable combobox for long lists) → view toggle / export.
- Column headers in normal Sentence/Title case; enable sorting only where meaningful; right-align numeric columns with `tabular-nums`.
- Keep row actions ergonomic: direct labeled buttons when there are 1–2 frequent actions, or a single clear labeled action menu trigger when there are 3+.
- Horizontal scroll stays strictly inside the table container—never on the page body.

## Buttons & affordances
- One solid primary action per region.
- Noticeable secondary actions use an outlined or subtle tinted variant—never a second competing solid primary.
- Prefer explicit text labels ("Detail", "Edit", "Delete") over ambiguous lone chevrons or mystery icons.
- Every interactive button handles hover, focus-visible, active, disabled, and pending/loading states.
- State-changing or destructive actions require a clear confirmation dialog.

## Dialogs & slide-over sheets
- Use a centered dialog for focused details/confirmations and a wide slide-over sheet for longer forms (matching existing app conventions).
- Plain, informative header—no decorative blur/glow bar.
- The dialog body is already an elevated surface: divide sections with icons, semibold labels, and hairlines instead of nested cards.
- Sticky footer with comfortable spacing between Cancel and Save; keep the close button reachable while scrolling; avoid edge-to-edge full-bleed on mobile.

## Forms
- Realistic domain placeholders on every input; inline validation as soon as helpful; clear error messages wired with `aria-invalid`.
- Highlight incomplete required fields clearly and allow jumping directly to the first invalid/incomplete field on long forms.
- For dates of birth or exact dates, allow typed input with validation in addition to a calendar picker.

## Navigation & empty states
- Sidebar groups have clear visual hierarchy, high-contrast active state in both themes, and search when menus grow large.
- Empty states are centered, unclipped, truthful (never claiming "everything is great" when data simply hasn't been created yet), and offer the single most relevant next action.

## Landing sections
- One clear job per section; no repeating the same talking points across consecutive bands.
- Consistent horizontal container padding from navbar through footer.
- Balanced hero headlines (~2 lines max), paired with real product UI, photography, or crisp custom SVG illustration—not floating generic mini-cards.
