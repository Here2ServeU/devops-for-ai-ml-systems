# Module 00 · Open the Counter

**Labels:** Runs free on your laptop · No Docker needed yet · Picks up where *Python for AI/ML Systems* stops

**Core idea:** a model that lives only inside a script can't help anyone. Save it, test it, then put it
where other programs can ask it.

**In plain words:** you baked a good cake in the Python course. Now you open the shop. Put the cake on a
shelf (save it), taste it before you sell it (test it), and open a counter where people can order (serve it).

**Memory hook:** Save it. Test it. Serve it.

~45 min · 6 sections · 1 lab (3 missions)

| # | Section | The one idea |
|:-:|---|---|
| 01 | The Model That Vanished | When the script ends, the model is gone |
| 02 | Save It | One file holds the model **and** its column names |
| 03 | Test It | A test is a small promise that a robot can check |
| 04 | Serve It | An API is a counter: one order in, one answer out |
| 05 | Alive or Ready? | `/health` and `/ready` answer two different questions |
| 06 | Build It: Put the Pet Model Online | Three missions, scored out of 3 |

## What you bring from the Python course

| You learned | You use it here |
|---|---|
| The box: `.venv` and a pinned `requirements.txt` | The same box, plus FastAPI |
| `get_dummies`, the three-way split, F1 | The same model and the same score: **F1 0.455** on the validation pile |
| Functions and dictionaries | Every mission is one line or one small function |

Didn't take it? Do [Python for AI/ML Systems](https://github.com/Here2ServeU/python-for-ai-ml-systems) first,
at least Modules 00 to 02.

## New words

| Word | Plain words |
|---|---|
| **joblib** | A tool that saves a Python object, like a model, to a file. |
| **Unit test** | A small function that checks one promise, and fails loudly when it's broken. |
| **API** | A way for one program to ask another program for something. |
| **Endpoint** | One door of an API, like `/predict`. |
| **FastAPI** | A Python tool for building APIs. It also checks every order for you. |

## The two stages of this module

| Stage | Question | Where | Cost | Shortcut |
|---|---|---|---|---|
| **1. Do the lab** | Can I solve it myself? | Your laptop (`~/pet-service`) | Free | `make local`, `make score`, `make reset`, `make clean` |
| **2. Check it** | Does the whole lab still work, end to end? | Your laptop (a throwaway copy) | Free | `make check` |

**`make` is the shortcut, not the lesson.** Type the commands below by hand first.
`make check` must end with **GREEN**, and it never touches your own `~/pet-service`.

---

## The lab: put the pet model online

### Step 1 · Start the project, and build the box

```bash
cd ~/devops-for-ai-ml-systems && bash module-00/stage-1-local/start.sh
cd ~/pet-service && python3 -m venv .venv && source .venv/bin/activate
pip install -r requirements.txt
```

**You should see:** your prompt starts with `(.venv)`, then `Successfully installed ...`.
New terminal later? Run `cd ~/pet-service && source .venv/bin/activate` again.

### Step 2 · Train the model. Watch it vanish.

```bash
python3 src/train.py
```

**You should see:**

```
trained on 583 pets · f1 0.455 · accuracy 63.1% on 195 validation pets
WARNING the model was not saved. When this program ends, the model is gone.
```

It's the same score as in the Python course. But the model lived in memory, and the program just ended.

### Step 3 · Mission 1: save it

Open `src/train.py` and find `# Mission 1`. Add one line under it:

```python
joblib.dump({"model": model, "columns": list(X.columns)}, MODEL_FILE)
```

Why save the columns too? The model learned from 10 clue columns, in one order. A single new pet makes only
4 of them. The saved list tells us how to fill in the rest.

```bash
python3 src/train.py && ls model
```

**You should see:** `saved -> model.joblib`, then `card.json  metrics.json  model.joblib`.
You'll read `card.json` in Module 01.

⚠️ Only load model files you trust. Opening a joblib file can run code that someone hid inside it.

### Step 4 · Mission 2: test it

Two tests are already there. Run them:

```bash
python3 -m unittest discover -s tests -v
```

**You should see:** `Ran 2 tests` and `OK`. But neither one would notice a **Desert Forecaster**, the model
that always says no. Open `tests/test_model.py`, find `# Mission 2`, and add:

```python
    def test_finds_some_pets(self):
        saved = load_model()
        X, _ = load_pets()
        yes_count = saved["model"].predict(X).sum()
        self.assertGreater(yes_count, 0, "this model never says yes")
```

Run the tests again. **You should see:** `Ran 3 tests` and `OK`.

### Step 5 · Mission 3: open the door

