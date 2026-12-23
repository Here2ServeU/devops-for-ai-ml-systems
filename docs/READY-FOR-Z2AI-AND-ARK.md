# Ready for Zero to AI, and for ARK

This course is **foundation 3 of 4** for *Zero to AI/ML Systems Engineering*. The *ARK Agent Platform* course
comes after that. Here is what each lesson prepares you for.

## What each lesson gives you

| This course | Skill | Where Zero to AI uses it | Where ARK uses it |
|---|---|---|---|
| 1.1 Open the Counter | Save a model, write a test, serve `/predict`, `/health` and `/ready` | Ch 05 (let other programs talk to your model), Ch 10 (Kubernetes health checks) | Agents and tools are services that answer requests |
| 1.2 Ship the Model Like Code | Commits, tags, `git revert`, receipts | Every chapter, and Ch 13 (retraining, and choosing a better model) | Everything lives in git, so every change has an author and an undo |
| 2.1 Pack It Once | Dockerfile, image tags, secrets at run time, not root | Ch 06 (Docker), Ch 09-10 (images in the cloud) | Every pod runs an image, and secrets stay out of git |
| 2.2 Run a Team With Docker Compose | Services that find each other by name, volumes, one file for the whole system | Ch 06 (Docker), and Kubernetes services in Ch 10 | An agent, its tools and its data are separate services |
| 3.1 No Green, No Ship | Pipelines, quality gates, pull requests, reading YAML | Ch 09 (CI/CD), Ch 14 and 15 (safe releases, and watching them) | A change starts as a pull request, and checks must pass first |

**Not here, on purpose:** cloud accounts, networks and Terraform (Zero to AI Chapters 07 and 08) are in
*Cloud for AI/ML Systems*, the last foundation. Kubernetes itself starts in Zero to AI Chapter 10.

## Small differences you'll notice in Zero to AI

The ideas are the same. Some names and numbers change.

| Here | Zero to AI | Why it's fine |
|---|---|---|
| FastAPI, port 8000 | Flask, port 5000 in Chapters 05 and 06 | Both are counters. `/health` and `/predict` do the same jobs |
| "The counter" | "The front desk" | Two pictures of an API |
| `.venv` | `venv` in some chapters | It's only the folder's name |
| `unittest` | `pytest` in Chapter 09, and in the Python course | Both run your test functions |
| F1 on pets | Fraud or legit on payments | Both look for something rare, so accuracy can fool you |

## A first look at Kubernetes

You don't need to run this. Just read it. You already know every idea in it.

In Lesson 2.1 you typed this:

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
| `image: pet-service:1a2b3c4` | Lesson 2.1: tag it with the git commit, never `latest` |
| `livenessProbe` → `/health` | Lesson 1.1: alive? If not, restart it |
| `readinessProbe` → `/ready` | Lesson 1.1: ready? If not, send it no visitors yet |
| `runAsNonRoot: true` | Lesson 2.1: don't run as root |

ARK takes one more step in the same direction. It describes an **AI agent** as a file like this one. So the loop
you practiced in Lesson 3.1 (branch, pull request, checks, merge, revert) is how a team changes an agent too.

## Prove it

```bash
bash setup/ready.sh        # or: make ready
```

**You should see**, when every line says 3 / 3:

```text
You're ready for the next course: Cloud for AI/ML Systems.
You also have the skills for Zero to AI/ML Systems Engineering, Chapters 06, 09, 14 and 15.
```

Chapters 01 to 05 come from *Python for AI/ML Systems*. It has its own check: `python course.py ready`.

## All four foundations

1. Linux for AI/ML Systems · 2. Python for AI/ML Systems · **3. DevOps for AI/ML Systems (this course)** · 4. Cloud for AI/ML Systems
