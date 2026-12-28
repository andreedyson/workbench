---
name: preflight
description: "Check release prerequisites, migrations, env vars, and spec/UAT readiness before shipping"
---

# Preflight

First, read applicable project `AGENTS.md` files if present. Follow their workflow and give the closest applicable instructions precedence over this skill.

Turn the real release delta into an honest readiness verdict and an ordered deployment procedure. **Report-only by default**—this check never authorizes deploying, migrating production, restarting services, or toggling production flags.

## Choose mode (or run both when asked)
- **Deploy prerequisites (default):** Inspect builds, migrations, env vars, workers, flags, and rollout steps below.
- **Spec / UAT coverage** (*"is this feature complete?"*, *"ready for UAT?"*, *"reconcile against PRD/spec"*): follow [references/spec-matrix.md](references/spec-matrix.md) to verify requirement coverage alongside or instead of deploy prerequisites. *(For live UX/bug walkthroughs, use `flow-check` + `verdict`.)*

## 1. Establish the exact release delta
- Read deployment docs, workspace manifests, build scripts, lockfile diffs, migration files, env validation, process definitions, and feature-flag configs.
- Pin the **target environment** and **release revision** against the currently deployed revision (or explicit baseline). Include uncommitted files only if intended for this release.
- If the deployed revision is unknown, disclose that and label any inferred comparison—never assume "last few commits" equals the full delta.

## 2. Inspect concrete prerequisites
Check every category affected by the delta:
- **Dependencies & builds:** Which workspaces the real root build compiles, lockfile/dependency changes, runtime versions, shared packages, generated clients/assets, and build-time env vars. *(A runtime-disabled app can still break installation or build.)*
- **Database:** Pending schema/data migrations, required backfills, generated ORM client updates, destructive DDL, and backward compatibility during rollout. Never recommend dev reset commands for production, and never assume app rollback reverts a migration.
- **Configuration & services:** Added/renamed env vars (build-time vs runtime, required vs optional), storage, mail, webhooks, callbacks, and public URL dependencies. Verify presence only via authorized access without printing secret values; otherwise mark `Unknown`.
- **Processes & jobs:** Which running services/workers need restart, new processes, cron/queue schedules, duplicate-job risk during rollout, and proxy/domain updates.
- **Feature flags:** Production default values and enforcement across pages, APIs, and background entry points. Distinguish building code, running it, and exposing the feature.

Do not run full builds, contact production services, or apply migrations merely to check readiness. Local checks and mocks never prove production delivery or permissions.

## 3. Build the ordered deployment procedure
Derive exact commands and working directories from repo scripts and ops docs. Order **install → generate/build → migrate/backfill → restart → smoke check** according to actual compatibility constraints. Flag when a backup, maintenance window, or irreversible step is required. If ops docs are missing, label proposed commands as assumptions instead of inventing server paths.

Include a bounded **post-deploy smoke check** (both enabled changes and disabled flags) and a realistic **recovery plan** matched to any schema/data changes.

## 4. Output
Lead with **`Ready` | `Blocked` | `Not verified`** for the revision and target environment, followed by:
1. **Blockers & unknowns** (separating confirmed blockers from missing access).
2. **Ordered deployment steps** (exact commands + execution locations).
3. **Post-deploy smoke check & recovery notes**.
4. **Evidence & limits** (what was inspected locally vs still unverified on target).
