#!/usr/bin/env bash
# Ready for the next step? Proves it with your own two projects.
#   bash setup/ready.sh               scores ~/pet-service and ~/ticket-triage
#   bash setup/ready.sh --solution    scores two solved throwaway copies (CI runs this)
set -uo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
if [ "${1:-}" = --solution ]; then
  TMP="$(mktemp -d)"; trap 'rm -rf "$TMP"' EXIT
  export LAB_DIR="$TMP/ticket-triage" PET_DIR="$TMP/pet-service"
  ( set -e
    bash "$ROOT/module-03/stage-1-local/start.sh"
    cd "$LAB_DIR"; git tag -a model-v1 -m "first reproducible model"
    bash .lab/break_it.sh; git revert --no-edit HEAD; python3 src/train.py ) >/dev/null || exit 1
  source "$ROOT/lab/box.sh"
  ( set -e
    solved_pet_lab() { bash "$ROOT/module-00/stage-1-local/start.sh" --solved; cd "$PET_DIR"; use_box; }
    solved_pet_lab
    cp "$ROOT/solutions/pet-service/Dockerfile" "$ROOT/solutions/pet-service/.dockerignore" .
    git add -A; git commit -q -m "safe Dockerfile for the pet service"
    bash .lab/pet_tune.sh; git revert --no-edit HEAD; python3 src/train.py
    git tag -a pet-model-v1 -m "first pet model" ) >/dev/null || exit 1
  use_box
fi

echo "Ready for the next step?"; echo
failed=0
score() {  # name, skill, fix, command...
  local name="$1" skill="$2" fix="$3" line; shift 3
  if line=$("$@" 2>&1); then echo "  [OK]   $name: 3 / 3 · $skill"
  else failed=$((failed + 1)); echo "  [MISS] $name: $(grep -o '[0-9] / 3' <<<"$line" || echo 'not started')"; echo "         fix: $fix"; fi
}
T="$ROOT/lab/checkpoint.sh"; P="${PET_DIR:-$HOME/pet-service}/.lab/checkpoint.sh"
score "Module 00 · Open the Counter"         "save, test and serve a model (Zero to AI Ch 05)" "cd ~/pet-service && bash .lab/checkpoint.sh 0" bash "$P" 0
score "Module 01 · Ship the Model Like Code" "git, seeds and receipts"                         "bash lab/checkpoint.sh 1" bash "$T" 1
score "Module 02 · Pack It Once"             "containers without secrets (Zero to AI Ch 06)"   "bash lab/checkpoint.sh 2" bash "$T" 2
score "Module 03 · No Green, No Ship"        "pipelines and gates (Zero to AI Ch 09)"          "bash lab/checkpoint.sh 3" bash "$T" 3
score "The Pet Shelter Helper, shipped"      "all of it, on your own project"                  "cd ~/pet-service && bash .lab/checkpoint.sh ship" bash "$P" ship
echo
if [ "$failed" -gt 0 ]; then echo "$failed to finish. Run the fix line: it tells you what's missing."; exit 1; fi
echo "You're ready for Zero to AI/ML Systems Engineering, Chapters 05, 06 and 09."
echo "Next prerequisite: Cloud for AI/ML."
