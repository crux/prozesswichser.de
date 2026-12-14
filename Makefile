# prozesswichser.de: one entry point for building, checking and DNS.
# Recipes call scripts/. The logic lives there, not here.

.DEFAULT_GOAL := help

.PHONY: help build run test clean dns-check dns-preview dns-push

help: ## List the targets
	@scripts/help.sh $(MAKEFILE_LIST)

build: ## Build the site into public/ (production settings)
	@scripts/build.sh

run: ## Serve the site with live reload on http://localhost:1313
	@scripts/run.sh

test: ## Build into a temp folder and check pages, sources and tracking
	@scripts/test.sh

clean: ## Remove build output and Hugo's cache
	@scripts/clean.sh

dns-check: ## Validate dns/dnsconfig.js offline (no API key needed)
	@scripts/dns.sh check

dns-preview: ## Show what dns-push would change at http.net
	@scripts/dns.sh preview

dns-push: ## Apply dns/dnsconfig.js to the live zone at http.net
	@scripts/dns.sh push
