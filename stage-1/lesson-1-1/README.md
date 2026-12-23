# Lesson 1.1: Open the Counter

**Stage 1: Serve It and Save the Recipe** · 25 minutes · free, on your own computer · no Docker yet

> **Core idea:** Save it. Test it. Serve it.

**Before you start:** do [START-HERE.md](../../START-HERE.md).

## The story

You train a model all morning. The script ends, and the model is gone.
It lived only in memory, like a cake you forgot to take a photo of before it was eaten.
**So where do you keep a model, and how do other people order a slice?**

## The three steps

| Step | What you do |
|---|---|
| **1. Save it** | One file with the model **and** its column names |
| **2. Test it** | One small promise a robot can check |
| **3. Serve it** | Three doors: `/predict`, `/health` and `/ready` |

## New words

| Word | Plain words |
|---|---|
| **joblib** | Saves a Python object to a file |
| **Endpoint** | One door of an API |
| **Health check** | Asks if the program is running |
| **Ready check** | Asks if it can answer |

## Your 25 minutes

| Section | Time |
|---|:-:|
| 1. The Model That Vanished | 3 min |
| 2. Save and Test It | 5 min |
| 3. Serve It | 4 min |
| 4. Alive or Ready? | 4 min |
| 5. Lab and checkpoint | 9 min |

Building the box in Section 1 downloads some tools. That wait isn't counted here.

**From the Python course, you bring** the Pet Shelter Helper's model, and its score: F1 0.455.
Didn't take it? Do [Python for AI/ML Systems](https://github.com/Here2ServeU/python-for-ai-ml-systems) first.

---

## 1. The Model That Vanished (3 min)

Start the project, build its box, and step inside:

```bash
cd ~/devops-for-ai-ml-systems && bash stage-1/lesson-1-1/start.sh
cd ~/pet-service && python3 -m venv .venv && source .venv/bin/activate
pip install -r requirements.txt
```

**You should see:** your prompt starts with `(.venv)`, then `Successfully installed ...`.
New terminal later? Run `cd ~/pet-service && source .venv/bin/activate` again.

**Guess first:** after training ends, where is the model?

```bash
python3 src/train.py
ls model
```

**You should see:**

```text
trained on 583 pets · f1 0.455 · accuracy 63.1% on 195 validation pets
WARNING the model was not saved. When this program ends, the model is gone.
```

The `model` folder is empty. It's the same score as in the Python course, but there's nothing to use.

## 2. Save and Test It (5 min)

**Save it.** joblib writes the model to a file. This is the line you'll add in the lab:

```python
joblib.dump({"model": model, "columns": list(X.columns)}, MODEL_FILE)
```

**Why save the columns too?** The model learned from 10 clue columns, in one order.
A single new pet fills only 4 of them. The saved list tells us how to build the full row.

⚠️ Only load model files you trust. Opening a joblib file can run code that someone hid inside it.

**Test it.** A test is a small promise that a robot can check. Here's a promise worth making:

```python
    def test_finds_some_pets(self):
        saved = load_model()
        X, _ = load_pets()
        yes_count = saved["model"].predict(X).sum()
        self.assertGreater(yes_count, 0, "this model never says yes")
```

Remember the **Desert Forecaster**, who always says no? This test catches him. If the model never says yes, it fails.

*(The Python course used pytest. This project uses `unittest`, which comes with Python. The idea is the same.)*

## 3. Serve It (4 min)

You met FastAPI in the Python course, so this is a quick recap. The `Pet` class is the order form, and
`/predict` is a door:

```python
@app.post("/predict")
def predict(pet: Pet):
    if saved is None:
        raise HTTPException(status_code=503, detail="no model yet")
    chance = chance_adopted_soon(pet)
    return {"adopted_soon": chance >= 0.5, "chance": chance}
```

What's new is the first check. Last time, the app trained a model every time it started.
This one **loads the saved file**. If the file isn't there, it says so.

| Number | Means |
|:-:|---|
| `200` | OK |
| `422` | Your order breaks a rule |
| `503` | I can't answer right now |

## 4. Alive or Ready? (4 min)

You haven't saved a model yet, so this is the perfect moment. Start the app anyway:

```bash
uvicorn serve:app --app-dir src --port 8000
```

It keeps running, so this terminal stays busy.

**Guess first:** with no model file, will it start? Open a **second** terminal and ask two questions:

```bash
curl -s localhost:8000/health; echo
curl -s localhost:8000/ready; echo
```

