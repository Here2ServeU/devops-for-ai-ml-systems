# DevOps for AI/ML Systems

**Take one model and ship it: online, repeatable, packed safely, and stopped at the door when it gets worse.**

A hands-on course by **Emmanuel Naweji** · Transformed 2 Succeed (T2S). Plain, everyday words. Free, on your own computer.

## Start here

1. **Watch one setup video.** It installs Git, Python and VS Code: **[Mac](https://www.youtube.com/watch?v=8ZIiXg4XOY0)** · **[Windows](https://www.youtube.com/watch?v=f091sbQSv7I)**
2. Follow **[START-HERE.md](START-HERE.md)** to check your computer and download the course.
3. Open **[Lesson 1.1](stage-1/lesson-1-1/README.md)**.

You need Docker from Lesson 2.1, and a free GitHub account for Lesson 3.1. The videos don't cover Docker. START-HERE does.

## The promise

> By the end, you take one model and ship it: online, repeatable, packed safely, and stopped at the door when it gets worse.

## The one picture

**Your model is a cake, and you run the bakery.**

| In the bakery | In your project | Lesson |
|---|---|:-:|
| **The counter** | An API. Other programs order here, and get an answer | 1.1 |
| **The recipe** | Code, data, settings and Python version, with a receipt for every model | 1.2 |
| **The lunchbox** | A container: the model and what it needs, packed once | 2.1, 2.2 |
| **The inspector at the door** | A pipeline: no green, no ship | 3.1 |

## The journey: 3 stages, 5 lessons, 120 minutes

| Lesson | Title | Core idea | Your win | Time |
|:-:|---|---|---|:-:|
| | **Stage 1: Serve It and Save the Recipe** | | | **50 min** |
| 1.1 | [Open the Counter](stage-1/lesson-1-1/README.md) | *Save it. Test it. Serve it.* | Your model has a front counter | 25 min |
| 1.2 | [Ship the Model Like Code](stage-1/lesson-1-2/README.md) | *Same inputs, same model.* | You can rebuild any model | 25 min |
| | **Stage 2: Pack It and Run It** | | | **45 min** |
| 2.1 | [Pack It Once](stage-2/lesson-2-1/README.md) | *Pack it once. Run it anywhere.* | One box runs anywhere | 25 min |
| 2.2 | [Run a Team With Docker Compose](stage-2/lesson-2-2/README.md) | *One file, one command, the whole team shows up.* | You run a small system | 20 min |
| | **Stage 3: Guard the Door** | | | **25 min** |
| 3.1 | [No Green, No Ship](stage-3/lesson-3-1/README.md) | *Set the bar before you see the result.* | A bad model cannot sneak out | 25 min |

Setup and practice time are separate. Tick each lesson off in [PROGRESS.md](PROGRESS.md).

## Two small projects

| Project | What it is | Where you use it |
|---|---|---|
| **pet-service** | The Pet Shelter Helper's model, from the Python course | Lesson 1.1, then in practice |
| **ticket-triage** | A tiny model that labels support tickets as `urgent` or `normal`. Plain Python, with nothing to install | Lessons 1.2 to 3.1 |

Each lesson has a **practice** page. That's where you use the same skill on your own pet model.

## Check your work

| Command | What it tells you |
|---|---|
| `make check` | Does the course work on this computer? |
| `make score`, in a lesson's folder | A score for your own work, with hints |
| `make ready` | Are you ready for the next course? |

`make` is only a shortcut. Every lesson shows the real commands first.
Try each lab before you open [solutions/](solutions/README.md).

Keep the [cheat sheet](docs/cheatsheet.md) and the [glossary](GLOSSARY.md) open in a second tab.

## Capstone

Take one model **you** own, like the one from your Python capstone, and keep the same promise:

- **Online:** saved with its column names, tested, and answering at `/predict`.
- **Repeatable:** the seed is pinned, the settings are in a file, and every run has a receipt.
- **Packed safely:** the Dockerfile copies only what it needs, with no secrets, and it doesn't run as root.
- **Stopped at the door:** the pipeline goes red when the model falls below a bar you set first.

## Where this course fits

This is **course 3 of 12**, and foundation 3 of 4:

| # | Course | |
|:-:|---|---|
| 1 | [Linux for AI/ML Systems](https://github.com/Here2ServeU/linux-for-ai-ml-systems) | The terminal, files and programs |
| 2 | [Python for AI/ML Systems](https://github.com/Here2ServeU/python-for-ai-ml-systems) | The Pet Shelter Helper: a fairly judged model |
| **3** | **DevOps for AI/ML Systems** | **You are here** |
| 4 | Cloud for AI/ML Systems | Coming soon |

It leads to Chapters 06, 09, 14 and 15 of [Zero to AI/ML Systems Engineering](https://github.com/Here2ServeU/zero-2-ai-systems-engineer),
and to Lessons 01 and 02 of the ARK Agent Platform. See [what each lesson prepares you for](docs/READY-FOR-Z2AI-AND-ARK.md).

## License

Code: MIT. Course text and slides: © Emmanuel Naweji. See [LICENSE](LICENSE).

**Get every course with the T2S membership: [transformed2succeed.com/membership](https://www.transformed2succeed.com/membership)**
