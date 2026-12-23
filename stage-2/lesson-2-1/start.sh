#!/usr/bin/env bash
# Lesson 2.1.  bash start.sh            build the lab at ~/ticket-triage, or carry on with yours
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
to_end_of_1_2
echo "Ready: $LAB  (seed pinned, model trained, a .env secret present)"
echo "Next:  cd ~/ticket-triage && cat Dockerfile"
