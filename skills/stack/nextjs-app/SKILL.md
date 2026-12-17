---
name: nextjs-app
description: >-
  Opinionated patterns for Next.js App Router applications with React,
  TypeScript, and Tailwind CSS v4: Server vs Client Component boundaries,
  feature-sliced folders, route groups, loading/error boundaries, zero fetch
  waterfalls, theme parity, and env var hygiene. Use when building or
  refactoring Next.js pages, layouts, routes, or frontend architecture.
---

# Next.js App

Build fast, maintainable Next.js App Router frontends with clean Server/Client boundaries, zero request waterfalls, and crisp Tailwind v4 styling.

## 1. Check version & repo conventions first
- Inspect `package.json` for the installed Next.js and React versions. If the repo has version-specific guidance in `AGENTS.md` or `node_modules/next/dist/docs/` (e.g., async `params`/`searchParams`, `proxy.ts` vs `middleware.ts`), follow the installed version's real APIs instead of guessing from older Next.js versions.
- Mirror the repo's folder structure (typically `src/app/` for thin route entry points and `src/features/<feature>/{api,components,hooks,schemas}` for domain logic, plus `src/components/ui/` and `src/components/shared/`).

## 2. Server vs Client Component discipline
- Keep `page.tsx` and `layout.tsx` as **Server Components** by default; push `"use client"` down to the smallest interactive leaf or feature shell that actually needs hooks, browser APIs, or event handlers.
- Never mark an entire root layout or static marketing section `"use client"` just to wrap one interactive button or modal.
- Never import server-only modules, DB clients, or private env vars into `"use client"` files. Only `NEXT_PUBLIC_*` variables belong in client bundles.

## 3. Data fetching & zero waterfalls
- Avoid sequential `await` chains for independent fetches—start parallel work with `Promise.all`.
- Keep route entry points thin: delegate UI rendering to feature components and data calls to typed client/service helpers.
- Provide real route-level `loading.tsx`, `error.tsx` (with retry), and `not-found.tsx` boundaries where appropriate instead of blank flashes or uncaught runtime screens.
- Preserve URL search params for shareable list filters, active tabs, and pagination when appropriate so browser back/refresh restores the view.

## 4. Tailwind v4, theming & assets
- Use semantic tokens defined via `@theme inline` in `globals.css` (`bg-background`, `bg-card`, `bg-surface-subtle`, `text-muted-foreground`, `bg-success-soft`)—never hardcode scattered hex/raw palette colors that break Dark mode.
- Avoid hydration mismatches when reading theme, locale, dates, or `window` dimensions—mount theme-dependent values cleanly or rely on CSS variables + `.dark` class via `next-themes`.
- Use `next/image` with explicit dimensions (or `fill` inside a sized container) to avoid layout shift, and `next/link` for internal navigation.

## 5. Performance & verification
- Avoid unnecessary `useEffect` chains for derived state—compute derived values during render or memoize only genuinely expensive work.
- Dynamic-import heavy client-only widgets (rich-text editors, large chart bundles, PDF viewers) when they aren't needed on initial paint.
- Run targeted `tsc --noEmit` and `eslint` on touched workspaces; avoid running a full `next build` while a dev server is actively writing to `.next/` unless explicitly needed.
