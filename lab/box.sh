# For the lesson checks only: step into a box (a venv) with the pinned pet-service tools.
# Set PET_VENV to a venv folder to build it once and reuse it. Otherwise it's built in $TMP.
use_box() {
  local box="${PET_VENV:-$TMP/box}" need="$PET_DIR/requirements.txt"
  [ -x "$box/bin/python" ] || python3 -m venv "$box"
  cmp -s "$need" "$box/built-from.txt" || { "$box/bin/pip" install -q --disable-pip-version-check -r "$need"; cp "$need" "$box/built-from.txt"; }
  export PATH="$box/bin:$PATH"
}

# A solved pet lab, for the practice steps in Lessons 1.2, 2.1 and 3.1
solved_pet_lab() {
  bash "$REPO/stage-1/lesson-1-1/start.sh" --solved >/dev/null
  cd "$PET_DIR"
  use_box
}
