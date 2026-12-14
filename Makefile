# prozesswichser.de: one entry point for building, checking and DNS.
# Recipes call scripts/. The logic lives there, not here.

.DEFAULT_GOAL := help

.PHONY: help build run test clean dns-lookup dns-check dns-creds dns-export dns-preview dns-push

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

dns-lookup: ## Ask http.net's nameserver directly with dig (no API, no key)
	@scripts/dns.sh lookup

dns-check: ## Validate dns/dnsconfig.js offline (no API key needed)
	@scripts/dns.sh check

dns-creds: ## Read-only: check the API key and list the zones it can see
	@scripts/dns.sh creds

dns-export: ## Read-only: save the live zone to dns/x.zone-<time>.txt (not in git)
	@scripts/dns.sh export

dns-preview: ## Show what dns-push would change at http.net
	@scripts/dns.sh preview

dns-push: ## Apply dns/dnsconfig.js to the live zone at http.net
	@scripts/dns.sh push
