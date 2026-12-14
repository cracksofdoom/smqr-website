# SMQR Pay website, docs and admin portal. Run from this folder: `make` or `make help` lists everything.

NPM ?= npm
# The API the admin portal calls, baked in at build time.
VITE_API_URL ?=

.DEFAULT_GOAL := help
.PHONY: help deps dev build preview typecheck sync-verifier clean reset

help:
	@echo "SMQR Pay website"
	@echo "  make deps            Install npm packages"
	@echo "  make dev             Dev server on http://localhost:5173 (portal at /portal/)"
	@echo "  make build           Static build into dist/, deployable on any host"
	@echo "                       Portal API: make build VITE_API_URL=https://api.example.com"
	@echo "  make preview         Build, then serve dist/ on http://localhost:4173"
	@echo "  make typecheck       TypeScript checks"
	@echo "  make sync-verifier   Copy the verifier from ../smqr-api (SMQR_CORE_DIR to override)"
	@echo "  make clean           Remove dist/"
	@echo "  make reset           Reinstall npm packages from the lockfile"

deps:
	$(NPM) ci

dev:
	$(NPM) run dev

build:
	$(if $(VITE_API_URL),VITE_API_URL=$(VITE_API_URL) )$(NPM) run build

preview: build
	$(NPM) run preview

typecheck:
	$(NPM) run typecheck

sync-verifier:
	$(NPM) run sync-verifier

clean:
	rm -rf dist

reset:
	rm -rf node_modules
	$(NPM) ci
