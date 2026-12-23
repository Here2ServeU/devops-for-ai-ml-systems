# Practice time: Run a Team With Docker Compose

Optional, and not part of the 20 minutes. Work in `~/ticket-triage`.

1. **From memory:** put the starter file back with `cp ~/devops-for-ai-ml-systems/stage-2/lesson-2-2/kit/compose.yaml .` and
   finish it in 5 minutes. When you're done, compare it with your last commit: `git diff`.
2. **Look at the notes:** `docker compose exec logbook cat /data/tickets.jsonl`. Which file shape from the Python course is that?
3. **Lose a player:** `docker compose stop logbook`, then sort a ticket. Does the API still answer? What does `saved` say?
4. **Knock on the wrong door:** try `curl localhost:9000/count` from your computer. Why does it fail, when the API can do it?
5. **Find the volume:** `docker volume ls`. Which part of its name comes from your folder?
6. **Same skill, your Pet Shelter Helper:** write a `compose.yaml` with one service that runs `~/pet-service` on port 8000.
   Do [the Lesson 2.1 practice](../lesson-2-1/PRACTICE.md) first, because it needs a Dockerfile.

Back to [Lesson 2.2](README.md).
