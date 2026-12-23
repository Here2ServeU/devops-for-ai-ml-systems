"""The checks behind .lab/checkpoint.sh in ~/pet-service. Read-only: it changes nothing in your project."""
import json
import os
import re
import subprocess
import sys
import tempfile
from pathlib import Path

ROOT = Path.cwd()


def run(*command, **env):
    return subprocess.run(command, cwd=ROOT, capture_output=True, text=True, env={**os.environ, **env})


def saved(path):
    """A file as it is in your last commit, not just on your disk."""
    done = run("git", "show", f"HEAD:{path}")
    return done.stdout if done.returncode == 0 else ""


def python(code, **env):
    return run(sys.executable, "-B", "-c", "import sys; sys.path.insert(0, 'src')\n" + code, **env).returncode == 0


def tests_pass(model_file=None):
    env = {"MODEL_FILE": str(model_file)} if model_file else {}
    return run(sys.executable, "-B", "-m", "unittest", "discover", "-s", "tests", **env).returncode == 0


def model_saved():
    return python("from shelter import load_model, load_pets\n"
                  "s = load_model(); X, y = load_pets()\n"
                  "assert s['columns'] == list(X.columns); s['model'].predict(X)")


def tests_catch_always_no():
    """Your tests must pass on your model, and fail on one that always says no."""
    if not tests_pass():
        return False
    with tempfile.TemporaryDirectory() as folder:
        fake = Path(folder) / "always_no.joblib"
        made = python("import os, joblib\nfrom sklearn.dummy import DummyClassifier\nfrom shelter import load_pets\n"
                      "X, y = load_pets()\n"
                      "m = DummyClassifier(strategy='constant', constant=0).fit(X, y)\n"
                      "joblib.dump({'model': m, 'columns': list(X.columns)}, os.environ['FAKE'])", FAKE=str(fake))
        return made and not tests_pass(fake)


def door_answers():
    return python("from fastapi.testclient import TestClient\nfrom serve import app\n"
                  "door = TestClient(app)\n"
                  "pet = {'age_years': 0, 'kind': 'cat', 'size': 'small', 'house_trained': 'yes'}\n"
                  "good = door.post('/predict', json=pet)\n"
                  "assert good.status_code == 200 and good.json()['adopted_soon'] is True\n"
                  "assert abs(good.json()['chance'] - 0.844) < 0.02\n"
                  "assert door.post('/predict', json={**pet, 'kind': 'dragon'}).status_code == 422")


def receipt_and_tag():
    try:
        commit = json.loads((ROOT / "model" / "card.json").read_text())["git_commit"]
    except (OSError, ValueError, KeyError):
        return False
    return ("dirty" not in commit and run("git", "cat-file", "-e", commit).returncode == 0
            and run("git", "rev-parse", "-q", "--verify", "refs/tags/pet-model-v1").returncode == 0)


def packed_safely():
    box, ignored = saved("Dockerfile"), saved(".dockerignore").splitlines()
    users = re.findall(r"^USER +(\S+)", box, flags=re.M)
    return (bool(users) and users[-1] not in ("root", "0") and not re.search(r"^COPY +\. ", box, flags=re.M)
            and "requirements.txt" in box and ".env" in ignored and ".git" in ignored)


def gated():
    params = json.loads((ROOT / "params.json").read_text())
    reverted = 'Revert "tune: higher accuracy' in run("git", "log", "--format=%s").stdout
    return reverted and params["min_f1"] == 0.4 and run(sys.executable, "-B", "src/evaluate.py").returncode == 0


CHECKS = {
    "0": ([("Mission 1 · the model is saved", model_saved,
            "add the joblib.dump line to src/train.py, then run python3 src/train.py"),
           ("Mission 2 · your test catches a model that always says no", tests_catch_always_no,
            "in tests/test_model.py, count the yes answers and assert there's more than 0"),
           ("Mission 3 · the /predict door answers", door_answers,
            "add @app.post(\"/predict\") to src/serve.py; return adopted_soon and chance")],
          "Your model is saved, tested and online. Other programs can ask it now."),
    "ship": ([("Lesson 1.2 · clean receipt, tagged pet-model-v1", receipt_and_tag,
               "commit, run python3 src/train.py, then git tag -a pet-model-v1 -m \"first pet model\""),
              ("Lesson 2.1 · packed safely", packed_safely,
               "write a Dockerfile and .dockerignore (copy only what it needs, not as root), then commit"),
              ("Lesson 3.1 · the fake improvement was blocked and reverted", gated,
               "do Lesson 3.1's practice step, git revert it, then run bash pipeline.sh")],
             "You shipped the Pet Shelter Helper: rebuildable, packed safely, and gated."),
}

choice = sys.argv[1] if len(sys.argv) > 1 else ""
if choice not in CHECKS:
    print("Usage: bash .lab/checkpoint.sh 1.1    (or: ship)")
    sys.exit(2)
checks, win = CHECKS[choice]
score = 0
for name, check, hint in checks:
    ok = check()
    score += ok
    print(f"  [OK]   {name}" if ok else f"  [MISS] {name}  -> {hint}")
print(f"\nScore: {score} / {len(checks)}")
if score < len(checks):
    sys.exit(1)
print(win)
