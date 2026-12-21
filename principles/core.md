# Core Principles

Shared rules referenced across `workbench` skills. Keep every change grounded in these seven invariants.

1. **Read the repo before inventing.** Project instructions (`AGENTS.md`, `CLAUDE.md`, `DESIGN.md`) and adjacent sibling features outrank generic defaults. Reuse existing domain components, tokens, error envelopes, and helper patterns.
2. **Prove against the real artifact.** Typecheck and unit tests prove compilation and isolated logic—never claim end-to-end behavior, rendered UI quality, or production readiness without exercising the actual boundary. Disclose gaps plainly.
3. **States are not optional.** Every user-facing feature ships with truthful loading skeletons, empty states, inline error/retry paths, pending button locks, and confirmation dialogs for state-changing or destructive actions.
4. **Subtract before you add.** Remove dead fields, redundant wrappers, stacked banners, and unused abstractions rather than layering patches on top. Prefer the smallest clean diff that fully solves the problem.
5. **One focal point, calm surfaces.** Create hierarchy through real data, typography, spacing, and subtle surface contrast—never through card-in-card nesting, border-only flat boxes, glows, or competing accent strips.
6. **Never silently broaden or fake.** Separate report-only checks from edits, distinguish verified facts from assumptions, and never silently swap requirements, routes, or environments when blocked.
7. **Make repeat mistakes mechanical.** When a rule or review comment gets broken twice, convert it into a type, linter rule, or ratchet baseline test whose error names the exact fix—don't add more prose to `AGENTS.md`. Delete duplicate prose only after the check is live.
