# Build-along sheet · Lesson 1.1 · Open the Counter

| Field | |
|---|---|
| **Block added** | The counter · *a saved, tested model that answers questions* · joblib, unit tests, FastAPI |
| **Memory hook** | Save it. Test it. Serve it. |

## You do (one action per line)

1. `make local`, then `cd ~/pet-service`. Build the box and step into it.
2. `python3 src/train.py` → F1 0.455, and a warning: the model is gone.
3. Mission 1: add the `joblib.dump` line. Train again → `saved -> model.joblib`.
4. Mission 2: add `test_finds_some_pets` → `Ran 3 tests`, `OK`.
5. Mission 3: add the `/predict` door. Start the server.
6. Ask about a kitten → `0.844`. Ask about a dragon → refused.
7. Delete the model file, restart → `/health` says yes, `/ready` says no. Train again, restart.
8. Commit. The model file stays out of git.

## Checkpoint

`bash .lab/checkpoint.sh 1.1` says `Score: 3 / 3`, and `make check` ends with **Lesson 1.1 checks: GREEN**.

## Stuck?

| You see | Do this |
|---|---|
| `No module named ...` | `source .venv/bin/activate` |
| `address already in use` | Stop the other server with **Ctrl + C**, or use `--port 8001` |

## Recall question (opens Lesson 1.2)

*What's the difference between `/health` and `/ready`?* → Alive, and able to answer.
