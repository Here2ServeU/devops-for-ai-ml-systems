# Lesson 2.2: Run a Team With Docker Compose
#   make local / reset / clean      your lab, on your computer (free)
#   make score                      score your own lab out of 3
#   make check                      solve a throwaway copy end to end, same as CI (free)
# Every target runs a plain command. The README shows it first.

SHELL := /bin/bash
ROOT  := $(abspath .)

.DEFAULT_GOAL := help
.PHONY: help tools local reset clean score check

help: ## List the commands
	@grep -E '^[a-z-]+:.*## ' $(MAKEFILE_LIST) | awk -F':.*## ' '{printf "  make %-8s %s\n", $$1, $$2}'

tools: ## Check your machine
	bash "$(ROOT)/../../setup/doctor.sh"

local: ## Build the lab at ~/ticket-triage
	bash "$(ROOT)/start.sh"

reset: ## Start over, fresh
	bash "$(ROOT)/start.sh" --reset

clean: ## Remove the lab
	bash "$(ROOT)/start.sh" --clean

score: ## Score your own lab out of 3
	bash "$(ROOT)/../../lab/checkpoint.sh" 2.2

check: ## Solve a throwaway copy of the lab end to end (never touches yours)
	bash "$(ROOT)/e2e.sh"
