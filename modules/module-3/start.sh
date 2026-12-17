#!/usr/bin/env bash
# The path shown in the first slides. It runs the chapter's script.
exec bash "$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)/chapter-03-no-green-no-ship/stage-1-local/start.sh" "$@"
