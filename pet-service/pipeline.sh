#!/usr/bin/env bash
# The same pipeline GitHub Actions runs, on your machine.  Run: bash pipeline.sh
# It trains before it tests, because these tests check the saved model.
set -euo pipefail
cd "$(dirname "$0")"
step() { printf "\n==> %s\n" "$1"; }

step "1/4 TRAIN  build the model"
python3 src/train.py

step "2/4 TEST   unit tests on the data and the saved model"
python3 -m unittest discover -s tests

step "3/4 GATE   is it good enough to ship?"
python3 src/evaluate.py

step "4/4 BUILD  package it"
if [ ! -f Dockerfile ]; then
  echo "no Dockerfile yet - skipping build (you write it in Lesson 2.1's practice)"
elif command -v docker >/dev/null && docker info >/dev/null 2>&1; then
  TAG=$(git rev-parse --short HEAD 2>/dev/null || echo dev)
  docker build -q -t pet-service:"$TAG" . >/dev/null
  echo "built image pet-service:$TAG"
else
  echo "docker not available here - skipping build (CI will build it)"
fi
printf "\nPIPELINE GREEN - this model can ship.\n"
