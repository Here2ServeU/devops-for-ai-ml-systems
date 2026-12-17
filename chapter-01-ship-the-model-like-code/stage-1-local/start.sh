#!/usr/bin/env bash
# Chapter 01, Stage 1.  bash start.sh            build the lab at ~/ticket-triage
#                       bash start.sh --reset    start over, fresh
#                       bash start.sh --clean    remove the lab
set -euo pipefail
source "$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)/lab/common.sh"
case "${1:-}" in
  --clean) clean_lab; exit 0 ;;
  --reset) remove_lab ;;
  "") ;;
  *) die "unknown option $1 (use --reset or --clean)" ;;
esac
[ ! -e "$LAB" ] || die "$LAB already exists. Keep working in it, or start over with: start.sh --reset"
fresh_copy
echo "Ready: $LAB  (one commit, seed NOT pinned yet)"
echo "Next:  cd ~/ticket-triage && git log --oneline"
