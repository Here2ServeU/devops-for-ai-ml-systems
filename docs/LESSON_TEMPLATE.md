# Lesson template

Every lesson uses the same layout. It matches the other T2S courses.

```text
lesson-0N-short-name/
  README.md          The lesson: story, three steps, new words, timed sections, lab, checkpoint
  PRACTICE.md        Extra time: the same skill on your own model, and more to try
  build-along.md     One page: steps, checkpoint, stuck cards, recall question
  start.sh           Builds the lab in your home folder
  Makefile           One command per step (see below)
  tests/e2e.sh       Solves a throwaway copy of the lab, end to end
```

| Command | What it does |
|---|---|
| `make local` | Builds the lab at `~/ticket-triage` (Lesson 1: `~/pet-service`) |
| `make reset` | Starts over, fresh |
| `make clean` | Removes the lab |
| `make score` | Scores your own lab out of 3 |
| `make check` | Solves a throwaway copy end to end. It must end GREEN |

## The order of every lesson

Core idea → story → your station → three steps → timed sections, with a guess first → new words after section 1 →
lab → break it, then fix it → checkpoint → stuck → self-check → teach it back → your win.

## The rules every lesson follows

- **Show the real command first.** `make` repeats what the lesson taught.
- **Sections take 3 to 5 minutes,** with one idea each.
- **Extra work goes in PRACTICE.md.** It never counts as lesson time.
- **Never delete what the lab didn't build.**
- **No real secrets.** The key in Lesson 3 is fake, and it says so.
