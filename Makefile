# Nutriacción App — canonical dev commands.
# Run from the repo root. `make help` lists targets.

PY := $(abspath .venv/bin/python)
MANAGE := nutriapp/manage.py
PYTEST_BASE := cd nutriapp && $(PY) -m pytest -q -p no:cacheprovider

.DEFAULT_GOAL := help
.PHONY: help check test test-e2e cov run migrate makemigrations playwright i18n seed

help: ## Show available targets
	@grep -E '^[a-zA-Z0-9-]+:.*## ' $(MAKEFILE_LIST) | awk 'BEGIN {FS = ":.*## "}; {printf "  \033[36m%-15s\033[0m %s\n", $$1, $$2}'

check: ## Django system check
	$(PY) $(MANAGE) check

test: ## Unit tests (fast, no coverage)
	$(PYTEST_BASE) --no-cov --ignore=anthrocalc/tests_e2e

test-e2e: ## Playwright e2e tests (needs: make playwright)
	$(PYTEST_BASE) --no-cov anthrocalc/tests_e2e

cov: ## Full suite with HTML coverage (htmlcov/)
	$(PYTEST_BASE)

run: ## Dev server on :8000
	$(PY) $(MANAGE) runserver

makemigrations: ## Generate migrations (migrations are gitignored by design)
	$(PY) $(MANAGE) makemigrations

migrate: ## Apply migrations
	$(PY) $(MANAGE) migrate

playwright: ## One-time: install headless chromium for e2e tests
	$(PY) -m playwright install chromium-headless-shell

i18n: ## Compile translation catalogs (.po -> .mo)
	$(PY) $(MANAGE) compilemessages

seed: ## Load demo data
	$(PY) $(MANAGE) generate_demo_data
