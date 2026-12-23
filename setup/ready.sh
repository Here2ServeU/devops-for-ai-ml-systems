#!/usr/bin/env bash
# Ready for the next course? Proves it with your own two projects.
#   bash setup/ready.sh               scores ~/pet-service and ~/ticket-triage
#   bash setup/ready.sh --solution    scores two solved throwaway copies (CI runs this)
set -uo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
if [ "${1:-}" = --solution ]; then
  TMP="$(mktemp -d)"; trap 'rm -rf "$TMP"' EXIT
  export LAB_DIR="$TMP/ticket-triage" PET_DIR="$TMP/pet-service" REPO="$ROOT"
  ( set -e
    bash "$ROOT/stage-2/lesson-2-2/start.sh"
    cd "$LAB_DIR"; cp "$ROOT/solutions/ticket-triage/compose.yaml" .; git commit -qam "finish the compose file"
    git tag -a model-v1 -m "first reproducible model"
    bash .lab/break_it.sh; git revert --no-edit HEAD; python3 src/train.py ) >/dev/null || exit 1
  source "$ROOT/lab/box.sh"
  ( set -e
    solved_pet_lab
    cp "$ROOT/solutions/pet-service/Dockerfile" "$ROOT/solutions/pet-service/.dockerignore" .
    git add -A; git commit -q -m "safe Dockerfile for the pet service"
    bash .lab/pet_tune.sh; git revert --no-edit HEAD; python3 src/train.py
    git tag -a pet-model-v1 -m "first pet model" ) >/dev/null || exit 1
  use_box
fi

echo "Ready for the next course?"; echo
failed=0
score() {  # lesson, skill, fix, command...
  local name="$1" skill="$2" fix="$3" line; shift 3
  if line=$("$@" 2>&1); then echo "  [OK]   $name: 3 / 3 · $skill"
  else failed=$((failed + 1)); echo "  [MISS] $name: $(grep -o '[0-9] / 3' <<<"$line" || echo 'not started')"; echo "         fix: $fix"; fi
}
T="$ROOT/lab/checkpoint.sh"; P="${PET_DIR:-$HOME/pet-service}/.lab/checkpoint.sh"
score "1.1 Open the Counter"               "save, test and serve a model"   "cd ~/pet-service && bash .lab/checkpoint.sh 1.1" bash "$P" 0
score "1.2 Ship the Model Like Code"       "rebuild the same model"         "bash lab/checkpoint.sh 1.2" bash "$T" 1.2
score "2.1 Pack It Once"                   "a safe box, with no secrets"    "bash lab/checkpoint.sh 2.1" bash "$T" 2.1
score "2.2 Run a Team With Docker Compose" "two services, one file"         "bash lab/checkpoint.sh 2.2" bash "$T" 2.2
score "3.1 No Green, No Ship"              "stop a worse model"             "bash lab/checkpoint.sh 3.1" bash "$T" 3.1
echo
if bash "$P" ship >/dev/null 2>&1; then echo "  [BONUS] The practice steps: your Pet Shelter Helper is shipped too"
else echo "  [BONUS] Not done yet, and that's fine: ship your Pet Shelter Helper in the PRACTICE.md pages"; fi
echo
if [ "$failed" -gt 0 ]; then echo "$failed to finish. Run the fix line: it tells you what's missing."; exit 1; fi
echo "You're ready for the next course: Cloud for AI/ML Systems."
echo "You also have the skills for Zero to AI/ML Systems Engineering, Chapters 06, 09, 14 and 15."
