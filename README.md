# DevOps for AI/ML Systems

**Take one model and ship it the way good teams ship code: online, repeatable, packed safely, and stopped at the door when it gets worse.**

A hands-on course by **Emmanuel Naweji** · Transformed 2 Succeed (T2S). Plain, everyday words. Free, on your own computer.

## Start here

1. **Watch one setup video.** It installs Git, Python and VS Code: **[Mac](https://www.youtube.com/watch?v=8ZIiXg4XOY0)** · **[Windows](https://www.youtube.com/watch?v=f091sbQSv7I)**
2. Follow **[START-HERE.md](START-HERE.md)**. It adds a Linux shell and Docker, and downloads the course.
3. Open **[Lesson 1.1](stage-1/lesson-1-1/README.md)**.

## The promise

> By the end, you take one model and ship it: online, repeatable, packed safely, and stopped at the door when it gets worse.

## The one picture

**Your model is a cake, and you run the bakery.**

| In the bakery | In your project | Lesson |
|---|---|:-:|
| **The counter** | An API: other programs order here, and get an answer | 1.1 |
| **The recipe** | Code, data, settings and Python version, with a receipt for every cake | 1.2 |
| **The lunchbox** | A container: the model and everything it needs, packed once. Then two boxes that work as a team | 2.1, 2.2 |
| **The inspector at the door** | The pipeline: no green, no ship | 3.1 |

## The journey: 3 stages, 5 lessons, 120 minutes

| Lesson | Title | Core idea | You make | Time |
|:-:|---|---|---|:-:|
| | **Stage 1: Serve It and Save the Recipe** | | | **50 min** |
| 1.1 | [Open the Counter](stage-1/lesson-1-1/README.md) | *Save it. Test it. Serve it.* | A model that answers at `/predict` | 25 min |
| 1.2 | [Ship the Model Like Code](stage-1/lesson-1-2/README.md) | *Same inputs, same model.* | A model you can rebuild, tagged `model-v1` | 25 min |
| | **Stage 2: Pack It and Run It** | | | **45 min** |
| 2.1 | [Pack It Once](stage-2/lesson-2-1/README.md) | *Pack it once. Run it anywhere.* | A safe image, with no secrets | 25 min |
| 2.2 | [Run a Team With Docker Compose](stage-2/lesson-2-2/README.md) | *One file, one command.* | Two services that talk | 20 min |
| | **Stage 3: Guard the Door** | | | **25 min** |
| 3.1 | [No Green, No Ship](stage-3/lesson-3-1/README.md) | *Set the bar before you see the result.* | A pipeline that blocks a bad model | 25 min |

Setup and practice time are separate. Tick each lesson off in [PROGRESS.md](PROGRESS.md).

## Two small projects

| Project | What it is | Where you use it |
|---|---|---|
| **pet-service** | The Pet Shelter Helper's model, from the Python course | Lesson 1.1, then the practice pages |
| **ticket-triage** | A tiny model that labels support tickets as `urgent` or `normal`. Plain Python, with nothing to install | Lessons 1.2, 2.1, 2.2 and 3.1 |

You learn each skill on ticket-triage, where nothing gets in the way.
Then each **PRACTICE.md** page lets you use it on your own pet model, whenever you like.

## Check your work

| Command | What it tells you |
|---|---|
| `bash .lab/checkpoint.sh 1.2` | A score out of 3 for your own project, with hints. Use your lesson's number |
| `make check` | Does the course work on this computer? Inside a lesson folder, it checks only that lesson |
| `make ready` | Are you ready for the next course? |

`make check` uses throwaway copies. It never touches your own projects.

## Where this course fits

This is **course 3 of 12**, and foundation 3 of 4:

| # | Course | |
|:-:|---|---|
| 1 | [Linux for AI/ML Systems](https://github.com/Here2ServeU/linux-for-ai-ml-systems) | The terminal, files and programs |
| 2 | [Python for AI/ML Systems](https://github.com/Here2ServeU/python-for-ai-ml-systems) | The Pet Shelter Helper: clean data, a fairly judged model, a first API |
| **3** | **DevOps for AI/ML Systems** | **You are here** |
| 4 | Cloud for AI/ML Systems | Coming soon |

It leads to Chapters 06, 09, 14 and 15 of [Zero to AI/ML Systems Engineering](https://github.com/Here2ServeU/zero-2-ai-systems-engineer),
and to Lessons 01 and 02 of the ARK Agent Platform. See [what each lesson prepares you for](docs/READY-FOR-Z2AI-AND-ARK.md).

## Capstone

Take one model **you** own, like the one from your Python capstone, and make the same four promises:

- **Online:** saved with its column names, tested, and answering at `/predict`.
- **Rebuildable:** seed pinned, settings in a file, and a receipt for every run.
- **Packed safely:** a Dockerfile that copies only what it needs, with no secrets, and not as root.
- **Gated:** a pipeline that goes red when the model falls below a bar you set first. Pick the score that
  matters, not the one that looks good.

## What's in this repo

| Folder or file | What it's for |
|---|---|
| `stage-1/`, `stage-2/`, `stage-3/` | The lessons. Each has a `README.md`, a `PRACTICE.md`, a one-page `build-along.md` and its lab scripts |
| [COURSE_MAP.md](COURSE_MAP.md) | Every section and its time, on one page |
| [GLOSSARY.md](GLOSSARY.md) · [cheat sheet](docs/cheatsheet.md) | Keep these open in a second tab |
| `pet-service/`, `app/` | The two projects. The labs copy them to your home folder |
| [solutions/](solutions/README.md) | Sample answers. Try first |
| `setup/`, `lab/`, `tools/` | The scripts behind the checks |
| `module-00/` to `module-03/`, `modules/` | Old paths. They still work, and point to the new lessons |

## License

Code: MIT. Course text and slides: © Emmanuel Naweji. See [LICENSE](LICENSE).

**Get every course with the T2S membership: [transformed2succeed.com/membership](https://www.transformed2succeed.com/membership)**
