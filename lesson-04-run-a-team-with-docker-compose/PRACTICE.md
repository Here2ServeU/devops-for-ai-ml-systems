# Practice: Lesson 4

Practice time is extra. It isn't part of the 20 minutes.

1. **Repeat from zero:** run `make reset` in this lesson's folder. Then write the file and pass the checkpoint in 5 minutes.
2. **Read the order book:** `docker compose exec orders cat /data/orders.jsonl`. How many lines does it have?
3. **Lose a player:** run `docker compose stop orders`. What do `/health` and `/ready` say? Then start it again.
4. **Lose the book:** run `docker compose down -v`, then `up` again. Which order number comes next?
5. **Watch it live:** run `docker compose logs -f` in one terminal, and send questions from another.
6. **Your own model:** pack your pet model in [Lesson 3's practice](../lesson-03-pack-it-once/PRACTICE.md). Then start it with a
   Compose file of its own.

Back to [Lesson 4](README.md)
