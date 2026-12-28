#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
AGENTS_SKILLS="$HOME/.agents/skills"
DRY_RUN=0
PUBLIC_ONLY=0
PRUNE_LEGACY=0

for arg in "$@"; do
  case "$arg" in
    --dry-run) DRY_RUN=1 ;;
    --public-only) PUBLIC_ONLY=1 ;;
    --prune-legacy) PRUNE_LEGACY=1 ;;
    -h|--help)
      echo "Usage: $0 [--dry-run] [--public-only] [--prune-legacy]"
      exit 0
      ;;
    *)
      echo "Unknown option: $arg"
      exit 1
      ;;
  esac
done

HARNESS_DIRS=(
  "$HOME/.claude/skills"
  "$HOME/.claude-pro-2/skills"
  "$HOME/.codex/skills"
  "$HOME/.gemini/antigravity/skills"
  "$HOME/.pi/agent/skills"
)

LEGACY_REPLACED=(
  access-check
  astra-ui
  claude-advisor
  claudex
  council
  design-memory
  feature-audit
  feature-readiness
  gemini
  log-task
  mobile-dispatch
  no-slop-redesign
  notion-backlog
  pull
  release-check
  ship-check
  ship-pr
  sprint-pick
  test-drive
  ui-library
  ui-options
  wire-endpoint
)

run_cmd() {
  if (( DRY_RUN == 1 )); then
    echo "[dry-run] $*"
  else
    "$@"
  fi
}

link_skill() {
  local src="$1"
  local name
  name="$(basename "$src")"
  local dest="$AGENTS_SKILLS/$name"

  if [[ -L "$dest" ]]; then
    local current
    current="$(readlink "$dest")"
    if [[ "$current" != "$src" ]]; then
      run_cmd ln -sfn "$src" "$dest"
    fi
  elif [[ -e "$dest" ]]; then
    echo "NOTE: $dest is a real directory (old local copy). Back up or pass --prune-legacy to replace with symlink -> $src"
    if (( PRUNE_LEGACY == 1 )); then
      local backup_dir="$HOME/.agents/skill-backups/pre-workbench-$(date +%Y-%m-%d)"
      run_cmd mkdir -p "$backup_dir"
      run_cmd mv "$dest" "$backup_dir/$name"
      run_cmd ln -s "$src" "$dest"
    fi
  else
    run_cmd ln -s "$src" "$dest"
  fi

  # Link from every installed harness directly to ~/.agents/skills/<name>
  for hdir in "${HARNESS_DIRS[@]}"; do
    [[ -d "$hdir" ]] || continue
    local hdest="$hdir/$name"
    if [[ -L "$hdest" ]]; then
      local cur
      cur="$(readlink "$hdest")"
      if [[ "$cur" != "$dest" ]]; then
        run_cmd ln -sfn "$dest" "$hdest"
      fi
    elif [[ ! -e "$hdest" ]]; then
      run_cmd ln -s "$dest" "$hdest"
    fi
  done
}

run_cmd mkdir -p "$AGENTS_SKILLS"

# 1. Sync public skills
for dir in "$ROOT_DIR"/skills/*/*; do
  [[ -d "$dir" ]] || continue
  link_skill "$dir"
done

# 2. Sync personal skills (unless --public-only)
if (( PUBLIC_ONLY == 0 )) && [[ -d "$ROOT_DIR/personal" ]]; then
  for dir in "$ROOT_DIR"/personal/*; do
    [[ -d "$dir" ]] || continue
    link_skill "$dir"
  done
fi

# 3. Report or archive legacy replaced skills
LEGACY_FOUND=()
for old in "${LEGACY_REPLACED[@]}"; do
  if [[ -e "$AGENTS_SKILLS/$old" || -L "$AGENTS_SKILLS/$old" ]]; then
    LEGACY_FOUND+=("$old")
  fi
done

if (( ${#LEGACY_FOUND[@]} > 0 )); then
  if (( PRUNE_LEGACY == 1 )); then
    backup_dir="$HOME/.agents/skill-backups/pre-workbench-$(date +%Y-%m-%d)"
    run_cmd mkdir -p "$backup_dir"
    for old in "${LEGACY_FOUND[@]}"; do
      for hdir in "${HARNESS_DIRS[@]}"; do
        [[ -L "$hdir/$old" ]] && run_cmd rm "$hdir/$old"
      done
      if [[ -L "$AGENTS_SKILLS/$old" ]]; then
        run_cmd rm "$AGENTS_SKILLS/$old"
      elif [[ -e "$AGENTS_SKILLS/$old" ]]; then
        run_cmd mv "$AGENTS_SKILLS/$old" "$backup_dir/$old"
      fi
    done
    echo "Archived ${#LEGACY_FOUND[@]} legacy skills to $backup_dir"
  else
    echo ""
    echo "Legacy replaced skills still present in $AGENTS_SKILLS (${#LEGACY_FOUND[@]}):"
    echo "  ${LEGACY_FOUND[*]}"
    echo "Re-run with --prune-legacy to archive them safely and remove old harness symlinks."
  fi
fi

echo "Sync complete (dry-run=$DRY_RUN, public-only=$PUBLIC_ONLY)."
