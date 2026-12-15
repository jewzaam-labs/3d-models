# Same targets locally and in CI. `make help` lists them.
PYTHON ?= python
# Pinned so renders are reproducible. Override with OPENSCAD=openscad to use a local install
# (byte-for-byte STL match with CI then depends on your version).
OPENSCAD_IMAGE ?= openscad/openscad:bookworm.2026-12-09
OPENSCAD ?= docker run --rm -v $(CURDIR):/openscad -u $(shell id -u):$(shell id -g) $(OPENSCAD_IMAGE) openscad
# Render only models changed since this git ref. `SINCE=` (empty) renders all.
# A change to the Makefile (renderer pin) renders all.
SINCE ?= origin/main
MODEL ?=
RENDER_ARGS = $(if $(MODEL),--model $(MODEL),$(if $(SINCE),--since $(SINCE)))

.PHONY: help check index stl test test-structure test-render test-tools

help: ## list targets
	@grep -E '^[a-z-]+:.*##' $(MAKEFILE_LIST) | sed 's/:.*##/ -/'

check: test ## alias for test

test: test-tools test-structure test-render ## everything CI runs

test-tools: ## unit tests for scripts/models.py
	$(PYTHON) -m unittest discover -s tests -v

test-structure: ## repo layout, README front matter, INDEX.md freshness
	$(PYTHON) scripts/models.py check

test-render: ## committed STLs of changed models match a fresh render
	$(PYTHON) scripts/models.py render --check --openscad '$(OPENSCAD)' $(RENDER_ARGS)

index: ## regenerate INDEX.md
	$(PYTHON) scripts/models.py index

stl: ## render changed models (MODEL=<slug> for one, SINCE= for all)
	$(PYTHON) scripts/models.py render --openscad '$(OPENSCAD)' $(RENDER_ARGS)
