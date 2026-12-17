#!/usr/bin/env bash
# The path shown in the first slides. It runs the chapter's script.
exec bash "$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)/chapter-01-ship-the-model-like-code/stage-1-local/start.sh" "$@"
