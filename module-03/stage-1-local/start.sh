#!/usr/bin/env bash
# The old path. It runs the script for Lesson 3.1.
exec bash "$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)/stage-3/lesson-3-1/start.sh" "$@"
