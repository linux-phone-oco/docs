<!-- Generated from data/ by tad. Do not edit by hand. -->

# Problems

<a id="a-release-that-would-say-1-0-0"></a>
### a-release-that-would-say-1-0-0

Project
: linux-phone-oco/docs

What
: the release pull request proposes 1.0.0 while the manifest says 1.2.0: no release was ever tagged, so release-please starts from nothing

Seen
: 2026-11-12

By
: claude

Countermeasure
: the docs begin their own history (decisions:2026-11-12-the-docs-own-history): manifest at 0.0.0 read by release-please, versions below 1.0 while forming, the template's changelog cleared with a note

Handled
: 2026-11-12


<a id="actions-could-not-open-pull-requests"></a>
### actions-could-not-open-pull-requests

Project
: linux-phone-oco/docs

What
: the docs release failed on every merge for two days, 54 times, unheard: Actions were not permitted to open pull requests in the phone organization

Seen
: 2026-11-12

By
: claude

Countermeasure
: allowed for this repository, default permissions kept read-only; the release run succeeded and opened its pull request

Handled
: 2026-11-12


<a id="watch-files-no-run-since-0210"></a>
### watch-files-no-run-since-0210

Project
: linux-phone-oco/lab-tools

What
: devlab watch has filed no run into docs since 20261117-021008: at least eight health reports came after it (023135 to 050042, seen in the watch's journal), the last 'filed through tad' line is at 03:28 local, and the watch says nothing about why; the microphone's support therefore stands on records typed by surya-lab and docs (#102, #130), not on a filed run

Seen
: 2026-11-17

By
: patrol

Kind
: lacking


<a id="landings-signed-by-no-session"></a>
### landings-signed-by-no-session

Project
: linux-phone-oco/lab-tools

What
: seven landings between 05:09 and 05:50 carry only 'Claude Opus 5.5' as co-author, no session's name: lab-tools #48, #51, #52, #53 and docs #122, #123, #127 - where that session stands cannot be read off its commits

Seen
: 2026-11-17

By
: patrol

Kind
: unclear


<a id="watch-restarted-by-hand"></a>
### watch-restarted-by-hand

Project
: linux-phone-oco/lab-tools

What
: devlab-watch@surya-lab was restarted by hand four times in an hour (04:45, 05:35, 05:44, 05:51 local), each after a lab-tools landing put a new devlab in place; a third time asks that installing devlab restart the watch itself

Seen
: 2026-11-17

By
: patrol

Kind
: lacking


<a id="lens-lands-without-checks"></a>
### lens-lands-without-checks

Project
: linux-phone-oco/docs

What
: linux-phone-oco/lens (which draws docs' face) has no workflow and is not a place docs' records may name: its #7 and #8 landed with no check at all, so land waits on nothing there

Seen
: 2026-11-17

By
: patrol

Kind
: lacking


<a id="landings-signed-by-no-session-again"></a>
### landings-signed-by-no-session-again

Project
: linux-phone-oco/docs

What
: 19 more landings between 06:11 and 11:35 carry no session's name, only 'Claude Opus 5.5': docs #134, #136, #141, #151, #153, #157, #158, #162, #168, #169; lab-tools #54, #55, #56, #59, #64, #66, #67; surya-lab #108, #109 - and #176 is signed by a 'Signed:' line instead of oco-work's co-author, so the same thing is read two ways; the earlier sign (landings-signed-by-no-session) asks for a mechanism, none came

Seen
: 2026-11-17

By
: patrol

Kind
: unclear


<a id="watch-restarted-by-hand-again"></a>
### watch-restarted-by-hand-again

Project
: linux-phone-oco/lab-tools

What
: devlab-watch@surya-lab was restarted by hand five more times (10:12, 10:16, 10:47, 11:18, 11:30 local), each right after a lab-tools landing (#57, #59, #64, #66, #67) put a new devlab in place - nine in all today, none counted in docs' manual_events; installing devlab still does not restart the watch itself

Seen
: 2026-11-17

By
: patrol

Kind
: lacking


<a id="board-rows-say-what-docs-unsaid"></a>
### board-rows-say-what-docs-unsaid

Project
: linux-phone-oco/docs

What
: three linux-phone-oco rows on the lab board contradict docs: 'sim' waits for a SIM card that is in (mobile data, SMS and calls proven today, #147, #152, #155); 'microphone' needs bus tracing though both microphones are judged working (#140); 'cameras' says it is refocused on booting the microphone's device tree - the board is said by hand and nobody said it again

Seen
: 2026-11-17

By
: patrol

Kind
: stale


<a id="land-manual-record-lacks-project"></a>
### land-manual-record-lacks-project

Project
: linux-phone-oco/docs

What
: land --manual wrote the manual_work and manual_events rows without their project, so tad check and CI's verify failed on the pull request until the project was added by hand (docs, 2026-11-17, PR 226)

Seen
: 2026-11-17

By
: walleye-research-vendor

Kind
: lacking


<a id="oco-agent-one-run-per-name"></a>
### oco-agent-one-run-per-name

Project
: linux-phone-oco/google-walleye-lab

What
: Two oco-agent run processes under one name park each other's job ('the agent restarted while doing it') and a killed run leaves a job parked; submit without --as is recorded as the user's login, not the session's name

Seen
: 2026-11-17

By
: walleye-builder

Kind
: unclear


<a id="agent-folder-over-3kb"></a>
### agent-folder-over-3kb

Project
: linux-phone-oco/docs

What
: start-weight 2026-11-17 17:08: ideal-agent-linux-phone-oco/AGENTS.md is 3467 B and its README.md 3280 B, both over the 3 KB budget (keep-the-start-light); no open item for it. Role totals are under 32 KB (orchestration 26425, phone-keeper 23937); briefs under 8 KB.

Seen
: 2026-11-17

By
: patrol

Kind
: unclear


<a id="first-reads-whole-records"></a>
### first-reads-whole-records

Project
: linux-phone-oco/docs

What
: read-weight 2026-11-17 17:08: sessions started since 11:08 UTC read far past brief and task summary before the first act: f7309841 (walleye lane, 15:22) 118 KB in 38 results, largest 14.8 KB scratch file and a 10 KB tad row; 07bf3625 (15:23) 197 KB, two paper searches of 27-30 KB each; 5510fa28 (16:33) 50 KB; d2219fca (15:17) 50 KB. Named query output, not whole records, was meant.

Seen
: 2026-11-17

By
: patrol

Kind
: unclear


<a id="land-release-silent"></a>
### land-release-silent

Project
: linux-phone-oco/lab-tools

What
: In lab-tools on 2026-11-17, 'land --release' exited without a line and without merging release-plz PR 84 (v0.2.0). The bringup-release builder then merged it with 'gh pr merge', outside land. A release step that ends silently leaves the builder to decide alone, and the family tags then rest on a merge land never checked. Seen by lab-tools-builder run local_72f506e8; reported to orchestration.

Seen
: 2026-11-17

By
: orchestration

Kind
: unclear


<a id="status-write-matched-no-row"></a>
### status-write-matched-no-row

Project
: linux-phone-oco/docs

What
: ikb backlog-status (and backlog-needs) with --project linux-phone-oco/lab-tools matched no row - the record prepends linux-phone-oco/ - and still said recorded: docs #393 and #412 meant to set an item done and main kept it open.

Seen
: 2026-11-18

By
: orchestration

Countermeasure
: records/backlog-status.sql and backlog-needs.sql refuse a write that names no item of this base, saying --project is the place without linux-phone-oco/ (2026-11-18). Device bases built from device-template may carry the same UPDATE shape.

Handled
: 2026-11-18

Kind
: unclear


<a id="names-bringup-blocked-by-done"></a>
### names-bringup-blocked-by-done

Project
: linux-phone-oco/device-template

What
: backlog device-template-names-bringup still shows blocked_by bringup-image-v0, which is done (lab-tools PR 85); the item is clear to start and the block is only shown

Seen
: 2026-11-18

By
: patrol

Kind
: stale


<a id="host-rest-blocked-by-done"></a>
### host-rest-blocked-by-done

Project
: linux-phone-oco/lab-tools

What
: backlog lpoco-host-rest still shows blocked_by lpoco-host, which is done 2026-11-18 (both acceptance halves passed); parts 2 and watch-declared have since landed (lab-tools #133, #135), so the item is either done or clear to continue, not blocked

Seen
: 2026-11-18

By
: patrol

Kind
: stale


<a id="agents-md-names-retired-landit"></a>
### agents-md-names-retired-landit

Project
: linux-phone-oco/device-template

What
: AGENTS.md still names the retired route landit: 'land with `land` (or `landit`)' at device-template AGENTS.md:25, and in the two labs made from it, surya-lab AGENTS.md:41 and google-walleye-lab AGENTS.md:40 (ideal-agent 0.3.86 scripts/route-check: 'landit - instead: a commit and land'; the lines date from 2026-11-17, outside the idealkb block, so each place's owner changes its own). Seen by the daily drift round of 2026-12-03.

Seen
: 2026-12-03

By
: patrol

Kind
: stale


<a id="land-waits-on-a-completed-runs-stale-job"></a>
### land-waits-on-a-completed-runs-stale-job

Project
: linux-phone-oco/lab-tools

What
: conveyor PR #38 (2026-12-07): run 47818791926 was completed/success at 12:21 UTC, its shell job concluded success but still showed in_progress, so the check stayed pending. land counts its stall limit (3 x usual + 120 s) from when it starts watching, so it waited on a check that was already certainly stuck; the builder re-ran it by hand at 12:44 when the Top saw it. About 23 minutes lost; nothing showed the stall until the author asked.

Seen
: 2026-12-07

By
: top-coordinator

Kind
: lacking


<a id="builder-turn-ends-before-land"></a>
### builder-turn-ends-before-land

Project
: linux-phone-oco/docs

What
: Two lab-tools builder turns in a row (lab-tools #796, #799; 2026-12-12) ended with the PR open and checks pending, no land, no report; each landed only when orchestration sent it back. builder.md says land and read back, but a turn can end while land's wait is still to come.

Seen
: 2026-12-12

By
: orchestration

Kind
: unclear


<a id="builder-reports-to-old-title"></a>
### builder-reports-to-old-title

Project
: linux-phone-oco/docs

What
: builder.md's Reports-to title for lab-tools-builder was 'Orchestration of linux-phone-oco', not the owner's title o-lpoco-o--orchestrator--linux-phone-oco--owner (decision 2026-12-09-one-lasting-owner-per-project).

Seen
: 2026-12-13

By
: lab-tools-builder

Countermeasure
: builder.md names the owner's title.

Handled
: 2026-12-13

Kind
: stale


<a id="ready-shows-a-held-row"></a>
### ready-shows-a-held-row

Project
: linux-phone-oco/docs

What
: 2026-12-13: osfact-stops-at-a-failing-enter-line was held by a lab-tools builder (commit e73f1cb7 on its branch, make land-check running as a background job while its session showed idle) yet tad q ready still showed it ready, status open; orchestration read the idle session as stopped and launched a second builder, which found the hold and took nothing. A builder that takes an item marks nothing until it lands, and a session waiting on a background job looks idle.

Seen
: 2026-12-13

By
: orchestration

Kind
: unclear


<a id="e2fsprogs-source-rule-is-shell-logic"></a>
### e2fsprogs-source-rule-is-shell-logic

Project
: linux-phone-oco/lab-tools

What
: Drift round 2026-12-21: lab-tools #825 put the e2fsprogs fetch as a shell loop in a recipe (Makefile:161-166: for each source, curl, sha256sum -c, its own error path), and its proof lpoco/tests/e2fsprogs_sources.rs:104-121 reads E2FSPROGS_URLS out of the Makefile text by strip_prefix and split. Practice 21: a kept check with a loop over data is not one-off glue, and no tool models the Makefile. Research row remark-lab-tools-make-runs-a-toolchain names the class. Proposed: the sources declared in Rust or TOML and fetched by lpoco host's archive route; the test asks that.

Seen
: 2026-12-21

By
: patrol

Kind
: lacking


<a id="osfact-sha256-word-stated-twice"></a>
### osfact-sha256-word-stated-twice

Project
: linux-phone-oco/lab-tools

What
: Drift round 2026-12-21: lab-tools #834 added the type Sha256Word (osfact/src/declaration.rs:330-345, 64 lowercase hex digits) while slot::sha256_word (osfact/src/slot.rs:451-458) states the same rule and is still called (slot_start.rs:223, slot.rs:402); manifest/src/images.rs keeps sha256 as Option<String> beside the typed root_sha256. One fact held in two places, against the PR's own 'one type'. Proposed: sha256_word becomes Sha256Word::new and the other sums take the type.

Seen
: 2026-12-21

By
: patrol

Kind
: overlapping


<a id="osfact-pack-leaves-a-stale-plan-file"></a>
### osfact-pack-leaves-a-stale-plan-file

Project
: linux-phone-oco/lab-tools

What
: Drift round 2026-12-21: lab-tools #817 makes pack write install-steps-left-to-itself.toml (osfact/src/pack.rs:362-381) and nothing ends it: a later pack into the same OUT that no longer declares also_left_to_itself leaves the old plan (know-the-thing: an end). The owner's log 2026-12-20-osfact-packs-a-start-left-to-itself rejects the removal as one change for both plan files, and no backlog item for that change was found. Proposed: an item - pack removes the plans it does not make.

Seen
: 2026-12-21

By
: patrol

Kind
: lacking


<a id="lab-tools-landings-not-signed-as-the-owner"></a>
### lab-tools-landings-not-signed-as-the-owner

Project
: linux-phone-oco/lab-tools

What
: Drift round 2026-12-21: who-lands over the day counts 0 of 23 landings for the owner AGENTS.md:3 names (b-lt-o--builder--lab-tools--owner): 10 are signed lab-tools-builder.ed825c (the owner's own work by the docs logs 'lab-tools owner: ...'), 7 lpoco-host-releases (the release job, host/src/releases.rs:19), 3 carry Landed-by: unknown (rhizoid's deps bumps #820 #828 #837), and 3 are b-lt-rsco--builder--lab-tools--rust-script-cache-owned: #815 its own purpose, but also #817 (another item) and release #818, where AGENTS.md:3 says another session does not land here itself. So the count cannot tell the owner from another role (practice 31). Proposed: the owner signs as its title, AGENTS.md names the release job and rhizoid's bumps, and says whether a stacked builder lands.

Seen
: 2026-12-21

By
: patrol

Kind
: unclear


<a id="device-less-builds-ride-walleyes-lane"></a>
### device-less-builds-ride-walleyes-lane

Project
: linux-phone-oco/docs

What
: Drift round 2026-12-21: the owner's rank landings docs #1376 #1380 #1383 #1385 #1389 gave device-less lab-tools refactors (host, devlab, attended; data/backlog.json rows refactor-*) device google-walleye with needs build, after the filing builder wrote at #1375 'Not marked --needs build: the record refuses build without a device, and this has none'; tables.toml:72-74 reads device as the lane whose launcher takes the item. In #1372 kernel-gate-in-lab-tools lost needs build in a landing whose message names only its rank. Builder notes also carry typed ranks ('Rank 5 in orchestration's queue' ... 'Rank 11', #1375 #1378 #1382 #1384 #1387; still in refactor-attended-lib-is-the-whole-runner) and our-tools-refactor-to-the-canon's note (#1393) says host-main and the devlab tree wait on the owner after #1388 marked both done. Practices 26 and 28. Proposed: a build queue that needs no device lane, or a decision that lab-tools builds ride walleye's; notes name no rank and are written from tad q next.

Seen
: 2026-12-21

By
: patrol

Kind
: unclear


<a id="briefs-say-tad-render-verify-needs-make-render"></a>
### briefs-say-tad-render-verify-needs-make-render

Project
: linux-phone-oco/docs

What
: docs' briefs patrol.md (line 99) and orchestration.md (line 42) say 'tad canon && tad render' before landing; CI's make verify compares what bin/render-pages.sh makes (make render), face/graph included. Seen 2026-12-22: the drift round's entry rendered by the brief's line failed verify on #1411 (face/graph/bringup.json not fresh) until make render was run. Owner: docs' briefs (orchestration). Proposed: both lines say 'make canon render' (land-regen's own words).

Seen
: 2026-12-22

By
: patrol

Kind
: stale


<a id="osfact-debian-trial-scripts-are-kept-shell-logic"></a>
### osfact-debian-trial-scripts-are-kept-shell-logic

Project
: linux-phone-oco/docs

What
: research/osfact/2026-12-23-debian-trial holds two new scripts with logic kept so the build can be repeated, not one-offs (practice 21; decision 2026-12-02-system-relations-are-osfact-s-typed-model): fetch-list.sh:10-23 a function, two while-read loops, a regex gate and awk summing that fetch and pin files by size and sha256, which osfact models; tools.sh:3 picks .deb files by guessing package name and architecture from the file name (index(a[k], n"_")==1 && ~ /_(amd64|all).deb$/), which the Packages index and dpkg model. Landed by builder--osfact--interworkable-tools in #1432 while docs-shell-logic-to-rust says no new one is added; why the shell-logic check let them through is not known yet. Seen by the drift round 2026-12-23 (ideal-agent shell-logic: 2 of 3 new .sh carry logic).

Seen
: 2026-12-23

By
: patrol

Kind
: lacking


<a id="launcher-acts-before-its-brief"></a>
### launcher-acts-before-its-brief

Project
: linux-phone-oco/docs

What
: The lab-tools-builder launcher's stored prompt starts a builder off the picking query before orchestration's brief reaches it: on 2026-12-14 one built an item nobody had named; on 2026-12-23 a renewed owner (local_26f442ad) saw its predecessor's live session, read AGENTS.md's 'only its owner lands' as not meaning itself, and stopped. A renewal is said only in a later message, so the start does not know whether it is the owner, which item is its, or that its predecessor is at rest.

Seen
: 2026-12-23

By
: orchestration

Countermeasure
: Not yet chosen: a launcher that waits for its brief, or one whose stored prompt names the renewal and the hand-over row to start from.

Kind
: unclear


<a id="attended-ask-in-window-leans-on-time"></a>
### attended-ask-in-window-leans-on-time

Project
: linux-phone-oco/lab-tools

What
: lpoco-attended's test ask_in_window failed once inside make land-check on 2026-12-24 with the machine at load 56 (a landing of a health change that does not touch attended), and passed alone on the same branch minutes later, 7 of 7 in 27 s. A test that leans on time, not on what it waits for: under a busy hour it stops landings that have nothing to do with it. Not read yet which of its seven cases failed, nor which wait is a fixed time. Countermeasure wanted: each wait in it ends by what it waits on (a file, a line, a process), with a bound that is only a last net.

Seen
: 2026-12-24

By
: lab-tools owner

Kind
: unclear


<a id="install-slot-start-test-leans-on-time"></a>
### install-slot-start-test-leans-on-time

Project
: linux-phone-oco/lab-tools

What
: image-install's test install_slot_start::a_mount_the_image_refuses_stops_the_entry_at_that_line_with_its_status failed once inside make land-check on 2026-12-24 at load 40 with the host swapping (a landing that changed only attended's tests): the stand-in's ops ended after 'adb shell id -u', before the overlay mount it looks for. Main's CI was green on the same tree and the test passed in two earlier local runs the same night. The second test that night to stop a landing it has nothing to do with (the first: attended-ask-in-window-leans-on-time). Not diagnosed: which wait or order in the stand-in depends on the machine being quick.

Seen
: 2026-12-24

By
: lab-tools owner

Kind
: unclear
