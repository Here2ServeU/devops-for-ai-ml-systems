# Module 01 · Ship the Model Like Code

**Labels:** Runs free on your laptop · No Docker needed yet

**Core idea:** if you can't rebuild a model, you can't trust it.

**In plain words:** a model is like a cake. Code is the method, data is the ingredients, params are the
oven settings, and Python is the oven. Change any one and you get a different cake. So pin all four, and
put a receipt on every cake.

**Memory hook:** Same inputs, same model.

~55 min · 6 sections · 1 lab, then the same skill on your Pet Shelter Helper

| # | Section | The one idea |
|:-:|---|---|
| 01 | Two Runs, Two Models | Same code, same data, different model: the seed wasn't pinned |
| 02 | The Four Inputs | Code, data, params, environment |
| 03 | Git: Your Time Machine | What changed, who changed it, how do I get back? |
| 04 | A Receipt for Every Model | `model/card.json` answers "made from what?" in ten seconds |
| 05 | Commit the Recipe, Not the Cake | Code and settings go in git. Models and secrets don't |
| 06 | Build It: Make a Model Reproducible | Pin it, prove it, catch a silent change |

## The two stages of this module

| Stage | Question | Where | Cost | Shortcut |
|---|---|---|---|---|
| **1. Do the lab** | Can I solve it myself? | Your laptop (`~/ticket-triage`) | Free | `make local`, `make score`, `make reset`, `make clean` |
| **2. Check it** | Does the whole lab still work, end to end? | Your laptop (a throwaway copy) | Free | `make check` |

**`make` is the shortcut, not the lesson.** Type the commands below by hand first.
`make check` must end with **GREEN**, and it never touches your own `~/ticket-triage`.

---

## The lab: make a model reproducible

### Step 1 · Start a fresh project

```bash
cd ~/devops-for-ai-ml-systems && bash module-01/stage-1-local/start.sh
cd ~/ticket-triage && git log --oneline
```

**You should see:** one line that ends in `baseline: ticket-triage model, data and code`.
The ID in front of it will be different from anyone else's.

### Step 2 · Train twice. Compare fingerprints.

```bash
python3 src/train.py
python3 src/train.py
```

**You should see:** `WARNING seed is not pinned`, and two **different** `model sha256` values.
Nothing changed but luck. Which of the two would you ship?

### Step 3 · Pin the seed. Train twice again.

```bash
sed -i 's/"seed": null/"seed": 42/' params.json && git diff
python3 src/train.py && python3 src/train.py
```

**You should see:** one line changed, then the same result twice:

```
trained on 960 tickets · accuracy 92.9% on 240 held-out tickets
model sha256 94fe58efacfb9d20  (model/card.json has the full receipt)
```

Same inputs, same model. (Your fingerprint may differ from ours on another Python version. That's the
fourth input at work. It must still match itself.)

### Step 4 · Commit, then read the receipt

```bash
git commit -am "pin seed for reproducible training"
python3 src/train.py && cat model/card.json
```

**You should see:** `git_commit` with no `-dirty` on the end, `data_sha256`, `"seed_used": 42` and
`"accuracy": 0.9292`. Anyone with this repo and this receipt can rebuild this exact model.

### Step 5 · A teammate changed something. Find it.

```bash
bash .lab/teammate.sh && git status --short && git diff --stat
python3 src/train.py && grep data_sha model/card.json
```

Look for the answer yourself before you open this.

<details>
<summary><b>What happened?</b></summary>

`git status` names the file: ` M data/tickets.csv`. `git diff --stat` shows 96 tickets were relabelled.
Accuracy falls to **81.7%**, and the receipt shows a new `data_sha256`. No code changed, so a code review
would never have seen it.
</details>

### Step 6 · Roll back, retrain, tag it

```bash
git restore data/tickets.csv && python3 src/train.py
git tag -a model-v1 -m "first reproducible model"
git log --oneline --decorate
```

**You should see:** 92.9% and the **same fingerprint** as step 3, then `tag: model-v1` on your commit.

⚠️ `git restore` throws away unsaved edits for good. On real work, read `git diff` first.

### Score yourself

```bash
bash .lab/checkpoint.sh 1
```

```
Score: 3 / 3
You can rebuild this exact model any day you like.
```

### Practice again, or clean up

```bash
cd ~/devops-for-ai-ml-systems/module-01/stage-1-local
bash start.sh --reset      # start over: pin, commit, tag in 5 minutes
bash start.sh --clean      # remove ~/ticket-triage
```

Going on to Module 02? Keep the project. Module 02 carries on from here.

---

## Same skill, your Pet Shelter Helper (~10 min)

The bakery rules work on your own model too. Go back to the project from Module 00:

```bash
cd ~/pet-service && source .venv/bin/activate && git status --short
python3 src/train.py && python3 src/train.py
cat model/card.json
git tag -a pet-model-v1 -m "first pet model"
```

**You should see:** nothing from `git status`, then the same `model sha256` twice, and a receipt with
`"f1": 0.455` and no `-dirty`. The tag has no output. Silence means it worked.

This receipt has one more input to watch: `requirements.txt`. A new scikit-learn version is a new oven.

> No `~/pet-service`? Run `bash ~/devops-for-ai-ml-systems/module-00/stage-1-local/start.sh --solved`, then build its box.

---

## Exercises (before Module 02)

1. **Repeat from zero:** `start.sh --reset`, then pin, commit and tag in 5 minutes.
2. **Break the receipt:** train with an unsaved edit to `params.json`. Find `-dirty` in the receipt.
3. **Try 3 seeds:** 1, 2 and 3. How much does accuracy move on its own?
4. **Read the history:** `git log -p -- params.json`
5. **Revert, don't reset:** commit a bad param, then `git revert HEAD`.
6. **Pin a library:** write a `requirements.txt` with exact `==` versions for one of your projects.
7. **Your own project:** add a receipt like `card.json` to one of your models.
8. **Teach it:** explain the four inputs to someone in 60 seconds.

**Self-check (from memory):** *Name the four inputs that decide a model.*

<details><summary>Answer</summary>

Code, data, params and environment. Module 02 pins the last one by packing it into a container.
</details>

**Next:** [Module 02 · Pack It Once](../module-02/README.md)

---

📚 Part of **DevOps for AI/ML Systems**, a T2S course. Subscribe at
**[transformed2succeed.com/membership](https://www.transformed2succeed.com/membership)** for access to all courses.
