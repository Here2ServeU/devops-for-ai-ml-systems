#!/usr/bin/env bash
# The end-to-end check for Lesson 3.1: green, then a bad change, then red, then a revert, then green.
# It runs in a throwaway copy and never touches your own ~/ticket-triage.
set -euo pipefail
HERE="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
TMP="$(mktemp -d)"; export LAB_DIR="$TMP/ticket-triage" PET_DIR="$TMP/pet-service"
trap 'rm -rf "$TMP"' EXIT
ok() { echo "  [OK] $1"; }
# In a "set -e" script a plain "! command" never stops the script, so failures are checked here.
must_fail() { if "$@" >/dev/null 2>&1; then echo "  [FAIL] this should have failed: $*"; exit 1; fi; }

bash "$HERE/start.sh" >/dev/null; cd "$LAB_DIR"
[ "$(git log --oneline | wc -l)" -eq 4 ]; ok "lab built with four commits"
bash pipeline.sh > "$TMP/1.txt" 2>&1; grep -q 'GATE PASS  accuracy 92.9%' "$TMP/1.txt"; grep -q 'PIPELINE GREEN' "$TMP/1.txt"; ok "first run is green (92.9%)"

bash .lab/break_it.sh >/dev/null
code=0; bash pipeline.sh > "$TMP/2.txt" 2>&1 || code=$?
[ "$code" -eq 1 ]; grep -q '^OK' "$TMP/2.txt"; grep -q 'GATE FAIL  accuracy 48.3%' "$TMP/2.txt"
must_fail grep -q '4/4 BUILD' "$TMP/2.txt"; ok "tests pass, the gate blocks 48.3%, and nothing is built"

git revert --no-edit HEAD >/dev/null
bash pipeline.sh > "$TMP/3.txt" 2>&1; grep -q 'PIPELINE GREEN' "$TMP/3.txt"; ok "revert, and it's green again"
bash .lab/checkpoint.sh 3.1 | grep >/dev/null 'Score: 3 / 3'; ok "scored 3 / 3"

bash .lab/teammate.sh >/dev/null; python3 src/train.py >/dev/null
must_fail python3 src/evaluate.py; ok "the gate also catches Lesson 1.2's silent data edit"
# The practice step: the same skill on the Pet Shelter Helper
REPO="$HERE/../.."; source "$REPO/lab/box.sh"; solved_pet_lab
cp "$REPO/solutions/pet-service/Dockerfile" "$REPO/solutions/pet-service/.dockerignore" .
git add Dockerfile .dockerignore && git commit -q -m "safe Dockerfile for the pet service"
bash pipeline.sh > "$TMP/4.txt" 2>&1; grep -q 'GATE PASS  f1 0.455 >= bar 0.40  (accuracy 63.1%)' "$TMP/4.txt"; grep -q 'PIPELINE GREEN' "$TMP/4.txt"; ok "pets: first run is green (f1 0.455)"
bash .lab/pet_tune.sh >/dev/null
code=0; bash pipeline.sh > "$TMP/5.txt" 2>&1 || code=$?
[ "$code" -eq 1 ]; grep -q '^OK' "$TMP/5.txt"; grep -q 'GATE FAIL  f1 0.295 <  bar 0.40  (accuracy 77.9%)' "$TMP/5.txt"
must_fail grep -q '4/4 BUILD' "$TMP/5.txt"; ok "pets: accuracy goes up to 77.9%, f1 drops to 0.295, and the gate blocks it"
git revert --no-edit HEAD >/dev/null; bash pipeline.sh > "$TMP/6.txt" 2>&1; grep -q 'PIPELINE GREEN' "$TMP/6.txt"
git tag -a pet-model-v1 -m "first pet model"
bash .lab/checkpoint.sh ship | grep >/dev/null 'Score: 3 / 3'; ok "pets: reverted, green again, scored 3 / 3"
echo "Lesson 3.1 checks: GREEN"
