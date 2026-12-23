# DevOps for AI/ML Systems: top-level commands.
# Each lesson has its own Makefile (make local / reset / clean / score / check).

SHELL    := /bin/bash
LESSONS  := $(sort $(wildcard stage-*/lesson-*))

.DEFAULT_GOAL := help
.PHONY: help tools check ready pages

help: ## List the commands
	@grep -E '^[a-z-]+:.*## ' $(MAKEFILE_LIST) | awk -F':.*## ' '{printf "  make %-6s %s\n", $$1, $$2}'
	@echo ""
	@echo "  To do a lab, go into its lesson first, for example:"
	@echo "      cd stage-1/lesson-1-1 && make help"

tools: ## Check your machine
	bash setup/doctor.sh

check: ## Does every lesson work, end to end? (the same thing CI runs)
	@set -e; export PET_VENV="$${PET_VENV:-$$(mktemp -d)/box}"; for c in $(LESSONS); do echo "== $$c"; $(MAKE) --no-print-directory -C $$c check; done
	@echo "All lessons: GREEN"

ready: ## Am I ready for the next course?
	@bash setup/ready.sh

pages: ## Check the lesson pages: links, old names and reading level
	python3 tools/check_pages.py
