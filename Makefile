# Runs the same on a laptop and in CI. `make help` lists targets.
PYTHON ?= python
# Pinned so renders are reproducible. Override with OPENSCAD=openscad to use a local install
# (byte-for-byte STL match with CI then depends on your version).
OPENSCAD_IMAGE ?= openscad/openscad:bookworm.2026-12-09
OPENSCAD ?= docker run --rm -v $(CURDIR):/openscad -u $(shell id -u):$(shell id -g) $(OPENSCAD_IMAGE) openscad

.PHONY: help check index stl test test-structure test-render test-tools

help: ## list targets
	@grep -E '^[a-z-]+:.*##' $(MAKEFILE_LIST) | sed 's/:.*##/ -/'

check: test ## alias for test

test: test-tools test-structure test-render ## everything CI runs

test-tools: ## unit tests for scripts/models.py
	$(PYTHON) -m unittest discover -s tests -v

test-structure: ## repo layout, README front matter, index freshness
	$(PYTHON) scripts/models.py check

test-render: ## committed STLs match a fresh render
	$(PYTHON) scripts/models.py render --check --openscad '$(OPENSCAD)'

index: ## regenerate the model table in README.md
	$(PYTHON) scripts/models.py index

stl: ## render every src/*.scad to stl/
	$(PYTHON) scripts/models.py render --openscad '$(OPENSCAD)'
