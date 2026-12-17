#!/usr/bin/env bash
# Scores your own ~/ticket-triage.   bash .lab/checkpoint.sh <chapter: 1, 2 or 3>
# It only reads your project. It changes nothing.
cd "${LAB_DIR:-$HOME/ticket-triage}" || exit 2
score=0
check() {  # name, hint, command...
  local name="$1" hint="$2"; shift 2
  if "$@" >/dev/null 2>&1; then echo "  [OK]   $name"; score=$((score + 1)); else echo "  [MISS] $name  -> $hint"; fi
}
json() { python3 -c "import json,sys; print(json.load(open(sys.argv[1]))[sys.argv[2]])" "$1" "$2"; }

seed_saved()     { git show HEAD:params.json | grep -Eq '"seed": *[0-9]+'; }
receipt_clean()  { local c; c=$(json model/card.json git_commit); [[ "$c" != *dirty* && "$c" != no-git ]] && git cat-file -e "$c"; }
receipt_match()  { [ "$(json model/card.json data_sha256)" = "$(git show HEAD:data/tickets.csv | sha256sum | cut -c1-16)" ] && receipt_clean; }
tagged()         { git rev-parse -q --verify refs/tags/model-v1; }

df_saved()       { git show HEAD:Dockerfile; }
no_copy_all()    { ! df_saved | grep -Eq '^COPY +\. '; }
ignores()        { git show HEAD:.dockerignore | grep -qx '.env' && git show HEAD:.dockerignore | grep -qx '.git'; }
not_root()       { df_saved | grep -Eq '^USER ' && ! df_saved | grep -Eq '^USER +(root|0)'; }

gate_passes()    { python3 src/evaluate.py; }
bar_kept()       { [ "$(json params.json min_accuracy)" = "0.85" ]; }
reverted()       { git log --format=%s | grep -q '^Revert "tune: faster training'; }

case "${1:-}" in
  1) check "The seed is pinned and committed"        "set \"seed\": 42 in params.json, then git commit -am \"pin seed\"" seed_saved
     check "The receipt matches your saved data"      "git restore data/tickets.csv, then python3 src/train.py" receipt_match
     check "The model is tagged model-v1"             "git tag -a model-v1 -m \"first reproducible model\"" tagged ;;
  2) check "The image copies only what it needs"      "replace COPY . . with COPY src/ src/ and COPY model/ model/, then commit" no_copy_all
     check ".dockerignore keeps .env and .git out"    "add .env and .git to .dockerignore, then commit" ignores
     check "The container doesn't run as root"        "add a USER line to the Dockerfile, then commit" not_root ;;
  3) check "The bad change was reverted, not hidden"  "bash .lab/break_it.sh, then git revert --no-edit HEAD" reverted
     check "The quality gate passes"                  "python3 src/train.py, then python3 src/evaluate.py" gate_passes
     check "The bar is still 85%"                     "put \"min_accuracy\": 0.85 back in params.json" bar_kept ;;
  *) echo "Usage: bash .lab/checkpoint.sh <chapter: 1, 2 or 3>"; exit 2 ;;
esac
echo
echo "Score: $score / 3"
[ "$score" -eq 3 ] || exit 1
case "$1" in
  1) echo "You can rebuild this exact model any day you like." ;;
  2) echo "You packed a model safely. No secrets in the box." ;;
  3) echo "You built a pipeline that refuses to ship a worse model." ;;
esac
