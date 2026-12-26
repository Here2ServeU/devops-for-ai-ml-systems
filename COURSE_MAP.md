# Course map

**Course 3 of 12** · Foundations 3 of 4 · 120 minutes · 5 lessons, in sections of 3 to 5 minutes, plus a lab

## The one picture

Your model is a cake, and you run the bakery: **the counter, the recipe, the lunchbox, and the inspector at the door.**

```text
    1                 2                 3 + 4                5
 the counter  ->  the recipe    ->   the lunchbox    ->   the inspector  ->  users
 /predict         same model,        one box, then        48.3% is
 0.844            every time         a team of two        stopped
```

**25 + 25 + 25 + 20 + 25 = 120 minutes.**

## The lessons

| Lesson | Section | Time |
|---|---|:-:|
| **[1 Open the Counter](lesson-01-open-the-counter/README.md)** | The Model That Vanished | 3 min |
| | Save and Test It | 5 min |
| | Serve It | 4 min |
| | Alive or Ready? | 4 min |
| | Lab and checkpoint | 9 min |
| **[2 Ship the Model Like Code](lesson-02-ship-the-model-like-code/README.md)** | Two Runs, Two Models | 4 min |
| | The Four Inputs | 4 min |
| | Git, Your Time Machine | 4 min |
| | A Receipt for Every Model | 4 min |
| | Lab and checkpoint | 9 min |
| **[3 Pack It Once](lesson-03-pack-it-once/README.md)** | Works on My Machine | 3 min |
| | Image vs Container | 4 min |
| | The Dockerfile, Line by Line | 5 min |
| | What Never Goes in the Box | 4 min |
| | Lab and checkpoint | 9 min |
| **[4 Run a Team With Docker Compose](lesson-04-run-a-team-with-docker-compose/README.md)** | Why One Box Is Not Enough | 3 min |
| | The Compose File | 5 min |
| | Start, Check, Stop | 4 min |
| | Lab and checkpoint | 8 min |
| **[5 No Green, No Ship](lesson-05-no-green-no-ship/README.md)** | The Harmless Change | 4 min |
| | The Quality Gate | 4 min |
| | GitHub Actions, Line by Line | 5 min |
| | When It Is Red | 3 min |
| | Lab and checkpoint | 9 min |

## The promise, and what proves it

`make ready` runs one check for each lesson.

| The promise | Lesson | What proves it |
|---|:-:|---|
| Online | 1 | The kitten gets `0.844`, and the dragon is refused |
| Repeatable | 2 | Both runs give the same fingerprint, and the commit is tagged `model-v1` |
| Packed safely | 3 | `docker ps` says healthy, with no secrets in the box |
| Part of a small system | 4 | Both services are up, and the API answers |
| Stopped at the door | 5 | The 48.3% model is blocked |

## Follow one model all the way back

> running container → **image tag** → **git commit** → **receipt** → **data fingerprint**

By the end, you can walk that chain in under a minute.

## Where it leads

- **Next:** Cloud for AI/ML Systems, the last foundation.
- **Later:** Chapters 06, 09, 14 and 15 of [Zero to AI/ML Systems Engineering](https://github.com/Here2ServeU/zero-2-ai-systems-engineer),
  and Lessons 01 and 02 of the ARK Agent Platform. See [the skill map](docs/READY-FOR-Z2AI-AND-ARK.md).
