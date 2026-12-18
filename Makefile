.PHONY: help verify verify-go verify-python demo-python

PYTHON ?= python3

help: ## Show available commands
	@grep -E '^[a-zA-Z0-9_-]+:.*?## ' $(MAKEFILE_LIST) | awk 'BEGIN {FS = ":.*?## "}; {printf "  \033[36m%-14s\033[0m %s\n", $$1, $$2}'

verify: verify-go verify-python ## Run all Go chapter checks and Python subproject tests

verify-go: ## Run go test, go vet, and go build across ex01-ex20
	./scripts/verify.sh

verify-python: ## Install and test the Verifier-Guided Agentic Training subproject
	cd projects/verifier-guided-agentic-training && $(PYTHON) -m pip install -e . && $(PYTHON) -m unittest discover -s tests -v

demo-python: ## Run the Verifier-Guided Agentic Training demo
	cd projects/verifier-guided-agentic-training && $(PYTHON) examples/demo.py
