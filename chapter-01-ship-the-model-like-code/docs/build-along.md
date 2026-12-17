# Build-along sheet · Chapter 01 · Ship the Model Like Code

| Field | |
|---|---|
| **Block added** | The recipe and the receipt · *pin what decides the model* · seed, git, model card |
| **Memory hook** | Same inputs, same model. |

## You do (one action per line)

1. `make local`, then `cd ~/ticket-triage`.
2. Train twice → two different fingerprints.
3. Pin `"seed": 42`, train twice → one fingerprint (92.9%).
4. Commit, train, read `model/card.json` → no `-dirty`.
5. `bash .lab/teammate.sh`, find the change with `git status` and the receipt (81.7%).
6. `git restore`, retrain → the same fingerprint is back. Tag it `model-v1`.

## Checkpoint

`bash .lab/checkpoint.sh 1` says `Score: 3 / 3`, and `make check` ends with **Chapter 01 checks: GREEN**.

## Stuck?

| You see | Do this |
|---|---|
| `already exists` | Keep working in it, or `make reset` |
| `git_commit` ends in `-dirty` | Commit your change, then train again |

## Recall question (opens Chapter 02)

*Name the four inputs that decide a model.* → Code, data, params, environment.
