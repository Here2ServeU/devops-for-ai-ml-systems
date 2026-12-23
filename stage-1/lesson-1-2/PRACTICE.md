# Practice time: Ship the Model Like Code

Optional, and not part of the 25 minutes.

## Same skill, your Pet Shelter Helper (about 10 minutes)

The bakery rules work on your own model too. Go back to the project from Lesson 1.1:

```bash
cd ~/pet-service && source .venv/bin/activate && git status --short
python3 src/train.py && python3 src/train.py
cat model/card.json
git tag -a pet-model-v1 -m "first pet model"
```

**You should see:** nothing from `git status`, then the same `model sha256` twice. The receipt says `"f1": 0.455`,
with no `-dirty`. The tag prints nothing, and that means it worked.

This receipt has one more input to watch: `requirements.txt`. A new scikit-learn version is a new oven.

> No `~/pet-service`? Run `bash ~/devops-for-ai-ml-systems/stage-1/lesson-1-1/start.sh --solved`, then build its box.

## Exercises

1. **Repeat from zero:** `start.sh --reset`, then pin, commit and tag in 5 minutes.
2. **Break the receipt:** train with an unsaved edit to `params.json`. Find `-dirty` in the receipt.
3. **Try 3 seeds:** 1, 2 and 3. How much does accuracy move on its own?
4. **Read the history:** `git log -p -- params.json`
5. **Pin a library:** write a `requirements.txt` with exact `==` versions for one of your projects.
6. **Your own project:** add a receipt like `card.json` to one of your models.

Back to [Lesson 1.2](README.md).
