#!/usr/bin/env bash
# The old path. It runs the script for Lesson 1.2.
exec bash "$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)/stage-1/lesson-1-2/start.sh" "$@"
