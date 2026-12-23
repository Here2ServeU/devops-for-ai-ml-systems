# Lesson 2.1: Pack It Once

**Stage 2: Pack It and Run It** · 25 minutes · free, on your own computer · needs Docker

> **Core idea:** Pack it once. Run it anywhere.

**Remember this?** Name the four inputs that decide a model. *(Code, data, settings and Python version.)*

## The story

You bring soup to a friend's house. They have no bowl, no spoon and no stove.
Next time, you pack a full lunchbox.
**But who else can look inside that box?**

## The three steps

| Step | What you do |
|---|---|
| **1. Write the packing list** | A `Dockerfile` |
| **2. Leave secrets out** | A `.dockerignore` |
| **3. Label it** | Tag the image with the Git commit |

## New words

| Word | Plain words |
|---|---|
| **Image** | The packed box |
| **Container** | The box while it is running |
| **Dockerfile** | The packing list |
| **Non-root user** | An account with limited power |

## Your 25 minutes

| Section | Time |
|---|:-:|
| 1. Works on My Machine | 3 min |
| 2. Image vs Container | 4 min |
| 3. The Dockerfile, Line by Line | 5 min |
| 4. What Never Goes in the Box | 4 min |
| 5. Lab and checkpoint | 9 min |

---

## 1. Works on My Machine (3 min)

In Lesson 1.2 you pinned the code, the data and the settings. You wrote the Python version on the receipt.
But writing it down doesn't put that Python on your teammate's computer.

**The computer's setup is an input too.** A container packs it with your model, so it travels along.

Check that Docker is ready, and carry on in your project:

```bash
cd ~/devops-for-ai-ml-systems && bash setup/doctor.sh
bash stage-2/lesson-2-1/start.sh && cd ~/ticket-triage
```

**You should see:** `Docker is running`, then
`Ready: ... (seed pinned, model trained, a .env secret present)`. The secret in `.env` is fake.

## 2. Image vs Container (4 min)

| | Image | Container |
|---|---|---|
| In the picture | The packed lunchbox | Lunch being eaten |
| What it is | Files on disk. They don't change | A program that's running |
| How many | You build it once | Start as many as you like |
| The command | `docker build` | `docker run` |

Build a box, and use its commit as the label:

```bash
TAG=$(git rev-parse --short HEAD) && docker build -t ticket-triage:$TAG .
docker images ticket-triage
```

**You should see:** `ticket-triage` with your short commit ID as its tag. The first build downloads Python, so
it takes a minute.

**Why not call it `latest`?** That word doesn't tell you which version is running. A commit ID does.
You can walk from a running box back to the exact code.

> Closed the terminal? Run the `TAG=...` part again before the next steps.

## 3. The Dockerfile, Line by Line (5 min)

A Dockerfile is a packing list. This is the safe one you'll end up with. It uses eight instructions, one job each:

| Instruction | Its one job |
|---|---|
| `FROM python:3.12-slim` | Start from a small box that already has Python 3.12 |
| `WORKDIR /app` | Work in this folder, inside the box |
| `COPY src/ src/` and `COPY model/ model/` | Put these in the box, and nothing else |
| `RUN useradd --create-home appuser` | Do this once, while packing: make a normal user |
| `USER appuser` | From here on, be that user |
| `EXPOSE 8080` | A note: the app listens on door 8080 |
| `HEALTHCHECK ...` | Every 10 seconds, ask `/health` |
| `CMD ["python3", "src/serve.py"]` | Run this when the box starts |

**Why not stay root?** Root can do anything. If someone breaks in, a normal user gives them less power.

## 4. What Never Goes in the Box (4 min)

Now look at the Dockerfile you have today:

```bash
cat Dockerfile
```

It says `COPY . .`, which means **copy everything**.

**Guess first:** what's in your project folder that a stranger shouldn't see? Run `ls -A` and look.

