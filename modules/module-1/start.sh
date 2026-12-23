#!/usr/bin/env bash
# The path shown in the first slides. It runs the module's script.
exec bash "$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)/module-01/stage-1-local/start.sh" "$@"
