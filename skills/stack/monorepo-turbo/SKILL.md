---
name: monorepo-turbo
description: >-
  Opinionated patterns for pnpm workspaces and Turborepo TypeScript monorepos:
  apps/* and packages/* boundaries, shared Zod/DTO contracts in
  packages/types, strict workspace dependencies, turbo.json task graphs, and
  env hygiene. Use when structuring workspaces, sharing types across apps,
  debugging Turbo caching/builds, or adding packages.
---

# Monorepo + Turborepo

Keep `pnpm` + Turborepo monorepos fast, cleanly layered, and free of circular dependencies, stale builds, or leaked environment variables.

## 1. Workspace layout & dependency direction
Standard layout:
- `apps/*` — Deployable apps (`apps/api`, `apps/web`, optional portals/workers). Apps **never** import directly from another app's source files.
- `packages/*` — Internal shared libraries (`packages/types`, `packages/config-typescript`, `packages/ui`, etc.).

Strict dependency rule: **apps → packages only** (never package → app, never app → app, never circular package ↔ package). Reference internal packages via `"workspace:*"` in `package.json`.

## 2. Shared contracts (`packages/types`)
- Put cross-app API DTOs, Zod validation schemas, enums, and feature-flag constants in `packages/types` so backend and frontend stay locked to one source of truth.
- Keep `packages/types` **runtime-light**: zero Prisma client imports, zero React/DOM imports, zero Node-only APIs (`fs`, `crypto` server helpers).
- Export explicit entrypoints via `package.json` `exports` (and proper `types` paths) rather than deep relative imports (`../../packages/types/src/...`).

## 3. `turbo.json` & task discipline
- Enforce topological ordering where downstream apps depend on upstream builds/checks:
  - `build`: `"dependsOn": ["^build"]` with exact `outputs` (e.g., `dist/**`, `.next/**`, excluding `.next/cache/**` and `.next/dev/**`).
  - `typecheck`: `"dependsOn": ["^typecheck"]` (or `"^build"` if emitting `.d.ts`).
  - `dev`: `"cache": false`, `"persistent": true`.
- Declare root config files that affect all packages under `globalDependencies` (e.g., shared ESLint/TS configs) and build-affecting env vars under task `env` so Turbo never serves a stale cached build.
- Scope local verification to what changed (`pnpm --filter <app> typecheck`, `pnpm turbo run lint --filter=...[HEAD~1]`) rather than rebuilding every untouched app on small edits.

## 4. `pnpm` lockfile & env hygiene
- Always install dependencies in the exact workspace that uses them (`pnpm --filter <pkg> add <dep>`); avoid hoisting phantom dependencies from root `package.json`.
- Keep one root `pnpm-lock.yaml`; never mix `package-lock.json` or `yarn.lock` into the same monorepo.
- Keep each app's `.env.example` up to date and validated at startup; never assume root `.env` variables are automatically picked up by every workspace build unless explicitly wired.

## 5. Verification
After changing workspace manifests, shared packages, or `turbo.json`: run `pnpm install --frozen-lockfile` (or confirm clean lockfile update), run `typecheck` across dependent workspaces (`--filter ...<changed-pkg>`), and verify zero circular dependency or missing export errors.
