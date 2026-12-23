# Module Template

Every module uses the same layout and the same stages. It matches the other T2S courses.

```text
module-NN/
  README.md          The lesson and lab guide, step by step, with "You should see"
  Makefile           One command per step (see below)
  stage-1-local/     The lab scripts. Free, on your laptop
  tests/e2e.sh       Stage 2: solves a throwaway copy of the lab end to end
  docs/build-along.md  One page: steps, checkpoint, stuck cards, recall question
```

| Command | What it does |
|---|---|
| `make local` | Stage 1: builds the lab at `~/ticket-triage` (Module 00: `~/pet-service`) |
| `make reset` | Stage 1: starts over, fresh |
| `make clean` | Stage 1: removes the lab |
| `make score` | Stage 1: scores your own lab out of 3 |
| `make check` | Stage 2: solves a throwaway copy end to end; must end GREEN |

## The rules every module follows

- **Show the real command first.** `make` repeats what the README taught.
- **One idea per section,** and one lab that scores you at the end.
- **Then use it on your own model.** Modules 01, 02 and 03 end with a pet-service step.
- **Never delete what the lab didn't build.**
- **No real secrets.** The token in Module 02 is fake, and it says so.
