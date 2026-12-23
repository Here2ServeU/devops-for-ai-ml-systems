#!/usr/bin/env python3
"""Quality gate: exit 0 if the model's F1 reaches min_f1, exit 1 if not."""
import json
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
bar = json.loads((ROOT / "params.json").read_text())["min_f1"]
scores = json.loads((ROOT / "model" / "metrics.json").read_text())
f1, accuracy = scores["f1"], scores["accuracy"]
if f1 >= bar:
    print(f"GATE PASS  f1 {f1:.3f} >= bar {bar:.2f}  (accuracy {accuracy:.1%})")
    sys.exit(0)
print(f"GATE FAIL  f1 {f1:.3f} <  bar {bar:.2f}  (accuracy {accuracy:.1%})  - this model does not ship")
sys.exit(1)
