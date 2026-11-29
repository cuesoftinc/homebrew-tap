.DEFAULT_GOAL := help
.PHONY: help tap install

help: ## List the targets
	@awk 'BEGIN {FS = ":.*## "} /^[a-z-]+:.*## / {printf "  %-9s %s\n", $$1, $$2}' $(MAKEFILE_LIST)

tap: ## Add this tap and trust it
	brew tap cuesoftinc/tap
	brew trust cuesoftinc/tap

install: tap ## Install the Cueprise desktop app cask
	brew install --cask cueprise
