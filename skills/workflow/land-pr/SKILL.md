---
name: land-pr
description: "Merge an approved PR, sync with main, pull latest"
---

# Land PR

First, read applicable project `AGENTS.md` files if present. Follow their workflow and give the closest applicable instructions precedence over this skill.

Handle safe Git synchronization and PR landing without ever discarding uncommitted work or deleting unmerged branches.

## Choose mode
- **Sync-only mode** (*"pull main"*, *"sync with main"*) → run **Section A** only. Never switch branches, commit, or push.
- **Merge & cleanup mode** (*"merge PR"*, *"land this PR"*, *"merge to main and clean up"*) → run **Section B**.
- **Update feature branch mode** (*"update branch with latest main"*, *"rebase on main"*, *"bring worktree up to date"*) → run **Section C**. Never auto-stash or force-push.

---

## Section A: Fast-forward sync with remote default branch
1. Inspect current branch, working tree, and remotes. **Stop** if outside a Git repo, HEAD is detached, a merge/rebase is in progress, or there are uncommitted/untracked changes. Never stash, reset, or discard work automatically.
2. Use the requested remote, otherwise `origin` (or the sole remote). Ask if ambiguous.
3. Detect default branch via `git ls-remote --symref <remote> HEAD`. Use it if `main` or `master` (or honor an explicitly named default branch); ask if ambiguous.
4. Run `git -c merge.autostash=false -c rebase.autoStash=false pull --ff-only <remote> <default-branch>`. Do not switch branches. If fast-forward fails, stop and explain—never auto-merge, rebase, or force.
5. Report source remote/branch, current commit SHA, and whether updates were pulled or already up to date.

---

## Section B: Merge PR, sync default branch & safely prune
1. **Pre-merge checks:**
   - Identify the target PR (current branch, linked PR, or user input).
   - Compare the live PR title and description with the full diff from the PR base to its latest remote head. Record the head SHA.
   - Update only stale or incomplete fields on that PR. Follow the project template and `create-pr` conventions. Preserve issue links, reviewer notes, and accurate context. Reflect the final scope, rollout needs, and verified test results. Leave accurate text untouched.
   - Confirm any edits saved. If a required update fails, stop before merging and report the blocker.
   - Verify mergeability, open review threads, and CI status. Stop and report blockers instead of force-merging.
   - Check recent commits on the default branch to match the repo's merge strategy (squash vs merge commit).
   - Check the main checkout for uncommitted changes before switching branches. Never run `git reset --hard`, `git checkout --`, or touch stashes.
2. **Merge:**
   - Recheck the PR head immediately before merging. If it changed, repeat pre-merge checks. Pin the merge to the reviewed SHA when supported.
   - Merge using the repo's established strategy (and follow any active PR-linking rules).
   - Delete the remote feature branch unless it is a long-lived branch (`main`, `master`, `development`, `staging`, `production`).
3. **Sync local default branch:**
   - Switch main checkout to the default branch, fetch with `--prune`, and run `git pull --ff-only origin <default-branch>`. Record the new `HEAD` SHA.
4. **Safe cleanup:**
   - **Worktrees:** remove only secondary worktrees that have zero uncommitted changes and zero unmerged commits. Report any dirty/unmerged worktree as kept.
   - **Local branches:** delete merged branches strictly with `git branch -d` (never `-D` unless explicitly authorized). Always protect long-lived branches and unmerged work.
5. **Post-deploy live verification:**
   - If merging triggers a deploy workflow, wait for the workflow to finish (or link the run if it times out).
   - Look for a repo smoke-check script (e.g. `ops/smoke-check.*`, `scripts/smoke*`) or documented health endpoint (`/health/ready`, `/healthz`) and configured production URLs.
   - When the live URL is known and reachable without inventing credentials, run the read-only health/smoke check against the deployed service after rollout completes. Report `Live-verified` (exact URL + HTTP status) or `Unverified` (exact blocker—never leave a blind "please check production" when a health probe is runnable).
6. **Report:**
   - State whether the title, description, both, or neither needed updating.
   - Merged PR URL + new default-branch SHA.
   - Auto-deploy workflow status/link and live health/smoke-check result (`Live-verified` vs `Unverified` with reason).
   - Compact table of **Deleted** vs **Kept** branches/worktrees (with reasons kept).

---

## Section C: Update feature branch with latest default branch (worktree-safe)
1. **Pre-checks:**
   - Inspect current branch, working tree, and remotes. **Stop** if outside a Git repo, HEAD is detached, a merge/rebase is in progress, or there are uncommitted/untracked changes. Never stash, reset, or discard work automatically.
   - Use the requested remote, otherwise `origin` (or the sole remote). Detect the default branch via `git ls-remote --symref <remote> HEAD`. Ask if ambiguous.
   - If currently on the default branch (`main` / `master`), use **Section A** instead.
2. **Fetch latest:**
   - Run `git fetch <remote> <default-branch>`.
   - If the branch already contains `<remote>/<default-branch>`, report up to date and stop.
3. **Update strategy:**
   - Follow `AGENTS.md` or explicit user preference if given.
   - Otherwise: use `git rebase <remote>/<default-branch>` for unpushed local branches, or `git merge --no-edit <remote>/<default-branch>` if the branch is already pushed (avoids rewriting shared history or force-pushing).
   - Never run `git push --force` unless explicitly asked.
4. **On conflict:**
   - Do **not** auto-abort or drop changes. Hand off to `resolving-merge-conflicts` (resolve using primary sources, preserve both intents, then finish the merge/rebase).
5. **Verify after syncing:**
   - Run the project's relevant checks (typically typecheck, affected tests, and lint/format) to catch logic breaks where Git merged cleanly (e.g., a renamed field on `main` breaking code in this worktree).
6. **Report:**
   - Current branch, strategy used (`rebase` or `merge`), `<remote>/<default-branch>` SHA synced onto, conflicts resolved (if any), and exact check results.
   - Note if the branch is ready to push (do not push unless asked).
