# Shared helpers for the module start scripts.
# The ticket lab is always ~/ticket-triage (set LAB_DIR to build it somewhere else).
# The pet lab is always ~/pet-service (set PET_DIR to build it somewhere else).
REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
LAB="${LAB_DIR:-$HOME/ticket-triage}"
export LAB_DIR="$LAB"
MARK=".lab/built-by-t2s"
CONTAINER="triage"

die() { echo "error: $1" >&2; exit 1; }

# Only ever delete a folder that this course built.
remove_lab() {
  [ -e "$LAB" ] || return 0
  [ -f "$LAB/$MARK" ] || die "$LAB was not built by this course, so it won't be deleted. Move or rename it, then try again."
  rm -rf "$LAB"
}

clean_lab() {
  if [ ! -e "$LAB" ]; then echo "Nothing to clean: $LAB doesn't exist."; return 0; fi
  if command -v docker >/dev/null && docker info >/dev/null 2>&1; then docker rm -f "$CONTAINER" >/dev/null 2>&1 || true; fi
  remove_lab
  echo "Removed $LAB"
}

fresh_copy() {
  cp -r "$REPO_ROOT/app" "$LAB"
  cd "$LAB"
  python3 src/make_data.py >/dev/null
  mkdir -p .lab
  echo "Built by devops-for-ai-ml-systems. Safe to delete with: start.sh --clean" > "$MARK"
  cp "$REPO_ROOT/module-01/stage-1-local/teammate.sh" \
     "$REPO_ROOT/module-03/stage-1-local/break_it.sh" \
     "$REPO_ROOT/lab/checkpoint.sh" .lab/
  first_commit "baseline: ticket-triage model, data and code"
}

first_commit() {
  git init -q -b main
  git config user.name  >/dev/null || git config user.name  "T2S Learner"
  git config user.email >/dev/null || git config user.email "learner@example.com"
  git add -A && git commit -q -m "$1"
}

# Module 00: the Pet Shelter Helper's model, as a project of its own at ~/pet-service
use_pet_lab() {
  LAB="${PET_DIR:-$HOME/pet-service}"
  CONTAINER="pets"
}

fresh_pet_copy() {
  cp -r "$REPO_ROOT/pet-service" "$LAB"
  cd "$LAB"
  mkdir -p .lab
  echo "Built by devops-for-ai-ml-systems. Safe to delete with: start.sh --clean" > "$MARK"
  cp "$REPO_ROOT/lab/pet-checkpoint.sh" .lab/checkpoint.sh
  cp "$REPO_ROOT/lab/pet_check.py" "$REPO_ROOT/module-03/stage-1-local/pet_tune.sh" .lab/
  first_commit "baseline: the Pet Shelter Helper's model"
}

# The three answers from Module 00, for anyone who starts at a later module
solve_pet_lab() {
  cp "$REPO_ROOT/solutions/pet-service/src/"*.py src/
  cp "$REPO_ROOT/solutions/pet-service/tests/"*.py tests/
  git add -A && git commit -q -m "save, test and serve the model"
}

# Module 02 starts here: seed pinned, model trained, and a pretend secret in .env
to_end_of_module_1() {
  cd "$LAB"
  python3 - <<'P'
import json
p = json.load(open("params.json"))
p["seed"] = 42 if p["seed"] is None else p["seed"]
with open("params.json", "w") as f:
    f.write(json.dumps(p, indent=2) + "\n")
P
  git add params.json
  git diff --cached --quiet || git commit -q -m "pin seed for reproducible training"
  printf 'HF_TOKEN=hf_lab_example_not_a_real_token\n' > .env && chmod 600 .env
  python3 src/train.py >/dev/null
}

# Module 03 starts here: the safe Dockerfile from Module 02 is committed
to_end_of_module_2() {
  to_end_of_module_1
  cp Dockerfile.fixed Dockerfile && cp .dockerignore.fixed .dockerignore
  git add Dockerfile .dockerignore
  git diff --cached --quiet || git commit -q -m "safe Dockerfile and .dockerignore"
}
