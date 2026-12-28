# Spec-Matrix Mode (UAT & Completeness Readiness)

Reconcile agreed requirements against actual code and verification evidence—including requirements **absent** from the current diff. *(Deployment prerequisites stay in the main release-delta pass.)*

## Establish the agreement
- Collect agreed requirements from user decisions, PRD/specs, ADRs, and project checklists.
- Split compound requirements into independently verifiable rows.
- Preserve explicit exclusions, deferred items, and unresolved business decisions—never invent requirements or report an unresolved decision as a bug.

## Track two independent dimensions per requirement

| Dimension | Allowed Values |
| :--- | :--- |
| **Implementation** | `Implemented` \| `Partial` \| `Missing` \| `Decision needed` \| `Deferred` |
| **Verification** | `Runtime verified` \| `Automated check only` \| `Source inspected` \| `Not verified` \| `Failed` |

Rules:
- State what an automated test actually covers (a unit/service test does not prove a browser flow; a mock mailer does not prove delivery).
- For `Partial` rows, state exactly what exists and what is missing.
- Never count `Deferred` or `Decision needed` items as `Implemented`.
- Compute expected dates, scores, or business rules independently of the implementation.

## Report format
1. **Verdict:** `Ready` | `Needs fixes` | `Incomplete` for the named milestone (implementation / UAT). *(Any material unverified requirement blocks an unqualified `Ready`.)*
2. **Requirement matrix:** Requirement | Implementation | Verification | Evidence (file/test/snapshot/actor/date).
3. **Priority gaps:** Ordered list separating **defects**, **missing verification**, **environment blockers**, and **open business decisions**.
4. **Scope & limits:** Branch/commit, environment, and what was not exercised.
