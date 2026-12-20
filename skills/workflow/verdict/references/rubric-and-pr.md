# Verdict Rubric, UI Checklist & PR Table

## Score rubric (keep Code and UI scores separate; never average away a blocker)

### Code lane (`/10`)
- **9–10:** Ready within verified scope; no meaningful issues found.
- **7–8:** Mostly sound; limited actionable issues remain.
- **5–6:** Material behavior, contract, or security issues need fixing.
- **1–4:** Major correctness, security, or requirement failures.

### UI lanes (`/10` = sum of 5 criteria × `0–2`, minus any hard cap)
Be blunt and evidence-based. Score each criterion **`0`** (broken / sloppy), **`1`** (passable with friction), or **`2`** (sharp & intentional), then report the breakdown inline (e.g., `6/10 (Fit 2 · Actions 1 · Copy 1 · States 1 · Mobile 1)`):

**UI — UX & flow (`/10`)**
1. **Mental model & layout fit (`0–2`):** Layout archetype matches the page's job (full-width list for index pages, scannable rows for small monitoring lists, action-first queues for ops); scannable without decoding.
2. **Action discoverability (`0–2`):** Primary CTA and everyday actions sit beside the row/status they affect, not buried in overflow menus.
3. **Clarity & copy (`0–2`):** Plain labels, untruncated domain names, free of duplicate badges or noisy copy.
4. **States & edge cases (`0–2`):** Empty, loading, error, and confirmation states are handled cleanly.
5. **Mobile ergonomics at `360px` (`0–2`):** No horizontal overflow, cramped tap targets, or awkward wrapping/scrolling.

**UI — Visual & craft (`/10`)**
1. **Visual hierarchy & focal point (`0–2`):** Clear primary focus; secondary stats/strips stay quieter than the hero.
2. **Spacing, alignment & rhythm (`0–2`):** Stat cards and sections share one vertical rhythm, aligned baselines, and balanced density.
3. **Typography & readability (`0–2`):** Clear type scale, comfortable line height, scannable numeric/table alignment.
4. **Color, contrast & theme (`0–2`):** Clean Light/Dark contrast, restrained accents, readable surfaces.
5. **Component & data craft (`0–2`):** Shared repo components reused, `DESIGN.md` / `refine-ui` craft rules respected, chart tooltips show real context (period, share, delta), and no generic "AI slop" ornaments.

### UI hard score caps & calibration (anti-inflation)
Even if the 5-criterion sum is higher, apply the lowest triggered cap and state it explicitly:
- **Cap `≤ 4/10`:** Broken primary flow, unusable/overflowing `360px` mobile, failing text contrast, or clipped/overlapping core UI.
- **Cap `≤ 6/10`:** Functionally works, but feels cluttered/generic, buries primary actions, or violates `DESIGN.md` / repo consistency.
- **Calibration:** `6–7` = average working UI · `8` = clean & well-considered · `9` = sharp craft with zero verified defects · `10` = rare/exceptional (never chase `10/10`). Separate defects from optional taste advice.

## Compact comparison table (chat & PR description)
Omit unused lanes. Use `Not run` or `Incomplete (<reason>)` for missing rounds—never estimate post-fix scores.

```markdown
## Verdict review

Status: Ready · Rounds completed: 2/2

| Area | Reviewer | Round 1 (before fixes) | Round 2 (after fixes) | Change |
| :--- | :--- | :---: | :---: | :---: |
| Code | Reviewer A (reasoning) | 7/10 | 9/10 | +2 |
| UI (UX & flow) | Reviewer B (UX) | 6/10 | 8/10 | +2 |
| UI (Visual & craft) | Reviewer C (visual) | 7/10 | 9/10 | +2 |

- **UI sub-scores (latest):** UX `8/10` (Fit 2 · Actions 2 · Copy 2 · States 1 · Mobile 1) · Visual `9/10` (Hierarchy 2 · Rhythm 2 · Type 2 · Contrast 2 · Craft 1)
- **Fixed:** <brief summary of verified fixes>
- **Open:** <remaining issues, or none within reviewed scope>
- **Verification:** <checks + rendered routes/viewports; material gaps>
- **Reviewed state:** <commit SHAs or uncommitted snapshot; note if later edits made review stale>
```
