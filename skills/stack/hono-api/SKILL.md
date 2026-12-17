---
name: hono-api
description: >-
  Opinionated patterns for building modular Hono APIs in TypeScript with
  @hono/node-server, @hono/zod-validator, Zod schemas, centralized error
  handling (AppError, HTTPException, Zod, Prisma), auth/RBAC middleware, and
  structured responses. Use when creating or refactoring Hono routes,
  middlewares, services, or API error handling.
---

# Hono API

Build predictable, strictly validated, modular Hono backends where routes stay thin, errors map cleanly to actionable HTTP responses, and authorization is never an afterthought.

## 1. Module layout & boundaries
Inspect the repo's existing `apps/api/src/` (or `src/`) structure first and mirror it. Standard modular layout:
- `modules/<domain>/routes/*.route.ts` — HTTP wiring: middleware, Zod validation, service call, JSON response. Keep routes thin; no raw business logic or complex Prisma queries inline.
- `modules/<domain>/services/*.service.ts` — Business rules, ownership/scope checks, DB transactions.
- `modules/<domain>/schemas/*.schema.ts` — Request param/query/body Zod schemas (or import shared DTO schemas from `packages/types`).
- `middlewares/` — Cross-cutting concerns: `requestId`, logging, `auth`, `featureFlag`, `rateLimit`, and global `onError`.
- `configs/env.ts` — Validate all env vars at startup with Zod; never scatter raw `process.env.*` across modules.

Respect the repo's ESM import conventions (e.g., `.js` extensions on relative TS imports when using `NodeNext`).

## 2. Validation & response envelope
- Validate every untrusted input (`json`, `query`, `param`) using `@hono/zod-validator` (or repo validator helper). Never trust `await c.req.json()` raw.
- Follow the repo's single canonical response envelope (commonly `{ message, data, pagination? }` for success and `{ message, errors?, requestId? }` for errors). Reuse shared helper builders rather than hand-rolling JSON shapes per route.
- Return accurate HTTP status codes: `200` read/update, `201` create, `400` validation, `401` unauthenticated, `403` forbidden, `404` missing/unscoped, `409` conflict.

## 3. Centralized error handling
Register one global `app.onError(errorHandler)` (see [references/patterns.md](references/patterns.md)) so routes never wrap every handler in repetitive `try/catch`:
- Map domain errors (`AppError` / `HTTPException`) to their exact status and structured details.
- Map `ZodError` to `400` with field-level `{ field, message, code }` details.
- Map known ORM/DB errors cleanly (`P2002` unique → `409`, `P2003` foreign key → `409`, `P2025` not found → `404`, `P2028` transaction timeout → `409`) instead of leaking `500 Internal Server Error`.
- Attach `requestId`, route pattern, and method when reporting unexpected errors to monitoring (e.g., `@sentry/hono`); return a safe client message without stack traces or SQL leaks.

## 4. Middleware order & authorization
1. Global order: `requestId` → monitoring/Sentry → structured request logger → CORS → maintenance/rate-limit → mounted routes → `onError` + `notFound`.
2. Mount auth, role/RBAC, and feature-flag middlewares explicitly at the route group—never rely on frontend menu hiding.
3. Enforce resource ownership and tenant/unit scoping inside services/queries, not only role checks at the middleware layer.
4. Keep public routes clearly separated from authenticated routes (distinct route modules or explicit prefixes).

## 5. Verification
Run targeted typecheck, lint, and relevant API tests for the touched module. Verify both valid requests and failure paths (validation error, unauthorized actor, missing record, conflict).
