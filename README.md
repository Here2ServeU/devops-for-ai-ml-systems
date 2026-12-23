# DevOps for AI/ML Systems

**Take the model you built in Python and ship it the way good teams ship code: saved, tested, online, packed
safely, and checked by a robot.**

A hands-on course by **Emmanuel Naweji** · Transformed 2 Succeed (T2S).
For beginners and working pros who can train a model and now need to ship one.

📚 **Part of the T2S course library at [transformed2succeed.com/membership](https://www.transformed2succeed.com/membership).**
Subscribe once and get access to **all** T2S courses.

Everything here is written in plain, everyday language. If a smart
12-year-old couldn't follow it, we wrote it wrong.

## Where this course fits

**Course 3 of 4 prerequisites for *Zero to AI/ML Systems Engineering*:**

| # | Course | What it gives you |
|:-:|---|---|
| 1 | [Linux for AI/ML Systems](https://github.com/Here2ServeU/linux-for-ai-ml-systems) | The terminal, files, processes |
| 2 | [Python for AI/ML Systems](https://github.com/Here2ServeU/python-for-ai-ml-systems) | The Pet Shelter Helper: data in, a fairly tested model, an AI summary |
| **3** | **DevOps for AI/ML Systems** (you are here) | **That same model: saved, tested, online, packed and gated** |
| 4 | Cloud for AI/ML (coming soon) | Bills, identity, networks, Terraform |

Then comes [Zero to AI/ML Systems Engineering](https://github.com/Here2ServeU/zero-2-ai-systems-engineer), where
you meet these skills again in Chapters 05, 06 and 09. After that comes the **ARK Agent Platform**, where AI
agents are files in git. The skill-by-skill map is in [docs/READY-FOR-Z2AI-AND-ARK.md](docs/READY-FOR-Z2AI-AND-ARK.md).

## The one picture to keep in your head

**Your model is a cake, and you run the bakery.**

| In the bakery | In your project |
|---|---|
| The counter | An API: other programs order here, and get an answer |
| The recipe | Code, data, settings and Python version: the four inputs |
| The receipt on every cake | `model/card.json`: what this model was made from, and how good it is |
| The lunchbox | A container: the model and everything it needs, packed once |
| The inspector at the door | The pipeline: no green, no ship |

## Two small projects

| Project | What it is | Where you use it |
|---|---|---|
| **pet-service** | The Pet Shelter Helper's model, from the Python course. It grows in every module. | All of Module 00, then one step in Modules 01, 02 and 03 |
| **ticket-triage** | A tiny model that labels support tickets as `urgent` or `normal`. Plain Python, with nothing to install. | The main lab in Modules 01, 02 and 03 (the same labs as the videos) |

You learn each skill on ticket-triage, where nothing gets in the way. Then you use it on your own model.

## The four promises

1. **I can put it online.** Saved, tested, and open for questions.
2. **I can rebuild it.** Same inputs, same model, down to the last byte.
3. **I can run it anywhere.** One safe box, with no secrets inside.
4. **I can stop a bad one.** A robot checks every change before users see it.

## The journey

| # | Module | Phrase | You'll be able to | Time |
|:-:|---|---|---|:-:|
| 00 | [Open the Counter](module-00/README.md) | *Save it. Test it. Serve it.* | Save a model, test it, and put it online with FastAPI | ~45 min |
| 01 | [Ship the Model Like Code](module-01/README.md) | *Same inputs, same model.* | Rebuild a model exactly, and catch a teammate's silent data change | ~55 min |
| 02 | [Pack It Once](module-02/README.md) | *Pack it once. Run it anywhere.* | Put a model in a container, and find the secret hiding inside | ~60 min |
| 03 | [No Green, No Ship](module-03/README.md) | *No green, no ship.* | Build a pipeline that blocks a worse model, even when it looks better | ~65 min |

Tick each one off in [PROGRESS.md](PROGRESS.md).

## Every module, the same two stages

| Stage | Question | Where | Cost |
|---|---|---|---|
| **1. Do the lab** | Can I solve it myself? | Your laptop (`~/pet-service` or `~/ticket-triage`) | Free |
| **2. Check it** | Does the whole lab work, end to end? | Your laptop (a throwaway copy) | Free |

Every module has the same layout (see the [module template](docs/MODULE_TEMPLATE.md)) and the same `make`
commands: `make local`, `make reset`, `make clean`, `make score`, `make check`. **`make` is the shortcut, not
the lesson.** Each README shows the real commands first.

## Start here

Open **[START-HERE.md](START-HERE.md)**. It gets your computer ready in about 10 minutes. Then open
[Module 00](module-00/README.md).

Keep the [cheat sheet](docs/cheatsheet.md) and the [GLOSSARY](GLOSSARY.md) open in a second tab.

## Finish line

```bash
bash setup/ready.sh
```

It scores both of your projects. When every line says `3 / 3`, it says you're ready for the next step.

## Capstone

Take one model **you** own, like the one from your Python capstone, and make the same four promises:

- **Online:** saved with its column names, tested, and answering at `/predict`.
- **Rebuildable:** seed pinned, settings in a file, and a receipt for every run.
- **Packed safely:** a Dockerfile that copies only what it needs, with no secrets, and not as root.
- **Gated:** a pipeline that goes red when the model falls below a bar you set first. Pick the score that
  matters, not the one that looks good.

## How to read this repo

```
devops-for-ai-ml-systems/
├── START-HERE.md            # set up your computer, once
├── COURSE_MAP.md            # the bakery: every block, its picture, its real name
├── PROGRESS.md              # tick each block as it turns green
├── GLOSSARY.md              # every new word, in plain language
├── Makefile                 # make help · tools · check · ready · pages
├── setup/                   # doctor.sh (is my machine ready?) · ready.sh (am I ready for the next step?)
├── pet-service/             # the Pet Shelter Helper's model (copied to ~/pet-service)
├── app/                     # ticket-triage (copied to ~/ticket-triage)
├── module-00/               # Open the Counter
│   ├── README.md            # the lesson and the lab guide
│   ├── Makefile             # make local · reset · clean · score · check
│   ├── stage-1-local/       # the lab scripts you run
│   ├── tests/               # Stage 2: the end-to-end check
│   └── docs/                # one-page build-along sheet
├── module-01/               # Ship the Model Like Code · same layout
├── module-02/               # Pack It Once · same layout
├── module-03/               # No Green, No Ship · same layout
├── solutions/               # sample answers for pet-service
├── lab/                     # shared helpers and the checkpoints that score you
├── docs/                    # READY-FOR-Z2AI-AND-ARK · cheat sheet · module template
├── tools/check_pages.py     # no broken links, and no page above grade 8
└── modules/                 # short paths from the first slides; they run the module scripts
```

## Get every course

This repo is one course in the **Transformed 2 Succeed (T2S)** membership. Subscribe at
**[transformed2succeed.com/membership](https://www.transformed2succeed.com/membership)** for **all** T2S
courses, and new modules and courses as they're released.

## License

Code: MIT. Course text and slides: © Emmanuel Naweji. See [LICENSE](LICENSE).
