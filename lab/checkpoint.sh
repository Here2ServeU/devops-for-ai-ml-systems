#!/usr/bin/env bash
# Scores your own ~/ticket-triage.   bash .lab/checkpoint.sh <lesson: 1.2, 2.1, 2.2 or 3.1>
# The old numbers still work: 1 is Lesson 1.2, 2 is Lesson 2.1, 3 is Lesson 3.1.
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

# Lesson 2.2 reads compose.yaml from your last commit, the way Docker reads it.
team() {  # a Python test on the finished settings, called s
  git show HEAD:compose.yaml | docker compose --project-directory . -f - config --format json |
    python3 -c "import json, sys; c = json.load(sys.stdin); s = c['services']; sys.exit(0 if ($1) else 1)"
}
two_services()   { team "'api' in s and 'build' in s['api'] and s['logbook']['build']['context'].rstrip('/').endswith('/logbook')"; }
by_name()        { team "(s['api'].get('environment') or {}).get('LOGBOOK_URL', '').rstrip('/') == 'http://logbook:9000' and 'logbook' in s"; }
keeps_notes()    { team "any(v['type'] == 'volume' and v.get('source') and v['target'].rstrip('/') == '/data' for v in s['logbook'].get('volumes', []))"; }

lesson="${1:-}"
case "$lesson" in 1) lesson=1.2 ;; 2) lesson=2.1 ;; 3) lesson=3.1 ;; esac
case "$lesson" in
  1.2) check "The seed is pinned and committed"        "set \"seed\": 42 in params.json, then git commit -am \"pin seed\"" seed_saved
     check "The receipt matches your saved data"      "git restore data/tickets.csv, then python3 src/train.py" receipt_match
     check "The model is tagged model-v1"             "git tag -a model-v1 -m \"first reproducible model\"" tagged ;;
  2.1) check "The image copies only what it needs"      "replace COPY . . with COPY src/ src/ and COPY model/ model/, then commit" no_copy_all
     check ".dockerignore keeps .env and .git out"    "add .env and .git to .dockerignore, then commit" ignores
     check "The container doesn't run as root"        "add a USER line to the Dockerfile, then commit" not_root ;;
  2.2) if ! docker compose version >/dev/null 2>&1; then echo "error: Docker Compose is missing. Run: bash setup/doctor.sh"; exit 2; fi
     check "The team has an api and a logbook"        "add the logbook service with build: ./logbook, then commit compose.yaml" two_services
     check "The api finds the logbook by its name"    "set LOGBOOK_URL to http://logbook:9000 for the api, then commit" by_name
     check "The notes are kept in a named volume"     "give logbook the volume notes:/data, list notes under volumes, then commit" keeps_notes ;;
  3.1) check "The bad change was reverted, not hidden"  "bash .lab/break_it.sh, then git revert --no-edit HEAD" reverted
     check "The quality gate passes"                  "python3 src/train.py, then python3 src/evaluate.py" gate_passes
     check "The bar is still 85%"                     "put \"min_accuracy\": 0.85 back in params.json" bar_kept ;;
  *) echo "Usage: bash .lab/checkpoint.sh <lesson: 1.2, 2.1, 2.2 or 3.1>"; exit 2 ;;
esac
echo
echo "Score: $score / 3"
[ "$score" -eq 3 ] || exit 1
case "$lesson" in
  1.2) echo "You can rebuild this exact model any day you like." ;;
  2.1) echo "You packed a model safely. No secrets in the box." ;;
  2.2) echo "You run a small system: two services, one file, one command." ;;
  3.1) echo "You built a pipeline that refuses to ship a worse model." ;;
esac
