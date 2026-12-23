# DevOps for AI/ML Systems: top-level commands.
# Each module has its own Makefile (make local / reset / clean / score / check).

SHELL    := /bin/bash
MODULES := $(sort $(wildcard module-*))

.DEFAULT_GOAL := help
.PHONY: help tools check ready pages

help: ## List the commands
	@grep -E '^[a-z-]+:.*## ' $(MAKEFILE_LIST) | awk -F':.*## ' '{printf "  make %-6s %s\n", $$1, $$2}'
	@echo ""
	@echo "  To do a lab, go into its module first, for example:"
	@echo "      cd module-01 && make help"

tools: ## Check your machine
	bash setup/doctor.sh

check: ## Run every module's Stage 2 check (the same thing CI runs)
	@set -e; export PET_VENV="$${PET_VENV:-$$(mktemp -d)/box}"; for c in $(MODULES); do echo "== $$c"; $(MAKE) --no-print-directory -C $$c check; done
	@echo "All modules: GREEN"

ready: ## Am I ready for Zero to AI/ML Systems Engineering?
	@bash setup/ready.sh

pages: ## Check the lesson pages: links, old names and reading level
	python3 tools/check_pages.py
