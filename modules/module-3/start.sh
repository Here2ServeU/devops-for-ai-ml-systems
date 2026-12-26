#!/usr/bin/env bash
# The path shown in the first slides. It runs the lesson's script.
exec bash "$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)/lesson-05-no-green-no-ship/start.sh" "$@"
