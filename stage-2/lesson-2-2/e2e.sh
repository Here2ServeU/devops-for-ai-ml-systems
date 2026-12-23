#!/usr/bin/env bash
# End-to-end check for Lesson 2.2: solves a throwaway copy of the lab the way the README shows.
# With Docker running it starts both services for real, on a spare port. Without Docker it checks
# the files only, and says so. Set REQUIRE_DOCKER=1 (CI does) to fail instead of skipping.
set -euo pipefail
HERE="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
TMP="$(mktemp -d)"; export LAB_DIR="$TMP/ticket-triage" COMPOSE_PROJECT_NAME="triage-check-$$"
have_docker() { command -v docker >/dev/null && docker info >/dev/null 2>&1; }
team() { docker compose -f compose.yaml -f "$TMP/spare-port.yaml" "$@"; }
cleanup() { if have_docker && [ -f "$LAB_DIR/compose.yaml" ]; then (cd "$LAB_DIR" && cp "$HERE/../../solutions/ticket-triage/compose.yaml" . && team down -v --rmi local >/dev/null 2>&1) || true; fi; rm -rf "$TMP"; }
trap cleanup EXIT
ok() { echo "  [OK] $1"; }
# In a "set -e" script a plain "! command" never stops the script, so failures are checked here.
must_fail() { if "$@" >/dev/null 2>&1; then echo "  [FAIL] this should have failed: $*"; exit 1; fi; }
printf 'services:\n  api:\n    ports: !override\n      - "127.0.0.1:0:8080"\n' > "$TMP/spare-port.yaml"

if ! docker compose version >/dev/null 2>&1; then
  [ "${REQUIRE_DOCKER:-0}" != 1 ] || { echo "  [FAIL] Docker Compose is required here but isn't installed"; exit 1; }
  echo "  [SKIP] Docker Compose isn't installed, so this lesson was not checked"; exit 0
fi

bash "$HERE/start.sh" >/dev/null; cd "$LAB_DIR"
[ -f logbook/app.py ] && [ -f compose.yaml ] && grep -q LOGBOOK_URL src/serve.py
[ -z "$(git status --porcelain)" ]; ok "lab built: the logbook and a compose file to finish"
docker compose config -q; must_fail bash .lab/checkpoint.sh 2.2; ok "the starter runs, but does not pass"

find_port() { port=$(team port api 8080 | sed 's/.*://'); }
wait_for_api() { find_port; for _ in $(seq 40); do curl -fs "localhost:$port/health" >/dev/null 2>&1 && return; sleep 0.5; done; echo "  [FAIL] the api never answered"; team logs; exit 1; }
sort_ticket() { curl -s "localhost:$port/predict?text=payment+failed+and+app+is+down"; }
if have_docker; then
  team up -d --build >/dev/null 2>&1; wait_for_api
  sort_ticket | grep >/dev/null '"confidence": 0.976}'
  curl -s "localhost:$port/count" | grep >/dev/null '{"error": "no logbook"}'
  team down >/dev/null 2>&1; ok "alone, the api sorts tickets but has no logbook"
fi

cp "$HERE/../../solutions/ticket-triage/compose.yaml" compose.yaml
if have_docker; then
  team up -d --build >/dev/null 2>&1; wait_for_api
  [ "$(team ps --services --status running | sort | tr '\n' ' ')" = "api logbook " ]; ok "both services are up"
  for _ in $(seq 20); do team logs logbook 2>/dev/null | grep -q 'logbook open' && break; sleep 0.5; done
  sort_ticket | grep >/dev/null '"confidence": 0.976, "saved": true}'
  curl -s "localhost:$port/predict?text=how+do+I+export+a+report" | grep >/dev/null '"label": "normal".*"saved": true'
  curl -s "localhost:$port/count" | grep >/dev/null '{"tickets": 2}'; ok "the api answers, and the logbook saves both tickets"

  sed -i 's#http://logbook:9000#http://localhost:9000#' compose.yaml
  team up -d >/dev/null 2>&1; wait_for_api
  sort_ticket | grep >/dev/null '"saved": false'
  team logs api 2>&1 | grep >/dev/null "can't reach the logbook at http://localhost:9000"; ok "localhost fails, and the log says why"
  sed -i 's#http://localhost:9000#http://logbook:9000#' compose.yaml
  team up -d >/dev/null 2>&1; wait_for_api; curl -s "localhost:$port/count" | grep >/dev/null '{"tickets": 2}'; ok "the service name works again"

  team down >/dev/null 2>&1; team up -d >/dev/null 2>&1; wait_for_api
  for _ in $(seq 20); do curl -s "localhost:$port/count" | grep -q tickets && break; sleep 0.5; done
  curl -s "localhost:$port/count" | grep >/dev/null '{"tickets": 2}'; ok "the notes are still there after down"
  [ "$(team exec -T logbook whoami)" = appuser ]; ok "the logbook doesn't run as root"
  team down -v >/dev/null 2>&1; team up -d >/dev/null 2>&1; wait_for_api
  for _ in $(seq 20); do curl -s "localhost:$port/count" | grep -q tickets && break; sleep 0.5; done
  curl -s "localhost:$port/count" | grep >/dev/null '{"tickets": 0}'; ok "down -v throws the notes away"
else
  [ "${REQUIRE_DOCKER:-0}" != 1 ] || { echo "  [FAIL] Docker is required here but isn't running"; exit 1; }
  docker compose config -q
  echo "  [SKIP] Docker isn't running, so the two services were not started"
fi

must_fail bash .lab/checkpoint.sh 2.2; ok "the score reads your last commit, not unsaved work"
git commit -qam "finish the compose file"; sed -i 's#http://logbook:9000#http://localhost:9000#' compose.yaml; git commit -qam "wrong address"
{ bash .lab/checkpoint.sh 2.2 || true; } | grep >/dev/null 'Score: 2 / 3'; ok "localhost loses a point"
git revert --no-edit HEAD >/dev/null
bash .lab/checkpoint.sh 2.2 | grep >/dev/null 'Score: 3 / 3'; ok "scored 3 / 3"
bash "$HERE/start.sh" >/dev/null; cmp -s compose.yaml "$HERE/../../solutions/ticket-triage/compose.yaml"; ok "starting again keeps your compose file"
echo "Lesson 2.2 checks: GREEN"
