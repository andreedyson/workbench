# Recurring Journey Regression Patterns

Pick only the rows relevant to the current changes. Always derive expected behavior from the project's actual requirements.

| Changed Behavior | What to Verify |
| :--- | :--- |
| **Create / Edit / Delete + Lists** | Save, confirm list/counts/filters/detail update immediately without hard refresh, then reload to confirm persistence. |
| **Multi-step forms & drafts** | Enter distinct values across steps, move back/forward, refresh if draft persistence is promised, confirm ownership and values survive. |
| **Submit / Retry / Async actions** | Test double-submit or retry; verify pending lock, single intended transition, and clean success/failure feedback (without triggering external notifications). |
| **Validation & API errors** | Trigger one field error and one server/non-field error; ensure user input is preserved and error messages are actionable without duplicate toasts. |
| **Cross-role handoffs** | Complete actor A's step, switch to actor B, confirm record visibility, status, allowed actions, and persisted fields. |
| **Cross-module data copy** | Use distinct source values; confirm fields/dates/attachments copy once, authoritative source stays clear, and editability rules hold. |
| **Filters, pagination & URL state** | Verify rows and total counts share identical filters, URL params persist if expected, and empty-data vs no-filter-match states are distinct. |
| **Shared helpers / components** | Check one existing caller outside the new screen so a shared fix does not regress unrelated pages. |
| **Dates, scores & state edges** | Compute expected values independently from business rules; test boundary dates, timezones, thresholds, or invalid state transitions. |
