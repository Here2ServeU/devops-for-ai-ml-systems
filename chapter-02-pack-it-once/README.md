# Chapter 02 · Pack It Once

**Labels:** Runs free on your laptop · Needs Docker · Called **Module 2** in the videos and slides

**Core idea:** "works on my machine" isn't the goal. Pack the model with everything it needs, and nothing it doesn't.

**In plain words:** a container is a lunchbox. You pack it at home and eat it anywhere. But whatever you put
in the box, everyone who gets the box can see.

**Memory hook:** Pack it once. Run it anywhere.

~45 min · 6 sections · 1 lab

| # | Section | The one idea |
|:-:|---|---|
| 01 | Works on My Machine | The environment is an input too |
| 02 | Image vs Container | The packed lunchbox vs lunch being eaten |
| 03 | The Dockerfile, Line by Line | Eight lines that build the same box anywhere |
| 04 | What Never Goes in the Box | `COPY . .` copies everything, including your secrets |
| 05 | Tag It Like a Release | `latest` is not a version. Use the git commit |
| 06 | Build It: Containerize the Model | Package it, find the leak, fix it, prove it |

## The two stages of this chapter

| Stage | Question | Where | Cost | Shortcut |
|---|---|---|---|---|
| **1. Do the lab** | Can I solve it myself? | Your laptop (`~/ticket-triage`) | Free | `make local`, `make score`, `make reset`, `make clean` |
| **2. Check it** | Does the whole lab still work, end to end? | Your laptop (a throwaway copy) | Free | `make check` |

**`make` is the shortcut, not the lesson.** Type the commands below by hand first.
`make check` must end with **GREEN**, and it never touches your own `~/ticket-triage`.

---

## The lab: containerize the model

### Before you start

```bash
cd ~/devops-for-ai-ml && git pull && bash setup/doctor.sh
bash chapter-02-pack-it-once/stage-1-local/start.sh && cd ~/ticket-triage
```

**You should see:** `Docker is running` from the doctor, then `Ready: ... (seed pinned, model trained, a .env secret present)`.
The token in `.env` is fake.

### Step 1 · Build the image, tagged with the commit

```bash
cat Dockerfile
TAG=$(git rev-parse --short HEAD) && docker build -t ticket-triage:$TAG .
docker images ticket-triage
```

**You should see:** `ticket-triage` with your short commit ID as its tag. The first build downloads Python, so it takes a minute.

> Closed the terminal? Run the `TAG=...` part again before the next steps.

### Step 2 · Run it and talk to it

```bash
docker run -d -p 8080:8080 --name triage ticket-triage:$TAG
curl -s localhost:8080/health
curl -s "localhost:8080/predict?text=payment+failed+and+app+is+down"
```

**You should see:** `"status": "ok"`, then `"label": "urgent", "confidence": 0.976`.
Try your own sentence, with `+` for spaces.

### Step 3 · Look inside. Find the problem.

```bash
docker exec triage ls -la
```

Something in that list should never be in a box you share. Find it before you open this.

<details>
<summary><b>The problem</b></summary>

```bash
docker exec triage cat .env
```

Your token is inside the image, along with your git history and raw data. `COPY . .` copied the whole folder.
Anyone who pulls this image can read it. On a real project you'd replace that token today.
</details>

### Step 4 · Fix the Dockerfile, add a .dockerignore

```bash
docker rm -f triage
```

Write the fix yourself: copy only `src/` and `model/`, add a normal user, and list `.env`, `.git`, `data/` and
`tests/` in a `.dockerignore` file. Then compare with the answer key, or use it:

```bash
cp Dockerfile.fixed Dockerfile && cp .dockerignore.fixed .dockerignore
cat Dockerfile .dockerignore
```

### Step 5 · Rebuild, run, prove the fix

```bash
docker build -t ticket-triage:$TAG .
docker run -d -p 8080:8080 --name triage ticket-triage:$TAG
sleep 12 && docker exec triage ls -la && docker exec triage whoami && docker ps
```

**You should see:** only `model` and `src`, then `appuser`, then `(healthy)`.

### Step 6 · Commit the fix, clean up

```bash
git add Dockerfile .dockerignore && git commit -m "safe Dockerfile"
docker stop triage && docker rm triage
```

⚠️ Never pass a secret to `docker build`. Build arguments and copied files stay in the image. Give secrets at
run time: `docker run --env-file .env ...`

### Score yourself

```bash
bash .lab/checkpoint.sh 2
```

```
Score: 3 / 3
You packed a model safely. No secrets in the box.
```

### Practice again, or clean up

```bash
cd ~/devops-for-ai-ml/chapter-02-pack-it-once/stage-1-local
bash start.sh --reset      # build, find the leak, fix it in 10 minutes
bash start.sh --clean      # remove ~/ticket-triage and the triage container
```

### Stuck?

| You see | Do this |
|---|---|
| `permission denied` from docker | `sudo usermod -aG docker $USER`, then open a **new** terminal |
| `Cannot connect to the Docker daemon` | `sudo service docker start` |
| `port is already allocated` | `docker rm -f triage`, or use `-p 8081:8080` |
| `name "/triage" is already in use` | `docker rm -f triage` |
| `invalid reference format` | `$TAG` is empty. Run `TAG=$(git rev-parse --short HEAD)` again |

---

## Exercises (before Module 3)

1. **Rebuild from zero:** `start.sh --reset`, then build, leak, fix in 10 minutes.
2. **Two containers:** run a second one on `-p 8081:8080`. Do both answer?
3. **Break the health check:** point `HEALTHCHECK` at `/nope`. What does `docker ps` show?
4. **Layers:** `docker history IMAGE`. Which line made the biggest layer?
5. **Env at run time:** `docker run --env-file .env ...`, then `docker exec ... env`.
6. **Cache test:** edit `src/serve.py` and rebuild. Which steps came from cache?
7. **Audit one:** find a public Dockerfile. What does it `COPY`, and who does it run as?
8. **Teach it:** explain image vs container with the lunchbox.

**Self-check (from memory):** *Why is `COPY . .` dangerous in a Dockerfile?*

<details><summary>Answer</summary>

It copies everything, including `.env`, git history and raw data, into an image that others can read.
Give a container its secrets at run time, with `--env-file` or a secret manager.
</details>

**Next:** [Chapter 03 · No Green, No Ship](../chapter-03-no-green-no-ship/README.md)

---

📚 Part of **DevOps for AI-ML Systems**, a T2S course. Subscribe at
**[transformed2succeed.com/membership](https://www.transformed2succeed.com/membership)** for access to all courses.
