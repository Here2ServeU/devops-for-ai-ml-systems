# The Course Map: the bakery

You bring the Pet Shelter Helper's model from *Python for AI/ML Systems*, and you ship it.
Modules 01 to 03 teach each skill on a second, simpler project, **ticket-triage**, then use it on the pets.
Each module adds **one block** to your map. Every block has three names: the **picture**,
the **plain words**, and the **real term** (so you can search for it and say it in interviews).

```text
  Python for AI/ML ──▶ 00 The counter: save it, test it, serve it
                                   │
                                   ▼
   code ─┐
   data ─┤      ┌──────────────────┐      ┌──────────────────┐      ┌──────────────────┐
 params ─┼────▶ │ 01 The recipe    │ ───▶ │ 02 The lunchbox  │ ───▶ │ 03 The inspector │ ───▶ users
 python ─┘      │ and the receipt  │      │                  │      │ at the door      │
                └──────────────────┘      └──────────────────┘      └──────────────────┘
                 Same inputs,              Pack it once.             No green, no ship.
                 same model.               Run it anywhere.
```

| # | Picture | Plain words | Real term | Your proof |
|:-:|---|---|---|---|
| 00 | The counter | Save the model, test it, and let other programs ask it | Model file, unit test, API (FastAPI), health and readiness checks | The kitten gets `0.844`, the dragon is refused, `Score: 3 / 3` |
| 01 | The recipe and the receipt | Pin everything that decides the model, and write it down | Reproducible training, seed, `git`, model card | Same fingerprint twice, tag `model-v1`, `Score: 3 / 3` |
| 02 | The lunchbox | The model and everything it needs, with nothing secret inside | Container image, `Dockerfile`, `.dockerignore`, non-root user | `docker ps` says *healthy*, `Score: 3 / 3` |
| 03 | The inspector at the door | A robot runs the same checks on every change | CI/CD pipeline, quality gate, exit codes, GitHub Actions | 48.3% blocked, revert, green, `Score: 3 / 3` |

## Follow one model all the way back

> running container → **image tag** → **git commit** → **receipt** → **data fingerprint**

By the end you can walk that chain in under a minute.

## Where this course leads

*Cloud for AI/ML* is the last prerequisite. Then *Zero to AI/ML Systems Engineering* builds a whole platform around a
model like yours, and *ARK Agent Platform* runs AI agents the same way: as files, in git, behind checks.
See [docs/READY-FOR-Z2AI-AND-ARK.md](docs/READY-FOR-Z2AI-AND-ARK.md).
