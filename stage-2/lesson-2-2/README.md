# Lesson 2.2: Run a Team With Docker Compose

**Stage 2: Pack It and Run It** · 20 minutes · free, on your own computer · needs Docker

> **Core idea:** One file, one command, the whole team shows up.

**Remember this?** What's the difference between an image and a container? *(The packed lunchbox, and lunch being eaten.)*

## The story

A band has four players. If each one starts alone, it is noise.
One person counts "one, two, three," and they start together.
**Who counts for your containers?**

## The three steps

| Step | What you do |
|---|---|
| **1. List each service** | In one file, `compose.yaml` |
| **2. Connect them by name** | `http://logbook:9000` |
| **3. Start and stop them** | With one command |

## New words

| Word | Plain words |
|---|---|
| **Service** | One part of your app |
| **Compose file** | A list of services and settings |
| **Volume** | Storage that stays after a container is gone |
| **Network** | How containers reach each other |

## Your 20 minutes

| Section | Time |
|---|:-:|
| 1. Why One Box Is Not Enough | 3 min |
| 2. The Compose File | 5 min |
| 3. Start, Check, Stop | 4 min |
| 4. Lab and checkpoint | 8 min |

---

## 1. Why One Box Is Not Enough (3 min)

Your API sorts a ticket, answers, and forgets. The support team wants a record of every ticket.
So you add a second service: a **logbook** that writes each one down.

| Service | Its one job | Door |
|---|---|:-:|
| **api** | Sorts tickets. You talk to this one | 8080 |
| **logbook** | Writes each ticket down. Only the api talks to it | 9000 |

**Why not put both in one box?** Then you can't fix, restart or replace one without the other.
One box, one job.

But now there are two builds, two `docker run` commands and an order to remember. That's the noise.

Bring the logbook into your project:

```bash
cd ~/devops-for-ai-ml-systems && bash stage-2/lesson-2-2/start.sh
cd ~/ticket-triage && git show --stat HEAD
```

**You should see:** a new `logbook/` folder, a new `compose.yaml`, and a change to `src/serve.py`.
The API now knows how to call a logbook, if you tell it where one is.

## 2. The Compose File (5 min)

A Compose file lists the whole team. Open yours: `cat compose.yaml`. The API is already there:

```yaml
services:
  api:
    build: .
    ports:
      - "8080:8080"
```

| Line | What it says | You typed this in Lesson 2.1 |
|---|---|---|
| `api:` | The service's name. You choose it | `--name triage` |
| `build: .` | Pack the box from the Dockerfile in this folder | `docker build .` |
| `ports:` | Connect a door on your computer to a door on the box | `-p 8080:8080` |

Three more pieces finish the job. You'll add them in the lab.

**Settings.** The API reads `LOGBOOK_URL` to find the logbook:

```yaml
    environment:
      LOGBOOK_URL: http://logbook:9000
    depends_on:
      - logbook
```

Look at the address. `logbook` is the **service's name**. Compose puts both boxes on one private network, and on that
network each name works like a phone number. `depends_on` means "start the logbook first".

**A volume.** When a container is removed, its files go too. A volume is storage that stays:

```yaml
    volumes:
      - notes:/data
```

Read it as "keep the folder `/data` in a volume called `notes`". You list its name at the bottom of the file:

```yaml
volumes:
  notes:
```

⚠️ **Spaces matter in YAML.** Use two for each step in, and never tabs.

## 3. Start, Check, Stop (4 min)

You need four commands. Try them now, with only the API in the file:

```bash
docker compose up -d --build
docker compose ps
```

**You should see:** one service, `api`, that's `Up`.

```bash
curl -s "localhost:8080/predict?text=payment+failed+and+app+is+down"; echo
curl -s localhost:8080/count; echo
docker compose logs api
docker compose down
```

**You should see:** the ticket is `urgent`, and then `{"error": "no logbook"}`. The API works alone, but nobody
is writing anything down.

| Command | What it does |
|---|---|
| `docker compose up -d` | Starts the whole team in the background. Add `--build` when code changed |
| `docker compose ps` | Who's running? |
| `docker compose logs api` | What did this one say? |
| `docker compose down` | Stops and removes the whole team. It can take 10 seconds |

