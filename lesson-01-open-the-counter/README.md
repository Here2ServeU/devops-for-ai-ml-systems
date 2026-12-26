# Lesson 1: Open the Counter

25 minutes · free, on your own computer · no Docker yet

> **Core idea:** Save it. Test it. Serve it.

**Before you start:** open a terminal on Linux or a Mac. On Windows, open **Ubuntu**. [START-HERE.md](../START-HERE.md) shows how.
**Remember this?** In the Python course, which score couldn't be fooled by a model that always says no? *(F1.)*
Type every command exactly as written, one line at a time.

## The story

You train a model all morning. The script ends, and the model is gone.
It lived only in memory, like a cake you forgot to take a photo of before it was eaten.

**Let's keep the next one, and open a counter where people can order.**

**Your station:** the first one. You **open the counter**.

```text
[OPEN THE COUNTER] -> save the recipe -> pack the lunchbox -> start the team -> guard the door
```

**Three steps today:**

1. **Save it:** one file with the model and its column names
2. **Test it:** one small promise a robot can check
3. **Serve it:** `/predict`, `/health` and `/ready`

## Your 25 minutes

| Section | Time |
|---|:-:|
| 1. The Model That Vanished | 3 min |
| 2. Save and Test It | 5 min |
| 3. Serve It | 4 min |
| 4. Alive or Ready? | 4 min |
| 5. Lab and checkpoint | 9 min |

## Before you start (not part of the 25 minutes)

Do [START-HERE.md](../START-HERE.md) once. Then start the project, and build its box:

```bash
cd ~/devops-for-ai-ml-systems && bash lesson-01-open-the-counter/start.sh
cd ~/pet-service && python3 -m venv .venv && source .venv/bin/activate
pip install -r requirements.txt
```

**You should see:** your prompt starts with `(.venv)`, then `Successfully installed ...`.
New terminal later? Run `cd ~/pet-service && source .venv/bin/activate` again.

This is the Pet Shelter Helper's model from [Python for AI/ML Systems](https://github.com/Here2ServeU/python-for-ai-ml-systems).

---

## 1. The Model That Vanished (3 min)

**Guess first:** when the script ends, where is the model?

Train the model:

```bash
python3 src/train.py
```

**You should see:**

```text
trained on 583 pets · f1 0.455 · accuracy 63.1% on 195 validation pets
WARNING the model was not saved. When this program ends, the model is gone.
```

It's the same score as in the Python course. Now look for the model:

```bash
ls model
```

**You should see** an empty folder. The model lived in memory, and the program ended.

## New words

| Word | Plain words |
|---|---|
| **joblib** | Saves a Python object to a file |
| **Endpoint** | One door of an API |
| **Health check** | Asks if the program is running |

One more, for later in this lesson: **Ready check**: asks if it can answer.

## 2. Save and Test It (5 min)

**Save it.** One line puts the model in a file. Read it now. You'll type it in the lab.

```python
joblib.dump({"model": model, "columns": list(X.columns)}, MODEL_FILE)
```

| Piece | What it says |
|---|---|
| `"model": model` | Keep the trained model |
| `"columns": list(X.columns)` | Keep the names of its 10 columns, in order |
| `MODEL_FILE` | The file to write: `model/model.joblib` |

**Why the columns?** The model learned from 10 columns, in one order. A single new pet makes only 4 of them.
The saved list tells us how to fill in the rest.

⚠️ Only load model files you trust. Opening a joblib file can run code that someone hid inside it.

**Test it.** A test is one small promise that a robot can check:

```python
def test_finds_some_pets(self):
    saved = load_model()
    X, _ = load_pets()
    yes_count = saved["model"].predict(X).sum()
    self.assertGreater(yes_count, 0, "this model never says yes")
```

The promise is: *this model says yes to at least one pet.* A model that always says no would break it.

## 3. Serve It (4 min)

You met FastAPI in the Python course, so this is a quick recap. A **counter** takes one order, and gives one answer back.

```python
@app.post("/predict")
def predict(pet: Pet):
    if saved is None:
        raise HTTPException(status_code=503, detail="no model yet")
    chance = chance_adopted_soon(pet)
    return {"adopted_soon": chance >= 0.5, "chance": chance}
```

| Piece | What it says |
|---|---|
| `@app.post("/predict")` | When an order comes to this door, run the function below |
| `pet: Pet` | The order must fit the form. A dragon doesn't |
| `503` | "I'm open, but I can't answer yet" |

**What's new?** In Python, the app trained the model each time it started. Now it opens the saved file.

## 4. Alive or Ready? (4 min)

**Guess first:** the app has no model. Will it start?

