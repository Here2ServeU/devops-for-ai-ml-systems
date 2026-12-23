#!/usr/bin/env bash
# The end-to-end check for Lesson 2.1: solves a throwaway copy of the lab the way the README shows.
# With Docker running it builds both images for real. Without Docker it checks the files only,
# and says so. Set REQUIRE_DOCKER=1 (CI does) to fail instead of skipping.
set -euo pipefail
HERE="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
TMP="$(mktemp -d)"; export LAB_DIR="$TMP/ticket-triage" PET_DIR="$TMP/pet-service"
NAME="triage-check-$$"; IMG="ticket-triage-check"
have_docker() { command -v docker >/dev/null && docker info >/dev/null 2>&1; }
cleanup() { if have_docker; then docker rm -f "$NAME" >/dev/null 2>&1 || true; docker rmi -f "$IMG:leaky" "$IMG:safe" "$IMG:pets" >/dev/null 2>&1 || true; fi; rm -rf "$TMP"; }
trap cleanup EXIT
ok() { echo "  [OK] $1"; }
# In a "set -e" script a plain "! command" never stops the script, so failures are checked here.
must_fail() { if "$@" >/dev/null 2>&1; then echo "  [FAIL] this should have failed: $*"; exit 1; fi; }

bash "$HERE/start.sh" >/dev/null; cd "$LAB_DIR"
[ -f .env ] && [ -f model/model.json ]; grep -qx 'COPY . .' Dockerfile; [ "$(grep -vc "^#" Dockerfile.fixed)" -eq 8 ]
[ -z "$(git ls-files .env)" ]; ok "lab built: model trained, .env present, .env not in git"
must_fail bash .lab/checkpoint.sh 2.1; ok "the starter Dockerfile does not pass"

if have_docker; then
  docker build -q -t "$IMG:leaky" . >/dev/null
  docker run --rm "$IMG:leaky" cat .env | grep >/dev/null HF_TOKEN; ok "the starter image leaks the token"
fi

cp Dockerfile.fixed Dockerfile && cp .dockerignore.fixed .dockerignore
git add Dockerfile .dockerignore && git commit -q -m "safe Dockerfile"

if have_docker; then
  docker build -q -t "$IMG:safe" . >/dev/null
  [ "$(docker run --rm "$IMG:safe" ls -A | tr '\n' ' ')" = "model src " ]; ok "the safe image holds only model/ and src/"
  [ "$(docker run --rm "$IMG:safe" whoami)" = appuser ]; ok "it runs as appuser, not root"
  docker run -d -p 127.0.0.1::8080 --name "$NAME" "$IMG:safe" >/dev/null
  port=$(docker port "$NAME" 8080/tcp | head -1 | sed 's/.*://')
  for _ in $(seq 30); do curl -fs "localhost:$port/health" >/dev/null 2>&1 && break; sleep 1; done
  curl -fs "localhost:$port/health" | grep >/dev/null '"status": "ok"'
  curl -fs "localhost:$port/predict?text=payment+failed+and+app+is+down" | grep >/dev/null '"label": "urgent"'; ok "it answers /health and /predict"
  for _ in $(seq 40); do [ "$(docker inspect -f '{{.State.Health.Status}}' "$NAME")" = healthy ] && break; sleep 1; done
  [ "$(docker inspect -f '{{.State.Health.Status}}' "$NAME")" = healthy ]; ok "Docker reports it healthy"
else
  [ "${REQUIRE_DOCKER:-0}" != 1 ] || { echo "  [FAIL] Docker is required here but isn't running"; exit 1; }
  PORT=18080 python3 src/serve.py >/dev/null & pid=$!
  for _ in $(seq 20); do curl -fs localhost:18080/health >/dev/null 2>&1 && break; sleep 0.3; done
  curl -fs "localhost:18080/predict?text=payment+failed+and+app+is+down" | grep >/dev/null '"label": "urgent"'; kill $pid
  ok "the model server answers (run without Docker)"
  echo "  [SKIP] Docker isn't running, so the two images were not built"
fi
bash .lab/checkpoint.sh 2.1 | grep >/dev/null 'Score: 3 / 3'; ok "scored 3 / 3"
# The practice step: the same skill on the Pet Shelter Helper
REPO="$HERE/../.."; source "$REPO/lab/box.sh"; solved_pet_lab
python3 src/train.py >/dev/null
cp "$REPO/solutions/pet-service/Dockerfile" "$REPO/solutions/pet-service/.dockerignore" .
git add Dockerfile .dockerignore && git commit -q -m "safe Dockerfile for the pet service"
bash .lab/checkpoint.sh ship > "$TMP/ship.txt" || true
grep -q '\[OK\] *Lesson 2.1' "$TMP/ship.txt"; ok "pets: the Dockerfile passes the checkpoint"
if have_docker; then
  docker build -q -t "$IMG:pets" . >/dev/null
  [ "$(docker run --rm "$IMG:pets" ls -A | tr '\n' ' ')" = "model requirements.txt src " ]
  [ "$(docker run --rm "$IMG:pets" id -u)" = 10001 ]; ok "pets: only model/, src/ and the tool list, and not root"
  docker rm -f "$NAME" >/dev/null; docker run -d -P --name "$NAME" "$IMG:pets" >/dev/null
  port=$(docker port "$NAME" 8000/tcp | head -1 | sed 's/.*://')
  for _ in $(seq 60); do curl -fs "localhost:$port/ready" >/dev/null 2>&1 && break; sleep 1; done
  curl -fs "localhost:$port/predict" -H 'Content-Type: application/json' -d '{"age_years": 0, "kind": "cat", "size": "small", "house_trained": "yes"}' | grep >/dev/null '"chance":0.844'
  ok "pets: the box gives the same answer (0.844)"
fi
echo "Lesson 2.1 checks: GREEN"