---

## Break it, then fix it

You'll do this inside the lab, right after both services work. Most people make this mistake once, so make it on purpose.

## Lab (8 min)

Run the model API with its logbook, from one Compose file. Open `compose.yaml` in your editor.

### Mission 1: add the logbook

Under `# Mission 1`, add the second service. Its box is in the `logbook` folder.
Line it up with `api:`, two spaces in:

```yaml
  logbook:
    build: ./logbook
```

### Mission 2: connect them by name

Under `# Mission 2`, tell the API where the logbook is. Use the settings from Section 2.
Line up `environment:` and `depends_on:` with `ports:`.

### Mission 3: keep the notes

Give the logbook the volume `notes:/data`. Then list `notes:` under `volumes:` at the bottom of the file.

**Check the file, then count them in:**

```bash
docker compose config -q && echo "the file is fine"
docker compose up -d --build
docker compose ps
```

**You should see:** `the file is fine`, then two services: `api` and `logbook`.

Send two tickets, then ask how many were written down:

```bash
curl -s "localhost:8080/predict?text=payment+failed+and+app+is+down"; echo
curl -s "localhost:8080/predict?text=how+do+I+export+a+report"; echo
curl -s localhost:8080/count; echo
```

**You should see:** both answers end with `"saved": true`, then:

```text
{"tickets": 2}
```

### Now break it: localhost

In `compose.yaml`, change the address to `http://localhost:9000`. Then:

```bash
docker compose up -d
curl -s "localhost:8080/predict?text=server+is+down"; echo
docker compose logs api | tail -2
```

**You should see:** `"saved": false`, and the reason in the logs: `can't reach the logbook at http://localhost:9000`.

**Why?** Inside a container, `localhost` means **this container**. The API called itself, and there's no logbook in there.
Change it back to `http://logbook:9000`, and run `docker compose up -d` again.

### Prove the notes stay

```bash
docker compose down
docker compose up -d
sleep 3; curl -s localhost:8080/count; echo
```

**You should see:** `{"tickets": 2}`. The containers are new, but the notes are still there.

⚠️ `docker compose down -v` also deletes the volumes. The notes are gone for good.

**Save your work:**

```bash
docker compose down
git add compose.yaml && git commit -m "run the api with its logbook"
```

## Checkpoint

```bash
bash .lab/checkpoint.sh 2.2
```

**You should see:**

```text
Score: 3 / 3
You run a small system: two services, one file, one command.
```

Then check that the whole lesson works on your computer. This uses a throwaway copy, and takes a few minutes:

```bash
cd ~/devops-for-ai-ml-systems/stage-2/lesson-2-2 && make check
```

**You should see**, on the last line: `Lesson 2.2 checks: GREEN`

## Stuck?

| You see | Do this |
|---|---|
| `unknown command: docker compose` or `'compose' is not a docker command` | `sudo apt install -y docker-compose-v2` |
| `yaml: line ...: did not find expected key` | Look at the spaces on that line, and the one above it |
| `undefined volume notes` | Do the last part of Mission 3: list `notes:` under `volumes:` |
| `port is already allocated` | The box from Lesson 2.1 is still running: `docker rm -f triage` |
| `"saved": false` | Read `docker compose logs api`. Is the address `http://logbook:9000`? |

Still stuck? Compare with the [sample answer](../../solutions/ticket-triage/compose.yaml).

## Self-check

1. How does one container find another?
2. What keeps data after `down`?

<details><summary>Answers</summary>

1. By its service name, on the Compose network.
2. A named volume, unless you also add `-v`.
</details>

## Teach it back

Explain the core idea to someone in 60 seconds. Use the band, and one command from the lab.
Learning with a friend? Ask them: "Why did `localhost` fail?"

## Your win

**You run a small system.**

- **Next:** a robot that says no. Go to **[Lesson 3.1: No Green, No Ship](../../stage-3/lesson-3-1/README.md)**.
- **Practice time:** [exercises for this lesson](PRACTICE.md).

---

📚 Part of **DevOps for AI/ML Systems**, a T2S course. Get every course at
**[transformed2succeed.com/membership](https://www.transformed2succeed.com/membership)**.
