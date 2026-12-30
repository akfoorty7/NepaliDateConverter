.DEFAULT_GOAL := help
.PHONY: help setup run format analyze test check build-apk build-web clean

help: ## Show the available commands
	@awk 'BEGIN {FS = ":.*## "} /^[a-z-]+:.*## / {printf "  %-12s %s\n", $$1, $$2}' $(MAKEFILE_LIST)

setup: ## Install dependencies
	flutter pub get

run: ## Run the app on a connected device
	flutter run

format: ## Format the Dart code
	dart format lib test

analyze: ## Run static analysis
	flutter analyze

test: ## Run the tests
	flutter test

check: analyze test ## Run analysis and tests

build-apk: ## Build a release APK for Android
	flutter build apk --release

build-web: ## Build the web version
	flutter build web --release

clean: ## Remove build output
	flutter clean
