# ticket-triage

A tiny model that labels support tickets as urgent or normal.
Used in DevOps for AI/ML Systems (T2S).

    python3 src/train.py      # train, and write the receipt to model/card.json
    python3 src/evaluate.py   # quality gate: exit 1 below min_accuracy
    python3 src/serve.py      # serve on :8080
    bash pipeline.sh          # test -> train -> gate -> build
