# Thin entry point. The data engine is tad (creation-guidelines/tad-engine), a released Rust tool;
# tables.toml declares the tables and the rules across them.
SHELL := /bin/bash
TAD ?= tad
# the pages bin/render-pages.sh writes; .gitattributes marks exactly these generated (make verify holds them equal)
RENDERED := docs/guidebook.md face/graph/bringup.json

.PHONY: setup check canon render feeds sql verify land-regen
setup:            ## install tad from its pinned release (its checksum checked)
	./bin/install-tad.sh
	$(TAD) engine
	sh bin/install-ikb.sh
check:            ## every row and every rule across tables (tables.toml)
	$(TAD) check
canon:            ## rewrite data/ in canonical form (only when it checks out)
	$(TAD) canon
render:           ## data/ -> the pages bin/render-pages.sh makes (tad draws no pages since tad 0.16.0)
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
	@v=$$(rhizoid --version | cut -d' ' -f2); [ "$$(printf '%s\n' 0.5.0 "$$v" | sort -V | head -1)" = 0.5.0 ] || { echo "land-check: rhizoid $$v predates check (0.5.0) - install the pinned rhizoid first" >&2; exit 1; }
	@rhizoid check --graph rhizoid.graph.toml

verify: check     ## what CI runs: data is valid and canonical, the made pages fresh
	@before="$$(find data docs face/graph -type f -print0 | sort -z | xargs -0 sha256sum)"; \
	$(TAD) canon && ./bin/render-pages.sh || exit 1; \
	after="$$(find data docs face/graph -type f -print0 | sort -z | xargs -0 sha256sum)"; \
	if [ "$$before" != "$$after" ]; then \
	  echo "data/ or docs/ was not canonical/fresh and has been rewritten. Review and commit:"; \
	  diff <(echo "$$before") <(echo "$$after") || true; exit 1; \
	fi; echo "verify: data canonical, docs fresh"
	@marked="$$(grep -v '^#' .gitattributes | grep 'linguist-generated' | cut -d' ' -f1 | sort | tr '\n' ' ')"; \
	want="$$(printf '%s\n' $(RENDERED) | sort | tr '\n' ' ')"; \
	[ "$$marked" = "$$want" ] || { echo "verify: .gitattributes marks [$$marked] as generated; the pages made are [$$want]" >&2; exit 1; }; \
	echo "verify: the made pages, and only they, are marked generated"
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

# Tracked text holds only stand-ins for hardware addresses, private network addresses and IMEI numbers: lab-tools'
# text-tidy at its pinned release. `make mask` puts them in, with this lab machine's own map.
TIDY_TAG := text-tidy-v0.1.0
TIDY := $(HOME)/.cache/text-tidy/$(TIDY_TAG)
TIDY_MAP ?= $(HOME)/.config/devlab/xiaomi-surya/stand-ins.txt
.PHONY: tidy mask
$(TIDY)/bin/text-tidy:
	cargo install --locked -q --git https://github.com/linux-phone-oco/lab-tools --tag $(TIDY_TAG) --root $(TIDY) text-tidy
tidy: $(TIDY)/bin/text-tidy
	$< check --map $(TIDY_MAP)
# Only what differs from origin/main (changed, or new) is masked: a file the branch does not touch keeps what it holds,
# a name in a tool among it. New files are put in git's index first, so that they are seen.
# A map that the older tool wrote empty is refused, by --new-map too: delete it first.
mask: $(TIDY)/bin/text-tidy
	@set -e; git add -N .; base=$$(git merge-base origin/main HEAD); own=$$(git -c core.quotePath=false diff --name-only $$base); \
	rc=0; $< mask --map $(TIDY_MAP) || rc=$$?; \
	git -c core.quotePath=false diff --name-only $$base | grep -vxF -e "$$own" | xargs -r -d '\n' git checkout -q $$base --; \
	test $$rc -le 1; $< check --map $(TIDY_MAP); \
	echo "make mask: only files that differ from origin/main are changed - read the diff (git diff) before you commit"
verify: tidy
