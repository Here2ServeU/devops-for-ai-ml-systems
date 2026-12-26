# Lesson 2: Ship the Model Like Code

25 minutes · free, on your own computer · no Docker yet

> **Core idea:** Same inputs, same model.

**Before you start:** open a terminal on Linux or a Mac. On Windows, open **Ubuntu**. [START-HERE.md](../START-HERE.md) shows how.
**Remember this?** What's the difference between `/health` and `/ready`? *(Running, and able to answer.)*
Type every command exactly as written, one line at a time.

## The story

Grandma's cake tastes different every time. She says she did nothing new.
Then you see it: she never measures the sugar.

**Let's measure everything, and write it down.**

**Your station:** the second one. You **save the recipe**, and keep the receipt.

```text
open the counter -> [SAVE THE RECIPE] -> pack the lunchbox -> start the team -> guard the door
```

**Three steps today:**

1. **Pin the four inputs:** code, data, settings and Python version
2. **Commit the recipe, not the cake:** code and settings go in git. The model file doesn't
3. **Keep a receipt:** `model/card.json`

## Your 25 minutes

| Section | Time |
|---|:-:|
| 1. Two Runs, Two Models | 4 min |
| 2. The Four Inputs | 4 min |
| 3. Git, Your Time Machine | 4 min |
| 4. A Receipt for Every Model | 4 min |
| 5. Lab and checkpoint | 9 min |

---

## 1. Two Runs, Two Models (4 min)

**Guess first:** you train twice with the same code. Do you get the same model?

This lesson uses a smaller project, **ticket-triage**. Its model labels support tickets as `urgent` or `normal`.
It's plain Python, so there's nothing to install.

```bash
cd ~/devops-for-ai-ml-systems && bash lesson-02-ship-the-model-like-code/start.sh
cd ~/ticket-triage
python3 src/train.py
python3 src/train.py
```

**You should see** `WARNING seed is not pinned`, and two **different** `model sha256` values.
That value is a **fingerprint**. If one byte of the model changes, the fingerprint changes.

Same code, same data, different model. Which one would you ship? The seed was missing, so luck decided.

## New words

| Word | Plain words |
|---|---|
| **Seed** | A number that makes random choices repeat |
| **Commit** | A saved step in Git |
| **Tag** | A name for one commit |

One more, for later in this lesson: **Model card**: a receipt that says how a model was made.

## 2. The Four Inputs (4 min)

Four things decide a model. Change any one, and you get a different cake.

| Input | In the kitchen | How you pin it |
|---|---|---|
| **Code** | The method | A git commit |
| **Data** | The ingredients | A fingerprint of the data file |
| **Settings** | The oven dial | `params.json`, saved in git |
| **Python version** | The oven | Write it on the receipt. In Lesson 3, you pack it in a box |

**Guess first:** one setting is missing a number. Which one?

Look at the settings:

```bash
cat params.json
```

**You should see** `"seed": null`. That's the sugar nobody measured. You'll fix it in the lab.

## 3. Git, Your Time Machine (4 min)

| Question | Command |
|---|---|
| What happened before? | `git log --oneline` |
| What did I change? | `git diff` |
| How do I undo a saved step? | `git revert` |

**Guess first:** does undoing a saved step erase it from the history?

**Try it.** Add a line to a file, and look at the change:

```bash
echo "A note." >> README.md
git diff
```

**You should see** `+A note.` at the bottom. Save that step, then undo it:

```bash
git commit -am "add a note"
git revert --no-edit HEAD
git log --oneline
```

**You should see** three lines. `Revert "add a note"` is on top:

```text
Revert "add a note"
add a note
baseline: ticket-triage model, data and code
```

`git revert` doesn't erase the past. It adds a new step that undoes the old one. That's why it's safe on shared work.
`git reset` can erase steps that a teammate already has.

## 4. A Receipt for Every Model (4 min)

Each time you train, the script writes a receipt:

```bash
cat model/card.json
```

Read it in ten seconds:

| Line | It answers |
|---|---|
| `git_commit` | Which code? |
| `data_sha256` | Which data? |
| `seed_used` and the settings | Which settings? |
| `python` | Which Python? |
| `accuracy` | How good is it? |
| `model_sha256` | Which model is this? |

If `git_commit` ends in `-dirty`, someone trained with unsaved changes. Nobody can rebuild that model.

---

## Lab (9 min)

**Your job:** pin the seed, train twice, commit, and tag.

**Pin it.** Open `params.json`. Change `"seed": null` to `"seed": 42`, and save. Then train twice:

```bash
git diff
python3 src/train.py && python3 src/train.py
```

**You should see** one changed line, then the same result two times:

```text
trained on 960 tickets · accuracy 92.9% on 240 held-out tickets
model sha256 94fe58efacfb9d20  (model/card.json has the full receipt)
```

Your fingerprint may differ from ours on another Python version. That's the fourth input at work.
It must still match itself.

**Commit it, train again, and tag it:**

```bash
git commit -am "pin seed for reproducible training"
python3 src/train.py && cat model/card.json
git tag -a model-v1 -m "first reproducible model"
```

**You should see** `git_commit` with no `-dirty` on the end. The model file isn't in git, on purpose.
You saved the recipe, not the cake.

## Break it, then fix it

A teammate quietly changes something:

```bash
bash .lab/teammate.sh
python3 src/train.py && grep data_sha model/card.json
```

Accuracy falls to **81.7%**. Use the receipt to find out why, before you open this.

<details>
<summary><b>What happened?</b></summary>

The receipt has a new `data_sha256`, so the **data** changed. `git status --short` names the file:
` M data/tickets.csv`. The teammate changed the labels on 96 tickets. No code changed, so a code review would miss it.
</details>

**Fix it:** bring the data back, and train again.

```bash
git restore data/tickets.csv && python3 src/train.py
```

**You should see** 92.9%, and the **same fingerprint** as before.

⚠️ `git restore` throws away unsaved edits for good. On real work, read `git diff` first.

## Checkpoint

```bash
bash .lab/checkpoint.sh 2
```

**You should see:**

```text
Score: 3 / 3
You can rebuild this exact model any day you like.
```

## Stuck?

| You see | What it means | Do this |
|---|---|---|
| `already exists` from `start.sh` | You already built this lab | Keep working in it, or start over: `make reset` in this lesson's folder |
| Two different fingerprints after you pin the seed | One of the four inputs is still loose | Is `params.json` saved? Look at `git diff` |
| `git_commit` ends in `-dirty` | You trained with unsaved changes | Commit your change, then train again |
| `Please tell me who you are` | Git doesn't know your name yet | Do step 4 of [START-HERE.md](../START-HERE.md) |
## Self-check

1. Why not commit the model file?
2. `revert` or `reset` on shared work?

<details><summary>Answers</summary>

1. You can rebuild it from the recipe, and it can be very large.
2. `revert`. It keeps the history.
</details>

## Teach it back

Explain "same inputs, same model" in 60 seconds. Use one real example, and one command from the lab.

## Your win

**You can rebuild any model.** Want more? Do the [practice](PRACTICE.md) on your own pet model.

**Next:** make it run on any computer. [Lesson 3: Pack It Once](../lesson-03-pack-it-once/README.md)

---

📚 Part of **DevOps for AI/ML Systems**, a T2S course. Get every course at
**[transformed2succeed.com/membership](https://www.transformed2succeed.com/membership)**.
