#!/usr/bin/env bash
# Scores your own ~/pet-service.   bash .lab/checkpoint.sh 1.1     Lesson 1.1's three missions
#                                  bash .lab/checkpoint.sh ship    the practice steps in Lessons 1.2, 2.1 and 3.1
# It only reads your project. It changes nothing.
cd "${PET_DIR:-$HOME/pet-service}" || exit 2
PY=python3; [ -x .venv/bin/python ] && PY=.venv/bin/python
if ! $PY -c 'import fastapi, sklearn, httpx2' 2>/dev/null; then
  echo "error: you're outside the box. Run: source .venv/bin/activate && pip install -r requirements.txt"; exit 2
fi
case "${1:-}" in 1.1) set -- 0 ;; esac    # the old name for Lesson 1.1
exec $PY -B .lab/pet_check.py "${1:-}"
