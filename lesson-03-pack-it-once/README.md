# Lesson 3: Pack It Once

25 minutes · free, on your own computer · needs Docker

> **Core idea:** Pack it once. Run it anywhere.

**Before you start:** open a terminal on Linux or a Mac. On Windows, open **Ubuntu**. [START-HERE.md](../START-HERE.md) shows how.
**Remember this?** Name the four inputs that decide a model. *(Code, data, settings and Python version.)*
Type every command exactly as written, one line at a time.

## The story

You bring soup to a friend's house. They have no bowl, no spoon, and no stove.
Next time, you pack a full lunchbox.

**Let's pack the model with everything it needs, and nothing it doesn't.**

**Your station:** the third one. You **pack the lunchbox**.

```text
open the counter -> save the recipe -> [PACK THE LUNCHBOX] -> start the team -> guard the door
```

**Three steps today:**

1. **Write the packing list:** a `Dockerfile`
2. **Leave secrets out:** a `.dockerignore` file
3. **Label it:** an image tagged with the Git commit

## Your 25 minutes

| Section | Time |
|---|:-:|
| 1. Works on My Machine | 3 min |
| 2. Image vs Container | 4 min |
| 3. The Dockerfile, Line by Line | 5 min |
| 4. What Never Goes in the Box | 4 min |
| 5. Lab and checkpoint | 9 min |

## Before you start (not part of the 25 minutes)

You need Docker. See step 3 of [START-HERE.md](../START-HERE.md). Then check it, and get the first download done:

```bash
cd ~/devops-for-ai-ml-systems && bash setup/doctor.sh
docker pull python:3.12-slim
```

**You should see:** `[OK]   Docker is running`.

---

## 1. Works on My Machine (3 min)

*"It works on mine."* You've heard it. You may have said it.

In Lesson 2 you pinned the code, the data and the settings. One input is still loose: **the computer's setup**.
Your friend may have another Python, or none at all.

So don't send only the soup. Send the bowl, the spoon and the stove too. That's a container.

## New words

| Word | Plain words |
|---|---|
| **Image** | The packed box |
| **Container** | The box while it is running |
| **Dockerfile** | The packing list |

One more, for later in this lesson: **Non-root user**: an account with limited power.

## 2. Image vs Container (4 min)

| | In the kitchen | In Docker |
|---|---|---|
| **Image** | A packed lunchbox, closed | Built one time with `docker build` |
| **Container** | Lunch being eaten | Started with `docker run` |

One image can start many containers. Throw a container away, and the image is still there.

**Guess first:** how many steps does it take to pack this app?

Get the project ready, and see the packing list it comes with:

```bash
cd ~/devops-for-ai-ml-systems && bash lesson-03-pack-it-once/start.sh
cd ~/ticket-triage && cat Dockerfile
```

**You should see** five steps. The third is `COPY . .` Remember that line.

## 3. The Dockerfile, Line by Line (5 min)

Here's a safer packing list. It has eight lines, with one job each:

```dockerfile
FROM python:3.12-slim
WORKDIR /app
COPY src/ src/
COPY model/ model/
RUN useradd --create-home appuser
USER appuser
HEALTHCHECK --interval=5s --timeout=3s CMD python3 -c "import urllib.request; urllib.request.urlopen('http://127.0.0.1:8080/health')"
CMD ["python3", "src/serve.py"]
```

| Line | Its one job |
|---|---|
| `FROM` | Start with a small box that already has Python 3.12 |
| `WORKDIR` | Work in this folder |
| `COPY src/` | Pack the code |
| `COPY model/` | Pack the model |
| `RUN useradd` | Make a normal user |
| `USER` | Switch to that user, so the app doesn't run as root |
| `HEALTHCHECK` | Every 5 seconds, ask: do you still answer? |
| `CMD` | What to run when the box opens |

**Root** can do anything. If someone breaks in, you want them to have less power.

## 4. What Never Goes in the Box (4 min)

**Guess first:** what's in this folder that you'd never send to a friend?

`COPY . .` means "copy everything here into the box". It's short, and it's a trap. Look at what's here:

```bash
ls -A
```

