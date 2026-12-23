# Lesson template

For anyone who adds a lesson. Every lesson uses the same layout, and `make pages` checks it.

```text
stage-N/lesson-N-N/
  README.md        The lesson: story, sections with times, lab, checkpoint
  PRACTICE.md      Optional work, not counted in the lesson time
  build-along.md   One page: steps, checkpoint, stuck cards, recall question
  start.sh         Builds the lab in the learner's home folder
  e2e.sh           Solves a throwaway copy end to end
  Makefile         make local · reset · clean · score · check
```

## The order of a lesson

Core idea → the story → the three steps → new words (5 at most) → minutes for each section → the sections → lab →
break it, then fix it → checkpoint → stuck? → self-check → teach it back → your win.

Lab and "break it, then fix it" can swap places, depending on what the learner needs first.

## The rules every lesson follows

- **Show the real command first.** `make` repeats what the README taught.
- **One idea per section,** and one lab that scores you at the end.
- **The whole course is 120 minutes.** Setup and practice are extra.
- **Never delete what the lab didn't build,** and never replace a learner's working answer.
- **No real secrets.** The token in Lesson 2.1 is fake, and it says so.
