# Module 03 · No Green, No Ship

**Labels:** Runs free on your laptop · The GitHub steps need a free account

**Core idea:** tests check that code runs. Only a quality gate checks that the model is still good.

**In plain words:** put an inspector at the bakery door. Same checks, same order, every cake, even on a Friday.
Below the bar? It doesn't leave the building.

**Memory hook:** No green, no ship.

~65 min · 6 sections · 1 lab, then the same skill on your Pet Shelter Helper

| # | Section | The one idea |
|:-:|---|---|
| 01 | The Harmless Change | One commit, all tests green, accuracy from 92.9% to 48.3% |
| 02 | What a Pipeline Is | A script that a robot runs: test, train, gate, build |
| 03 | The Quality Gate | Set the bar before you see the result |
| 04 | GitHub Actions, Line by Line | The same steps, on every push |
| 05 | When It's Red | Read the stage, find the change, revert, push |
| 06 | Build It: Gate a Bad Model | Green, red, revert, green, then on GitHub |

## The two stages of this module

| Stage | Question | Where | Cost | Shortcut |
|---|---|---|---|---|
| **1. Do the lab** | Can I solve it myself? | Your laptop (`~/ticket-triage`) | Free | `make local`, `make score`, `make reset`, `make clean` |
| **2. Check it** | Does the whole lab still work, end to end? | Your laptop (a throwaway copy) | Free | `make check` |

**`make` is the shortcut, not the lesson.** Type the commands below by hand first.
`make check` must end with **GREEN**, and it never touches your own `~/ticket-triage`.

---

## The lab: gate a bad model

### Before you start

```bash
cd ~/devops-for-ai-ml-systems && git pull && bash module-03/stage-1-local/start.sh
cd ~/ticket-triage && git log --oneline
```

**You should see:** at least three commits: the baseline, the pinned seed, and the safe Dockerfile.

### Step 1 · Run the pipeline. Get green.

```bash
cat pipeline.sh
bash pipeline.sh
```

**You should see:** `Ran 3 tests ... OK`, `accuracy 92.9%`, `GATE PASS  accuracy 92.9% >= bar 85%`, `PIPELINE GREEN`.
No Docker? The build step says it's skipping, and the run still goes green.

### Step 2 · A teammate pushes a "harmless" change

```bash
bash .lab/break_it.sh && git log --oneline -1
bash pipeline.sh; echo "exit code: $?"
```

**You should see:** the tests still say `OK`, then `GATE FAIL  accuracy 48.3% <  bar 85%` and `exit code: 1`.
Step 4/4 never runs, so the bad model never becomes an image.

### Step 3 · Find the change. Revert it.

```bash
git show HEAD -- params.json
git revert --no-edit HEAD && bash pipeline.sh | tail -3
```

**You should see:** `epochs` went from 20 to 1 and `learning_rate` from 0.5 to 0.001. After the revert: `PIPELINE GREEN`.

### Step 4 · Put it on GitHub

```bash
gh auth login -s workflow        # once; follow the prompts
gh repo create ticket-triage --private --source=. --push
```

**You should see:** `Created repository you/ticket-triage on GitHub`.
No `gh`? Create an empty private repo on github.com, then `git remote add origin <its URL>` and `git push -u origin main`.

### Step 5 · Watch the robot run

```bash
gh run watch                     # or open the repo's Actions tab
gh run list --limit 3
```

**You should see:** Test, Train, Gate, Build image and Keep the model receipt, all with a green tick.
Open the run and download **model-card**. That's Module 01's receipt, kept for every run.

### Step 6 · Make it go red on GitHub

```bash
bash .lab/break_it.sh && git push
gh run watch
git revert --no-edit HEAD && git push
```

**You should see:** the Gate step fails and Build image never runs. After the revert, it's green again.

⚠️ Don't "fix" a red gate by lowering the bar. `min_accuracy` is in git, so changing it needs a reason and a review.

### Score yourself

```bash
bash .lab/checkpoint.sh 3
```

```
Score: 3 / 3
You built a pipeline that refuses to ship a worse model.
```

### Practice again, or clean up

