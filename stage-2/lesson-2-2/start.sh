#!/usr/bin/env bash
# Lesson 2.2.  bash start.sh            build the lab at ~/ticket-triage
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
open_lab
to_end_of_lesson_2_1
add_logbook
echo "Ready: $LAB  (the logbook is here, and compose.yaml has three missions)"
echo "Next:  cd ~/ticket-triage && cat compose.yaml"
