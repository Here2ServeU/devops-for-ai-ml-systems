"""Run: python3 -m unittest discover -s tests -v"""
import sys
import unittest
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent.parent / "src"))
from shelter import load_model, load_pets  # noqa: E402


class TestData(unittest.TestCase):
    def test_blank_ages_are_dropped(self):
        X, y = load_pets()
        self.assertEqual(len(X), 973)
        self.assertEqual(int(X["age_years"].isna().sum()), 0)


class TestModel(unittest.TestCase):
    def test_saved_model_remembers_its_columns(self):
        X, _ = load_pets()
        self.assertEqual(load_model()["columns"], list(X.columns))

    # Mission 2: catch a Desert Forecaster, a model that always says no
    def test_finds_some_pets(self):
        saved = load_model()
        X, _ = load_pets()
        yes_count = saved["model"].predict(X).sum()
        self.assertGreater(yes_count, 0, "this model never says yes")


if __name__ == "__main__":
    unittest.main()
