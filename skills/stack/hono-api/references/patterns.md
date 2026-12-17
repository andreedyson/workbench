# Hono Reference Patterns

Adapt names and envelope helpers to match the current repository.

## Thin route with `@hono/zod-validator`
```ts
import { Hono } from "hono";
import { zValidator } from "@hono/zod-validator";
import { createItemSchema } from "../schemas/item.schema.js";
import { createItem } from "../services/item.service.js";
import { authMiddleware, requireRole } from "../../../middlewares/auth.middleware.js";

const itemRoutes = new Hono();

itemRoutes.use("*", authMiddleware);

itemRoutes.post(
  "/",
  requireRole(["ADMIN", "MANAGER"]),
  zValidator("json", createItemSchema),
  async (c) => {
    const body = c.req.valid("json");
    const actor = c.get("user");
    const created = await createItem(actor, body);
    return c.json({ message: "Item created", data: created }, 201);
  },
);

export default itemRoutes;
```

## Global error mapping checklist (`onError`)
Handle errors in strict priority order:
1. Custom `AppError` → `err.statusCode` + structured payload.
2. Hono `HTTPException` → `err.status` + optional field errors / blockers from `err.cause`.
3. `ZodError` → `400` with `{ field, message, code }[]`.
4. Known Prisma errors:
   - `P2002` (unique constraint) → `409` with target field
   - `P2003` (foreign key constraint) → `409`
   - `P2025` (record not found) → `404`
   - `P2028` (transaction timeout) → `409`
5. Unknown errors → capture with `requestId` + route + method in logger/Sentry; return safe `500` payload containing `requestId` only.
