#!/usr/bin/env bash
# Lesson 2.2.  bash start.sh            build the lab at ~/ticket-triage, or carry on with yours
#              bash start.sh --reset    start over, fresh
#              bash start.sh --clean    remove the lab
set -euo pipefail
source "$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)/lab/common.sh"
case "${1:-}" in
  --clean) clean_lab; exit 0 ;;
  --reset) remove_lab ;;
  "") ;;
  *) die "unknown option $1 (use --reset or --clean)" ;;
esac
carry_on
to_end_of_2_1
echo "Ready: $LAB  (model trained, safe Dockerfile, a team of one in compose.yaml)"
echo "Next:  cd ~/ticket-triage && cat compose.yaml"