**You should see:**

```text
{"status":"ok"}
{"detail":"no model yet: run python3 src/train.py"}
```

It's **alive, but not ready**. The shop's lights are on, and the shelf is empty.

| Question | Door | If the answer is no |
|---|---|---|
| Are you running? | `/health` | Restart the program |
| Can you answer? | `/ready` | Don't send it any visitors yet |

Go back to the first terminal, and press **Ctrl + C**.

---

## Lab (9 min)

Put the pet model online in three missions. Open `~/pet-service` in your editor.

### Mission 1: save it

In `src/train.py`, find `# Mission 1`. Add the `joblib.dump` line from Section 2 under it. Then:

```bash
python3 src/train.py && ls model
```

**You should see:** `saved -> model.joblib`, then `card.json  metrics.json  model.joblib`.

### Mission 2: test it

In `tests/test_model.py`, find `# Mission 2`. Add the test from Section 2. Keep the four spaces in front. Then:

```bash
python3 -m unittest discover -s tests -v
```

**You should see:** `Ran 3 tests` and `OK`.

### Mission 3: serve it

In `src/serve.py`, find `# Mission 3`. Add the `/predict` door from Section 3, and start the app:

```bash
uvicorn serve:app --app-dir src --port 8000
```

From the second terminal, order a kitten, then a dragon:

```bash
curl -s localhost:8000/ready; echo
curl -s localhost:8000/predict -H 'Content-Type: application/json' \
  -d '{"age_years": 0, "kind": "cat", "size": "small", "house_trained": "yes"}'; echo
curl -s localhost:8000/predict -H 'Content-Type: application/json' \
  -d '{"age_years": 2, "kind": "dragon", "size": "small", "house_trained": "yes"}'; echo
```

**You should see:** `{"status":"ready"}`, then a kitten who finds a home fast:

```text
{"adopted_soon":true,"chance":0.844}
```

The dragon is refused: `Input should be 'dog', 'cat', 'rabbit' or 'bird'`. The model never had to guess.

## Break it, then fix it

1. Press **Ctrl + C**. Delete the model: `rm model/model.joblib`
2. Start the app again, and ask `/health` and `/ready`.

**You should see:** `/health` still says ok. `/ready` says there's no model.

3. Fix it. Stop the app, run `python3 src/train.py`, and start it again. `/ready` says ready.

The app loads the model once, when it starts. That's why you restart it.

**Now save your work in git:**

```bash
git add -A && git status --short
git commit -m "save, test and serve the model"
```

**You should see** only `src/serve.py`, `src/train.py` and `tests/test_model.py`.
The model isn't in the list, on purpose. Lesson 1.2 explains why.

## Checkpoint

```bash
bash .lab/checkpoint.sh 1.1
```

**You should see:**

```text
Score: 3 / 3
Your model is saved, tested and online. Other programs can ask it now.
```

Mission 2 has a trick. Your tests must pass on your model **and** fail on one that always says no.

## Stuck?

| You see | Do this |
|---|---|
| `No module named 'fastapi'` or `'sklearn'` | You're outside the box: `source .venv/bin/activate` |
| `ensurepip is not available` | `sudo apt install -y python3-venv`, then make the box again |
| `address already in use` | The app is still running. Press **Ctrl + C** there, or use `--port 8001` |
| `{"detail":"Not Found"}` from `/predict` | Mission 3 isn't saved, or the app started before you saved it. Restart it |

Still stuck? Compare with the [sample answers](../../solutions/pet-service/README.md).

## Self-check

1. Alive but not ready: what does it mean?
2. Why save the column names?

<details><summary>Answers</summary>

1. The program runs, but it cannot answer yet.
2. The model needs the same columns in the same order.
</details>

## Teach it back

Explain the core idea to someone in 60 seconds. Use the kitten, and one command from the lab.
Learning with a friend? Ask them: "Where else have you seen lights on, and nobody ready to help?"

## Your win

**Your model has a front counter.** Keep `~/pet-service`: the practice pages build on it.

- **Next:** two runs, two different models. Go to **[Lesson 1.2: Ship the Model Like Code](../lesson-1-2/README.md)**.
- **Practice time:** [exercises for this lesson](PRACTICE.md).

---

📚 Part of **DevOps for AI/ML Systems**, a T2S course. Get every course at
**[transformed2succeed.com/membership](https://www.transformed2succeed.com/membership)**.
