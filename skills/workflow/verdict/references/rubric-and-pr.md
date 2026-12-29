# Verdict Rubric, UI Checklist & PR Table

## Score rubric (internal judge calibration; never average away a blocker)

Score every criterion strictly as a whole integer — **`0`** (broken / sloppy), **`1`** (passable with friction), or **`2`** (sharp & intentional). Never use fractional sub-scores like `1.7` or `1.8`. Use the 5 criteria internally to calibrate the `/10` score, but **do not dump the `0–2` sub-score table into PRs or chat** — surface only the clean `/10` progression, real defects fixed, and any remaining minor notes.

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

## Human-friendly Verdict section (chat & PR description)

Omit unused lanes/columns. Use `Not run` or `Incomplete (<reason>)` for missing rounds—never estimate post-fix scores.
- **Show the full score journey** (`Before` → `Round 1` → every intermediate round → `Final confirm` against the target/reference bar) in one clean table with a short plain-English note on what changed in each round.
- **No slash-pair delta soup** (`−0.3 / −0.2`), **no `0–2` sub-score tables**, and **no multi-paragraph reviewer narration**.
- Tuck per-model scores and verification details inside a collapsed `<details>` block so the main PR stays effortless to scan.

### Standard 2-round table (`verdict`)
```markdown
## Verdict review

**Ready** — Passed across Flagship A, B & C with 0 blockers.

| Stage | Code | UX | Visual | What changed |
| :--- | :---: | :---: | :---: | :--- |
| Round 1 (initial) | 7/10 | 6/10 | 7/10 | Baseline review findings |
| Round 2 (after fixes) | 9/10 | 8/10 | 9/10 | Fixed RBAC guard, mobile wrapping, dark-mode contrast |

<details>
<summary>AI review details (models &amp; notes)</summary>

- **Reviewers:** Code: Flagship A · UX: Flagship B · Visual: Flagship C
- **Fixed:** <brief list of verified fixes>
- **Open (non-blocking):** <remaining minor notes, or none>
- **Verification:** <checks + rendered routes/viewports; material gaps>
- **Reviewed state:** <commit SHAs or uncommitted snapshot>

</details>
```

### Benchmarked UI climb (`verdict climb` & `verdict mini`)
Report one clean overall score per round (average of UX & Visual, or the lower of the two when a blocker cap applies) so the progression from `Before` to `Final` is scannable in 5 seconds, and list per-model UX / Visual scores inside `<details>` (for `verdict mini`, this is just the 1 outside judge and 1–2 rounds):

```markdown
## Verdict review

**Ready for taste check** — Major upgrade over Before, matches reference bar (`~8.7/10`), 0 blockers across Gemini, GPT & Claude.

| Stage | Score (out of 10) | What changed |
| :--- | :---: | :--- |
| Before (original) | 6.5 | Baseline before redesign |
| Round 1 (first redesign) | 8.0 | New summary layout, clearer hierarchy, fixed 360px overflow |
| Round 2 | 8.7 | Tightened spacing, clearer action labels, fixed contrast |
| Final confirm (3 models) | 8.8 *(Target: ~8.7)* | Confirmed by Gemini, GPT & Claude — 0 blockers |

<details>
<summary>AI review details (per-model scores &amp; notes)</summary>

| Reviewer | Before (UX / Visual) | Final (UX / Visual) | Reference bar |
| :--- | :---: | :---: | :---: |
| Gemini 4 Neon (high) | 6.5 / 6.5 | 8.7 / 8.8 | 9.0 |
| GPT-6.3 Astra (medium) | 7.0 / 7.5 | 9.0 / 8.9 | 9.5 |
| Claude Opus 5.6 (medium) | 6.5 / 6.5 | 8.5 / 8.5 | 8.6 |

- **Known leftovers (non-blocking):** <1-line plain English items, or none>
- **Verification:** Desktop + 360px, Light/Dark, worst-case text & counts passed; reviewers judged screenshots (no live click-through).

</details>
```
