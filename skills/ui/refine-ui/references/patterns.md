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

## Destructive & high-impact actions
- **Reversible → undo:** Run it immediately and show a toast naming what changed ("12 members removed") with Undo. Offer this only when the backend can really restore the data; otherwise confirm first.
- **Irreversible or high-impact → confirm:** Name the exact object and consequence in the dialog. This includes state changes that notify people, move money, or affect other users.
- Label buttons with the action ("Delete project" / "Keep project"), never "Yes" / "No" or "OK".
- When a dialog also offers a safe action ("Save draft" vs "Delete draft"), the safe one takes the usual primary spot and the destructive one sits apart; people click that spot from habit.
- Reserve solid red for the final destructive action. Routine actions such as "Log out" stay neutral.
- Group rare account- or workspace-level destruction in a labeled section at the end of settings. Offer a cancellable grace period only if the backend supports one.
- If using hold-to-confirm, provide an equivalent keyboard and screen-reader path.

## Dialogs & slide-over sheets
- Use a centered dialog for focused details/confirmations and a wide slide-over sheet for longer forms (matching existing app conventions).
- Plain, informative header—no decorative blur/glow bar.
- The dialog body is already an elevated surface: divide sections with icons, semibold labels, and hairlines instead of nested cards.
- Sticky footer with comfortable spacing between Cancel and Save; keep the close button reachable while scrolling; avoid edge-to-edge full-bleed on mobile.

## Share & access dialogs
- Separate **invited people** from **link access**; they are different permissions.
- Show each person's role. Keep the owner row locked, and give pending invites their own state with Resend and Revoke.
- State link access in plain words ("Anyone with the link can view"). Make public access visibly different with text and an icon, not color alone.
- UI state is not enforcement: check link access and revocation on the server (`guard-check`).

## Forms
- Keep a label clearly closer to its own field than to the field above (start around 8px vs 24px, mapped to project tokens). Give section headings more space above than below.
- Realistic domain placeholders on every input; inline validation as soon as helpful; clear error messages wired with `aria-invalid`.
- Highlight incomplete required fields clearly and allow jumping directly to the first invalid/incomplete field on long forms.
- For dates of birth or exact dates, allow typed input with validation in addition to a calendar picker.
- **One-time codes:** Prefer one real input, even if styled as separate boxes, with `autocomplete="one-time-code"` and `inputmode="numeric"` for numeric codes. Pasting the full code must work, including with spaces or dashes. Show a resend countdown, and distinguish a wrong code from an expired one when the API does.

## File upload
- Always provide a "Choose file" button; drag and drop is an addition, not the only way in. State accepted types and size limit up front.
- React before the drop: change the border or fill and the copy ("Release to upload"). Reject invalid files with the specific reason.
- Show real progress when it can be measured. Never invent a percentage; use an indeterminate state with a clear label instead.
- Give every file its own status, Retry, and Remove, so one failure never blocks or resets the others. Say "Resume" only if the backend supports resumable uploads.
- After upload, show a thumbnail or file icon with name, type, and size, plus Replace and Remove.

## Navigation & empty states
- Sidebar groups have clear visual hierarchy, high-contrast active state in both themes, and search when menus grow large.
- Empty states are centered, unclipped, truthful (never claiming "everything is great" when data simply hasn't been created yet), and offer the single most relevant next action.

## Landing sections
- One clear job per section; no repeating the same talking points across consecutive bands.
- Consistent horizontal container padding from navbar through footer.
- Balanced hero headlines (~2 lines max), paired with real product UI, photography, or crisp custom SVG illustration—not floating generic mini-cards.
