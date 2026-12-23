# Lesson 2.2: Run a Team With Docker Compose

**Stage 2: Pack It and Run It** · 20 minutes · free, on your own computer · needs Docker

> **Core idea:** One file, one command, the whole team shows up.

**Remember this?** Why is `COPY . .` dangerous? *(It copies everything, even your keys.)*

## The story

A band has four players. If each one starts alone, it is noise.
One person counts "one, two, three," and they start together.

**Let's give your boxes someone to count them in.**

## The three steps

| Step | What you do |
|---|---|
| **1. List each service** | Put them all in one file |
| **2. Connect them** | Use their names |
| **3. Start and stop them** | One command each |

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

## Before you start (not part of the 20 minutes)

```bash
docker compose version
cd ~/devops-for-ai-ml-systems && bash stage-2/lesson-2-2/start.sh
cd ~/ticket-triage
```

**You should see:** a version number, then `Ready: ...`. No version? See step 3 of [START-HERE.md](../../START-HERE.md).

---

## 1. Why One Box Is Not Enough (3 min)

Your model answers questions, and then it forgets them. How many urgent tickets came in today? Nobody knows.

A bakery keeps an **order book**. So you add a second service:

| Service | Its one job | Who can reach it |
|---|---|---|
| `api` | Label the ticket | You, on port 8080 |
| `orders` | Write every answer in the order book | Only the `api` |

**Why not put both in one box?** Each box should do one job. Then you can fix, restart or replace one without touching the other.

But now the `api` depends on the `orders` service. With `docker run`, you'd start each one by hand, in the right order, every time.

## 2. The Compose File (5 min)

One file lists the whole team. This is where you'll end up:

```yaml
services:
  api:
    build: .
    ports:
      - "8080:8080"
    environment:
      ORDERS_URL: http://orders:8080
    depends_on:
      orders:
        condition: service_healthy

  orders:
    build: ./orders
    volumes:
      - order-book:/data

volumes:
  order-book:
```

| Part | What it says |
|---|---|
| `services` | The team. This one has two players |
| `build` | Build the image from the `Dockerfile` in this folder |
| `ports` | Open a door from your computer into the box |
| `environment` | Settings, given from outside the code |
| `depends_on` | Wait until the order book is healthy, then start the API |
| `volumes` | Keep `/data` in storage that outlives the box |

**Look at `http://orders:8080`.** Compose puts both boxes on one private **network**. There, each service's name is its address.

**Look for what's missing.** `orders` has no `ports`. You can't reach it from your computer, and neither can a stranger.

⚠️ In YAML, spaces matter. Use two spaces for each step in, and never a tab.

## 3. Start, Check, Stop (4 min)

Your project starts with a team of one. Practice the four commands on it:

```bash
docker compose up -d --build --wait
docker compose ps
docker compose logs
docker compose down
```

| Command | What it does |
|---|---|
| `up -d` | Start everyone, in the background. `--build` builds first. `--wait` waits until all are healthy |
| `ps` | Who is running, and are they healthy? |
| `logs` | What did they print? |
| `down` | Stop everyone, and clean up |

**You should see** one service, `api`, with `(healthy)` beside it. After `down`, it's gone.

---

## 4. Lab and checkpoint (8 min)

### Lab: run the model API with a second service

Open `compose.yaml`. It has a comment for each mission.

**Mission 1: list it.** Add the `orders` service, with only its `build` line.

**Mission 2: connect it.** Under `api`, add `environment` and `depends_on`.
**Make one mistake on purpose.** Use `localhost` for the address:

```yaml
    environment:
      ORDERS_URL: http://localhost:8080
```

**Mission 3: keep it.** Add the volume. It goes in two places: under `orders`, and at the bottom of the file.

Then start the team, and ask it something:

```bash
docker compose up -d --build --wait
curl -s "localhost:8080/predict?text=payment+failed+and+app+is+down"
```

### Break it, then fix it

**You should see** that it fails:

```text
{"error": "can't reach the order book at http://localhost:8080"}
```

Ask the two questions from Lesson 1.1:

```bash
curl -s localhost:8080/health
curl -s localhost:8080/ready
```

It's alive, but it's not ready. **Why?** Inside a box, `localhost` means *this box*. The API was calling itself.

**Fix it:** in `compose.yaml`, change `localhost` to the service's name, `orders`. Start again, and ask two times:

```bash
docker compose up -d --wait
curl -s "localhost:8080/predict?text=payment+failed+and+app+is+down"
curl -s "localhost:8080/predict?text=payment+failed+and+app+is+down"
```

**You should see** an order number at the end of each answer:

```text
{"text": "payment failed and app is down", "label": "urgent", "confidence": 0.976, "order": 1}
{"text": "payment failed and app is down", "label": "urgent", "confidence": 0.976, "order": 2}
```

**Now test the volume.** Throw both boxes away, start again, and ask once more:

```bash
docker compose down
docker compose up -d --wait
curl -s "localhost:8080/predict?text=payment+failed+and+app+is+down"
```

**You should see** `"order": 3`. The boxes are new, but the order book is the same.

⚠️ `docker compose down -v` deletes the volume too. The orders are gone for good.

### Checkpoint

Leave both services running, save your work, and get your score:

```bash
docker compose ps
git add compose.yaml && git commit -m "run the API and the order book together"
bash .lab/checkpoint.sh 2.2
```

**You should see** `api` and `orders`, both `(healthy)`, then:

```text
Score: 3 / 3
You run a small system: two services, one file, one command.
```

Last, check that the whole lesson works on your computer. It uses its own copy, and never touches yours:

```bash
make -C ~/devops-for-ai-ml-systems/stage-2/lesson-2-2 check
```

**You should see** `Lesson 2.2 checks: GREEN`. Then stop the team with `docker compose down`.

## Stuck?

| You see | Do this |
|---|---|
| `unknown command: docker compose` | Linux: `sudo apt install -y docker-compose-v2`. Mac: update Docker Desktop |
| `port is already allocated` | A box from Lesson 2.1 is still running: `docker rm -f triage` |
| `yaml: ...` or `additional properties` | Check the spaces. Compare with `compose.yaml.fixed` |
| `undefined volume order-book` | List it at the bottom of the file too, under `volumes:` |
| The answer has no `order` number | `ORDERS_URL` isn't set. Check that `environment` sits under `api` |
| `came from an older version` from `start.sh` | Run `make reset` in this lesson's folder. It builds a new `~/ticket-triage` |

The full answer is in `compose.yaml.fixed`.

## Self-check

1. How does one container find another?
2. What keeps data after `down`?

<details><summary>Answers</summary>

1. By its service name on the Compose network.
2. A named volume, unless you also add `-v`.
</details>

## Teach it back

Explain "one file, one command" in 60 seconds. Use the band, and one command from the lab.

## Your win

**You run a small system.** Want more? Do the [practice](PRACTICE.md).

**Next:** a robot that says no. [Lesson 3.1: No Green, No Ship](../../stage-3/lesson-3-1/README.md)

---

📚 Part of **DevOps for AI/ML Systems**, a T2S course. Get every course at
**[transformed2succeed.com/membership](https://www.transformed2succeed.com/membership)**.
