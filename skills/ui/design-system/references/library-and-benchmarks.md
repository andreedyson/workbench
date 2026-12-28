# Component Gallery, Rejected Log & Visual Benchmarks

Reference for `design-system` Modes 2, 3, and 4.

## 1. Repository Structure

Adapt paths to the project's frontend root (e.g., `apps/web/src` or `src`):

```text
<frontend-src>/
├── app/(dev)/design-system/        # Dev-only route (e.g. /design-system or /ui-library)
│   ├── page.tsx                    # Visual gallery: Light/Dark + 360px/Desktop toggle
│   └── _examples/                  # 1 file = 1 minimal copy-ready primitive example (<= 80 lines)
│       └── <pattern>.example.tsx
└── features/design-system/         # Agent-first index (fast to read, low token cost)
    ├── CATALOG.md                  # 1-row-per-component registry
    └── REJECTED.md                 # Explicitly rejected designs + why + replacement
docs/design/
└── benchmarks/                     # 4–6 golden PNGs (Light/Dark × desktop/360px) + README index
```

## 2. Agent-Optimized Formats

### `CATALOG.md` (1 row per shared component/primitive)

Reuse listed primitives and behaviors before inventing new ones. Do **not** copy entire page layouts verbatim when a screen's task calls for a clearer composition.

```markdown
# Component Catalog

| Component / Primitive | Import | Use When | Example | Never Do |
| :--- | :--- | :--- | :--- | :--- |
| Filter Toolbar | `@/components/shared/data-table-filter` | 2+ filters on a list page | `_examples/filter.example.tsx` | Do not build custom inline filter bars |
```

### `REJECTED.md` (stop repeated bad redesigns)

Record only designs the user **explicitly rejected**—never guess preferences. Keep each bullet to 1–2 lines so agents always read the full list.

```markdown
# Rejected UI Patterns

Do not propose or implement any pattern below unless explicitly asked. Each bullet rules out only the named defect; **Use instead** is a known-good option, not the only allowed layout.

- **<Short pattern name>** — Rejected because <concrete reason>. **Use instead:** <approved primitive or direction>.
```

### Scoped rule recording (`remember`)

When saving a user preference or accepted decision directly into `DESIGN.md`:
- Record only explicit user decisions (never inferred tokens or advisory review scores).
- Write 1–3 crisp bullets naming the **scope** (`component`, `screen`, `feature`, or `project`), exact qualifiers (e.g., *"mobile only"*), and real component/token names.
- Replace superseded rules in place; never edit global skills or unrelated repos.

## 3. Visual Benchmark Pack (`docs/design/benchmarks/`)

Scoring or redesigning a screen in isolation causes grade inflation and timid flat layouts. Maintain a small, stable benchmark pack of **4–6 PNGs**:
- **2–3 internal gold screens:** screens in this repo the user genuinely loves (Desktop + `360px`, Light + Dark).
- **2–3 external craft anchors:** best-in-class product screens matching the app's tone and density (calm operational SaaS, clear focal hierarchy, purposeful color—not mismatched dark-mode marketing shots).

Include a brief `docs/design/benchmarks/README.md` listing each image and **one line on why it is the bar** (e.g., *"crisp 3-tier hierarchy, clear primary CTA contrast, calm table rhythm without card-in-card"*). Feed 1 internal + 1 external benchmark alongside `Before` and `Candidate` screenshots during `verdict climb` and major `refine-ui` passes.
