#!/usr/bin/env bash
# Chapter 02, Stage 1.  bash start.sh            build the lab at ~/ticket-triage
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
if [ -e "$LAB" ]; then [ -f "$LAB/$MARK" ] || die "$LAB was not built by this course. Move or rename it, then try again."; else fresh_copy; fi
[ -z "$(git -C "$LAB" status --porcelain)" ] || die "you have unsaved changes in $LAB. Commit or git restore them first, or use --reset"
to_end_of_chapter_1
echo "Ready: $LAB  (seed pinned, model trained, a .env secret present)"
echo "Next:  cd ~/ticket-triage && cat Dockerfile"
