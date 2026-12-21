#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
ERRORS=0
MAX_LINES=130

echo "Validating workbench at $ROOT_DIR ..."

check_skill() {
  local skill_dir="$1"
  local is_public="$2"
  local skill_name
  skill_name="$(basename "$skill_dir")"
  local skill_md="$skill_dir/SKILL.md"

  if [[ ! -f "$skill_md" ]]; then
    echo "FAIL: Missing SKILL.md in $skill_dir"
    ERRORS=$((ERRORS + 1))
    return
  fi

  # 1. Check YAML frontmatter name & description
  local fm_name
  fm_name="$(awk '/^---$/{c++; next} c==1 && /^name:/{sub(/^name:[[:space:]]*/, ""); print; exit}' "$skill_md")"
  local fm_desc
  fm_desc="$(awk '/^---$/{c++; next} c==1 && /^description:/{print "ok"; exit}' "$skill_md")"

  if [[ "$fm_name" != "$skill_name" ]]; then
    echo "FAIL: $skill_md frontmatter name '$fm_name' != dir '$skill_name'"
    ERRORS=$((ERRORS + 1))
  fi
  if [[ -z "$fm_desc" ]]; then
    echo "FAIL: $skill_md missing frontmatter description"
    ERRORS=$((ERRORS + 1))
  fi

  # 2. Check line budget
  local lines
  lines="$(wc -l < "$skill_md" | tr -d ' ')"
  if (( lines > MAX_LINES )); then
    echo "FAIL: $skill_name/SKILL.md is $lines lines (budget: <= $MAX_LINES)"
    ERRORS=$((ERRORS + 1))
  fi

  # 3. Check relative reference links exist
  while IFS= read -r ref_path; do
    if [[ -n "$ref_path" && ! -f "$skill_dir/$ref_path" ]]; then
      echo "FAIL: Broken reference '$ref_path' in $skill_md"
      ERRORS=$((ERRORS + 1))
    fi
  done < <(grep -oE 'references/[A-Za-z0-9._/-]+\.md' "$skill_md" | sort -u || true)

  # 4. Personal-leak & stale-tech guard on public skills/
  if [[ "$is_public" == "1" ]]; then
    local leaks
    leaks="$(grep -rnEi '\b(Andre|MyXaverius|Xaverius|PEDI|Quasar|Playwright|claudex|council|no-slop-redesign|wire-endpoint)\b|/Users/|~/Developer' "$skill_dir" || true)"
    if [[ -n "$leaks" ]]; then
      echo "FAIL: Personal/legacy leak detected in public skill '$skill_name':"
      echo "$leaks"
      ERRORS=$((ERRORS + 1))
    fi
  fi
}

# Validate public skills
PUBLIC_COUNT=0
for dir in "$ROOT_DIR"/skills/*/*; do
  [[ -d "$dir" ]] || continue
  check_skill "$dir" 1
  PUBLIC_COUNT=$((PUBLIC_COUNT + 1))
done

# Validate personal skills (if present)
PERSONAL_COUNT=0
if [[ -d "$ROOT_DIR/personal" ]]; then
  for dir in "$ROOT_DIR"/personal/*; do
    [[ -d "$dir" ]] || continue
    check_skill "$dir" 0
    PERSONAL_COUNT=$((PERSONAL_COUNT + 1))
  done
fi

# Verify plugin.json lists every public skill
if [[ -f "$ROOT_DIR/.claude-plugin/plugin.json" ]]; then
  python3 - "$ROOT_DIR" <<'PY' || ERRORS=$((ERRORS + 1))
import json, glob, os, sys
root = sys.argv[1]
manifest = json.load(open(os.path.join(root, ".claude-plugin/plugin.json")))
declared = set(manifest.get("skills", []))
actual = set(
    os.path.relpath(p, root)
    for p in glob.glob(os.path.join(root, "skills", "*", "*"))
    if os.path.isdir(p)
)
missing = sorted(actual - declared)
extra = sorted(declared - actual)
if missing:
    print("FAIL: Skills missing from .claude-plugin/plugin.json:", missing)
    sys.exit(1)
if extra:
    print("FAIL: Unknown skills in .claude-plugin/plugin.json:", extra)
    sys.exit(1)
PY
fi

if (( ERRORS > 0 )); then
  echo "Validation FAILED with $ERRORS error(s)."
  exit 1
fi

echo "PASS: $PUBLIC_COUNT public skills + $PERSONAL_COUNT personal skills validated cleanly."
