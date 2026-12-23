#!/usr/bin/env bash
# Lesson 3.1.  bash start.sh            build the lab at ~/ticket-triage, or carry on with yours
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
to_end_of_2_2
echo "Ready: $LAB  (seed pinned, safe Dockerfile, two services)"
echo "Next:  cd ~/ticket-triage && bash pipeline.sh"
