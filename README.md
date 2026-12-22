# workbench

Opinionated, portable AI coding skills for **full-stack TypeScript**, **high-craft UI**, and **rigorous QA & release workflows**.

Designed to drop cleanly into any team's repository across **Claude Code**, **Codex**, **Cursor**, **Antigravity**, and **Pi**—with concise `SKILL.md` entrypoints (~35–70 lines each), progressive-disclosure `references/`, and zero hardcoded project specifics.

---

## Quick Start

Install the full kit or cherry-pick individual skills using the [Agent Skills CLI](https://github.com/vercel-labs/skills):

```bash
# Install all 24 skills globally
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

## Skill Catalog (24 Skills)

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
| [`refine-ui`](skills/ui/refine-ui/SKILL.md) | Flagship UI design & redesign skill: studio-level art direction, 2-pass anti-template critique, strict anti-slop ban list, and production SaaS/dashboard patterns |
| [`layout-lab`](skills/ui/layout-lab/SKILL.md) | Generates 3–4 structurally distinct, interactive HTML mockups (Light/Dark + `360px` mobile toggle) before touching app code |
| [`design-memory`](skills/ui/design-memory/SKILL.md) | Records accepted UI decisions as durable, scoped rules inside the repo's `DESIGN.md` |
| [`design-system`](skills/ui/design-system/SKILL.md) | Bootstraps and standardizes a repo's `DESIGN.md` and Tailwind v4 semantic light/dark surface ladder |
| [`ui-library`](skills/ui/ui-library/SKILL.md) | Dev-only visual component showcase paired with agent-readable `CATALOG.md` and `REJECTED.md` to stop repeated rejected redesigns |

### Workflow, QA & Release (`skills/workflow/`)

| Skill | What It Enforces |
| :--- | :--- |
| [`bind-api`](skills/workflow/bind-api/SKILL.md) | Wires endpoints, route code, or sample JSON into typed hooks, confirm dialogs, toasts, cache invalidation, and full UI states |
| [`flow-check`](skills/workflow/flow-check/SKILL.md) | Verifies complete end-to-end user journeys across screens, roles, API handoffs, persistence, and reload |
| [`guard-check`](skills/workflow/guard-check/SKILL.md) | Focused RBAC, record ownership, tenant/org-unit scoping, and feature-flag boundary verification |
| [`ship-check`](skills/workflow/ship-check/SKILL.md) | Pre-ship readiness with two modes: plain-language *User-Lens UX/Bug Audit* & *Spec/UAT Matrix* |
| [`preflight`](skills/workflow/preflight/SKILL.md) | Inspects release deltas for deployment prerequisites: builds, lockfiles, migrations, envs, workers, flags, and smoke plan |
| [`try-guide`](skills/workflow/try-guide/SKILL.md) | Writes a scannable manual QA route (account, exact sidebar path, URL, action → expected visible result) |
| [`create-pr`](skills/workflow/create-pr/SKILL.md) | Creates or reformats PRs with reviewer-first English descriptions: TL;DR summary, behavioral changes without diff noise, verification route, and truthful checks |
| [`land-pr`](skills/workflow/land-pr/SKILL.md) | Safe Git landing: fast-forward sync main (`pull`) or merge approved PR, sync default branch, and prune merged branches/worktrees |
| [`plain-feedback`](skills/workflow/plain-feedback/SKILL.md) | Short, plain-spoken feature feedback (~15-second scan) for planning, tradeoffs, reviews, and post-implementation summaries |
| [`handoff`](skills/workflow/handoff/SKILL.md) | Summarizes a long or paused thread and generates a single copy-paste prompt to continue cleanly in a new thread |
| [`verdict`](skills/workflow/verdict/SKILL.md) | Blunt, evidence-based `1–10` scored review across Code, UI UX/flow, and UI Visual/craft lanes with `5 × (0–2)` UI sub-scores, hard score caps, and a 2-round ceiling |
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
| Audit an unreleased feature | *"Run ship-check as a real user on the new onboarding flow"* | `ship-check` |
| Check deploy requirements | *"Run preflight against main before we deploy tonight"* | `preflight` |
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
