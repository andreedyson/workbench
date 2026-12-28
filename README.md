# workbench

Opinionated, portable AI coding skills for **full-stack TypeScript**, **high-craft UI**, and **rigorous QA & release workflows**.

Designed to drop cleanly into any team's repository across **Claude Code**, **Codex**, **Cursor**, **Antigravity**, and **Pi**—with concise `SKILL.md` entrypoints (~35–70 lines each), progressive-disclosure `references/`, and zero hardcoded project specifics.

---

## Quick Start

Install the full kit or cherry-pick individual skills using the [Agent Skills CLI](https://github.com/vercel-labs/skills):

```bash
# Install all 21 skills globally
npx skills add andreedyson/workbench -g

# Or install only what you need
npx skills add andreedyson/workbench --skill refine-ui --skill layout-lab
npx skills add andreedyson/workbench --skill hono-api --skill prisma-pg --skill nextjs-app

# Or install into a single repository (for your team)
npx skills add andreedyson/workbench
```

### How Skills Adapt to Your Repo

Every skill reads your repository's own docs first (`AGENTS.md`, `CLAUDE.md`, `DESIGN.md`, `package.json`) and follows this precedence:

1. **Explicit user prompt**
2. **Project `DESIGN.md` / `AGENTS.md`**
3. **`workbench` skill defaults**

No repo paths, custom roles, or personal preferences are baked into public skills.

---

## Skill Catalog (21 Skills)

### Tech Stack (`skills/stack/`)

| Skill | What It Enforces |
| :--- | :--- |
| [`hono-api`](skills/stack/hono-api/SKILL.md) | Modular Hono routes/services, `@hono/zod-validator`, unified Zod + Prisma error mapping, explicit auth/RBAC middleware |
| [`prisma-pg`](skills/stack/prisma-pg/SKILL.md) | Prisma + PostgreSQL (`prisma.config.ts`, `@prisma/adapter-pg`), localhost-only reset guard, safe additive migrations, N+1 prevention |
| [`nextjs-app`](skills/stack/nextjs-app/SKILL.md) | Next.js App Router, Tailwind v4 tokens, Server vs Client Component boundaries, loading/error boundaries, zero waterfalls |
| [`tanstack-data-ui`](skills/stack/tanstack-data-ui/SKILL.md) | TanStack Query key factories & invalidation, server-side TanStack Table, React Hook Form + Zod forms, truthful states |
| [`monorepo-turbo`](skills/stack/monorepo-turbo/SKILL.md) | `pnpm` workspaces + Turborepo task graphs, shared `packages/types`, strict `apps -> packages` dependency direction |

### UI Craft (`skills/ui/`)

| Skill | What It Enforces |
| :--- | :--- |
| [`refine-ui`](skills/ui/refine-ui/SKILL.md) | Flagship UI design & polish skill: visual vitality (anti-slop + anti-flatness), built-in worst-case data stress-testing, and production SaaS/dashboard patterns |
| [`layout-lab`](skills/ui/layout-lab/SKILL.md) | Proposes 3–4 structurally distinct directions with interactive HTML switchers, optional parallel multi-agent mocks, and motion prototypes before editing app code |
| [`design-system`](skills/ui/design-system/SKILL.md) | Owns the full visual contract: lean `DESIGN.md`, Tailwind v4 light/dark tokens, dev-only component gallery (`CATALOG.md`), `REJECTED.md`, and `docs/design/benchmarks/` |

### Workflow, QA & Release (`skills/workflow/`)

| Skill | What It Enforces |
| :--- | :--- |
| [`bind-api`](skills/workflow/bind-api/SKILL.md) | Wires endpoints, route code, or sample JSON into typed hooks, confirm dialogs, toasts, cache invalidation, and full UI states |
| [`flow-check`](skills/workflow/flow-check/SKILL.md) | Verifies complete end-to-end user journeys across screens, roles, API handoffs, persistence, and reload |
| [`guard-check`](skills/workflow/guard-check/SKILL.md) | Focused RBAC, record ownership, tenant/org-unit scoping, and feature-flag boundary verification |
| [`preflight`](skills/workflow/preflight/SKILL.md) | Inspects release deltas for deployment prerequisites (builds, migrations, envs, workers, flags, smoke plan) and spec/UAT requirement coverage |
| [`try-guide`](skills/workflow/try-guide/SKILL.md) | Writes a scannable manual QA route (account, exact sidebar path, URL, action → expected visible result) |
| [`create-pr`](skills/workflow/create-pr/SKILL.md) | Creates or reformats PRs with reviewer-first English descriptions: TL;DR summary, behavioral changes, UI contact sheets / verdict tables, verification route, and truthful checks |
| [`land-pr`](skills/workflow/land-pr/SKILL.md) | Safe Git landing: fast-forward sync main (`pull`) or merge approved PR, sync default branch, and prune merged branches/worktrees |
| [`plain-feedback`](skills/workflow/plain-feedback/SKILL.md) | Short, plain-spoken feedback (~15-second scan) for general answers, planning, tradeoffs, and ad-hoc reviews (yields to specialized workflow skill formats) |
| [`handoff`](skills/workflow/handoff/SKILL.md) | Summarizes a long or paused thread and generates a single copy-paste prompt to continue cleanly in a new thread |
| [`verdict`](skills/workflow/verdict/SKILL.md) | Blunt `1–10` scored review using latest flagship models across Code and UI lanes (including worst-case stress & vitality), with 2-round default and budget-gated `verdict climb` for UI redesigns |
| [`make-it-a-rule`](skills/workflow/make-it-a-rule/SKILL.md) | Converts repeated bugs or `AGENTS.md` rules into lint rules, types, or ratchet baseline tests with exact replacement messages |
| [`trace-change`](skills/workflow/trace-change/SKILL.md) | Traces how code runs, why it is shaped that way (`git log`/decisions), and what a change could break beyond the diff before editing |
| [`triage`](skills/workflow/triage/SKILL.md) | Turns raw bug reports, screenshots, or chat messages into a structured summary, bucketed diagnosis, grounded plan, and plain-language reply draft |

---

## Example Prompts

| Goal | Prompt | Skill Triggered |
| :--- | :--- | :--- |
| Redesign a cluttered dashboard | *"Redesign this analytics page—it feels flat and has too much card-in-card"* | `refine-ui` |
| Explore layout directions first | *"Give me 3 interactive HTML layout options before editing code"* | `layout-lab` |
| Wire a new API endpoint | *"Wire `PATCH /invoices/:id/approve` with this JSON response into the frontend"* | `bind-api` |
| Check RBAC after permission changes | *"Run guard-check on the team billing routes for member vs admin"* | `guard-check` |
| Check deploy & UAT readiness | *"Run preflight against main (including spec coverage) before we deploy tonight"* | `preflight` |
| Open a clean, reviewable PR | *"Create a PR for this branch with a clear description"* | `create-pr` |
| Land an approved PR cleanly | *"Merge this PR to main, pull latest, and clean up merged branches"* | `land-pr` |
| Continue a long thread fresh | *"Wrap up this thread and give me a copy-paste prompt for a new thread"* | `handoff` |
| Score a UI/code change bluntly | *"Run verdict on this dashboard PR and score the UI out of 10"* | `verdict` |
| Triage a raw report or screenshot | *"Triage this user screenshot and message into a plan and reply draft"* | `triage` |

---

## Included Templates & Principles

- **[`principles/core.md`](principles/core.md)** — Seven shared engineering & UI invariants referenced across skills.
- **[`templates/DESIGN.md`](templates/DESIGN.md)** — Drop-in project `DESIGN.md` starter.
- **[`templates/tailwind-v4-tokens.css`](templates/tailwind-v4-tokens.css)** — Ready-to-use Tailwind v4 `@theme inline` OKLCH Light/Dark surface ladder + soft semantic status tokens.

---

## Local Authoring & Multi-Harness Sync

If you fork or clone `workbench` locally to maintain your own skills across multiple AI harnesses:

```bash
git clone https://github.com/andreedyson/workbench.git
cd workbench

# 1. Validate YAML frontmatter, line budgets, links, manifest parity, and leak guards
./scripts/validate.sh

# 2. Preview symlinks across ~/.agents/skills and installed harnesses
./scripts/sync.sh --dry-run

# 3. Apply symlinks (Claude, Codex, Antigravity, Pi)
./scripts/sync.sh
```

> **Private overlay support:** Any skills you place in a local `personal/` directory are gitignored by default so private workflows stay on your machine while `scripts/sync.sh` still links them into your local harnesses. Pass `--public-only` to skip `personal/`.

---

## Contributing

Contributions, tighter patterns, and bug fixes are welcome—see [CONTRIBUTING.md](CONTRIBUTING.md).

## License

[MIT](LICENSE) © Andre Edyson
