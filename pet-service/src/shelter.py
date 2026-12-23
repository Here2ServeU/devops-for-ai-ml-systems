"""Shared by train.py, evaluate.py, serve.py and the tests: load, clean and split the pets."""
import os
from pathlib import Path

import joblib
import pandas as pd
from sklearn.model_selection import train_test_split

ROOT = Path(__file__).resolve().parent.parent
DATA = ROOT / "data" / "pets.csv"
# The setting comes from outside the code, so the same code runs anywhere.
MODEL_FILE = Path(os.environ.get("MODEL_FILE", ROOT / "model" / "model.joblib"))
CLUES = ["age_years", "kind", "size", "house_trained"]


def to_clues(pets):
    """Turn words into 1/0 columns, like Lesson 2.2 of the Python course."""
    return pd.get_dummies(pets[CLUES], columns=["kind", "size", "house_trained"])


def load_pets():
    """The 973 pets with an age: their 10 clues, and the answer."""
    pets = pd.read_csv(DATA).dropna(subset=["age_years"])
    return to_clues(pets), pets["adopted_soon"]


def split(X, y, seed):
    """Study, practice quiz, final exam. This project never opens the final exam pile."""
    X_rest, _, y_rest, _ = train_test_split(X, y, test_size=0.2, random_state=seed, stratify=y)
    return train_test_split(X_rest, y_rest, test_size=0.25, random_state=seed, stratify=y_rest)


def load_model():
    """Read the saved model back: the model, and the clue columns it learned from."""
    return joblib.load(MODEL_FILE)
