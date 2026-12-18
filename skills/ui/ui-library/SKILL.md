---
name: ui-library
description: >-
  Maintain a dev-only visual UI component showcase (like a mini shadcn/ui
  gallery) paired with an agent-readable CATALOG.md and REJECTED.md log. Keeps
  DESIGN.md lean, lets humans inspect approved patterns live in dev, and stops
  agents from repeating previously rejected redesigns. Trigger automatically
  whenever the user builds or redesigns any UI, mentions "ui library",
  "component library", "design system page", "katalog komponen", "referensi
  komponen", "lock komponen", "simpan pola UI", "jangan pakai desain ini
  lagi", "catat desain ditolak", "rejected UI", "cek komponen yang ada", or
  asks to see/add/update approved components.
---

# UI Library

Pair a **dev-only visual showcase** (for humans) with a **compact catalog + rejected-pattern log** (for AI agents). This keeps `DESIGN.md` focused on tokens and principles while giving agents copyable, approved code examples and hard guardrails against repeating rejected UI.

## Modes

1. **Setup (`init`)** — Scaffold the dev-only showcase route, `_examples/`, `CATALOG.md`, `REJECTED.md`, and a 1-line pointer in `AGENTS.md` / `CLAUDE.md`.
2. **Record (`lock` / `reject`)** — Add an approved component/pattern to `_examples/` + `CATALOG.md`, or log a rejected redesign into `REJECTED.md` with its replacement.
3. **Consult (before any UI work)** — Read `CATALOG.md` and `REJECTED.md` first, reuse approved patterns verbatim, and never re-propose anything in `REJECTED.md`.

## 1. Repository Structure

Adapt paths to the project's frontend root (e.g., `apps/web/src` or `src`):

```text
<frontend-src>/
├── app/(dev)/ui-library/           # Dev-only route (e.g. /ui-library or /dev/ui-library)
│   ├── page.tsx                    # Visual gallery: Light/Dark + 360px/Desktop preview + sidebar nav
│   └── _examples/                  # 1 file = 1 minimal, copy-ready approved pattern
│       └── <pattern>.example.tsx
└── features/ui-library/            # Agent-first index (fast to read, low token cost)
    ├── CATALOG.md                  # 1-row-per-component registry
    └── REJECTED.md                 # Previously rejected designs + why + approved replacement
```

### Production safety (mandatory)
- Guard the route with `if (process.env.NODE_ENV !== 'development') notFound()` (or the framework's equivalent dev-only guard).
- Never add the UI library route to production navigation menus or sitemaps.
- Keep example data static and fake—never query production APIs or databases from `/ui-library`.

## 2. Agent-Optimized Formats

### `CATALOG.md` (keep scannable, 1 row per approved component/pattern)

```markdown
# UI Library Catalog

Read this before creating or redesigning any UI. Reuse listed components and patterns before inventing new ones.

| Component / Pattern | Import | Use When | Example | Never Do |
| :--- | :--- | :--- | :--- | :--- |
| Filter Toolbar | `@/components/shared/data-table-filter` | 2+ filters on a list page | `_examples/filter.example.tsx` | Do not build custom inline filter bars |
```

### `REJECTED.md` (stop repeated bad redesigns)

Record only designs the user **explicitly rejected**—never guess preferences.

```markdown
# Rejected UI Patterns

Do not propose or implement any pattern below.

- **<Short pattern name>** — Rejected because <concrete reason>. **Use instead:** <approved component or pattern>.
```

## 3. Running Each Mode

### Mode A: Setup (`init`)
1. Inspect the repo's router, theme toggle, semantic tokens (`DESIGN.md` / `globals.css`), and shared `components/` directory first.
2. Create the dev-only `/ui-library` page using the project's **real** theme tokens and **real** shared components (include a Light/Dark toggle if the app has one, plus a Desktop / `360px` mobile width preview toggle).
3. Seed `CATALOG.md` with the repo's actual, existing shared primitives and `_examples/` with 3–5 core patterns.
4. Create `REJECTED.md` (empty or seeded only from explicitly documented anti-patterns in `DESIGN.md`).
5. Add a 1-line rule to `AGENTS.md` / `CLAUDE.md`: *"Before building or redesigning UI, read `CATALOG.md` and `REJECTED.md` first."*

### Mode B: Record (`lock` or `reject`)
- **Lock an approved pattern:** Create or update a minimal, copy-ready `_examples/<name>.example.tsx` (using real shared components, no business logic), wire it into `page.tsx`, and add 1 row to `CATALOG.md`.
- **Log a rejected design:** Append 1 bullet to `REJECTED.md` naming the rejected pattern, why it was rejected, and the approved alternative. Keep it to 1–2 lines so agents always read the full list.

### Mode C: Consult (before UI work)
1. Read `CATALOG.md` and `REJECTED.md` before proposing layouts or editing UI files.
2. When a matching pattern exists in `CATALOG.md`, open its `_examples/*.example.tsx` and follow its structure and props.
3. Cross-check your planned UI against `REJECTED.md`—if any part matches a rejected pattern, switch to the listed replacement before writing code.

## 4. Keep It Lean
- **Role boundary:** `DESIGN.md` owns tokens, typography, and hard rules; `ui-library` owns living component examples and the rejected-pattern log. Do not duplicate long prose between them.
- Keep each `_examples/*.example.tsx` under ~80 lines so an agent can read it in one glance.
- Verify the dev page passes the repo's typecheck and lint gates (respecting any design-guard tests).