```bash
cd ~/devops-for-ai-ml-systems/module-03/stage-1-local
bash start.sh --reset      # green, red, revert in 5 minutes
bash start.sh --clean      # remove ~/ticket-triage
```

Your GitHub copy stays until you delete it on github.com.

### Stuck?

| You see | Do this |
|---|---|
| `TEST` is red: `pin the seed in params.json` | The seed is `null`. Run `git diff params.json`, then fix or restore it |
| Push refused: `without workflow scope` | `gh auth login -s workflow`, then push again |
| In Codespaces, the push is refused | Run `gh auth login -s workflow`. The Codespaces token only covers the course repo |
| `nothing to commit` from `break_it.sh` | It's already broken. Run `git revert --no-edit HEAD` first |

---

## Same skill, your Pet Shelter Helper (~20 min)

This one is sneaky. The bad change makes a number go **up**.

### Step 1 · Green first

```bash
cd ~/pet-service && source .venv/bin/activate && bash pipeline.sh
```

**You should see:** `GATE PASS  f1 0.455 >= bar 0.40  (accuracy 63.1%)`, then `PIPELINE GREEN`.
This pipeline trains before it tests, because its tests check the saved model.

### Step 2 · A teammate "improves" it

```bash
bash .lab/pet_tune.sh
bash pipeline.sh; echo "exit code: $?"
```

**You should see:** accuracy jumps from 63.1% to **77.9%**, and all the tests pass. Then
`GATE FAIL  f1 0.295 <  bar 0.40`. Why? Think back to the Desert Forecaster.

<details>
<summary><b>What happened?</b></summary>

`git show HEAD -- params.json` shows it: `class_weight` went from `"balanced"` to `null`. The model stopped
caring about the rare answer. Now it mostly says "no", and most pets do wait. So accuracy goes up, and it
misses most of the pets it's supposed to find. **Gate on the number that matters, not the one that looks good.**
</details>

```bash
git revert --no-edit HEAD && bash pipeline.sh | tail -1
bash .lab/checkpoint.sh ship
```

**You should see:** `PIPELINE GREEN - this model can ship.`, then `Score: 3 / 3`.

### Step 3 · Propose a change with a pull request (needs GitHub)

So far you pushed straight to `main`. Teams don't. They **propose** a change, let the robot check it, and
only then merge it.

```bash
gh repo create pet-service --private --source=. --push
git switch -c tune-accuracy && bash .lab/pet_tune.sh
git push -u origin tune-accuracy
gh pr create --base main --title "tune: higher accuracy" --body "Accuracy goes from 63% to 78%."
gh pr checks --watch
```

**You should see:** the check fails at **Gate**, before anyone merges. `main` is still green. Close it:

```bash
gh pr close tune-accuracy --delete-branch && git switch main
```

This is the habit the rest of the path is built on. In **ARK**, an AI agent is a file in git, and changing one
is a pull request.

---

## Exercises

1. **Repeat solo:** `start.sh --reset`, then green, red, revert in 5 minutes.
2. **Data break:** run `.lab/teammate.sh`. Does the gate catch 81.7%?
3. **Test break:** set the seed back to `null`. Which stage goes red?
4. **Pull request:** push `break_it` on a branch and open a PR. See the ✗ before anyone merges.
5. **Second gate:** also fail if `model/model.json` is over 1 MB.
6. **Receipt:** download the model-card artifact from a run.
7. **Approval:** add a deploy job with `environment: production`.
8. **Teach it:** explain "no green, no ship" in 60 seconds.

**Self-check (from memory):** *All tests passed, but the model got worse. What catches it?*

<details><summary>Answer</summary>

The quality gate. It compares the model's accuracy with a bar set in advance, and exits 1 when it falls short.
</details>

**You've finished the course.** Prove it with `bash setup/ready.sh`, then try the [capstone](../README.md#capstone).
Next in the path: *Cloud for AI/ML*, then *Zero to AI/ML Systems Engineering*. See [what you're ready for](../docs/READY-FOR-Z2AI-AND-ARK.md).

---

📚 Part of **DevOps for AI/ML Systems**, a T2S course. Subscribe at
**[transformed2succeed.com/membership](https://www.transformed2succeed.com/membership)** for access to all courses.
