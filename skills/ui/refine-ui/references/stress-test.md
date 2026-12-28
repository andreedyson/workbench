# Worst-Case UI Stress Test Checklist

Built into `refine-ui` and `verdict` so every UI redesign automatically survives realistic ugly production data—never just clean short demo text.

## 1. Realistic Worst-Case Data Matrix

Test (via real fixtures, dev toggle, or code/CSS audit of every rendered field) against plausible or schema-backed extremes—never nonsense `"aaaaaaa..."` strings:

| Category | Worst-Case Values to Check | What Usually Breaks |
| :--- | :--- | :--- |
| **Long names & titles** | 40–70 char multi-word names with academic titles, long org/unit names | Truncated identity, awkward 4-line wrapping, misaligned avatars |
| **Unbreakable strings** | Long email (`first.last.department@sub.organization.example.com`), long URL/code/filename | Overflows card edge or pushes trailing action menu off-screen |
| **Tiny / missing values** | 1-letter name (`Jo`), missing optional role/subtitle (`null`), broken avatar image | Orphaned separator (`—`), collapsed layout, broken image icon |
| **Numbers & counts** | `0`, `1`, `1,284`, `99,999+`, decimals, currency | Broken pluralization, jittering columns, truncated amounts |
| **Collection edges** | Empty list (`0` items), empty search result, single row (`1`), dense list (`100–1,000+` rows) | Dead-end empty state, clipped scroll container, sluggish unpaginated list |
| **Controls & labels** | Long button/tab/badge labels in the app's real language | Two-line wrapped buttons/badges, clipped tabs on `360px` |
| **Viewport & zoom** | Real narrow container width, `360px` mobile, `200%` browser zoom / comfortable font scale, Light + Dark | Horizontal page overflow, fixed-height text clipping, low-contrast dark fills |

## 2. Failure Signatures → Exact CSS Fixes

| Visual Break | Root Cause | Concrete Fix |
| :--- | :--- | :--- |
| Avatar or icon squished into oval | Flex child shrinking | Add `shrink-0` (`flex-shrink: 0`) on avatars, icons, and fixed badges |
| Text overflows box instead of wrapping/truncating | Flex/grid child defaults to `min-width: auto` | Add `min-w-0` on the text column (`minmax(0, 1fr)` in grid) |
| Email/URL/ID breaks past card edge | No wrap opportunity | Add `break-words` / `overflow-wrap: anywhere` (never `break-all` on headings) |
| Trailing button / `•••` menu pushed off-screen | Middle content expands unchecked | `min-w-0 flex-1` on middle content + `shrink-0` on trailing actions |
| Badge or compact button wraps to 2 lines | Control allowed to shrink | `whitespace-nowrap shrink-0`, shorten copy, or stack cleanly on mobile |
| Avatar floats awkwardly beside 2–3 line name | `items-center` on variable-height rows | Switch to `items-start` once text can wrap |
| Numbers jump or columns misalign | Proportional figures | Add `tabular-nums` + locale-aware `Intl.NumberFormat` |
| Orphaned dash or blank gap for missing field | Unconditional separator/placeholder | Omit the element cleanly when null/empty |
| Tall glyphs/descenders clipped | Tight `leading-none` with `overflow-hidden` | Loosen line-height or remove clipping box |
| Broken avatar image | Missing fallback | Graceful initials fallback (grapheme-safe) + `object-cover` |

## 3. Field-Level Wrap vs. Truncate vs. Clamp Rule

Decide per field—never apply one rule globally:
- **Wrap (up to 2 lines):** Primary identity fields users must read in full (person names, record titles, detail headings).
- **Truncate at end (`truncate` + full value on detail/tooltip):** Secondary metadata where the start carries meaning (roles, subtitles, descriptions).
- **Truncate in middle:** Values that differ at the end (filenames with version suffixes, shared-domain emails, hashes).
- **Clamp (`line-clamp-2`):** Multi-line card previews so grid heights stay predictable.
- **Never truncate:** Numbers, scores, counts, dates, currency, or any value users compare.
