# Lesson 1.2: Ship the Model Like Code

**Stage 1: Serve It and Save the Recipe** · 25 minutes · free, on your own computer · no Docker yet

> **Core idea:** Same inputs, same model.

**Remember this?** Which door tells you a program can answer? *(`/ready`.)*

## The story

Grandma's cake tastes different every time. She says she did nothing new.
Then you see she never measures the sugar.
**What isn't your model measuring?**

## The three steps

| Step | What you do |
|---|---|
| **1. Pin the four inputs** | Code, data, settings and Python version |
| **2. Commit the recipe, not the cake** | Code and settings go in Git. The model doesn't |
| **3. Keep a receipt** | `model/card.json` |

## New words

| Word | Plain words |
|---|---|
| **Seed** | A number that makes random choices repeat |
| **Commit** | A saved step in Git |
| **Tag** | A name for one commit |
| **Model card** | A receipt that says how a model was made |

## Your 25 minutes

| Section | Time |
|---|:-:|
| 1. Two Runs, Two Models | 4 min |
| 2. The Four Inputs | 4 min |
| 3. Git, Your Time Machine | 4 min |
| 4. A Receipt for Every Model | 4 min |
| 5. Lab and checkpoint | 9 min |

This lesson uses a second, simpler project: **ticket-triage**. It labels support tickets as `urgent` or `normal`.
It's plain Python with nothing to install, so nothing gets in your way.

---

## 1. Two Runs, Two Models (4 min)

Start the project, then train it twice:

```bash
cd ~/devops-for-ai-ml-systems && bash stage-1/lesson-1-2/start.sh
cd ~/ticket-triage
python3 src/train.py
python3 src/train.py
```

**Guess first:** same code, same data. Will you get the same model?

**You should see:** `WARNING seed is not pinned`, and two **different** `model sha256` values.

A `sha256` is a **fingerprint**. If one byte of the model changes, the fingerprint changes.
Nothing changed here but luck. Which of the two would you ship?

**Why it happened:** training starts from random numbers. Nobody wrote down which ones.
That's the sugar Grandma never measures. The **seed** is the measuring cup.

## 2. The Four Inputs (4 min)

Four things decide a model. Change any one, and you bake a different cake.

| Input | In the bakery | In this project | How you pin it |
|---|---|---|---|
| **Code** | The method | `src/train.py` | A Git commit |
| **Data** | The ingredients | `data/tickets.csv` | Its fingerprint, on the receipt |
| **Settings** | The oven dials | `params.json` | A file in Git, seed included |
| **Python version** | The oven | `python3 --version` | On the receipt now. In a container, in Lesson 2.1 |

Look at the settings:

```bash
cat params.json
```

**You should see:** `"seed": null`. That's the one nobody pinned. You'll fix it in the lab.

## 3. Git, Your Time Machine (4 min)

Git answers three questions: what changed, who changed it, and how do I get back?

```bash
git log --oneline
```

**You should see:** one line that ends in `baseline: ticket-triage model, data and code`.
The ID in front of it is different for everyone.

Now make a small change, look at it, save it, and undo it:

```bash
echo "Hello from me." >> README.md
git diff
git commit -am "say hello"
git revert --no-edit HEAD
git log --oneline
```

**You should see:** three commits. The newest one starts with `Revert "say hello"`.

| Command | What it does |
|---|---|
| `git diff` | Shows what changed since your last commit |
| `git commit -am "why"` | Saves every tracked change, with a reason |
| `git revert HEAD` | Undoes the last commit by adding a **new** one |

`git reset` can erase commits. On shared work, use `git revert`. It keeps the history, so nobody loses anything.

## 4. A Receipt for Every Model (4 min)

Every training run writes a receipt:

```bash
cat model/card.json
```

You can read it in ten seconds:

| Line | It answers |
|---|---|
| `git_commit` | Which code and settings? `-dirty` means some changes weren't saved |
| `data_sha256` | Which data? |
| `seed_used` | Which luck? |
| `python` | Which Python? |
| `accuracy` | How good is it? |
| `model_sha256` | Which model is this? |

**Commit the recipe, not the cake.** Run `git status --short`. You should see nothing.
The `model/` folder isn't listed, because `.gitignore` keeps it out.
You can rebuild a model from its recipe any time, and model files can be very large.

---

## Lab (9 min)

### Step 1: pin the seed, and train twice

```bash
sed -i 's/"seed": null/"seed": 42/' params.json && git diff
python3 src/train.py && python3 src/train.py
```

**You should see:** one line changed, then the same result twice:

```text
trained on 960 tickets · accuracy 92.9% on 240 held-out tickets
model sha256 94fe58efacfb9d20  (model/card.json has the full receipt)
```

Same inputs, same model. *(On another Python version, your fingerprint may differ from ours. That's the fourth
input at work. Your two runs must still match each other.)*

### Step 2: commit, then read the receipt

```bash
git commit -am "pin seed for reproducible training"
python3 src/train.py && cat model/card.json
```

**You should see:** `git_commit` with no `-dirty` on the end, `"seed_used": 42` and `"accuracy": 0.9292`.

### Step 3: tag it

```bash
git tag -a model-v1 -m "first reproducible model"
git log --oneline --decorate
```

**You should see:** `tag: model-v1` on your newest commit. Now you can find this model by name.

## Break it, then fix it

A teammate quietly changes something. Find it with the receipt:

```bash
bash .lab/teammate.sh
python3 src/train.py && grep data_sha model/card.json
git status --short && git diff --stat
```

**You should see:** accuracy falls to **81.7%**. Look for the cause yourself before you open this.

<details><summary><b>What happened?</b></summary>

The receipt shows a new `data_sha256`, so the data changed. `git status` names the file: ` M data/tickets.csv`.
`git diff --stat` shows that 96 tickets got a new label. No code changed, so nobody would have seen it in a code review.
</details>

Put the data back, and train again:

```bash
git restore data/tickets.csv && python3 src/train.py
```

**You should see:** 92.9%, and the **same fingerprint** as in Step 1.

⚠️ `git restore` throws away unsaved edits for good. On real work, read `git diff` first.

## Checkpoint

```bash
bash .lab/checkpoint.sh 1.2
```

**You should see:**

```text
Score: 3 / 3
You can rebuild this exact model any day you like.
```

## Stuck?

| You see | Do this |
|---|---|
| `already exists` from `start.sh` | Keep working in it, or start over with `start.sh --reset` |
| `git_commit` ends in `-dirty` | Commit your change, then train again |
| `tag 'model-v1' already exists` | It's done. To move it, add `-f` after `git tag` |
| `nothing to commit` | Your change isn't saved in the file yet. Run `git diff` |

## Self-check

1. Why not commit the model file?
2. `revert` or `reset` on shared work?

<details><summary>Answers</summary>

1. You can rebuild it from the recipe, and it can be very large.
2. `revert`. It keeps the history.
</details>

## Teach it back

Explain the core idea to someone in 60 seconds. Use Grandma's cake, and name the four inputs.
Learning with a friend? Ask them: "What would you write on a receipt for a cake?"

## Your win

**You can rebuild any model.** Keep `~/ticket-triage`: the next lessons carry on from here.

- **Next:** make it run on any computer. Go to **[Lesson 2.1: Pack It Once](../../stage-2/lesson-2-1/README.md)**.
- **Practice time:** [use the same skill on your Pet Shelter Helper](PRACTICE.md).

---

📚 Part of **DevOps for AI/ML Systems**, a T2S course. Get every course at
**[transformed2succeed.com/membership](https://www.transformed2succeed.com/membership)**.
