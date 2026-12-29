.DEFAULT_GOAL := help
.PHONY: help dev

help: ## List the available commands
	@grep -E '^[a-zA-Z_-]+:.*?## .*$$' $(MAKEFILE_LIST) | awk 'BEGIN {FS = ":.*?## "}; {printf "  %-12s %s\n", $$1, $$2}'

dev: ## Serve the site locally on port 8000
	python3 -m http.server -d src 8000
