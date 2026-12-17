---
name: land-pr
description: >-
  Safely sync the local branch with remote main/master (pull mode) or merge an
  approved PR into main/master, switch local checkout to the default branch,
  pull latest, and prune only verified merged local branches and clean
  worktrees (ship mode). Use when asked to pull main, merge/land a PR, or clean
  up merged branches.
---

# Land PR

Handle safe Git synchronization and PR landing without ever discarding uncommitted work or deleting unmerged branches.

## Choose mode
- **Sync-only mode** (*"pull main"*, *"sync with main"*, *"bring branch up to date"*) → run **Section A** only. Never switch branches, commit, or push.
- **Merge & cleanup mode** (*"merge PR"*, *"land this PR"*, *"merge to main and clean up"*) → run **Section B**.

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
   - Verify mergeability, open review threads, and CI status. Stop and report blockers instead of force-merging.
   - Check recent commits on the default branch to match the repo's merge strategy (squash vs merge commit).
   - Check the main checkout for uncommitted changes before switching branches. Never run `git reset --hard`, `git checkout --`, or touch stashes.
2. **Merge:**
   - Merge using the repo's established strategy (and follow any active PR-linking rules).
   - Delete the remote feature branch unless it is a long-lived branch (`main`, `master`, `development`, `staging`, `production`).
3. **Sync local default branch:**
   - Switch main checkout to the default branch, fetch with `--prune`, and run `git pull --ff-only origin <default-branch>`. Record the new `HEAD` SHA.
4. **Safe cleanup:**
   - **Worktrees:** remove only secondary worktrees that have zero uncommitted changes and zero unmerged commits. Report any dirty/unmerged worktree as kept.
   - **Local branches:** delete merged branches strictly with `git branch -d` (never `-D` unless explicitly authorized). Always protect long-lived branches and unmerged work.
5. **Report:**
   - Merged PR URL + new default-branch SHA.
   - Auto-deploy workflow status/link if merging triggered CI/CD.
   - Compact table of **Deleted** vs **Kept** branches/worktrees (with reasons kept).
