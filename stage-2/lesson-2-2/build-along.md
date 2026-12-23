# Build-along sheet · Lesson 2.2 · Run a Team With Docker Compose

| Field | |
|---|---|
| **Block added** | The team · *two services, started together* · Compose file, network, volume |
| **Memory hook** | One file, one command, the whole team shows up. |

## You do (one action per line)

1. `make local`, then `cd ~/ticket-triage`. Meet the logbook.
2. `docker compose up -d --build` with only the api → `{"error": "no logbook"}`. Then `down`.
3. Mission 1: add the `logbook` service.
4. Mission 2: set `LOGBOOK_URL: http://logbook:9000`.
5. Mission 3: add the volume `notes`.
6. `up`, send two tickets → `"saved": true`, `{"tickets": 2}`.
7. Break it with `localhost` → `"saved": false`. Read the logs. Fix it.
8. `down`, `up` → still 2 tickets. Commit.

## Checkpoint

`bash .lab/checkpoint.sh 2.2` says `Score: 3 / 3`, and `make check` ends with **Lesson 2.2 checks: GREEN**.

## Stuck?

| You see | Do this |
|---|---|
| `undefined volume notes` | List `notes:` under `volumes:` at the bottom |
| `port is already allocated` | `docker rm -f triage` |

## Recall question (opens Lesson 3.1)

*Inside a container, what does `localhost` mean?* → This container, and no other.
