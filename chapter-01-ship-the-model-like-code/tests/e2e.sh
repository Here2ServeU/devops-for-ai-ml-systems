#!/usr/bin/env bash
# Stage 2 check for Chapter 01: builds a throwaway copy of the lab, solves it the way the
# README shows, and checks every number. It never touches your own ~/ticket-triage.
set -euo pipefail
HERE="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
TMP="$(mktemp -d)"; export LAB_DIR="$TMP/ticket-triage"
trap 'rm -rf "$TMP"' EXIT
ok() { echo "  [OK] $1"; }
fp() { python3 -c 'import json; print(json.load(open("model/card.json"))["model_sha256"])'; }

bash "$HERE/stage-1-local/start.sh" >/dev/null; cd "$LAB_DIR"
[ "$(git log --oneline | wc -l)" -eq 1 ]; ok "lab built with one commit"

python3 src/train.py | grep >/dev/null 'WARNING seed is not pinned'; a=$(fp); python3 src/train.py >/dev/null; b=$(fp)
[ "$a" != "$b" ]; ok "unpinned seed: two runs, two models"

sed -i 's/"seed": null/"seed": 42/' params.json
git commit -qam "pin seed for reproducible training"
python3 src/train.py | grep >/dev/null 'accuracy 92.9%'; good=$(fp); python3 src/train.py >/dev/null
[ "$good" = "$(fp)" ]; ok "pinned seed: two runs, one model (92.9%)"
! grep -q dirty model/card.json; ok "the receipt points at saved code"

bash .lab/teammate.sh >/dev/null
git status --short | grep >/dev/null ' M data/tickets.csv'
python3 src/train.py | grep >/dev/null 'accuracy 81.7%'; ok "the teammate's edit drops accuracy to 81.7%"
git restore data/tickets.csv; python3 src/train.py >/dev/null
[ "$good" = "$(fp)" ]; ok "restore brings back the same fingerprint"

git tag -a model-v1 -m "first reproducible model"
bash .lab/checkpoint.sh 1 | grep >/dev/null 'Score: 3 / 3'; ok "scored 3 / 3"

! bash "$HERE/stage-1-local/start.sh" >/dev/null 2>&1
bash "$HERE/stage-1-local/start.sh" --reset >/dev/null
[ "$(git -C "$LAB_DIR" log --oneline | wc -l)" -eq 1 ]; ok "--reset starts over, and nothing is replaced without it"
mkdir "$TMP/mine" && touch "$TMP/mine/keep.txt"
! LAB_DIR="$TMP/mine" bash "$HERE/stage-1-local/start.sh" --clean >/dev/null 2>&1
[ -f "$TMP/mine/keep.txt" ]
cd "$TMP"; bash "$HERE/stage-1-local/start.sh" --clean >/dev/null; [ ! -e "$LAB_DIR" ]; ok "--clean removes only the lab"
echo "Chapter 01 checks: GREEN"
