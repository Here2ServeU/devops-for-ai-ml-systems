#!/usr/bin/env bash
# The end-to-end check for Lesson 2.2: solves a throwaway copy of the lab the way the README shows.
# With Docker running it starts both services for real, under their own project name, so it never
# touches yours. Without Docker it runs the two programs side by side, and says so.
# Set REQUIRE_DOCKER=1 (CI does) to fail instead of skipping.
set -euo pipefail
HERE="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
TMP="$(mktemp -d)"; export LAB_DIR="$TMP/ticket-triage" COMPOSE_PROJECT_NAME="t2s-check-$$"; pids=""
have_docker() { command -v docker >/dev/null && docker info >/dev/null 2>&1; }
cleanup() {
  [ -z "$pids" ] || kill $pids 2>/dev/null || true
  if have_docker && [ -f "$LAB_DIR/compose.yaml" ]; then ( cd "$LAB_DIR" && docker compose down -v --rmi local >/dev/null 2>&1 ) || true; fi
  rm -rf "$TMP"
}
trap cleanup EXIT
ok() { echo "  [OK] $1"; }
# In a "set -e" script a plain "! command" never stops the script, so failures are checked here.
must_fail() { if "$@" >/dev/null 2>&1; then echo "  [FAIL] this should have failed: $*"; exit 1; fi; }
ORDER="predict?text=payment+failed+and+app+is+down"

bash "$HERE/start.sh" >/dev/null; cd "$LAB_DIR"
grep -q 'COPY src/ src/' Dockerfile; must_fail grep -q '^  orders:' compose.yaml; ok "lab built: safe Dockerfile, and a team of one"

if have_docker; then
  # Your file always uses port 8080. This check asks for any free port instead.
  printf 'services:\n  api:\n    ports: !override ["127.0.0.1::8080"]\n' > "$TMP/port.yaml"
  export COMPOSE_FILE="compose.yaml:$TMP/port.yaml"
  up() { docker compose up -d --build --wait >"$TMP/up.txt" 2>&1 || { cat "$TMP/up.txt"; exit 1; }; at=$(docker compose port api 8080); at="localhost:${at##*:}"; }

  up; curl -fs "$at/$ORDER" > "$TMP/1.txt"; grep -q '"label": "urgent"' "$TMP/1.txt"; must_fail grep -q '"order"' "$TMP/1.txt"
  must_fail bash .lab/checkpoint.sh 2.2; ok "one service: it answers, writes nothing down, and does not pass"

  sed 's#http://orders:8080#http://localhost:8080#' compose.yaml.fixed > compose.yaml; up
  # localhost is the API itself. It has no /orders door, so the call fails.
  code=$(curl -s -o "$TMP/2.txt" -w '%{http_code}' "$at/$ORDER"); [ "$code" = 503 ]; grep -q "can't reach the order book at http://localhost:8080" "$TMP/2.txt"
  curl -fs "$at/health" >/dev/null; must_fail curl -fs "$at/ready"; ok "break it: with localhost the API is alive, but it can't reach the order book"

  cp compose.yaml.fixed compose.yaml; git add compose.yaml; git commit -q -m "run the API and the order book together"; up
  curl -fs "$at/$ORDER" | grep >/dev/null '"order": 1'; curl -fs "$at/$ORDER" | grep >/dev/null '"order": 2'; ok "fix it: by name, every answer gets an order number"
  must_fail docker compose port orders 8080; docker compose logs orders | grep >/dev/null 'POST /orders -> 201'; ok "the order book has no door to the outside"
  [ "$(docker compose exec -T orders whoami)" = appuser ]; ok "it runs as appuser, not root"
  bash .lab/checkpoint.sh 2.2 | grep >/dev/null 'Score: 3 / 3'; ok "scored 3 / 3"

  docker compose down >/dev/null 2>&1; up; curl -fs "$at/$ORDER" | grep >/dev/null '"order": 3'; ok "down, then up: the orders are still there"
  docker compose down -v >/dev/null 2>&1; up; curl -fs "$at/$ORDER" | grep >/dev/null '"order": 1'; ok "down -v: the volume is gone, so the count starts again"
else
  [ "${REQUIRE_DOCKER:-0}" != 1 ] || { echo "  [FAIL] Docker is required here but isn't running"; exit 1; }
  read -r a b <<<"$(python3 -c 'import socket
s = [socket.socket() for _ in range(2)]
for x in s: x.bind(("127.0.0.1", 0))
print(*[x.getsockname()[1] for x in s])')"
  PORT=$b BOOK="$TMP/orders.jsonl" python3 orders/orders.py >/dev/null 2>&1 & pids="$!"
  PORT=$a ORDERS_URL="http://localhost:$b" python3 src/serve.py >/dev/null 2>&1 & pids="$pids $!"
  for _ in $(seq 40); do curl -fs "localhost:$a/ready" >/dev/null 2>&1 && break; sleep 0.3; done
  curl -fs "localhost:$a/$ORDER" | grep >/dev/null '"order": 1'; curl -fs "localhost:$a/$ORDER" | grep >/dev/null '"order": 2'
  ok "the two programs work together (run without Docker)"
  echo "  [SKIP] Docker isn't running, so Docker Compose was not checked"
fi
echo "Lesson 2.2 checks: GREEN"
