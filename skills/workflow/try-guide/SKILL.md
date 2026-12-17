---
name: try-guide
description: >-
  Write a scannable manual test guide for trying a change in the running app:
  which account to log in with, exact sidebar/menu path to click, URL to open,
  actions to take, and expected visible results. Use after shipping a visible
  change or when asked how to test a feature, which account to use, or what to
  check.
---

# Try Guide

Give the user a route through the running app they can follow in seconds without reading code: **log in → click → do → verify**.

Match the user's language (keep standard English technical terms natural). Copy visible menu labels, button labels, tab names, and toast text **exactly as rendered in the UI**, in **bold**.

## 1. Pick the right size
- **Full format:** New page/menu/workflow, multi-role handoff, RBAC/permission change, or changes needing migration/reseed/env/flag setup.
- **Short format (1–3 lines):** Styling, copy, layout, or single-component fix on one page.
- **No UI surface:** Backend-only internals, tooling, docs, or tests → 1 line stating so + how to observe the effect (endpoint, log, or script).

Default to the short format when unsure—long recaps for tiny fixes add noise.

## 2. Gather real facts from the repo (never guess)
1. Check `AGENTS.md` / `CLAUDE.md` first for documented demo accounts, password env vars, navigation configs, and feature flags.
2. Otherwise inspect seed scripts/test-account docs for accounts, navigation config for exact role-visible menu labels, router/`app/` for exact URLs, and changed components for buttons, tabs, and toasts.
3. **Account hygiene:** Name role + username only; reference the env var or doc holding the password. **Never open `.env` files or print passwords.**
4. **Navigation accuracy:** Write sidebar paths as **Section › Group › Menu** and verify that the named role actually sees that menu entry.
5. Never invent usernames or routes. If a detail cannot be confirmed, mark it **(unverified)**.

## 3. Full format
Omit any section that would be empty:

```markdown
## Try It Now

**Prep**
- [ ] Run migration `<name>` / restart dev server / reseed demo data *(only list steps still needed)*
- Feature flag: `FLAG_NAME` (dev-only)

| # | Account | Page | Sidebar Path |
| :--- | :--- | :--- | :--- |
| 1 | `<username>` · <Role> | <Page Name> | **Section › Group › Menu** |

### 1 · <Role> — <goal>
Login `<username>` (password: `<ENV_VAR_OR_DOC>`) → open `/path/to/page`

1. Click **Primary Action**, fill required fields, click **Save**.
   → Toast **Saved successfully**; new row appears with status **Draft**.

**Quick extra checks**
- [ ] Light/Dark mode and `360px` mobile width
- [ ] Unauthorized role cannot view or trigger this action
```

Rules:
- Group by account (one `###` per login, ordered by workflow) so the user logs in once per role.
- Every step pairs one action with an observable result starting with `→`. Put riskiest/newest behavior first; keep total steps around 8–15.
- Describe what the user sees (**Filter**, slide-over panel)—never internal React component names (`DataTableFilterTrigger`, `FormSheet`).

## 4. Short format
```markdown
**Check at:** `<username>` → **Section › Group › Page** (`/exact/route`) — verify <one clear observable outcome>.
```

## 5. Do not
- Do not run browsers, migrations, or seeds solely to write this guide; only report actions actually executed.
- Do not prefix usernames with `@`.
