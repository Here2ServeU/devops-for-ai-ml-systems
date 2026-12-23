#!/usr/bin/env bash
# Lesson 3.1 practice: pretend a teammate found a way to raise the pet model's accuracy.
set -e
cd "${PET_DIR:-$HOME/pet-service}"
grep -q '"class_weight": "balanced"' params.json || { echo "nothing to change: it's already tuned. Run: git revert --no-edit HEAD"; exit 1; }
[ -z "$(git status --porcelain)" ] || { echo "error: you have unsaved changes. Commit them first."; exit 1; }
python3 - <<'P'
from pathlib import Path
p = Path("params.json"); p.write_text(p.read_text().replace('"class_weight": "balanced"', '"class_weight": null'))
P
git commit -qam "tune: higher accuracy (63% to 78%)"
echo "A teammate just committed: 'tune: higher accuracy (63% to 78%)'. Sounds great. Run the pipeline."
