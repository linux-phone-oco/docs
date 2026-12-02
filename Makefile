# Thin entry point. The data engine is tad (creation-guidelines/tad-engine), a released Rust tool;
# tables.toml declares the tables and the rules across them.
SHELL := /bin/bash
TAD ?= tad
# The format of the rendered pages: md (the default), rst, or both as md,rst.
export DOCS_FORMAT ?= md

.PHONY: setup check canon render feeds sql verify land-regen
setup:            ## install tad from its pinned release (its checksum checked)
	./bin/install-tad.sh
	$(TAD) engine
	sh bin/install-ikb.sh
check:            ## every row and every rule across tables (tables.toml)
	$(TAD) check
canon:            ## rewrite data/ in canonical form (only when it checks out)
	$(TAD) canon
render:           ## data/ -> docs/ (a page per table, then the pages bin/render-pages.sh makes)
	$(TAD) render
	./bin/render-pages.sh
feeds:            ## refresh the tables the feeds fill (records/feed-*.sql), then canonicalize and check
	./bin/run-feeds.sh
sql:              ## ask the data in SQL: make sql Q="SELECT ..." (a change is kept only if every rule holds)
	$(TAD) sql "$(Q)"
land-regen: canon render  ## what land runs after rebasing a branch onto a moved main (lab-machine bin/land, PR 79)

# what land runs on the branch it is about to merge: the graph read by the rhizoid this host runs, the one the
# rhizoid-bump timer reads it with (decision 2026-11-23-graph-checked-at-land-by-the-hosts-rhizoid); no rhizoid, or
# one before check (0.3.9), fails and says which - never skipped
land-check:  ## the graph readable by this host's rhizoid
	@command -v rhizoid >/dev/null 2>&1 || { echo "land-check: no rhizoid on this host - the graph cannot be checked (lab.toml [tools.rhizoid], lpoco host prepare now)" >&2; exit 1; }
	@v=$$(rhizoid --version | cut -d' ' -f2); [ "$$(printf '%s\n' 0.3.9 "$$v" | sort -V | head -1)" = 0.3.9 ] || { echo "land-check: rhizoid $$v predates check (0.3.9) - install the pinned rhizoid first" >&2; exit 1; }
	@rhizoid check --graph rhizoid.graph.toml

verify: check     ## what CI runs: data is valid and canonical, docs are fresh
	@before="$$(find data docs face/graph -type f -print0 | sort -z | xargs -0 sha256sum)"; \
	$(TAD) canon && $(TAD) render && ./bin/render-pages.sh || exit 1; \
	after="$$(find data docs face/graph -type f -print0 | sort -z | xargs -0 sha256sum)"; \
	if [ "$$before" != "$$after" ]; then \
	  echo "data/ or docs/ was not canonical/fresh and has been rewritten. Review and commit:"; \
	  diff <(echo "$$before") <(echo "$$after") || true; exit 1; \
	fi; echo "verify: data canonical, docs fresh"
	@./bin/check-principles.sh
	@./bin/check-device-layer.sh
	@./bin/check-bringup-steps.sh
	@./bin/test-steps-contract.sh
	@./bin/test-feed-device-steps.sh
	@./bin/test-bringup-chain-goal.sh
	@./bin/test-prior-art.sh
	@./bin/test-landscape-record.sh
	@./bin/test-component-record.sh
	@./bin/test-chip-record.sh
	@./bin/test-tool-record.sh
	@./bin/test-milestone-steps.sh
	@./bin/test-bringup-pages.sh
	@./bin/test-face-steps.sh
	@./bin/test-face-guide.sh
	@sh bin/licence-check
