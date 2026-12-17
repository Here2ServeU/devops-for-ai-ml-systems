# DevOps for AI/ML Systems

**Ship models the way good teams ship code: rebuildable, packed safely, and checked by a robot.**

A hands-on course by **Emmanuel Naweji** · Transformed 2 Succeed (T2S).
For beginners and working pros who can train a model and now need to ship one.

📚 **Part of the T2S course library at [transformed2succeed.com/membership](https://www.transformed2succeed.com/membership).**
Subscribe once and get access to **all** T2S courses.

Everything here is written in plain, everyday language. If a smart
12-year-old couldn't follow it, we wrote it wrong.

---

## The one picture to keep in your head

**Your model is a cake, and you run the bakery.**

| In the bakery | In your project |
|---|---|
| The recipe | Code, data, settings and Python version: the four inputs |
| The receipt on every cake | `model/card.json`: what this model was made from, and how good it is |
| The lunchbox | A container: the model and everything it needs, packed once |
| The inspector at the door | The pipeline: no green, no ship |

You use the same small project in every chapter: **ticket-triage**, a tiny model that labels
support tickets as *urgent* or *normal*. It's plain Python, so there is nothing to install.

## The three promises

1. **I can rebuild it.** Same inputs, same model, down to the last byte.
2. **I can run it anywhere.** One safe box, with no secrets inside.
3. **I can stop a bad one.** A robot checks every change before users see it.

## The journey (3 chapters)

| Ch | Chapter | Phrase | You'll be able to |
|:-:|---|---|---|
| 01 | [Ship the Model Like Code](chapter-01-ship-the-model-like-code) | *Same inputs, same model.* | Rebuild a model exactly, and catch a teammate's silent data change |
| 02 | [Pack It Once](chapter-02-pack-it-once) | *Pack it once. Run it anywhere.* | Put a model in a container, and find the secret hiding inside |
| 03 | [No Green, No Ship](chapter-03-no-green-no-ship) | *No green, no ship.* | Build a pipeline that blocks a worse model |

The videos and slides call them **Module 1, 2 and 3**. Tick each one off in [PROGRESS.md](PROGRESS.md).

### Every chapter, the same two stages

| Stage | Question | Where | Cost |
|---|---|---|---|
| **1. Do the lab** | Can I solve it myself? | Your laptop (`~/ticket-triage`) | Free |
| **2. Check it** | Does the whole lab work, end to end? | Your laptop (a throwaway copy) | Free |

Every chapter has the same layout (see the [chapter template](docs/CHAPTER_TEMPLATE.md)) and the
same `make` commands: `make local`, `make reset`, `make clean`, `make score`, `make check`.
**`make` is the shortcut, not the lesson.** Each README shows the real commands first.

## Prerequisites

[Linux for AI/ML](https://github.com/Here2ServeU/linux-for-ai-ml) and
[Python for AI/ML](https://github.com/Here2ServeU/python-for-ai-ml) are the courses before this one.
New to the terminal? Start with Linux.

## Start here

Open [START-HERE.md](START-HERE.md). It gets your computer ready in about 10 minutes. Then open
[Chapter 01](chapter-01-ship-the-model-like-code).

Keep the [cheat sheet](docs/cheatsheet.md) and the [GLOSSARY](GLOSSARY.md) open in a second tab.

## How to read this repo

```
devops-for-ai-ml/
├── START-HERE.md       # set up your computer, once
├── COURSE_MAP.md       # the bakery: every block, its picture, its real name
├── PROGRESS.md         # tick each block as it turns green
├── GLOSSARY.md         # every new word, in plain language
├── Makefile            # make help · make tools · make check
├── setup/doctor.sh     # checks your machine and prints the fix for anything missing
├── app/                # ticket-triage: the project you work on (copied to ~/ticket-triage)
├── chapter-01-ship-the-model-like-code/
│   ├── README.md       # the lesson and the lab guide
│   ├── Makefile        # make local · reset · clean · score · check
│   ├── stage-1-local/  # the lab scripts you run
│   ├── tests/          # Stage 2: the end-to-end check
│   └── docs/           # one-page build-along sheet
├── chapter-02-pack-it-once/        # same layout
├── chapter-03-no-green-no-ship/    # same layout
├── lab/                # shared helpers and the checkpoint that scores you
├── docs/               # cheat sheet and chapter template
└── modules/            # short paths; they run the chapter scripts
```

## Capstone

Take one model or notebook you own and make the same three promises:

- **Rebuildable:** seed pinned, settings in a file, and a receipt for every run.
- **Packed safely:** a Dockerfile that copies only what it needs, with no secrets, and not as root.
- **Gated:** a pipeline that goes red when the model falls below a bar you set first.

## Get every course

This repo is one course in the **Transformed 2 Succeed (T2S)** membership.
Subscribe at **[transformed2succeed.com/membership](https://www.transformed2succeed.com/membership)**
for all T2S courses, and new chapters and courses as they're released.

## License

Code: MIT. Course text and slides: © Emmanuel Naweji. See [LICENSE](LICENSE).