**You should see** `.env` in the list. That's where this project keeps a key. The key is fake, but a real one would look the same.
With `COPY . .`, the key goes in the box. Everyone who gets the box can read it.

So use two locks:

| Lock | What it does |
|---|---|
| **Copy by name** | `COPY src/ src/` packs that folder, and nothing else |
| **`.dockerignore`** | A list of files that Docker must never pack |

⚠️ Never pass a secret to `docker build`. Give it when you run the box: `docker run --env-file .env ...`

---

## Lab (9 min)

**Your job:** package the model.

Build the image, and label it with your Git commit:

```bash
TAG=$(git rev-parse --short HEAD)
docker build -t ticket-triage:$TAG .
docker run -d -p 8080:8080 --name triage ticket-triage:$TAG
```

Now talk to it:

```bash
curl -s localhost:8080/health
curl -s "localhost:8080/predict?text=payment+failed+and+app+is+down"
```

**You should see:** `"status": "ok"`, then `"label": "urgent", "confidence": 0.976`.

`-p 8080:8080` opens a door from your computer into the box.
New terminal? Run the `TAG=...` line again.

## Break it, then fix it

Look inside your own image:

```bash
docker exec triage ls -A
```

Something in that list should never be in a box you share. Find it before you open this.

<details>
<summary><b>The leak</b></summary>

```bash
docker exec triage cat .env
```

Your key is inside, with your git history and your raw data. `COPY . .` copied the whole folder.
</details>

**Fix it.** Remove the container. Then write the eight-line `Dockerfile` from Section 3, and this `.dockerignore`:

```text
.env
.git
data/
tests/
*.pyc
__pycache__/
```

Short on time? Use the answer key: `cp Dockerfile.fixed Dockerfile && cp .dockerignore.fixed .dockerignore`

```bash
docker rm -f triage
git add Dockerfile .dockerignore && git commit -m "safe Dockerfile"
```

**Then replace the real key.** A new image doesn't fix the old one. If a real key ever leaks, cancel it and make a new one.

### Lab, part 2: prove the fix

You have a new commit, so make a new label:

```bash
TAG=$(git rev-parse --short HEAD)
docker build -t ticket-triage:$TAG .
docker run -d -p 8080:8080 --name triage ticket-triage:$TAG
sleep 8
docker exec triage ls -A
docker exec triage whoami
docker ps
```

**You should see:** only `model` and `src`, then `appuser`, then `(healthy)`.

## Checkpoint

```bash
bash .lab/checkpoint.sh 3
docker rm -f triage
```

**You should see:**

```text
Score: 3 / 3
You packed a model safely. No secrets in the box.
```

## Stuck?

| You see | What it means | Do this |
|---|---|---|
| `permission denied` from docker | Your user may not talk to Docker yet | `sudo usermod -aG docker $USER`, then open a **new** terminal |
| `Cannot connect to the Docker daemon` | Docker isn't running | Mac: open Docker Desktop. Linux: `sudo service docker start` |
| `port is already allocated` | Another box is using that door | `docker rm -f triage`, or use `-p 8081:8080` |
| `name "/triage" is already in use` | An old box has the same name | `docker rm -f triage` |
| `invalid reference format` | The label is empty | `$TAG` is empty. Run the `TAG=...` line again |
| `came from an older version` from `start.sh` | Your lab was built by an older course | Run `make reset` in this lesson's folder. It builds a new `~/ticket-triage` |
## Self-check

1. Why not use the tag `latest`?
2. Why not run as root?

<details><summary>Answers</summary>

1. It does not tell you which version is running.
2. If someone breaks in, they get less power.
</details>

## Teach it back

Explain "pack it once, run it anywhere" in 60 seconds. Use the lunchbox, and one command from the lab.

## Your win

**One box runs anywhere.** Want more? [Practice](PRACTICE.md) by packing your own pet model.

**Next:** two boxes that must talk. [Lesson 4: Run a Team With Docker Compose](../lesson-04-run-a-team-with-docker-compose/README.md)

---

📚 Part of **DevOps for AI/ML Systems**, a T2S course. Get every course at
**[transformed2succeed.com/membership](https://www.transformed2succeed.com/membership)**.
