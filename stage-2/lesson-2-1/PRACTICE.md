# Practice: Lesson 2.1

Practice time is extra. It isn't part of the 25 minutes.

## Same skill, your Pet Shelter Helper (about 15 min)

Ticket-triage needs only Python. Your pet model also needs pandas, scikit-learn and FastAPI, so its box needs
one more step: install the tools **inside** the image.

Write `~/pet-service/Dockerfile` yourself. You need these lines, in this order:

1. Start from `python:3.12-slim`, and work in `/app`.
2. Copy `requirements.txt`, then run `pip install --no-cache-dir -r requirements.txt`.
3. Copy `src/` and `model/`. Nothing else.
4. Make a normal user and switch to it.
5. Start it with `uvicorn serve:app --app-dir src --host 0.0.0.0 --port 8000`.

**Why tools first, code second?** Docker saves each step. Change your code, and it reuses the slow install
step instead of running it again.

Add a `.dockerignore` too. Then compare with the [sample](../../solutions/pet-service/Dockerfile), and run it:

```bash
cd ~/pet-service && source .venv/bin/activate && python3 src/train.py
git add Dockerfile .dockerignore && git commit -m "safe Dockerfile for the pet service"
TAG=$(git rev-parse --short HEAD) && docker build -t pet-service:$TAG .
docker run -d -p 8000:8000 --name pets pet-service:$TAG && sleep 8
curl -s localhost:8000/predict -H 'Content-Type: application/json' \
  -d '{"age_years": 0, "kind": "cat", "size": "small", "house_trained": "yes"}'; echo
docker rm -f pets
```

**You should see:** `{"adopted_soon":true,"chance":0.844}`. It's the same answer as on your laptop, from
inside a box.

> `--host 0.0.0.0` means "listen to calls from outside the box". Without it, the app only hears itself.

## More

1. **Repeat from zero:** run `make reset` in this lesson's folder. Then build, find the leak and fix it in 10 minutes.
2. **Two containers:** run a second one on `-p 8081:8080`. Do both answer?
3. **Break the health check:** point `HEALTHCHECK` at `/nope`. What does `docker ps` show?
4. **Layers:** run `docker history` on your image. Which line made the biggest layer?
5. **Cache test:** edit `src/serve.py` and rebuild. Which steps came from the cache?
6. **Check one:** find a public Dockerfile. What does it `COPY`, and who does it run as?

Back to [Lesson 2.1](README.md)
