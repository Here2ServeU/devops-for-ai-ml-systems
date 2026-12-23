# Course map: the bakery

**Course 3 of 12** · Foundations 3 of 4 · 120 minutes · 3 stages, 5 lessons, in sections of 3 to 5 minutes, plus a lab

## The one picture

Your model is a cake, and you run the bakery: **the counter, the recipe, the lunchbox, and the inspector at the door.**

```text
  Python course ──▶ 1.1 The counter ──▶ 1.2 The recipe ──▶ 2.1 The lunchbox ──▶ 2.2 The team ──▶ 3.1 The inspector ──▶ users
                    save, test, serve   and its receipt    one safe box         two boxes         no green, no ship
```

## Stage 1: Serve It and Save the Recipe (50 min)

**Goal:** put a model online, then make sure you can bake the same one again.

| Lesson | Section | Time |
|---|---|:-:|
| **[1.1 Open the Counter](stage-1/lesson-1-1/README.md)** | The Model That Vanished | 3 min |
| | Save and Test It | 5 min |
| | Serve It | 4 min |
| | Alive or Ready? | 4 min |
| | Lab and checkpoint | 9 min |
| **[1.2 Ship the Model Like Code](stage-1/lesson-1-2/README.md)** | Two Runs, Two Models | 4 min |
| | The Four Inputs | 4 min |
| | Git, Your Time Machine | 4 min |
| | A Receipt for Every Model | 4 min |
| | Lab and checkpoint | 9 min |

## Stage 2: Pack It and Run It (45 min)

**Goal:** put the model in one safe box, then run a small team of boxes.

| Lesson | Section | Time |
|---|---|:-:|
| **[2.1 Pack It Once](stage-2/lesson-2-1/README.md)** | Works on My Machine | 3 min |
| | Image vs Container | 4 min |
| | The Dockerfile, Line by Line | 5 min |
| | What Never Goes in the Box | 4 min |
| | Lab and checkpoint | 9 min |
| **[2.2 Run a Team With Docker Compose](stage-2/lesson-2-2/README.md)** | Why One Box Is Not Enough | 3 min |
| | The Compose File | 5 min |
| | Start, Check, Stop | 4 min |
| | Lab and checkpoint | 8 min |

## Stage 3: Guard the Door (25 min)

**Goal:** stop a bad model before users meet it.

| Lesson | Section | Time |
|---|---|:-:|
| **[3.1 No Green, No Ship](stage-3/lesson-3-1/README.md)** | The Harmless Change | 4 min |
| | The Quality Gate | 4 min |
| | GitHub Actions, Line by Line | 5 min |
| | When It Is Red | 3 min |
| | Lab and checkpoint | 9 min |

## The promise, and what proves it

`make ready` checks one lesson for each part.

| The promise | Lesson | What proves it |
|---|:-:|---|
| **Online** | 1.1 | The kitten gets `0.844`, the dragon is refused, `Score: 3 / 3` |
| **Repeatable** | 1.2 | The same fingerprint twice, tag `model-v1`, `Score: 3 / 3` |
| **Packed safely** | 2.1 | `docker ps` says *healthy*, no secrets inside, `Score: 3 / 3` |
| **Running as a team** | 2.2 | Both services are up, the API answers, `Score: 3 / 3` |
| **Stopped when it gets worse** | 3.1 | The 48.3% model is blocked, `Score: 3 / 3` |

## Follow one model all the way back

> running container → **image tag** → **git commit** → **receipt** → **data fingerprint**

By the end, you can walk that chain in under a minute.

## Where it leads

- **Next:** Cloud for AI/ML Systems, the last foundation (coming soon).
- **Later:** Chapters 06, 09, 14 and 15 of Zero to AI/ML Systems Engineering, and Lessons 01 and 02 of the ARK Agent
  Platform. See [docs/READY-FOR-Z2AI-AND-ARK.md](docs/READY-FOR-Z2AI-AND-ARK.md).
