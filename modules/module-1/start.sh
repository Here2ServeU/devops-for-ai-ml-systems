#!/usr/bin/env bash
# The path shown in the first slides. It runs the lesson's script.
exec bash "$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)/stage-1/lesson-1-2/start.sh" "$@"
