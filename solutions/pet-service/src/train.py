#!/usr/bin/env python3
"""Train the adoption model, and write its receipt. Run: python3 src/train.py

Inputs : data/pets.csv, params.json, this code, the pinned tools
Outputs: model/model.joblib, model/metrics.json, model/card.json
"""
import hashlib
import json
import platform
import subprocess

import joblib
from sklearn.linear_model import LogisticRegression
from sklearn.metrics import accuracy_score, f1_score

from shelter import DATA, MODEL_FILE, ROOT, load_pets, split


def fingerprint(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()[:16]


def git(*args):
    done = subprocess.run(["git", *args], cwd=ROOT, capture_output=True, text=True)
    return done.stdout.strip()


params = json.loads((ROOT / "params.json").read_text())
X, y = load_pets()
X_train, X_val, y_train, y_val = split(X, y, params["seed"])

model = LogisticRegression(max_iter=1000, class_weight=params["class_weight"])
model.fit(X_train, y_train)
guesses = model.predict(X_val)
f1 = round(f1_score(y_val, guesses, zero_division=0), 3)
accuracy = round(accuracy_score(y_val, guesses), 3)
print(f"trained on {len(X_train)} pets · f1 {f1:.3f} · accuracy {accuracy:.1%} on {len(X_val)} validation pets")

MODEL_FILE.parent.mkdir(exist_ok=True)
# Mission 1: save the model AND its column names
joblib.dump({"model": model, "columns": list(X.columns)}, MODEL_FILE)

if not MODEL_FILE.exists():
    raise SystemExit("WARNING the model was not saved. When this program ends, the model is gone.")

# The receipt: what this model was made from, and how good it is
dirty = git("status", "--porcelain", "--", "src", "data", "params.json", "requirements.txt")
card = {
    "git_commit": (git("rev-parse", "--short", "HEAD") or "no-git") + ("-dirty" if dirty else ""),
    "data_sha256": fingerprint(DATA),
    "params": params,
    "python": platform.python_version(),
    "f1": f1,
    "accuracy": accuracy,
    "model_sha256": fingerprint(MODEL_FILE),
}
(MODEL_FILE.parent / "metrics.json").write_text(json.dumps({"f1": f1, "accuracy": accuracy}, indent=2) + "\n")
(MODEL_FILE.parent / "card.json").write_text(json.dumps(card, indent=2) + "\n")
print(f"saved -> {MODEL_FILE.name} · model sha256 {card['model_sha256']}")
