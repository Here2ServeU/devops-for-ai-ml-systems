# Glossary

Every new word in the course, in plain language.

## Lesson 1.1 · The counter

| Word | Plain words |
|---|---|
| **joblib** | A tool that saves a Python object, like a model, to a file. |
| **Unit test** | A small function that checks one promise, and fails loudly when it's broken. |
| **API** | A way for one program to ask another program for something. |
| **Endpoint** | One door of an API, like `/predict`. |
| **FastAPI** | A Python tool for building APIs. It checks every order against a form. |
| **Port** | A numbered door on a computer. The pet service uses 8000, and ticket-triage uses 8080. |
| **`/health`** | "Are you alive?" The program is running. |
| **`/ready`** | "Can you answer?" The model is loaded. |
| **Environment variable** | A setting you give a program from outside its code. |

## Lesson 1.2 · The recipe and the receipt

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

## Lesson 2.1 · The lunchbox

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

## Lesson 2.2 · The team

| Word | Plain words |
|---|---|
| **Service** | One part of your app, like the API or the order book. |
| **Docker Compose** | A tool that starts many containers from one file. |
| **Compose file** | A list of services and settings: `compose.yaml`. |
| **Volume** | Storage that stays after a container is gone. |
| **Network** | How containers reach each other. On it, a service's name is its address. |
| **`localhost`** | "This computer." Inside a container, it means the container itself. |

## Lesson 3.1 · The inspector at the door

| Word | Plain words |
|---|---|
| **Pipeline** | Steps that a robot runs on every change, in the same order. |
| **CI / CD** | Continuous integration (check every change) and continuous delivery (ship what passes). |
| **Quality gate** | A check that blocks a model below the bar. |
| **Exit code** | How programs say if they worked. `0` is success. Anything else stops the pipeline. |
| **Workflow** | A YAML file in `.github/workflows/` that tells GitHub what to run. |
| **Artifact** | A file that a run keeps, like the model card. |
| **F1** | A score from 0 to 1 that's high only when the model is right **and** finds most of what it looks for. |
| **Pull request (PR)** | A proposed change that others can review before it's merged. |

## Course words

| Word | Plain words |
|---|---|
| **Stage** | A group of lessons with one goal. This course has three. |
| **Lab** | The hands-on part of a lesson. You build it in your home folder. |
| **`make check`** | Solves a throwaway copy of the lab, and must end GREEN. |
| **Checkpoint** | `make score`, or `bash .lab/checkpoint.sh 1.2`: scores your own project out of 3. |
| **Practice** | Extra time. You use the same skill on your own model. |
| **ticket-triage** | A tiny model that labels support tickets, at `~/ticket-triage`. |
| **pet-service** | The Pet Shelter Helper's model from the Python course, at `~/pet-service`. |