| In the folder | Why it stays out |
|---|---|
| `.env` | Your keys and passwords |
| `.git` | Your whole history, with every old mistake |
| `data/` | Real data can be private, and it's big |
| `tests/` | Nobody needs them to run the model |

A `.dockerignore` file lists what Docker must never copy. It works like `.gitignore`.

⚠️ **Never pass a secret to `docker build`.** Build settings and copied files stay in the image.
Give secrets when you run it: `docker run --env-file .env ...`

---

## Lab (9 min)

Package the model, find the leak, and prove the fix.

### Step 1: run it, and talk to it

```bash
docker run -d -p 8080:8080 --name triage ticket-triage:$TAG
sleep 2; curl -s localhost:8080/health; echo
curl -s "localhost:8080/predict?text=payment+failed+and+app+is+down"; echo
```

**You should see:** `"status": "ok"`, then `"label": "urgent", "confidence": 0.976`.

`-p 8080:8080` connects a door on your computer to a door on the box.

## Break it, then fix it

### Step 2: find the leak

```bash
docker exec triage ls -la
```

Something in that list should never be in a box you share. Find it before you open this.

<details><summary><b>The problem</b></summary>

```bash
docker exec triage cat .env
```

Your token is inside the image, with your Git history and raw data. Anyone who gets this image can read it.
</details>

### Step 3: fix it, and rebuild

```bash
docker rm -f triage
```

Write the fix yourself, with the table in Section 3. Copy only `src/` and `model/`, and add a normal user.
Then list `.env`, `.git`, `data/` and `tests/` in a new file named `.dockerignore`.
Compare with the answers, or use them:

```bash
cp Dockerfile.fixed Dockerfile && cp .dockerignore.fixed .dockerignore
```

Commit first, so the new box gets a new label. Then build and run it:

```bash
git add Dockerfile .dockerignore && git commit -m "safe Dockerfile"
TAG=$(git rev-parse --short HEAD) && docker build -t ticket-triage:$TAG .
docker run -d -p 8080:8080 --name triage ticket-triage:$TAG
```

### Step 4: prove it

```bash
sleep 12; docker exec triage ls -A; docker exec triage whoami; docker ps
```

**You should see:** only `model` and `src`, then `appuser`, then `(healthy)`.

**One more job on a real project: replace the key.** A new image doesn't fix the old one.
Someone may already have a copy, so cancel the leaked key and make a new one.

Clean up: `docker rm -f triage`

## Checkpoint

```bash
bash .lab/checkpoint.sh 2.1
```

**You should see:**

```text
Score: 3 / 3
You packed a model safely. No secrets in the box.
```

## Stuck?

| You see | Do this |
|---|---|
| `permission denied` from docker | `sudo usermod -aG docker $USER`, then open a **new** terminal |
| `Cannot connect to the Docker daemon` | `sudo service docker start` |
| `port is already allocated` | `docker rm -f triage`, or use `-p 8081:8080` |
| `name "/triage" is already in use` | `docker rm -f triage` |
| `invalid reference format` | `$TAG` is empty. Run `TAG=$(git rev-parse --short HEAD)` again |

## Self-check

1. Why not use the tag `latest`?
2. Why not run as root?

<details><summary>Answers</summary>

1. It does not tell you which version is running.
2. If someone breaks in, they get less power.
</details>

## Teach it back

Explain the core idea to someone in 60 seconds. Use the lunchbox, and one command from the lab.
Learning with a friend? Ask them: "What would you never pack in a box that strangers can open?"

## Your win

**One box runs anywhere.** Keep `~/ticket-triage`.

- **Next:** two boxes that must talk. Go to **[Lesson 2.2: Run a Team With Docker Compose](../lesson-2-2/README.md)**.
- **Practice time:** [pack your Pet Shelter Helper too](PRACTICE.md).

---

📚 Part of **DevOps for AI/ML Systems**, a T2S course. Get every course at
**[transformed2succeed.com/membership](https://www.transformed2succeed.com/membership)**.
