# Glossary

Every new word in the course, in plain language.

## Chapter 01 · The recipe and the receipt

| Word | Plain words |
|---|---|
| **Reproducible** | Same inputs give the same model, every time. |
| **Seed** | The starting point for random numbers. Pin it, and training stops depending on luck. |
| **Params** | Training settings (seed, epochs, learning rate), kept in a file in git. |
| **Fingerprint (sha256)** | A string that changes if even one byte of a file changes. |
| **Model card / receipt** | What made a model, and how good it is. Here: `model/card.json`. |
| **Commit** | A saved snapshot with an ID, an author and a message. |
| **HEAD** | Where you are now: usually the latest commit. |
| **`-dirty`** | The model was trained with unsaved changes, so nobody can rebuild it. |
| **`git restore`** | Throw away edits you haven't committed. |
| **`git revert`** | Undo a commit by adding a new one. Safe when others share the code. |
| **Tag** | A permanent name for a commit, like `model-v1`. |

## Chapter 02 · The lunchbox

| Word | Plain words |
|---|---|
| **Image** | A packed, read-only box built from a Dockerfile. |
| **Container** | A running copy of an image. Start many; throw them away. |
| **Dockerfile** | The recipe for the box: `FROM`, `COPY`, `RUN`, `USER`, `CMD`. |
| **Layer** | One Dockerfile step, saved. Deleting a file in a later layer doesn't remove it from the earlier one. |
| **Base image** | Where you start, for example `python:3.12-slim`. |
| **Registry** | Where images are stored and shared. |
| **`.dockerignore`** | Files that must never be copied into the image. |
| **Root** | The all-powerful user. Don't run your model as root. |
| **Health check** | A small command Docker runs to see if the app really answers. |

## Chapter 03 · The inspector at the door

| Word | Plain words |
|---|---|
| **Pipeline** | Steps that a robot runs on every change, in the same order. |
| **CI / CD** | Continuous integration (check every change) and continuous delivery (ship what passes). |
| **Quality gate** | A check that blocks a model below the bar. |
| **Exit code** | How programs say if they worked. `0` is success. Anything else stops the pipeline. |
| **Workflow** | A YAML file in `.github/workflows/` that tells GitHub what to run. |
| **Artifact** | A file that a run keeps, like the model card. |
| **Pull request (PR)** | A proposed change that others can review before it's merged. |

## Course words

| Word | Plain words |
|---|---|
| **Stage 1 · Do the lab** | Build the lab at `~/ticket-triage` and solve it yourself. |
| **Stage 2 · Check it** | `make check` solves a throwaway copy and must end GREEN. |
| **Checkpoint** | `make score`, or `bash .lab/checkpoint.sh 1`: scores your own project out of 3. |
