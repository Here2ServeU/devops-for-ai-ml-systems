#!/usr/bin/env bash
# Module 00, Stage 1.  bash start.sh            build the lab at ~/pet-service
#                      bash start.sh --reset    start over, fresh
#                      bash start.sh --solved   start with Module 00 already done
#                      bash start.sh --clean    remove the lab
set -euo pipefail
source "$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)/lab/common.sh"
use_pet_lab
case "${1:-}" in
  --clean) clean_lab; exit 0 ;;
  --reset) remove_lab ;;
  ""|--solved) ;;
  *) die "unknown option $1 (use --reset, --solved or --clean)" ;;
esac
[ ! -e "$LAB" ] || die "$LAB already exists. Keep working in it, or start over with: start.sh --reset"
fresh_pet_copy
if [ "${1:-}" = --solved ]; then
  solve_pet_lab
  echo "Ready: $LAB  (Module 00 already done)"
else
  echo "Ready: $LAB  (one commit, three missions to go)"
fi
echo "Next:  cd ~/pet-service && python3 -m venv .venv && source .venv/bin/activate"
