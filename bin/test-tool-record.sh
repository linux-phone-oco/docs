#!/bin/sh
# ikb tool records one tool of a place: what it models (the things and the relations between them) and how to ask it
# (a library module, a command with structured output, a query), who keeps it (a row of that project and id is
# replaced). It makes one row, a second record of the id replaces it, a row missing models or ask (or with them
# empty) is refused, a place that is not one of this base's is refused; then tad q tools --project finds it, takes
# the place with or without its linux-phone-oco/ prefix, and leaves another place's tools out - in a scratch copy of
# docs (docs' own data is not touched). Run by make verify. The source of each expectation: backlog item
# docs-tools-record's proof (tad q row --id docs-tools-record).
#   test-tool-record.sh
set -eu
cd "$(dirname "$0")/.."
tmp=$(mktemp -d); trap 'rm -rf "$tmp"' EXIT
fail() { echo "FAIL: $*" >&2; exit 1; }
tar -c --exclude=.git . | tar -x -C "$tmp"
cd "$tmp"
n=$(if [ -f data/tools.json ]; then wc -l < data/tools.json; else echo 0; fi)
tad r tool --project linux-phone-oco/lab-tools --id probe-t1 --models "probe things and the relation between them" \
	--ask "probe t1 --format json" --owner builder --about "a probe tool, kept for this test" > /dev/null || fail "no record tool, or it refused a whole row"
[ "$(wc -l < data/tools.json)" = "$((n + 1))" ] || fail "the record did not add one row"
[ "$(jq -r 'select(.id == "probe-t1") | .project + "|" + .owner' data/tools.json)" = "linux-phone-oco/lab-tools|builder" ] || fail "the row is not what was recorded"
tad r tool --project lab-tools --id probe-t1 --models "m2" --ask "a2" --owner builder > /dev/null || fail "a second record of the id (place without its prefix) was refused"
[ "$(wc -l < data/tools.json)" = "$((n + 1))" ] || fail "recording the id again added a row instead of replacing it"
[ "$(jq -r 'select(.id == "probe-t1") | .models' data/tools.json)" = "m2" ] || fail "the second record did not replace the first"
[ "$(jq -r 'select(.id == "probe-t1") | .ask + "|" + .owner' data/tools.json)" = "a2|builder" ] || fail "ask or owner of the row is not what was recorded"
if tad r tool --project lab-tools --id probe-t2 --ask "a" --owner builder > /dev/null 2>&1; then fail "a row with no models was accepted"; fi
if tad r tool --project lab-tools --id probe-t2 --models "m" --owner builder > /dev/null 2>&1; then fail "a row with no ask was accepted"; fi
if tad r tool --project lab-tools --id probe-t2 --models "" --ask "a" --owner builder > /dev/null 2>&1; then fail "a row with empty models was accepted"; fi
if tad r tool --project lab-tools --id probe-t2 --models "m" --ask " " --owner builder > /dev/null 2>&1; then fail "a row with a blank ask was accepted"; fi
if tad r tool --project lab-tools --id probe-t2 --models "$(printf "\t")" --ask "a" --owner builder >/dev/null 2>&1; then fail "a tab-only models was accepted"; fi
if tad r tool --project lab-tools --id probe-t2 --models "m" --ask "$(printf " \n\t")" --owner builder >/dev/null 2>&1; then fail "a newline-only ask was accepted"; fi
if tad r tool --project lab-tools --id probe-t2 --models "m" --ask "a" --owner "" >/dev/null 2>&1; then fail "an empty owner was accepted"; fi
if tad r tool --project no-such-place --id probe-t2 --models "m" --ask "a" --owner builder > /dev/null 2>&1; then fail "a place of no base was accepted"; fi
[ "$(wc -l < data/tools.json)" = "$((n + 1))" ] || fail "a refused record left a row"
tad r tool --project docs --id probe-t3 --models "m" --ask "a" --owner orchestration > /dev/null
tad q tools --project linux-phone-oco/lab-tools --format csv | grep -q '^linux-phone-oco/lab-tools,probe-t1,m2,a2,builder,' || fail "tad q tools --project does not return the tool"
tad q tools --project lab-tools --format csv | grep -q 'probe-t1' || fail "tad q tools --project without the prefix does not return the tool"
if tad q tools --project lab-tools --format csv | grep -q 'probe-t3'; then fail "tad q tools --project returned another place's tool"; fi
tad q tools --format csv | grep -q 'probe-t3' || fail "tad q tools without a place does not return every tool"
tad r tool --project grenudi/rust-ide-one --id probe-t4 --models "m" --ask "a" --owner builder > /dev/null || fail "an outside repository by its owner/name was refused"
[ "$(jq -r 'select(.id == "probe-t4") | .project' data/tools.json)" = "grenudi/rust-ide-one" ] || fail "an outside repository was not kept by its owner/name"
tad q tools --project grenudi/rust-ide-one --format csv | grep -q '^grenudi/rust-ide-one,probe-t4,' || fail "tad q tools --project owner/name does not return the outside tool"
if tad r tool --project rust-ide-one --id probe-t5 --models "m" --ask "a" --owner builder > /dev/null 2>&1; then fail "an outside repository without its owner was accepted"; fi
tad check > /dev/null || fail "the rows do not check"
grep -q '^| .*tad q tools' AGENTS.md || fail "AGENTS.md's 'linux-phone's own' table does not name tad q tools"
echo "PASS: ikb tool records one tool of a place, replaces it by place and id, refuses a row missing models or ask and an unknown place; tad q tools reads it by place; AGENTS.md names it"
