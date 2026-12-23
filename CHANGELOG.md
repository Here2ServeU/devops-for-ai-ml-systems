# Changelog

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
