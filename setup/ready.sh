#!/usr/bin/env bash
# Ready for the next step? Proves it with your own two projects.
#   bash setup/ready.sh               scores ~/pet-service and ~/ticket-triage
#   bash setup/ready.sh --solution    scores two solved throwaway copies (CI runs this)
set -uo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
have_docker() { command -v docker >/dev/null && docker info >/dev/null 2>&1; }
if [ "${1:-}" = --solution ]; then
  TMP="$(mktemp -d)"
  export LAB_DIR="$TMP/ticket-triage" PET_DIR="$TMP/pet-service" COMPOSE_PROJECT_NAME="t2s-ready-$$"
  trap 'have_docker && ( cd "$LAB_DIR" && docker compose down -v --rmi local ) >/dev/null 2>&1; rm -rf "$TMP"' EXIT
  ( set -e
    bash "$ROOT/stage-3/lesson-3-1/start.sh"
    cd "$LAB_DIR"; git tag -a model-v1 -m "first reproducible model"
    bash .lab/break_it.sh; git revert --no-edit HEAD; python3 src/train.py
    docker compose up -d --build --wait ) >/dev/null || exit 1
  source "$ROOT/lab/box.sh"
  ( set -e
    REPO="$ROOT"; solved_pet_lab
    cp "$ROOT/solutions/pet-service/Dockerfile" "$ROOT/solutions/pet-service/.dockerignore" .
    git add -A; git commit -q -m "safe Dockerfile for the pet service"
    bash .lab/pet_tune.sh; git revert --no-edit HEAD; python3 src/train.py
    git tag -a pet-model-v1 -m "first pet model" ) >/dev/null || exit 1
  use_box
fi

echo "Ready for Cloud for AI/ML Systems?"; echo
failed=0
score() {  # name, skill, fix, command...
  local name="$1" skill="$2" fix="$3" line; shift 3
  if line=$("$@" 2>&1); then echo "  [OK]   $name  $skill"
  else failed=$((failed + 1)); echo "  [TODO] $name  $skill ($(grep -o '[0-9] / 3' <<<"$line" || echo 'not started'))"; echo "         see: $fix"; fi
}
T="$ROOT/lab/checkpoint.sh"; P="${PET_DIR:-$HOME/pet-service}/.lab/checkpoint.sh"
score 1.1 "save, test and serve a model"     "cd ~/pet-service && bash .lab/checkpoint.sh 1.1" bash "$P" 1.1
score 1.2 "rebuild a model exactly"          "bash lab/checkpoint.sh 1.2" bash "$T" 1.2
score 2.1 "pack a model with no secrets"     "bash lab/checkpoint.sh 2.1" bash "$T" 2.1
score 2.2 "run two services with one file"   "cd ~/ticket-triage && docker compose up -d --build --wait && bash .lab/checkpoint.sh 2.2" bash "$T" 2.2
score 3.1 "stop a bad model at the door"     "bash lab/checkpoint.sh 3.1" bash "$T" 3.1
echo
if bash "$P" ship >/dev/null 2>&1; then echo "  [BONUS] You also did the practice: your own pet model is shipped."; echo; fi
if [ "$failed" -gt 0 ]; then echo "$failed to finish. Each see line shows what's missing."; exit 1; fi
echo "GREEN: you're ready for Cloud for AI/ML Systems."
