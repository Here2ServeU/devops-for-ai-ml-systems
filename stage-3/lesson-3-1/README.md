# Lesson 3.1: No Green, No Ship

**Stage 3: Guard the Door** · 25 minutes · free · the GitHub steps need a free account

> **Core idea:** Set the bar before you see the result.

**Remember this?** How does one container find another? *(By its service name.)*

## The story

A cook changes one small thing. It looks the same.
A taster at the door takes one bite, and sends it back. No guest ever knew.

**Let's put a taster at your door.**

## The three steps

| Step | What it asks |
|---|---|
| **1. Test the code** | Does it work? |
| **2. Gate the model** | Does it beat the bar? |
| **3. Build** | Only when both are green |

## New words

| Word | Plain words |
|---|---|
| **Pipeline** | Steps a robot runs on each change |
| **Quality gate** | A score the model must reach |
| **Exit code** | 0 means pass, and anything else means fail |
| **Pull request** | A change you ask others to check |

## Your 25 minutes

| Section | Time |
|---|:-:|
| 1. The Harmless Change | 4 min |
| 2. The Quality Gate | 4 min |
| 3. GitHub Actions, Line by Line | 5 min |
| 4. When It Is Red | 3 min |
| 5. Lab and checkpoint | 9 min |

## Before you start (not part of the 25 minutes)

You need a free GitHub account and the `gh` tool. See step 3 of [START-HERE.md](../../START-HERE.md). Sign in once:

```bash
gh auth login -s workflow
```

Then get the project ready:

```bash
cd ~/devops-for-ai-ml-systems && bash stage-3/lesson-3-1/start.sh
cd ~/ticket-triage && git log --oneline
```

**You should see** at least four commits. The pinned seed, the safe Dockerfile and the two services are in the list.

---

## 1. The Harmless Change (4 min)

A teammate wants faster training. The commit says `tune: faster training (1 epoch)`. It changes two numbers:

| Setting | Before | After |
|---|:-:|:-:|
| `epochs` | 20 | 1 |
| `learning_rate` | 0.5 | 0.001 |

Every test is green. Would you ship it?

| | Before | After |
|---|:-:|:-:|
| Tests | OK | OK |
| **Accuracy** | **92.9%** | **48.3%** |

It's now worse than flipping a coin. The tests didn't lie. They check the **code**, and the code still runs.
Nobody asked if the **model** is still good.

## 2. The Quality Gate (4 min)

Choose the bar **first**. If you look at the score first, it's easy to say "close enough".

The bar lives in git, so changing it needs a reason:

```bash
grep min_accuracy params.json
```

**You should see** `"min_accuracy": 0.85`. Now ask the gate about your model:

```bash
python3 src/evaluate.py; echo "exit code: $?"
```

**You should see:**

```text
GATE PASS  accuracy 92.9% >= bar 85%
exit code: 0
```

The robot can't read "PASS". It reads the **exit code**. With 0 it goes on. With anything else, it stops.

## 3. GitHub Actions, Line by Line (5 min)

A pipeline is a script that a robot runs. Yours has four steps, in this order:

```bash
cat pipeline.sh
cat .github/workflows/ml-pipeline.yml
```

The first file runs on your computer. The second one tells GitHub to run the same steps:

| Line | What it says |
|---|---|
| `on: push` and `pull_request` | Run on every push to `main`, and on every pull request |
| `runs-on: ubuntu-latest` | Use a clean computer |
| `uses: actions/checkout` | Get the code |
| `name: Test` | Test the code |
| `name: Train` | Build the model |
| `name: Gate` | Does it beat the bar? |
| `name: Build image` | Pack it. It only gets here when all the steps above are green |
| `name: Keep the model receipt` | Save `card.json`, so every run has a receipt |

The steps run from top to bottom. One red step stops everything below it.

## 4. When It Is Red (3 min)

Red isn't bad news. It means the taster did the job. Do these four things, in order:

1. **Read the stage.** Which step failed?
2. **Find the change.** `git show HEAD`
3. **Revert it.** `git revert --no-edit HEAD`
4. **Push.** Watch it go green.

