#!/usr/bin/env bash
# The old path. It runs the script for Lesson 2.1.
exec bash "$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)/stage-2/lesson-2-1/start.sh" "$@"
