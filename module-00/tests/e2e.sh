#!/usr/bin/env bash
# Stage 2 check for Module 00: builds a throwaway copy of the pet lab, solves it the way the
# README shows, and checks every number. It never touches your own ~/pet-service.
# It builds the box from requirements.txt (about a minute). To reuse a box, set PET_VENV.
set -euo pipefail
HERE="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
TMP="$(mktemp -d)"; export PET_DIR="$TMP/pet-service"; pid=""
trap '[ -z "$pid" ] || kill "$pid" 2>/dev/null || true; rm -rf "$TMP"' EXIT
ok() { echo "  [OK] $1"; }
# In a "set -e" script a plain "! command" never stops the script, so failures are checked here.
must_fail() { if "$@" >/dev/null 2>&1; then echo "  [FAIL] this should have failed: $*"; exit 1; fi; }
source "$HERE/../lab/box.sh"
SAMPLE="$HERE/../solutions/pet-service"

bash "$HERE/stage-1-local/start.sh" >/dev/null; cd "$PET_DIR"
[ "$(git log --oneline | wc -l)" -eq 1 ]; ok "lab built with one commit"
use_box; ok "the box has every pinned tool"

if python3 src/train.py > "$TMP/1.txt" 2>&1; then echo "  [FAIL] the starter should stop with a warning"; exit 1; fi
grep -q 'f1 0.455 · accuracy 63.1%' "$TMP/1.txt"; grep -q 'WARNING the model was not saved' "$TMP/1.txt"
ok "same score as the Python course (f1 0.455), and the model is gone"
must_fail bash .lab/checkpoint.sh 0; ok "the starter does not pass"

cp "$SAMPLE/src/train.py" src/; python3 src/train.py | grep >/dev/null 'saved -> model.joblib'; ok "Mission 1: the model is saved"
python3 -m unittest discover -s tests 2>&1 | grep >/dev/null 'Ran 2 tests'
bash .lab/checkpoint.sh 0 > "$TMP/2.txt" 2>&1 || true
grep -q '\[OK\] *Mission 1' "$TMP/2.txt"; grep -q '\[MISS\] Mission 2' "$TMP/2.txt"; ok "the two starter tests don't catch an always-no model"
cp "$SAMPLE/tests/test_model.py" tests/; python3 -m unittest discover -s tests 2>&1 | grep >/dev/null 'Ran 3 tests'; ok "Mission 2: three tests pass"

cp "$SAMPLE/src/serve.py" src/
port=$(python3 -c 'import socket; s = socket.socket(); s.bind(("127.0.0.1", 0)); print(s.getsockname()[1])')
uvicorn serve:app --app-dir src --port "$port" >/dev/null 2>&1 & pid=$!
for _ in $(seq 60); do curl -fs "localhost:$port/ready" >/dev/null 2>&1 && break; sleep 0.5; done
curl -fs "localhost:$port/health" | grep >/dev/null '{"status":"ok"}'
curl -fs "localhost:$port/ready" | grep >/dev/null '{"status":"ready"}'
ask() { curl -s "localhost:$port/predict" -H 'Content-Type: application/json' -d "$1"; }
ask '{"age_years": 0, "kind": "cat", "size": "small", "house_trained": "yes"}' | grep >/dev/null '{"adopted_soon":true,"chance":0.844}'
ask '{"age_years": 10, "kind": "dog", "size": "large", "house_trained": "no"}' | grep >/dev/null '{"adopted_soon":false,"chance":0.019}'
ask '{"age_years": 2, "kind": "dragon", "size": "small", "house_trained": "yes"}' | grep >/dev/null "Input should be 'dog', 'cat', 'rabbit' or 'bird'"
kill "$pid"; wait "$pid" 2>/dev/null || true; pid=""; ok "Mission 3: kitten yes (0.844), old dog no (0.019), dragon refused"

MODEL_FILE=/nowhere/model.joblib python3 -c 'import sys; sys.path.insert(0, "src")
from fastapi.testclient import TestClient; from serve import app
c = TestClient(app); assert (c.get("/health").status_code, c.get("/ready").status_code) == (200, 503)'
ok "no model: still alive (200), but not ready (503)"
git add -A && git commit -qm "save, test and serve the model"
[ -z "$(git ls-files model .venv)" ]; ok "the model and the box stay out of git"
bash .lab/checkpoint.sh 0 | grep >/dev/null 'Score: 3 / 3'; ok "scored 3 / 3"

must_fail bash "$HERE/stage-1-local/start.sh"; ok "nothing is replaced without --reset"
cd "$TMP"; bash "$HERE/stage-1-local/start.sh" --clean >/dev/null; [ ! -e "$PET_DIR" ]
bash "$HERE/stage-1-local/start.sh" --solved >/dev/null; [ "$(git -C "$PET_DIR" log --oneline | wc -l)" -eq 2 ]; ok "--clean and --solved work"
echo "Module 00 checks: GREEN"
