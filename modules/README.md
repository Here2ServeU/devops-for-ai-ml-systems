# Short paths

`bash modules/module-1/start.sh` runs Module 01's lab script, and so on for 2 and 3.
Module 00 is new, so it has no short path: use `module-00/stage-1-local/start.sh`.
The lessons live in each module's `README.md`.

| Short path | Runs |
|---|---|
| `modules/module-1/start.sh` | `module-01/stage-1-local/start.sh` |
| `modules/module-2/start.sh` | `module-02/stage-1-local/start.sh` |
| `modules/module-3/start.sh` | `module-03/stage-1-local/start.sh` |
