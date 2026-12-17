# The Course Map: the bakery

Everything in this course happens to one small project, **ticket-triage**.
Each chapter adds **one block** to your map. Every block has three names: the **picture**,
the **plain words**, and the **real term** (so you can search for it and say it in interviews).

```text
   code ─┐
   data ─┤      ┌──────────────────┐      ┌──────────────────┐      ┌──────────────────┐
 params ─┼────▶ │ 01 The recipe    │ ───▶ │ 02 The lunchbox  │ ───▶ │ 03 The inspector │ ───▶ users
 python ─┘      │ and the receipt  │      │                  │      │ at the door      │
                └──────────────────┘      └──────────────────┘      └──────────────────┘
                 Same inputs,              Pack it once.             No green, no ship.
                 same model.               Run it anywhere.
```

| Ch | Picture | Plain words | Real term | Your proof |
|:-:|---|---|---|---|
| 01 | The recipe and the receipt | Pin everything that decides the model, and write it down | Reproducible training, seed, `git`, model card | Same fingerprint twice, tag `model-v1`, `Score: 3 / 3` |
| 02 | The lunchbox | The model and everything it needs, with nothing secret inside | Container image, `Dockerfile`, `.dockerignore`, non-root user | `docker ps` says *healthy*, `Score: 3 / 3` |
| 03 | The inspector at the door | A robot runs the same checks on every change | CI/CD pipeline, quality gate, exit codes, GitHub Actions | 48.3% blocked, revert, green, `Score: 3 / 3` |

## Follow one model all the way back

> running container → **image tag** → **git commit** → **receipt** → **data fingerprint**

By the end you can walk that chain in under a minute.

## Where this course leads

**SRE for AI-ML Systems** keeps the model you just shipped healthy in production.
