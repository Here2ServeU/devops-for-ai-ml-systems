# Changelog

## 2026-12-17 · First release

- Three chapters in the T2S course layout, each with a lab, a checkpoint that scores you out of 3,
  and an end-to-end check that CI runs on Ubuntu 24.04 with real Docker.
- Lab scripts never replace or delete `~/ticket-triage` unless you pass `--reset` or `--clean`,
  and they only delete a folder that the course built.
- `modules/module-N/start.sh` still works. It runs the chapter's script.
