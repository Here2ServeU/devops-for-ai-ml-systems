# Build-along sheet · Lesson 3.1 · No Green, No Ship

| Field | |
|---|---|
| **Block added** | The inspector at the door · *the same checks on every change* · pipeline, quality gate, GitHub Actions |
| **Memory hook** | No green, no ship. |

## You do (one action per line)

1. `make local`, then `cd ~/ticket-triage`.
2. `bash pipeline.sh` → GREEN (92.9%).
3. `bash .lab/break_it.sh`, run it again → tests OK, GATE FAIL (48.3%).
4. `git show HEAD`, then `git revert --no-edit HEAD` → GREEN.
5. Push it to GitHub and watch the same steps run there.
6. Push the bad change → red on GitHub. Revert → green.
7. `docker compose up -d --build --wait`, then `make ready` from the course folder → GREEN.

## Checkpoint

`bash .lab/checkpoint.sh 3.1` says `Score: 3 / 3`, and `make check` ends with **Lesson 3.1 checks: GREEN**.

## Stuck?

| You see | Do this |
|---|---|
| Push refused: `without workflow scope` | `gh auth login -s workflow`, then push again |
| You want to lower the bar | Don't. Find the change instead |

## Recall question (course review)

*All tests passed, but the model got worse. What catches it?* → The quality gate, with a bar set in advance.
