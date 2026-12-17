# Contributing to workbench

Thanks for helping improve `workbench`! Every skill in this repository is built to be **opinionated, concise, and portable across repositories and AI harnesses**.

## Skill Authoring Rules

1. **Keep `SKILL.md` concise (target ≤ 100 lines, budget ≤ 130 lines).** Put lengthy checklists, rubrics, and code recipes into `references/*.md` inside the skill folder so they load only when needed.
2. **Valid frontmatter:** Every `SKILL.md` must include YAML frontmatter with `name` matching the directory name and a clear `description` explaining both *what* the skill does and *when* it should trigger.
3. **100% portable:** Never hardcode personal names, local filesystem paths, company/repo names, or single-harness-only dependencies without a fallback. Read repo-local `AGENTS.md` / `DESIGN.md` / `package.json` first.
4. **Update `.claude-plugin/plugin.json` and `README.md`** whenever adding, renaming, or removing a skill under `skills/`.

## Before Opening a Pull Request

Run the validator and confirm it passes with zero errors:

```bash
./scripts/validate.sh
```
