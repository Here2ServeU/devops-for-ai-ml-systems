# Lesson 3.1: No Green, No Ship

**Stage 3: Guard the Door** · 25 minutes · free · the GitHub steps need a free account

> **Core idea:** Set the bar before you see the result.

**Remember this?** Inside a container, what does `localhost` mean? *(This container, and no other.)*

## The story

A cook changes one small thing. It looks the same.
A taster at the door takes one bite and sends it back. No guest ever knew.
**Who tastes your model before your users do?**

## The three steps

| Step | What you do |
|---|---|
| **1. Test the code** | Does it run the way it should? |
| **2. Gate the model** | It must beat the bar |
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

---

## 1. The Harmless Change (4 min)

Someone makes training faster. It's one small commit, and every test is green.

| | Before | After |
|---|:-:|:-:|
| Tests | OK | OK |
| Accuracy | 92.9% | **48.3%** |

48.3% is worse than flipping a coin, and no test noticed. **How?**
The tests check the **code**: is the file there, are the labels right, is the seed pinned?
None of them asks if the model is any **good**. That's a second question, and it needs its own check.

Get your project ready, and look at the four steps that guard it:

```bash
cd ~/devops-for-ai-ml-systems && bash stage-3/lesson-3-1/start.sh
cd ~/ticket-triage && cat pipeline.sh
```

**You should see** four steps, in this order: **TEST**, **TRAIN**, **GATE** and **BUILD**.
If one fails, the next ones never run.

## 2. The Quality Gate (4 min)

The bar is a number in `params.json`: `"min_accuracy": 0.85`. The gate is a few lines of Python:

```python
if acc >= bar:
    print(f"GATE PASS  accuracy {acc:.1%} >= bar {bar:.0%}")
    sys.exit(0)
print(f"GATE FAIL  accuracy {acc:.1%} <  bar {bar:.0%}  - this model does not ship")
sys.exit(1)
```

`sys.exit(0)` tells the pipeline "all good". Any other number means "stop here". That's an **exit code**.
Every program has one. See the last one with `echo $?`.

**Choose the bar first.** If you see the score before you pick the bar, you'll be tempted to pick a bar it passes.

⚠️ Never fix a red gate by lowering the bar. The bar is in Git, so changing it needs a reason and a review.

## 3. GitHub Actions, Line by Line (5 min)

You won't remember to run the pipeline every time. A robot will. Look at its instructions:

```bash
cat .github/workflows/ml-pipeline.yml
```

| Lines | What they say |
|---|---|
| `on: push` and `pull_request` | Wake up when someone pushes, or proposes a change |
| `runs-on: ubuntu-latest` | Borrow a clean Linux computer |
| `actions/checkout` | Copy this project onto it |
| `actions/setup-python` | Install Python 3.12 |
| `run: python3 -m unittest ...` | **Test** |
| `run: python3 src/train.py` | **Train** |
| `run: python3 src/evaluate.py` | **Gate** |
| `run: docker build ...` | **Build**, only if every step above passed |
| `actions/upload-artifact` | Keep the receipt from Lesson 1.2 |

They're the same steps as `pipeline.sh`. The only new part is **who runs them, and when**.

## 4. When It Is Red (3 min)

Red isn't bad news. It means the guard did its job. Do these four things, in order:

1. **Read which stage failed.** Test means the code. Gate means the model.
2. **Find the change:** `git show HEAD`
3. **Revert it:** `git revert --no-edit HEAD`
4. **Push, and go green.** Then look for a better fix, with no hurry.

---

## Lab (9 min)

Go green, red, revert and green again. First on your computer, then on GitHub.

### Step 1: green

```bash
bash pipeline.sh
```

**You should see:** `Ran 3 tests ... OK`, then:

```text
GATE PASS  accuracy 92.9% >= bar 85%
PIPELINE GREEN - this model can ship.
```

## Break it, then fix it

### Step 2: red

A teammate commits the "harmless" change:

```bash
bash .lab/break_it.sh
bash pipeline.sh; echo "exit code: $?"
```

**You should see:** the tests still say `OK`, and then:

```text
GATE FAIL  accuracy 48.3% <  bar 85%  - this model does not ship
exit code: 1
```

Step 4 never runs, so the bad model never becomes an image.

### Step 3: revert

```bash
git show HEAD -- params.json
git revert --no-edit HEAD && bash pipeline.sh | tail -1
```

**You should see:** `epochs` went from 20 to 1, and `learning_rate` from 0.5 to 0.001. After the revert: `PIPELINE GREEN`.

### Step 4: put it on GitHub

```bash
gh auth login -s workflow        # once; follow the prompts
gh repo create ticket-triage --private --source=. --push
gh run watch                     # or open the repo's Actions tab
```

**You should see:** Test, Train, Gate, Build image and Keep the model receipt, all with a green tick.

No `gh`? Create an empty private repo on github.com. Then run `git remote add origin <its URL>` and
`git push -u origin main`.

### Step 5: watch the robot say no

```bash
bash .lab/break_it.sh && git push
gh run watch
git revert --no-edit HEAD && git push
```

**You should see:** the Gate step fails, and Build image never runs. After the revert, it's green again.

**On a real team, you don't push straight to `main`.** You open a **pull request**. The robot checks it, a person reads
it, and only then does it go in. You'll do that in the [practice page](PRACTICE.md).

## Checkpoint

```bash
bash .lab/checkpoint.sh 3.1
```

**You should see:**

```text
Score: 3 / 3
You built a pipeline that refuses to ship a worse model.
```

**Now the finish line for the whole course:**

```bash
cd ~/devops-for-ai-ml-systems && make ready
```

**You should see:** `3 / 3` for all five lessons, and at the end:

```text
You're ready for the next course: Cloud for AI/ML Systems.
```

No `make`? Run `bash setup/ready.sh`. A `[MISS]` line tells you what to finish.

## Stuck?

| You see | Do this |
|---|---|
| `TEST` is red: `pin the seed in params.json` | The seed is `null`. Run `git diff params.json`, then fix or restore it |
| Push refused: `without workflow scope` | `gh auth login -s workflow`, then push again |
| In Codespaces, the push is refused | Run `gh auth login -s workflow`. The Codespaces token only covers the course repo |
| `nothing to commit` from `break_it.sh` | It's already broken. Run `git revert --no-edit HEAD` first |
| `docker not available here - skipping build` | That's fine. GitHub will build it |

## Self-check

1. All tests passed. Why was the model still blocked?
2. What do you do first when it is red?

<details><summary>Answers</summary>

1. The tests checked the code. The gate checked how good the model is.
2. Read which stage failed.
</details>

## Teach it back

Explain the core idea to someone in 60 seconds. Use the taster, the 48.3%, and one command from the lab.
Learning with a friend? Ask them: "What bar would you set, and why before you look?"

## Your win

**A bad model cannot sneak out.** You took one model and shipped it: online, repeatable, packed safely, and stopped at
the door when it gets worse.

- **Next course:** Cloud for AI/ML Systems (coming soon).
- **Practice time:** [a sneakier bad change, and your first pull request](PRACTICE.md).
- **Capstone:** [ship a model of your own](../../README.md#capstone).

---

📚 Part of **DevOps for AI/ML Systems**, a T2S course. Get every course at
**[transformed2succeed.com/membership](https://www.transformed2succeed.com/membership)**.
