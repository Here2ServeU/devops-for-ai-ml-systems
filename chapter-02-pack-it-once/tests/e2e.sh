#!/usr/bin/env bash
# Stage 2 check for Chapter 02: solves a throwaway copy of the lab the way the README shows.
# With Docker running it builds both images for real. Without Docker it checks the files only,
# and says so. Set REQUIRE_DOCKER=1 (CI does) to fail instead of skipping.
set -euo pipefail
HERE="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
TMP="$(mktemp -d)"; export LAB_DIR="$TMP/ticket-triage"
NAME="triage-check-$$"; IMG="ticket-triage-check"
have_docker() { command -v docker >/dev/null && docker info >/dev/null 2>&1; }
cleanup() { if have_docker; then docker rm -f "$NAME" >/dev/null 2>&1 || true; docker rmi -f "$IMG:leaky" "$IMG:safe" >/dev/null 2>&1 || true; fi; rm -rf "$TMP"; }
trap cleanup EXIT
ok() { echo "  [OK] $1"; }

bash "$HERE/stage-1-local/start.sh" >/dev/null; cd "$LAB_DIR"
[ -f .env ] && [ -f model/model.json ]; grep -qx 'COPY . .' Dockerfile
! git ls-files | grep -x >/dev/null .env; ok "lab built: model trained, .env present, .env not in git"
! bash .lab/checkpoint.sh 2 >/dev/null; ok "the starter Dockerfile does not pass"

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
  docker run -d -P --name "$NAME" "$IMG:safe" >/dev/null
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
bash .lab/checkpoint.sh 2 | grep >/dev/null 'Score: 3 / 3'; ok "scored 3 / 3"
echo "Chapter 02 checks: GREEN"
