# Cheat sheet · DevOps for AI/ML Systems

## The counter: save, test, serve (Lesson 1.1)

| Command | What it does |
|---|---|
| `python3 -m venv .venv` · `source .venv/bin/activate` | Build the box · step into it |
| `joblib.dump(thing, file)` · `joblib.load(file)` | Save a model · read it back |
| `python3 -m unittest discover -s tests -v` | Run every test |
| `uvicorn serve:app --app-dir src --port 8000` | Put the model online |
| `curl -s localhost:8000/ready` | Can it answer yet? |

## Git: the time machine (Lesson 1.2)

| Command | What it does |
|---|---|
| `git status --short` | What changed since the last snapshot? |
| `git diff` · `git diff --stat` | Show the changes · just count them per file |
| `git commit -am "why"` | Save every tracked change |
| `git log --oneline` · `git show HEAD` | The history · what the last commit changed |
| `git restore FILE` | Throw away unsaved edits to a file. **No undo.** |
| `git revert HEAD` | Undo a commit safely, with a new commit |
| `git tag -a model-v1 -m "why"` | Name a commit so you can find it again |

## Docker: the lunchbox (Lesson 2.1)

| Command | What it does |
|---|---|
| `docker build -t name:tag .` | Build an image from the Dockerfile here |
| `docker images` · `docker history IMAGE` | List images · see the layers |
| `docker run -d -p 8080:8080 --name x IMAGE` | Start a container in the background |
| `docker ps` · `docker logs x` | What's running, and is it healthy? · What did it print? |
| `docker exec x ls -la` | Look inside the box |
| `docker run --env-file .env IMAGE` | Give secrets at run time, never at build time |
| `docker rm -f x` | Stop and delete a container |

## Docker Compose: the team (Lesson 2.2)

| Command | What it does |
|---|---|
| `docker compose up -d --build` | Build and start every service in `compose.yaml` |
| `docker compose ps` · `docker compose logs api` | Who's running? · What did this one say? |
| `docker compose config -q` | Is the file written correctly? No output means yes |
| `docker compose down` | Stop and remove the team. Named volumes stay |
| `docker compose down -v` | The same, and delete the volumes too. **No undo.** |

One container finds another by its **service name**, never `localhost`.

## Pipeline: the inspector (Lesson 3.1)

| Command | What it does |
|---|---|
| `bash pipeline.sh` | Test, train, gate, build, on your machine |
| `echo $?` | The last exit code. `0` = success |
| `gh repo create NAME --private --source=. --push` | Put this folder on GitHub |
| `git switch -c NAME` · `gh pr create` · `gh pr checks` | Make a branch · propose it · see if it's green |
| `gh run watch` · `gh run list --limit 3` | Follow a run live · list recent runs |

## When it's red

**Read the stage → find the change → revert or fix → push, go green.**

## The four inputs

**Code** (git commit) · **data** (fingerprint) · **settings** (a file in git) · **Python version** (a container)
