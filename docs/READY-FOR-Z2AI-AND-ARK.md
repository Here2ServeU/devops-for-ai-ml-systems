# Ready for Zero to AI, and for ARK

This course is **prerequisite 3 of 4** for *Zero to AI/ML Systems Engineering*. The *ARK Agent Platform* course
comes after that. Here is what each module prepares you for.

## What each module gives you

| This course | Skill | Where Zero to AI uses it | Where ARK uses it |
|---|---|---|---|
| Module 00 · Open the Counter | Save a model, write a test, serve `/predict`, `/health` and `/ready` | Ch 05 (let other programs talk to your model), Ch 10 (Kubernetes health checks) | Agents and tools are services that answer requests |
| Module 01 · Ship the Model Like Code | Commits, tags, `git revert`, receipts | Every chapter, and Ch 13 (retraining, and choosing a better model) | Everything lives in git, so every change has an author and an undo |
| Module 02 · Pack It Once | Dockerfile, image tags, secrets at run time, not root | Ch 06 (Docker), Ch 09-10 (images in the cloud) | Every pod runs an image, and secrets stay out of git |
| Module 03 · No Green, No Ship | Pipelines, quality gates, pull requests, reading YAML | Ch 09 (CI/CD), Ch 14 (safe releases) | A change starts as a pull request, and checks must pass first |

**Not here, on purpose:** cloud accounts, networks and Terraform (Zero to AI Chapters 07 and 08) are in
*Cloud for AI/ML*, the last prerequisite. Kubernetes itself starts in Zero to AI Chapter 10.

## Small differences you'll notice in Zero to AI

The ideas are the same. Some names and numbers change.

| Here | Zero to AI | Why it's fine |
|---|---|---|
| FastAPI, port 8000 | Flask, port 5000 in Chapters 05 and 06 | Both are counters. `/health` and `/predict` do the same jobs |
| "The counter" | "The front desk" | Two pictures of an API |
| `.venv` | `venv` in some chapters | It's only the folder's name |
| `unittest` | `pytest` in Chapter 09 | Both run your test functions |
| F1 on pets | Fraud or legit on payments | Both look for something rare, so accuracy can fool you |

## A first look at Kubernetes

You don't need to run this. Just read it. You already know every idea in it.

In Module 02 you typed this:

```bash
docker run -d -p 8000:8000 --name pets pet-service:1a2b3c4
```

Kubernetes takes the same facts as a **file**:

```yaml
apiVersion: apps/v1
kind: Deployment
metadata:
  name: pets
spec:
  replicas: 2
  selector:
    matchLabels: { app: pets }
  template:
    metadata:
      labels: { app: pets }
    spec:
      containers:
        - name: pets
          image: pet-service:1a2b3c4
          ports:
            - containerPort: 8000
          livenessProbe:
            httpGet: { path: /health, port: 8000 }
          readinessProbe:
            httpGet: { path: /ready, port: 8000 }
          securityContext:
            runAsNonRoot: true
```

| Line | You met it in |
|---|---|
| `replicas: 2` | New: run two copies, and replace one if it dies |
| `image: pet-service:1a2b3c4` | Module 02: tag it with the git commit, never `latest` |
| `livenessProbe` → `/health` | Module 00: alive? If not, restart it |
| `readinessProbe` → `/ready` | Module 00: ready? If not, send it no visitors yet |
| `runAsNonRoot: true` | Module 02: don't run as root |

ARK takes one more step in the same direction. It describes an **AI agent** as a file like this one. So the loop
you practiced in Module 03 (branch, pull request, checks, merge, revert) is how a team changes an agent too.

## Prove it

```bash
bash setup/ready.sh        # or: make ready
```

**You should see**, when every line says 3 / 3:

```
You're ready for Zero to AI/ML Systems Engineering, Chapters 05, 06 and 09.
Next prerequisite: Cloud for AI/ML.
```

Chapters 01 to 04 come from *Python for AI/ML Systems*. It has its own check: `python3 setup/ready.py`.

## All four prerequisites

1. Linux for AI/ML Systems · 2. Python for AI/ML Systems · **3. DevOps for AI/ML Systems (this course)** · 4. Cloud for AI/ML
