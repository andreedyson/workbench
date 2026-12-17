---
name: prisma-pg
description: >-
  Opinionated patterns for Prisma with PostgreSQL using prisma.config.ts and
  @prisma/adapter-pg: schema modeling, safe additive migrations, localhost-only
  reset guards, N+1 prevention, explicit select/DTO boundaries, and
  transactions. Use when editing prisma/schema.prisma, writing migrations,
  optimizing Prisma queries, or configuring database clients.
---

# Prisma + PostgreSQL

Keep PostgreSQL schemas clean, migrations safe for production rollouts, and Prisma queries fast, scoped, and leak-free.

## 1. Client & config hygiene (`prisma.config.ts` + `@prisma/adapter-pg`)
- Instantiate one shared singleton client using `@prisma/adapter-pg` (`PrismaPg` with `DATABASE_URL`) rather than creating `new PrismaClient()` per module or request.
- In `prisma.config.ts`, guard destructive CLI commands (`migrate reset`, `--force-reset`) so they throw immediately unless `DATABASE_URL` points to `localhost`, `127.0.0.1`, or `[::1]`. Production deploys use `prisma migrate deploy` only.
- Always regenerate the Prisma client (`prisma generate`) after schema changes and verify downstream TypeScript types compile.

## 2. Schema modeling & indexing
- Use clear, consistent naming (`@@map` / `@map` per repo convention), explicit foreign-key relations with deliberate `onDelete` behavior (`Restrict` for audited business records, `Cascade` only for strictly owned child rows).
- Add `@@index([...])` for every foreign key and recurring filter/sort/tenant-scope column combination—PostgreSQL does not auto-index foreign keys.
- Use `Decimal` (or integer minor units) for currency/financial figures—never `Float`. Store timestamps in UTC (`DateTime @default(now())`) and handle display timezone at the boundary.
- Enforce uniqueness invariants at the database level (`@@unique`) rather than relying solely on app-level `findFirst` checks that race under concurrency.

## 3. Safe migrations
- Prefer **additive, backward-compatible migrations** (add nullable column → backfill → enforce `NOT NULL` in a follow-up release) so old and new app versions can run safely during rollout.
- Never edit or delete an already-applied migration file. Never run `migrate reset`, `db push --force-reset`, or destructive drops against shared or production databases.
- Flag any locking DDL (non-null column without default on huge tables, dropping/renaming live columns, changing enum values) explicitly before running.

## 4. Query discipline, N+1 & DTO boundaries
- **Use explicit `select`** on reads that return to clients so password hashes, tokens, internal audit fields, or huge text blobs never leak accidentally.
- **Prevent N+1 queries:** Never call `prisma.*` inside a `for`/`map` loop. Batch with `in: ids`, `include`/`select`, or `groupBy` / `findMany` + `Map` lookup.
- **Pagination:** Always enforce a sensible default and upper cap on `take` (e.g., default 25, max 100) and run `findMany` + `count` with the exact same `where` clause (using `Promise.all` or `$transaction` when consistency matters).
- **Transactions:** Wrap multi-step state transitions in `prisma.$transaction(async (tx) => ...)` keeping the transaction short (never call external HTTP APIs or send emails inside an open DB transaction).
- **Scoping:** Include tenant/unit/owner predicates directly in `where` on reads and updates (`updateMany` / scoped lookup) rather than fetching by ID alone and checking later.

## 5. Verification
After schema or query changes: run `prisma validate`, check generated SQL in the migration file, regenerate types, and run workspace typecheck + affected service/API tests.
