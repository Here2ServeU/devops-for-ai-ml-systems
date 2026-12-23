# Changelog

## 2026-12-23 · 3 stages, 5 lessons, 120 minutes

The course now matches the course map.

| Before | Now |
|---|---|
| Module 00 | Lesson 1.1: Open the Counter |
| Module 01 | Lesson 1.2: Ship the Model Like Code |
| Module 02 | Lesson 2.1: Pack It Once |
| (new) | Lesson 2.2: Run a Team With Docker Compose |
| Module 03 | Lesson 3.1: No Green, No Ship |

- **New Lesson 2.2:** the ticket API gets a second service, a logbook. One `compose.yaml` starts both.
- **Every lesson now fits 25 minutes or less.** Each section has its own short explanation and time.
- **Practice time:** the "Same skill, your Pet Shelter Helper" steps and the exercises moved to a `PRACTICE.md` in each
  lesson. `make ready` no longer needs them. It shows them as a bonus.
- **Checkpoints use lesson numbers:** `bash .lab/checkpoint.sh 1.2`. The old numbers 0, 1, 2 and 3 still work.
- **Your own Dockerfile stays.** Starting a later lesson used to replace it with the sample answer, even when yours was safe.
- The ticket-triage and pet-service labs, and every number in them, are unchanged.
- The old lab commands, like `bash module-01/stage-1-local/start.sh`, still work.

Already cloned it? Run `git pull`. For Lesson 2.2, you may need `sudo apt install -y docker-compose-v2`.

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
