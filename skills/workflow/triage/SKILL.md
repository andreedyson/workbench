---
name: triage
description: "Triage raw bug reports, screenshots, or user messages into a grounded plan and reply"
---

# Triage

First, read applicable project `AGENTS.md` files if present. Follow their workflow and give the closest applicable instructions precedence over this skill.

Read-only by default. **Do not edit source code, run migrations, or modify data** until the user approves a next step.

Use this when given a raw, messy report from any channel (chat group, email, DM, ticket, review, or a screenshot with a short note).

## 1. Extract the report
Read the message and any attached screenshot carefully. List only what is visible or stated:
- **Reporter & context:** role, group/org unit, device/viewport, and app or environment (if visible)
- **Screen / action:** page title, route, button, or flow involved
- **Observed vs. expected:** what happened vs. what the reporter thinks should happen
- **Missing info:** list anything crucial that cannot be confirmed (max 2 items; never guess)

## 2. Check the repo (read-only)
If a codebase is open, inspect the relevant route, component, validator, service, permission check, or feature flag before classifying. Read `DESIGN.md` / `DESIGN_SYSTEM.md` when the report is about UI.
- Note exact `file:line` references for what you checked.
- State the highest confidence reached: `confirmed`, `plausible`, or `unverified` (no repo open or cannot reproduce statically).

## 3. Classify into one bucket
Pick the primary bucket so the response matches the real cause:
- **Not a bug** — expected behavior, user error, wrong account/role, config, or date/filter mismatch
- **Bug** — real defect in logic, state, API contract, or data handling
- **UX friction / polish** — works correctly, but confusing, cramped, misleading, or ugly → route to `refine-ui`
- **Redesign needed** — structural layout or workflow issue → route to `layout-lab`
- **Needs decision** — policy, product rule, or stakeholder choice required before changing code

## 4. Output (keep scannable)
Write your summary in the user's language, and the draft reply in **the reporter's language** (polite, plain, zero jargon):
- **Summary:** 2–4 tight bullets (who, where, observed vs. expected, screenshot clues)
- **Verdict:** bucket + confidence (`confirmed` / `plausible` / `unverified`) + 1–2 line root cause or suspicion (`file:line` if checked)
- **Proposed next step:** either a short 3–5 bullet plan (with files & checks), a ready-to-paste prompt for a fresh thread, or *"no code change needed"*
- **Reply draft:** 1–3 sentences ready to send back to the reporter (either explaining the issue/workaround or asking the 1–2 missing questions)

## 5. Optional: Log to Notion (only when asked & connected)
Stay read-only by default. Only when the user asks to log the finding (or confirms after you offer):
- **If no Notion tool/MCP is connected, skip silently** (or mention in one line that Notion isn't connected). Never fail triage because of missing Notion access.
- Skip **`Not a bug`** items unless the user explicitly wants them recorded.
- Discover the workspace's active tasks database and current sprint/cycle dynamically — do not assume hardcoded IDs or schema names.
- **Check for duplicates first** by searching open/recent tasks with a similar normalized title before creating anything. If a match already exists, link it instead of creating a new row.
- Create one task using the workspace's existing fields/templates (e.g., `Bug` → fix, `UX friction` / `Redesign needed` → refine/improvement, `Needs decision` → backlog/chore), set to an open status (`Backlog` / `To Do`), with the summary, `file:line` references, and missing info in the page body.
- When a commit closes it later, leave linking/updating the existing task to the user or their end-of-day logger rather than duplicating it.