Open `src/serve.py`. The `Pet` class is the order form. Find `# Mission 3` and add:

```python
@app.post("/predict")
def predict(pet: Pet):
    if saved is None:
        raise HTTPException(status_code=503, detail="no model yet")
    chance = chance_adopted_soon(pet)
    return {"adopted_soon": chance >= 0.5, "chance": chance}
```

Start the server. It keeps running, so this terminal stays busy:

```bash
uvicorn serve:app --app-dir src --port 8000
```

**You should see:** `Uvicorn running on http://127.0.0.1:8000`.

### Step 6 · Ask it, from a second terminal

```bash
curl -s localhost:8000/health; echo
curl -s localhost:8000/ready; echo
curl -s localhost:8000/predict -H 'Content-Type: application/json' \
  -d '{"age_years": 0, "kind": "cat", "size": "small", "house_trained": "yes"}'; echo
```

**You should see:** `{"status":"ok"}`, `{"status":"ready"}`, then a kitten who finds a home fast:

```
{"adopted_soon":true,"chance":0.844}
```

Now send an order that makes no sense:

```bash
curl -s localhost:8000/predict -H 'Content-Type: application/json' \
  -d '{"age_years": 2, "kind": "dragon", "size": "small", "house_trained": "yes"}'; echo
```

**You should see:** `Input should be 'dog', 'cat', 'rabbit' or 'bird'`. The form refused it, so the model
never had to guess about a dragon. Open <http://localhost:8000/docs> in your browser: FastAPI built a test
page for you. Press **Ctrl + C** in the first terminal to stop the server.

> **Alive or ready?** `/health` asks "is the program running?" `/ready` asks "can it answer?" With no model
> file, this app is alive but not ready. Kubernetes asks both questions, all day long.

### Step 7 · Save your work in git

```bash
git add -A && git status --short
git commit -m "save, test and serve the model"
```

**You should see:** only `src/serve.py`, `src/train.py` and `tests/test_model.py`. The model isn't in the
list, on purpose. Module 01 explains why.

### Score yourself

```bash
bash .lab/checkpoint.sh 0
```

```
Score: 3 / 3
Your model is saved, tested and online. Other programs can ask it now.
```

Mission 2 is checked with a trick: your tests must pass on your model **and** fail on one that always says no.

### Practice again, or clean up

```bash
cd ~/devops-for-ai-ml-systems
bash module-00/stage-1-local/start.sh --reset      # start over: save, test, serve in 15 minutes
bash module-00/stage-1-local/start.sh --clean      # remove ~/pet-service
```

**Keep this project.** Modules 01, 02 and 03 each add one step to it.

### Stuck?

| You see | Do this |
|---|---|
| `No module named 'fastapi'` or `'sklearn'` | You're outside the box: `source .venv/bin/activate` |
| `ensurepip is not available` | `sudo apt install -y python3-venv`, then make the box again |
| `address already in use` | The server is still running somewhere. Press **Ctrl + C** there, or use `--port 8001` |
| `{"detail":"Not Found"}` from `/predict` | Mission 3 isn't saved, or the server started before you saved it. Restart it |
| `{"detail":"no model yet: ..."}` | Run `python3 src/train.py`, then restart the server |

Still stuck? Compare with the [sample answers](../solutions/pet-service/README.md).

---

## Exercises (before Module 01)

1. **Repeat from zero:** `start.sh --reset`, then save, test and serve in 15 minutes.
2. **Who gets a home?** Ask about a 10-year-old large dog that isn't house-trained. How big is the chance?
3. **Break the form:** leave out `size`. Then send `"age_years": -1`. Read both messages.
4. **Alive, not ready:** rename `model/model.joblib`, restart the server, and ask `/health` and `/ready`.
5. **One more test:** write a test that every chance is between 0 and 1.
6. **Change a setting from outside:** copy the model to `/tmp`, then start the server with `MODEL_FILE=/tmp/model.joblib` in front.
7. **Your own model:** save your Python capstone's model, and give it a `/predict` door.
8. **Teach it:** explain "save it, test it, serve it" to someone in 60 seconds.

**Self-check (from memory):** *Why do we save the column names with the model?*

<details><summary>Answer</summary>

The model expects the same columns in the same order as in training. One new pet only makes a few of them.
The saved list lets us rebuild the full row, with zeros for the rest.
</details>

**Next:** [Module 01 · Ship the Model Like Code](../module-01/README.md)

---

📚 Part of **DevOps for AI/ML Systems**, a T2S course. Subscribe at
**[transformed2succeed.com/membership](https://www.transformed2succeed.com/membership)** for access to all courses.
