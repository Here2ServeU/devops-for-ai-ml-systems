#!/usr/bin/env bash
# Stage 2 check for Chapter 03: green, then a bad change, then red, then a revert, then green.
# It runs in a throwaway copy and never touches your own ~/ticket-triage.
set -euo pipefail
HERE="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
TMP="$(mktemp -d)"; export LAB_DIR="$TMP/ticket-triage"
trap 'rm -rf "$TMP"' EXIT
ok() { echo "  [OK] $1"; }

bash "$HERE/stage-1-local/start.sh" >/dev/null; cd "$LAB_DIR"
[ "$(git log --oneline | wc -l)" -eq 3 ]; ok "lab built with three commits"
bash pipeline.sh > "$TMP/1.txt" 2>&1; grep -q 'GATE PASS  accuracy 92.9%' "$TMP/1.txt"; grep -q 'PIPELINE GREEN' "$TMP/1.txt"; ok "first run is green (92.9%)"

bash .lab/break_it.sh >/dev/null
code=0; bash pipeline.sh > "$TMP/2.txt" 2>&1 || code=$?
[ "$code" -eq 1 ]; grep -q '^OK' "$TMP/2.txt"; grep -q 'GATE FAIL  accuracy 48.3%' "$TMP/2.txt"
! grep -q '4/4 BUILD' "$TMP/2.txt"; ok "tests pass, the gate blocks 48.3%, and nothing is built"

git revert --no-edit HEAD >/dev/null
bash pipeline.sh > "$TMP/3.txt" 2>&1; grep -q 'PIPELINE GREEN' "$TMP/3.txt"; ok "revert, and it's green again"
bash .lab/checkpoint.sh 3 | grep >/dev/null 'Score: 3 / 3'; ok "scored 3 / 3"

bash .lab/teammate.sh >/dev/null; python3 src/train.py >/dev/null
! python3 src/evaluate.py >/dev/null; ok "the gate also catches Chapter 01's silent data edit"
echo "Chapter 03 checks: GREEN"
