# Build-along sheet · Lesson 2.2 · Run a Team With Docker Compose

| Field | |
|---|---|
| **Block added** | The order book · *two services that start together* · Docker Compose, network, volume |
| **Memory hook** | One file, one command, the whole team shows up. |

## You do (one action per line)

1. `make local`, then `cd ~/ticket-triage`.
2. `docker compose up -d --build --wait`, `ps`, `logs`, `down` with a team of one.
3. Mission 1: add the `orders` service.
4. Mission 2: connect it, with `localhost` on purpose → `can't reach the order book`.
5. Change `localhost` to `orders` → `"order": 1`.
6. Mission 3: with the volume, `down` then `up` → the count goes on.
7. Commit, and leave both services running for the score.

## Checkpoint

`bash .lab/checkpoint.sh 2.2` says `Score: 3 / 3`, and `make check` ends with **Lesson 2.2 checks: GREEN**.

## Stuck?

| You see | Do this |
|---|---|
| `port is already allocated` | `docker rm -f triage` |
| `yaml: ...` | Check the spaces. Compare with `compose.yaml.fixed` |

## Recall question (opens Lesson 3.1)

*How does one container find another?* → By its service name on the Compose network.
