# Verdict Rubric, UI Checklist & PR Table

## Score rubric (keep Code and UI scores separate; never average away a blocker)

Score every criterion **`0`** (broken / sloppy), **`1`** (passable with friction), or **`2`** (sharp & intentional), then report the breakdown inline (e.g., `8/10 (Correct 2 · Safety 2 · Contracts 2 · Simple 1 · Proof 1)`).

### Code lane (`/10` = sum of 5 criteria × `0–2`, minus any hard cap)
1. **Correctness (`0–2`):** Solves the stated requirement with real edge cases handled (empty, null, boundary, concurrency).
2. **Safety & RBAC (`0–2`):** Auth, permissions, ownership/unit scoping, validation, and data-loss guards are enforced server-side.
3. **Contracts & types (`0–2`):** Shared types, API error envelopes, migrations, and module boundaries stay clean without `any` or silent drift.
4. **Simplicity (`0–2`):** Minimal diff that matches repo patterns—no dead code, speculative wrappers, or silent fallbacks hiding errors.
5. **Proof & tests (`0–2`):** Changed behavior is verified by focused tests/checks (failing-first when fixing bugs), and gaps are stated plainly.

**Code hard score caps:**
- **Cap `≤ 4/10`:** Security/RBAC bypass, data-loss or unsafe migration risk, or broken core domain invariant.
- **Cap `≤ 6/10`:** Silent fallback masking failures, unverified risky logic, or dead/speculative bloat.
- If a finding repeats a repo rule or invariant, call it out as a candidate for `make-it-a-rule` instead of only patching one line.

### UI — UX & flow (`/10` = sum of 5 criteria × `0–2`, minus any hard cap)
1. **Mental model, layout fit & muscle memory (`0–2`):** Layout archetype matches the page's job (full-width list for index pages, scannable rows for small monitoring lists, action-first queues for ops); preserves familiar navigation, terminology, and daily workflows for existing users without narrowing brand/login copy to a subset of modules.
2. **Action discoverability (`0–2`):** Primary CTA and everyday actions sit beside the row/status they affect, not buried in overflow menus.
3. **Clarity, copy & worst-case text (`0–2`):** Plain labels, untruncated primary names, free of duplicate badges or noisy copy; holds up with realistic worst-case data (long multi-word names, unbreakable emails, 1-letter names, missing optional fields, `0`/`1`/`1,000+` counts).
4. **States, edge cases & keyboard (`0–2`):** Empty, loading, error, pending-lock, and confirmation states work cleanly; primary flow works keyboard-only with visible focus rings and Escape/focus return on dialogs.
5. **Mobile ergonomics at `360px` & `200%` zoom (`0–2`):** Zero horizontal page overflow, proper `min-w-0`/`shrink-0` wrapping, reachable tap targets (`44px`), and intact layout at `200%` zoom.

### UI — Visual & craft (`/10` = sum of 5 criteria × `0–2`, minus any hard cap)
1. **Visual hierarchy, focal point & vitality (`0–2`):** Clear primary focus with purposeful visual contrast and life (not drained into timid washed-out grayscale); secondary stats/strips stay quieter than the hero.
2. **Spacing, alignment & rhythm (`0–2`):** Stat cards and sections share one vertical rhythm, aligned baselines, and balanced density.
3. **Typography & readability (`0–2`):** Clear type scale, comfortable line height, scannable `tabular-nums` alignment, and zero clipped descenders or two-line wrapped compact controls.
4. **Color, contrast & theme parity (`0–2`):** Crisp Light/Dark surface separation off the canvas, restrained brand + semantic color contrast, unmistakable primary CTA contrast.
5. **Component, motion & data craft (`0–2`):** Shared repo primitives reused without cloning rigid layouts, `DESIGN.md` / `refine-ui` craft respected, chart tooltips show real context (period, share, delta), crisp restrained transitions, and zero AI-slop ornaments.

### UI hard score caps & calibration (anti-inflation)
Even if the 5-criterion sum is higher, apply the lowest triggered cap and state it explicitly:
- **Cap `≤ 4/10`:** Broken primary flow, unusable/overflowing `360px` mobile, failing text contrast, clipped/overlapping core UI, or catastrophic worst-case data break (unreachable action menu, broken layout).
- **Cap `≤ 6/10`:** Functionally works, but feels cluttered/generic or timidly flat/washed-out, buries primary actions, or violates `DESIGN.md` / `REJECTED.md`.
- **Calibration:** `6–7` = average working UI · `8` = clean & well-considered · `9` = sharp craft matching/beating repo benchmarks with zero verified defects · `10` = rare/exceptional. Separate defects from optional taste advice.

## Compact comparison tables (chat & PR description)

Omit unused lanes. Use `Not run` or `Incomplete (<reason>)` for missing rounds—never estimate post-fix scores. On follow-up rounds, cite the exact `file:line`, test, or screenshot behind any raised sub-score.

### Standard 2-round table
```markdown
## Verdict review

Status: Ready · Rounds completed: 2/2

| Area | Reviewer | Round 1 (before fixes) | Round 2 (after fixes) | Change |
| :--- | :--- | :---: | :---: | :---: |
| Code | Flagship A | 7/10 | 9/10 | +2 |
| UI (UX & flow) | Flagship B | 6/10 | 8/10 | +2 |
| UI (Visual & craft) | Flagship C | 7/10 | 9/10 | +2 |

- **Sub-scores (latest):** Code `9/10` (Correct 2 · Safety 2 · Contracts 2 · Simple 1 · Proof 2) · UX `8/10` (Fit 2 · Actions 2 · Copy/Worst-case 2 · States/A11y 1 · Mobile 1) · Visual `9/10` (Hierarchy/Vitality 2 · Rhythm 2 · Type 2 · Contrast 2 · Craft 1)
- **Fixed:** <brief summary of verified fixes>
- **Open:** <remaining issues, or none within reviewed scope>
- **Verification:** <checks + rendered routes/viewports; material gaps>
- **Reviewed state:** <commit SHAs or uncommitted snapshot>
```

### Benchmarked `verdict climb` table
```markdown
## Verdict review (UI climb)

Status: Taste check · Primary rounds: 3/4 · Cross-provider confirm: 1/1

| Reviewer | Before | Candidate (latest) | Benchmark Anchor | Delta vs Before |
| :--- | :---: | :---: | :---: | :---: |
| Primary vision judge (Flagship A) | 6.5/10 | 8.8/10 | 8.7/10 | +2.3 |
| Cross-provider confirm (Flagship B) | 6.4/10 | 8.6/10 | 8.6/10 | +2.2 |

- **Sub-scores (confirm):** UX `9/10` · Visual `8.5/10` · Worst-case stress: passed (`360px`, long names, `0`/`1`/`1,000+`, Light/Dark)
- **Annotated comparison sheet:** `<path/to/wave-annotated.png>` (numbered pins, circles, and arrows paired with per-screen legend)
- **Top visual upgrades:** <3 tight bullets comparing Before → After>
- **Next:** Review the annotated Before | After | Benchmark sheet and confirm ship or 1-line taste steer.
```
