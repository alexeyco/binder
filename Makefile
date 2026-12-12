.DEFAULT_GOAL := help

# Requires Go 1.18 or newer and the prettier CLI (3.x) on PATH; printWidth
# and proseWrap come from .prettierrc.

.PHONY: help
help: ## Show available targets
	@awk 'BEGIN { FS = "## " } /^[a-zA-Z0-9_-]+:.* ##/ \
	{ sub(/:.*/, "", $$1); printf "  %-16s %s\n", $$1, $$2 }' $(MAKEFILE_LIST)

.PHONY: lint
lint: ## Run go vet
	go vet ./...

.PHONY: test
test: ## Run the tests
	go test ./...

.PHONY: bench
bench: ## Run the benchmarks
	go test -bench=. ./...

.PHONY: format
format: ## Rewrite every Markdown file with Prettier
	prettier --write "**/*.md"

.PHONY: format-check
format-check: ## Verify Markdown formatting without changing files
	prettier --check "**/*.md"

.PHONY: check
check: lint test format-check ## Run every gate: lint, test, format-check
