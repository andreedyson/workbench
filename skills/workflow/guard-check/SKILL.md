---
name: guard-check
description: >-
  Verify a feature's authorization boundaries across roles, organizational
  units, record ownership, temporary grants, and feature flags. Use when
  checking who can view or mutate a feature, cross-tenant or cross-unit access,
  or RBAC after permission changes. Focused access check, not a full security
  audit.
---

# Guard Check

Confirm that authorized actors succeed and unauthorized actors cannot read protected data or cause side effects. Standalone checks are **report-only**; only edit when fixes are already authorized.

## 1. Derive the policy from the repo
- Read the project's permission definitions, route/middleware guards, service-level scope filters, feature-flag config, and business docs for the target feature.
- Use exact role, scope, and tenant/unit names defined by the codebase. Never invent roles or infer permissions from UI labels or sidebar visibility.
- Build a compact **Actor × Operation × Resource Scope** matrix with expected `Allow / Deny` and its policy source. Focus on boundaries affected by the change rather than a Cartesian product of every role.
- Watch for subtle policy distinctions: authentication vs authorization, context/assignment vs permission grant, record ownership, active date windows, and feature-flag gating.
- If written policy and code disagree, report the mismatch. If the intended rule is undocumented, mark `Decision needed` instead of assuming current behavior is right.

## 2. Exercise the boundary
Trace **UI visibility → direct URL navigation → API middleware → resource lookup → query scoping**. Hiding a button is never enforcement. Always include at least one **positive control** so a broken setup denying everyone cannot look secure.

Select relevant negative cases from the actual policy:
- Another user's record or another tenant/unit's record ID (both reads and mutations).
- Alternate read paths exposing the same data: list, detail, search, aggregate counts, exports, and file downloads.
- Missing, expired, revoked, or future-dated grants/assignments (checking the project's timezone and inclusive/exclusive date rules).
- Disabled feature flags across pages, API endpoints, and scheduled/background entry points (using existing config—never toggling production).

When local/test accounts are available, test through the real route and middleware:
- **Denied mutations:** verify expected denial status (`401`/`403`/`404` per project convention) *and* confirm zero persisted DB changes or side effects.
- **Denied reads:** inspect response bodies for leaked fields, counts, or overly revealing error messages.
- An isolated mocked unit test verifies policy logic only—not end-to-end route enforcement.
- Never print tokens, session cookies, passwords, or sensitive user PII. If runtime access is unavailable, source-trace the boundary and mark it untested.

## 3. Findings & output
Report each finding with: actor, operation/scope, expected vs observed result, impact, and evidence location (distinguishing reproduced bypasses from source-based concerns). If fixes are authorized, recheck the affected denial, its positive control, and adjacent scopes.

Lead with **`Passed` | `Failed` | `Partially verified`**, followed by:
1. Compact expected-vs-actual matrix with evidence.
2. Revision/snapshot, environment, and policy source.
3. Unchecked boundaries named explicitly. *(Source-only inspection never gets a runtime `Passed`.)*
