#!/usr/bin/env bash
# The end-to-end check for Lesson 1.2: builds a throwaway copy of the lab, solves it the way the
# README shows, and checks every number. It never touches your own ~/ticket-triage.
set -euo pipefail
HERE="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
TMP="$(mktemp -d)"; export LAB_DIR="$TMP/ticket-triage" PET_DIR="$TMP/pet-service"
trap 'rm -rf "$TMP"' EXIT
ok() { echo "  [OK] $1"; }
# In a "set -e" script a plain "! command" never stops the script, so failures are checked here.
must_fail() { if "$@" >/dev/null 2>&1; then echo "  [FAIL] this should have failed: $*"; exit 1; fi; }
fp() { python3 -c 'import json; print(json.load(open("model/card.json"))["model_sha256"])'; }

bash "$HERE/start.sh" >/dev/null; cd "$LAB_DIR"
[ "$(git log --oneline | wc -l)" -eq 1 ]; ok "lab built with one commit"

python3 src/train.py | grep >/dev/null 'WARNING seed is not pinned'; a=$(fp); python3 src/train.py >/dev/null; b=$(fp)
[ "$a" != "$b" ]; ok "unpinned seed: two runs, two models"

echo "A note." >> README.md; git commit -qam "add a note"; git revert --no-edit HEAD >/dev/null
[ "$(git log --oneline | wc -l)" -eq 3 ]; must_fail grep -q "A note." README.md; ok "revert undoes a commit and keeps the history"

python3 - <<'PY'
from pathlib import Path
p = Path("params.json"); p.write_text(p.read_text().replace('"seed": null', '"seed": 42'))
PY
git commit -qam "pin seed for reproducible training"
python3 src/train.py | grep >/dev/null 'accuracy 92.9%'; good=$(fp); python3 src/train.py >/dev/null
[ "$good" = "$(fp)" ]; ok "pinned seed: two runs, one model (92.9%)"
must_fail grep -q dirty model/card.json; ok "the receipt points at saved code"

bash .lab/teammate.sh >/dev/null
git status --short | grep >/dev/null ' M data/tickets.csv'
python3 src/train.py | grep >/dev/null 'accuracy 81.7%'; ok "the teammate's edit drops accuracy to 81.7%"
git restore data/tickets.csv; python3 src/train.py >/dev/null
[ "$good" = "$(fp)" ]; ok "restore brings back the same fingerprint"

git tag -a model-v1 -m "first reproducible model"
bash .lab/checkpoint.sh 1.2 | grep >/dev/null 'Score: 3 / 3'; ok "scored 3 / 3"

must_fail bash "$HERE/start.sh"
bash "$HERE/start.sh" --reset >/dev/null
[ "$(git -C "$LAB_DIR" log --oneline | wc -l)" -eq 1 ]; ok "--reset starts over, and nothing is replaced without it"
mkdir "$TMP/mine" && touch "$TMP/mine/keep.txt"
must_fail env LAB_DIR="$TMP/mine" bash "$HERE/start.sh" --clean
[ -f "$TMP/mine/keep.txt" ]
cd "$TMP"; bash "$HERE/start.sh" --clean >/dev/null; [ ! -e "$LAB_DIR" ]; ok "--clean removes only the lab"
# The practice step: the same skill on the Pet Shelter Helper
REPO="$HERE/../.."; source "$REPO/lab/box.sh"; solved_pet_lab
python3 src/train.py | grep >/dev/null 'f1 0.455'; good=$(fp); python3 src/train.py >/dev/null
[ "$good" = "$(fp)" ]; must_fail grep -q dirty model/card.json; ok "pets: two runs, one model (f1 0.455), and a clean receipt"
git tag -a pet-model-v1 -m "first pet model"
bash .lab/checkpoint.sh ship > "$TMP/ship.txt" || true
grep -q '\[OK\] *Lesson 1.2' "$TMP/ship.txt"; ok "pets: tagged pet-model-v1"
echo "Lesson 1.2 checks: GREEN"
