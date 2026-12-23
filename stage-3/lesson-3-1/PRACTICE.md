# Practice time: No Green, No Ship

Optional, and not part of the 25 minutes.

## Same skill, your Pet Shelter Helper (about 20 minutes)

First, do the practice steps in [Lesson 1.2](../../stage-1/lesson-1-2/PRACTICE.md) and [Lesson 2.1](../../stage-2/lesson-2-1/PRACTICE.md).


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

## Exercises

1. **Repeat solo:** `start.sh --reset`, then green, red, revert in 5 minutes.
2. **Data break:** run `bash .lab/teammate.sh`. Does the gate catch 81.7%?
3. **Test break:** set the seed back to `null`. Which stage goes red?
4. **Second gate:** also fail if `model/model.json` is over 1 MB.
5. **Receipt:** download the model-card file from a run on GitHub.
6. **Approval:** add a deploy job with `environment: production`.

Back to [Lesson 3.1](README.md).
