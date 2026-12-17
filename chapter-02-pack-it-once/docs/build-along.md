# Build-along sheet · Chapter 02 · Pack It Once

| Field | |
|---|---|
| **Block added** | The lunchbox · *the model and what it needs, nothing secret* · image, Dockerfile, `.dockerignore` |
| **Memory hook** | Pack it once. Run it anywhere. |

## You do (one action per line)

1. `make local`, then `cd ~/ticket-triage`.
2. Build the image, tagged with the commit.
3. Run it. Ask it `/health` and `/predict`.
4. Look inside with `docker exec` → find the leaked token.
5. Fix the Dockerfile, add `.dockerignore`, rebuild → only `model` and `src`, `appuser`, healthy.
6. Commit the fix. Remove the container.

## Checkpoint

`bash .lab/checkpoint.sh 2` says `Score: 3 / 3`, and `make check` ends with **Chapter 02 checks: GREEN**.

## Stuck?

| You see | Do this |
|---|---|
| `permission denied` from docker | `sudo usermod -aG docker $USER`, then a new terminal |
| `invalid reference format` | `$TAG` is empty: `TAG=$(git rev-parse --short HEAD)` |

## Recall question (opens Chapter 03)

*Why is `COPY . .` dangerous?* → It copies everything, secrets included, into an image others can read.
