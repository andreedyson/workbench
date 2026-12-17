---
name: bind-api
description: >-
  Wire a backend endpoint, route handler, or sample JSON response into typed
  frontend API clients, query/mutation hooks, and complete UI with loading
  skeletons, empty/error states, confirmation dialogs, toasts, and cache
  invalidation. Use when integrating new or updated backend endpoints, syncing
  frontend types with API changes, or assessing whether a UI feature needs
  backend changes.
---

# Bind API

Turn a pasted endpoint (`METHOD /path`), backend route/controller, or sample JSON payload into working, strictly typed frontend integration with complete states on the first pass.

## 1. Answer-only mode
If the user is asking a question (e.g., *"is this wired already?"*, *"does this need a backend change?"*), investigate and answer—do not edit files. When assessing backend needs, report what the current endpoint returns, what is missing, and the smallest backend change required.

## 2. Match the repository's data layer
1. Read `AGENTS.md` / `CLAUDE.md` and inspect one neighboring feature in the repo to mirror its file layout, naming, and hook style.
2. Identify the active client pattern:
   - **Next.js + TanStack Query + Axios** → read [references/next-react-query.md](references/next-react-query.md).
   - **Next.js Server Actions / fetch / other client** → follow the repo's established convention and toast helper.
3. Respect the repo's toast/interceptor split (e.g., silent client for `GET` reads vs toast-enabled client for `POST/PUT/PATCH/DELETE` mutations). Never stack duplicate manual `toast.error` calls on top of a global error interceptor.

## 3. Pin down the exact contract
Before writing code, confirm: method, full path, path/query params, request body, response envelope, pagination shape, error statuses, and permission/status flags.
- **Treat user-supplied paths and methods as authoritative.** Never guess or rename an endpoint. If a local backend app exists in the monorepo (`apps/api`, `server/`), verify against the real route code rather than guessing.
- **Derive types strictly from real schemas/JSON.** Mark `null` fields nullable; never invent undocumented fields. If backend route code and a pasted JSON sample disagree, trust the code and call out the mismatch.
- Reuse the repo's shared response envelope type (e.g., `APIResponse<T>`) instead of redefining it.
- When the backend removes or renames a field, remove every stale reference and run the typechecker.

## 4. Wire reads, mutations & cache refresh
- **Reads (`GET`):** Hierarchical query keys (`[feature, scope, ...params]`) including filter/pagination params; gate dependent queries with `enabled`.
- **Mutations (`POST/PUT/PATCH/DELETE`):** Use the repo's mutation client so backend success/error messages surface cleanly. If a `404` represents a normal empty state (e.g., "not generated yet"), bypass the global error toast cleanly with a brief comment explaining why.
- **Invalidate every affected view:** After any mutation, invalidate list, detail, and summary/count query keys. A stale list after saving is a bug.
- Close dialogs and reset forms inside `onSuccess`; bind button disabled/loading state to `isPending`.

## 5. Complete the UI states & forms
Apply the project's `DESIGN.md` (or active UI craft skill) for layout and styling. Functionally, every bound screen must include:
- **Loading:** Content-shaped skeletons and real pending button locks (never fake timers).
- **Empty & Error:** Shared empty state with truthful copy; inline error/retry state when page data fails to load.
- **Confirm dialogs:** Required for destructive or state-changing actions (delete, close, publish, reset, approve). Explain exact impact, stay open while pending, close on success.
- **Permission & status gating:** Gate actions using response permission flags or record statuses; explain disabled states when non-obvious.
- **Human presentation:** Never render raw IDs—resolve to names. Map enum/status codes in one central `Record<Status, { label, variant }>`. Format dates and currency per the app's locale; send wire formats expected by the backend (e.g., `YYYY-MM-DD`).
- **Forms:** Mirror backend validation with `react-hook-form` + `zod` (or repo standard) so errors show inline before the request fires.

## 6. Verify & report
Run targeted typecheck and lint for the touched app/workspace. Fix any errors introduced. Report concisely: endpoints wired, files touched, how to test, and any backend gaps or contract mismatches found.