| Red step | It usually means |
|---|---|
| **Test** | The code or the data is broken |
| **Gate** | The code runs, but the model got worse |
| **Build image** | The packing list is broken |

⚠️ Don't "fix" a red gate by lowering the bar.

---

## 5. Lab and checkpoint (9 min)

### Lab, part 1: on your laptop

**Green.** Run the pipeline:

```bash
bash pipeline.sh
```

**You should see** `OK`, then `GATE PASS  accuracy 92.9% >= bar 85%`, then `PIPELINE GREEN`.

**Red.** Bring in the harmless change, and run it again:

```bash
bash .lab/break_it.sh
bash pipeline.sh; echo "exit code: $?"
```

**You should see** the tests still say `OK`. Then `GATE FAIL  accuracy 48.3% <  bar 85%`, and `exit code: 1`.
Step 4/4 never runs, so the bad model never gets packed.

**Revert, and green again:**

```bash
git show HEAD -- params.json
git revert --no-edit HEAD
bash pipeline.sh
```

**You should see** `PIPELINE GREEN`.

### Lab, part 2: on GitHub

Put the project online, and watch the robot run the same steps:

```bash
gh repo create ticket-triage --private --source=. --push
gh run watch
```

**You should see** a green tick beside Test, Train, Gate and Build image.
If it says no runs were found, wait ten seconds and try again.

### Break it, then fix it: push the bad change

```bash
bash .lab/break_it.sh && git push
gh run watch
```

**You should see** the Gate step fail. Build image never runs. The robot stopped it, and no guest ever knew.

**Fix it:**

```bash
git revert --no-edit HEAD && git push
gh run watch
```

Green again.

### Checkpoint

```bash
python3 src/train.py
bash .lab/checkpoint.sh 3.1
```

**You should see:**

```text
Score: 3 / 3
You built a pipeline that refuses to ship a worse model.
```

**Now the finish line for the whole course.** Start your team from Lesson 2.2, then ask if you're ready:

```bash
docker compose up -d --build --wait
make -C ~/devops-for-ai-ml-systems ready
docker compose down
```

**You should see:**

```text
Ready for Cloud for AI/ML Systems?

  [OK]   1.1  save, test and serve a model
  [OK]   1.2  rebuild a model exactly
  [OK]   2.1  pack a model with no secrets
  [OK]   2.2  run two services with one file
  [OK]   3.1  stop a bad model at the door

GREEN: you're ready for Cloud for AI/ML Systems.
```

A `[TODO]` line tells you which lesson to finish.

## Stuck?

| You see | Do this |
|---|---|
| Test is red: `pin the seed in params.json` | The seed is `null`. Run `git diff params.json`, then fix it |
| Push refused: `without workflow scope` | `gh auth login -s workflow`, then push again |
| In Codespaces, the push is refused | Run `gh auth login -s workflow`. The Codespaces token only covers the course repo |
| `nothing to commit` from `break_it.sh` | It's already broken. Run `git revert --no-edit HEAD` first |
| `came from an older version` from `start.sh` | Run `make reset` in this lesson's folder. It builds a new `~/ticket-triage` |
| No `gh`? | Make an empty private repo on github.com. Then `git remote add origin <its URL>` and `git push -u origin main` |

## Self-check

1. All tests passed. Why was the model still blocked?
2. What do you do first when it is red?

<details><summary>Answers</summary>

1. The tests checked the code. The gate checked how good the model is.
2. Read which stage failed.
</details>

## Teach it back

Explain "set the bar before you see the result" in 60 seconds. Use one real example, and one command from the lab.

## Your win

**A bad model cannot sneak out.** You finished the course! Your model is online, repeatable, packed safely,
and stopped at the door when it gets worse.

Want more? The [practice](PRACTICE.md) has a sneaky one: a bad change that makes a number go **up**.

**Next course:** Cloud for AI/ML Systems. See [what you're ready for](../../docs/READY-FOR-Z2AI-AND-ARK.md).

---

📚 Part of **DevOps for AI/ML Systems**, a T2S course. Get every course at
**[transformed2succeed.com/membership](https://www.transformed2succeed.com/membership)**.