You have no model file yet. That's perfect for this. Start the app anyway:

```bash
uvicorn serve:app --app-dir src --port 8000
```

It keeps running, so this terminal stays busy. Open a **second** terminal, and ask two questions:

```bash
curl -s localhost:8000/health; echo
curl -s localhost:8000/ready; echo
```

**You should see:**

```text
{"status":"ok"}
{"detail":"no model yet: run python3 src/train.py"}
```

| Door | The question | The answer now |
|---|---|---|
| `/health` | Is the program running? | Yes |
| `/ready` | Can it answer? | No |

The shop lights are on, but there's no cake. Kubernetes asks both questions, all day long.
Press **Ctrl + C** in the first terminal.

---

## Lab (9 min)

**Your job:** put the pet model online in three missions.

**Mission 1: save it.** Open `src/train.py` and find `# Mission 1`. Add the `joblib.dump` line from Section 2. Then:

```bash
python3 src/train.py && ls model
```

**You should see:** `saved -> model.joblib`, then `card.json  metrics.json  model.joblib`.

**Mission 2: test it.** Open `tests/test_model.py` and find `# Mission 2`. Add the test from Section 2.
Push every line in by 4 spaces, so it sits inside the class. Then:

```bash
python3 -m unittest discover -s tests -v
```

**You should see:** `Ran 3 tests` and `OK`.

**Mission 3: serve it.** Open `src/serve.py` and find `# Mission 3`. Add the `/predict` door from Section 3. Start it:

```bash
uvicorn serve:app --app-dir src --port 8000
```

From the second terminal, order a guess about a kitten. Then try a dragon:

```bash
curl -s localhost:8000/predict -H 'Content-Type: application/json' \
  -d '{"age_years": 0, "kind": "cat", "size": "small", "house_trained": "yes"}'; echo
curl -s localhost:8000/predict -H 'Content-Type: application/json' \
  -d '{"age_years": 2, "kind": "dragon", "size": "small", "house_trained": "yes"}'; echo
```

**You should see:** `{"adopted_soon":true,"chance":0.844}`, then `Input should be 'dog', 'cat', 'rabbit' or 'bird'`.
The form refused the dragon, so the model never had to guess.

## Break it, then fix it

Stop the server with **Ctrl + C**. Delete the model file, and start again:

```bash
rm model/model.joblib
uvicorn serve:app --app-dir src --port 8000
```

Ask `/health` and `/ready` from the second terminal. **`/health` still says yes, but `/ready` says no.**

**Fix it:** press **Ctrl + C**, run `python3 src/train.py`, and start the server again. Now `/ready` says `{"status":"ready"}`.

## Checkpoint

Stop the server, save your work, and get your score:

```bash
git add -A && git commit -m "save, test and serve the model"
bash .lab/checkpoint.sh 1
```

**You should see:** the kitten got `0.844`, the dragon was refused, and:

```text
Score: 3 / 3
Your model is saved, tested and online. Other programs can ask it now.
```

Mission 2 is checked with a trick. Your tests must pass on your model, **and** fail on one that always says no.

## Stuck?

| You see | What it means | Do this |
|---|---|---|
| `No module named 'fastapi'` or `'sklearn'` | Python can't find the course's tools | You're outside the box: `source .venv/bin/activate` |
| `ensurepip is not available` | Ubuntu keeps one piece of Python apart | `sudo apt install -y python3-venv`, then make the box again |
| `address already in use` | Another program is using that door | The server is still running somewhere. Press **Ctrl + C** there, or use `--port 8001` |
| `{"detail":"Not Found"}` from `/predict` | The running app doesn't have your new door yet | Save the file, then restart the server |
| `no model yet` | There's no saved model to open | Run `python3 src/train.py`, then restart the server |
| `already exists` from `start.sh` | You already built this lab | Keep working in it, or start over: `make reset` in this lesson's folder |

Still stuck? Compare with the [sample answers](../solutions/pet-service/README.md).
## Self-check

1. Alive but not ready: what does it mean?
2. Why save the column names?

<details><summary>Answers</summary>

1. The program runs, but it cannot answer yet.
2. The model needs the same columns in the same order.
</details>

## Teach it back

Explain "save it, test it, serve it" in 60 seconds. Use one real example, and one command from the lab.

## Your win

**Your model has a front counter.** Keep this project. You'll use it again in [practice](PRACTICE.md).

**Next:** two runs, two different models. [Lesson 2: Ship the Model Like Code](../lesson-02-ship-the-model-like-code/README.md)

---

📚 Part of **DevOps for AI/ML Systems**, a T2S course. Get every course at
**[transformed2succeed.com/membership](https://www.transformed2succeed.com/membership)**.
