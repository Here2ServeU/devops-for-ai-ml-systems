# Chapter 01: Ship the Model Like Code
#   make local / reset / clean      Stage 1  your lab, on your laptop (free)
#   make score                      Stage 1  score your own lab out of 3
#   make check                      Stage 2  the automated check, same as CI (free)
# Every target runs a plain command. The README shows it first.

SHELL := /bin/bash
ROOT  := $(abspath .)

.DEFAULT_GOAL := help
.PHONY: help tools local reset clean score check

help: ## List the commands
	@grep -E '^[a-z-]+:.*## ' $(MAKEFILE_LIST) | awk -F':.*## ' '{printf "  make %-8s %s\n", $$1, $$2}'

tools: ## Check your machine
	bash $(ROOT)/../setup/doctor.sh

local: ## Stage 1: build the lab at ~/ticket-triage
	bash $(ROOT)/stage-1-local/start.sh

reset: ## Stage 1: start over, fresh
	bash $(ROOT)/stage-1-local/start.sh --reset

clean: ## Stage 1: remove the lab
	bash $(ROOT)/stage-1-local/start.sh --clean

score: ## Stage 1: score your own lab out of 3
	bash $(ROOT)/../lab/checkpoint.sh 1

check: ## Stage 2: solve a throwaway copy of the lab end to end (never touches yours)
	bash $(ROOT)/tests/e2e.sh
