# Shared helpers for the module start scripts.
# The ticket lab is always ~/ticket-triage (set LAB_DIR to build it somewhere else).
# The pet lab is always ~/pet-service (set PET_DIR to build it somewhere else).
REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
HOME_LAB="$HOME/ticket-triage"
LAB="${LAB_DIR:-$HOME_LAB}"
export LAB_DIR="$LAB"
MARK=".lab/built-by-t2s"
CONTAINER="triage"

die() { echo "error: $1" >&2; exit 1; }

# Only ever delete a folder that this course built.
remove_lab() {
  [ -e "$LAB" ] || return 0
  [ -f "$LAB/$MARK" ] || die "$LAB was not built by this course, so it won't be deleted. Move or rename it, then try again."
  stop_boxes
  rm -rf "$LAB"
}

# Stop this lab's containers, and delete its volume. A throwaway copy must never stop your own.
stop_boxes() {
  command -v docker >/dev/null && docker info >/dev/null 2>&1 || return 0
  if [ "$LAB" = "$HOME_LAB" ]; then docker rm -f "$CONTAINER" >/dev/null 2>&1 || true; fi
  if [ -f "$LAB/compose.yaml" ] && { [ "$LAB" = "$HOME_LAB" ] || [ -n "${COMPOSE_PROJECT_NAME:-}" ]; }; then
    ( cd "$LAB" && docker compose down -v >/dev/null 2>&1 ) || true
  fi
}

# Carry on with the project you have, or build a fresh one
carry_on() {
  if [ -e "$LAB" ]; then
    [ -f "$LAB/$MARK" ] || die "$LAB was not built by this course. Move or rename it, then try again."
    [ -f "$LAB/compose.yaml.fixed" ] || die "$LAB came from an older version of the course. Start over with: start.sh --reset"
  else
    fresh_copy
  fi
  [ -z "$(git -C "$LAB" status --porcelain)" ] || die "you have unsaved changes in $LAB. Commit or git restore them first, or use --reset"
}

clean_lab() {
  if [ ! -e "$LAB" ]; then echo "Nothing to clean: $LAB doesn't exist."; return 0; fi
  remove_lab
  echo "Removed $LAB"
}

fresh_copy() {
  cp -r "$REPO_ROOT/app" "$LAB"
  cd "$LAB"
  python3 src/make_data.py >/dev/null
  mkdir -p .lab
  echo "Built by devops-for-ai-ml-systems. Safe to delete with: start.sh --clean" > "$MARK"
  cp "$REPO_ROOT/lab/teammate.sh" "$REPO_ROOT/lab/break_it.sh" "$REPO_ROOT/lab/checkpoint.sh" .lab/
  first_commit "baseline: ticket-triage model, data and code"
}

first_commit() {
  git init -q -b main
  git config user.name  >/dev/null || git config user.name  "T2S Learner"
  git config user.email >/dev/null || git config user.email "learner@example.com"
  git add -A && git commit -q -m "$1"
}

# Lesson 1.1: the Pet Shelter Helper's model, as a project of its own at ~/pet-service
use_pet_lab() {
  HOME_LAB="$HOME/pet-service"
  LAB="${PET_DIR:-$HOME_LAB}"
  CONTAINER="pets"
}

fresh_pet_copy() {
  cp -r "$REPO_ROOT/pet-service" "$LAB"
  cd "$LAB"
  mkdir -p .lab
  echo "Built by devops-for-ai-ml-systems. Safe to delete with: start.sh --clean" > "$MARK"
  cp "$REPO_ROOT/lab/pet-checkpoint.sh" .lab/checkpoint.sh
  cp "$REPO_ROOT/lab/pet_check.py" "$REPO_ROOT/lab/pet_tune.sh" .lab/
  first_commit "baseline: the Pet Shelter Helper's model"
}

# The three answers from Lesson 1.1, for anyone who starts at a later lesson
solve_pet_lab() {
  cp "$REPO_ROOT/solutions/pet-service/src/"*.py src/
  cp "$REPO_ROOT/solutions/pet-service/tests/"*.py tests/
  git add -A && git commit -q -m "save, test and serve the model"
}

# Lesson 2.1 starts here: seed pinned, model trained, and a pretend secret in .env
to_end_of_1_2() {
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

# Lesson 2.2 starts here: the safe Dockerfile from Lesson 2.1 is committed
to_end_of_2_1() {
  to_end_of_1_2
  cp Dockerfile.fixed Dockerfile && cp .dockerignore.fixed .dockerignore
  git add Dockerfile .dockerignore
  git diff --cached --quiet || git commit -q -m "safe Dockerfile and .dockerignore"
}

# Lesson 3.1 starts here: the two-service compose.yaml from Lesson 2.2 is committed
to_end_of_2_2() {
  to_end_of_2_1
  grep -Eq 'ORDERS_URL.*//orders:8080' compose.yaml || cp compose.yaml.fixed compose.yaml
  git add compose.yaml
  git diff --cached --quiet || git commit -q -m "run the API and the order book together"
}
