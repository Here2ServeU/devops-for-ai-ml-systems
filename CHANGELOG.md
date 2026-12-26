# Changelog

## 2026-12-25: the same layout as Python for AI/ML Systems

**5 lessons, numbered 1 to 5**, with no stages. The labs, the scores and the times did not change.

| Before | Now |
|---|---|
| Lesson 1.1 | Lesson 1: Open the Counter |
| Lesson 1.2 | Lesson 2: Ship the Model Like Code |
| Lesson 2.1 | Lesson 3: Pack It Once |
| Lesson 2.2 | Lesson 4: Run a Team With Docker Compose |
| Lesson 3.1 | Lesson 5: No Green, No Ship |

- **Folders** are named `lesson-01-open-the-counter` and so on. Links to the old `stage-…` folders stop working.
- **Old lesson numbers still work** in the checkpoint, so `checkpoint.sh 1.2` and `checkpoint.sh 2` do the same thing.
- **Every lesson** names its station, asks you to guess first, and has a Stuck? table that says what each error means.

**Already started?** Your `~/pet-service` and `~/ticket-triage` folders are safe. Keep working in them.
Does `.lab/checkpoint.sh 2` only print `Usage`? That's the older copy. Run `make score` in the lesson's folder.

## 2026-12-23 · 3 stages, 5 lessons

The course now has **3 stages and 5 lessons** in 120 minutes, to match the course map and the Python course.

| Before | Now |
|---|---|
| Module 00 | Lesson 1.1: Open the Counter |
| Module 01 | Lesson 1.2: Ship the Model Like Code |
| Module 02 | Lesson 2.1: Pack It Once |
| (new) | Lesson 2.2: Run a Team With Docker Compose |
| Module 03 | Lesson 3.1: No Green, No Ship |

- **New Lesson 2.2.** The ticket model gets a second service, an order book. One Compose file starts both.
- **Practice pages.** "Same skill, your Pet Shelter Helper" moved out of lesson time and into each lesson's `PRACTICE.md`.
- **Checkpoints use lesson numbers:** `bash .lab/checkpoint.sh 1.2`, `2.1`, `2.2` or `3.1`. For the pets, it's `1.1` or `ship`.
- **`make ready`** has one line for each lesson. The pet practice is now a bonus.
- **The labs run on a Mac too,** and GitHub checks the parts that don't need Docker on one.
- The ticket and pet models, and every score in them, are unchanged.

**Already cloned it?** Run `git pull`. Then use `make reset` in your lesson's folder, because an older `~/ticket-triage`
doesn't have the second service. Each old module folder has a link to its new lesson.

## 2026-12-22 · Lined up with Python for AI/ML Systems

- **New Module 00, Open the Counter:** save a model, test it, and put it online with FastAPI. The Python course
  hands these three topics to this one. It starts with the Pet Shelter Helper's model, and gets the same score (F1 0.455).
- **Modules, not chapters:** the folders are now `module-01`, `module-02` and `module-03`, the same as the Python
  course, the videos and the slides. The ticket-triage labs, and every number in them, are unchanged.
- **Same skill, your Pet Shelter Helper:** Modules 01, 02 and 03 each end with a step on your own `~/pet-service`.
  Module 03 blocks a change that raises accuracy to 77.9% but drops F1 to 0.295, then practices a pull request.
- **New finish line:** `bash setup/ready.sh`, and a map of what each module prepares you for in
  [docs/READY-FOR-Z2AI-AND-ARK.md](docs/READY-FOR-Z2AI-AND-ARK.md).
- The clone address and every path now use the repo's real name, `devops-for-ai-ml-systems`.
- The doctor now asks for Python 3.11 or newer, the same as the Python course, and checks for `python3-venv`.
- The end-to-end checks now stop when something that should fail doesn't.

Already cloned the course? Run `git pull`. If your folder still has the old name, rename it once:
`mv ~/devops-for-ai-ml ~/devops-for-ai-ml-systems`. Your `~/ticket-triage` isn't touched.

## 2026-12-17 · First release

- Three chapters in the T2S course layout, each with a lab, a checkpoint that scores you out of 3,
  and an end-to-end check that CI runs on Ubuntu 24.04 with real Docker.
- Lab scripts never replace or delete `~/ticket-triage` unless you pass `--reset` or `--clean`,
  and they only delete a folder that the course built.
- `modules/module-N/start.sh` still works. It runs the chapter's script.
