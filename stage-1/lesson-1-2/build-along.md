# Build-along sheet · Lesson 1.2 · Ship the Model Like Code

| Field | |
|---|---|
| **Block added** | The recipe and the receipt · *pin what decides the model* · seed, git, model card |
| **Memory hook** | Same inputs, same model. |

## You do (one action per line)

1. `make local`, then `cd ~/ticket-triage`.
2. Train twice → two different fingerprints.
3. Pin `"seed": 42`, train twice → one fingerprint (92.9%).
4. Commit, train, read `model/card.json` → no `-dirty`. Tag it `model-v1`.
5. `bash .lab/teammate.sh`, find the change with the receipt and `git status` (81.7%).
6. `git restore`, retrain → the same fingerprint is back.

## Checkpoint

`bash .lab/checkpoint.sh 1.2` says `Score: 3 / 3`, and `make check` ends with **Lesson 1.2 checks: GREEN**.

## Stuck?

| You see | Do this |
|---|---|
| `already exists` | Keep working in it, or `make reset` |
| `git_commit` ends in `-dirty` | Commit your change, then train again |

## Recall question (opens Lesson 2.1)

*Name the four inputs that decide a model.* → Code, data, settings and Python version.
