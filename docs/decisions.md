<!-- Generated from data/ by tad. Do not edit by hand. -->

# Decisions

<a id="2026-11-12-the-docs-own-history"></a>
### 2026-11-12-the-docs-own-history

Project
: linux-phone-oco/docs

Date
: 2026-11-12

Decision
: The phone docs begin their own history: their first release is 0.1.0, and versions stay below 1.0 while the docs are still forming. The changelog and manifest inherited from the template they were made from are cleared, with a note saying whose history that was. Release-please reads its config and manifest.

Why
: The docs were made from text-as-data-template on 2026-11-04 and carried its history (1.0.0 to 1.2.0) as if their own; never released, release-please found no tag and proposed 1.0.0 - a claim of stability for docs days old and changing hourly. Found after landing: with no release at all, release-please treats the next as the first and gives it its own default, 1.0.0, whatever the manifest says; the config's initial-version (0.1.0) is what decides a first release.

Rejected
: Releasing 1.0.0 as proposed (promises what is not there); tagging 1.2.0 (it is the template's version, not the docs'); keeping the inherited changelog (it tells another repository's story as this one's).


<a id="2026-11-17-agents-organised-by-the-data"></a>
### 2026-11-17-agents-organised-by-the-data

Project
: linux-phone-oco/docs

Date
: 2026-11-17

Decision
: linux-phone's agents are sessions with a name, a brief kept in docs' prompts/ (bring-up, orchestration, feature-research) and places they own; their shared state is the data they already keep - backlog, decisions, research, session logs, the phone's results - read through ocoeco and drawn on the face, not a tracker of their own. An orchestration session tends the conveyor and the agents: it checks the ways by measuring hand-work, turns every rule it can into a mechanism (devlab's hold, Claude Code command hooks, CI), keeps the face fluent, and starts a research session per hard feature. Research parallelises; changes to the one phone are queued through bring-up.

Why
: The author, 2026-11-17, asked for an orchestrating agent, per-feature agents, perhaps an agents-orchestration repository, and the most efficient organisation found by research. Read: the Craft apps' fleet (ownership by subsystem, rules kept once, an oracle gating progress), Gas Town (work state in git, agents as identities), Anthropic (few well-bounded workers, parallel only when independent, ~15x tokens), Claude Code (hooks enforce, sessions and schedules run). Our ecosystem already holds most of it; what was missing was roles, briefs and enforcement.

Rejected
: A new agents-orchestration repository now (the agents' runner and its redesign live in creation-guidelines/lab-agent as oco-agent, and how-we-work under creation-guidelines; a third place would be one nature under three names - what is linux-phone's stays in docs, what every project shares goes to oco-agent when it is general); a tracker beside ocoeco such as Beads (two records of one work); an always-on watching agent (tokens without end - patrols on a schedule and hooks do it cheaper); one agent per feature implementing in parallel (one phone: changes race).


<a id="2026-11-17-fewer-longer-sessions-no"></a>
### 2026-11-17-fewer-longer-sessions-no

Project
: linux-phone-oco/docs

Date
: 2026-11-17

Decision
: No more agents for now; the conveyor session retires and hands everything to orchestration, which becomes the one session the author talks to; bring-up runs as one session per part, ended when the part lands and the next started fresh from the data; research sessions run one or two at a time, the next (sensors) only after deep-sleep shows the research brief works; the most capable model where judgment is the point (bring-up, research decisions), lighter ones for patrols and routine conveyor fixes.

Why
: Measured over ~80 minutes on 2026-11-17: the conveyor files results by itself (devlab 12 landings); the phone queues every change, so only research parallelises; 4 sessions on the most capable model already run, and multi-agent work costs about 15 times the tokens of one (Anthropic); a session that runs long re-reads its whole context every turn - the conveyor session's was the longest; collisions came from many hands landing in docs at once (2 of 5 gatherings failed, healed by the next boot). The author asked for the most effective organisation, not the largest.

Rejected
: More agents per feature now (one phone queues their changes; the research brief is unproven); keeping the conveyor session beside orchestration (two owners of one thing, the costliest context); one long-lived bring-up session (its context grows with every part).


<a id="2026-11-17-support-read-off-results"></a>
### 2026-11-17-support-read-off-results

Project
: linux-phone-oco/docs

Date
: 2026-11-17

Decision
: A part's status is derived (derive/support-status.sql, run through tad after every filing): broken where the latest run fails it; works where a test that proves the part does its work passed and none failed; otherwise what a person judged (judged, with the notes as its evidence). Each row says what the suite saw of the part and in which run (measured, measured_run); the tests table says what each test's pass proves - present or works.

Why
: The author, 2026-11-17: support status read off the suite's results, not typed. Tried beside the hand-written status first: read naively (a pass is works, nothing measured is unknown) it disagreed on 8 of 19 parts - a pass that only shows a part is there (the jack detector, Bluetooth powered, the modem seen, the NFC controller) is not the part working, and an absent measurement is no evidence against what was witnessed (the microphone's tries, fastboot). With proofs told apart, the rule and the judgment say the same on all 19.

Rejected
: Status typed by hand alone (it lags the phone: nothing turned it broken when a part failed); a pass read as works (would have called calls, SMS and NFC working with no SIM and no tag ever read); a measurement-less part read as unknown (would erase what was witnessed).

About
: surya-tested


<a id="2026-11-17-the-face-is-drawn-from-the-database"></a>
### 2026-11-17-the-face-is-drawn-from-the-database

Project
: linux-phone-oco/docs

Date
: 2026-11-17

Decision
: linux-phone's pages (linux-phone-oco.github.io/docs) are its face, drawn in this place's CI from its open database: tad keeps and checks the data here; the family's other places are observed as the Linux Phones lens gathers them; the observatory's engine draws the face from that; tad's page of every table stands beside it under tables/. A landing here draws it again, and the clock every three hours, for what the other places land.

Why
: The author, 2026-11-17: the observatory's Linux Phones pages reflected real progress from CI and should be linux-phone's own face, with tad as the open database shared by the whole project, devlab filing the suite's results into it and the pages reflecting them - nobody drawing them by hand.

Rejected
: A copy of the observatory's pages kept here (a second renderer to drift); publishing from the lens's place (the database and its readers would live apart, and docs' address is the one already linked); the plain table index alone (it drew rows, not progress).


<a id="2026-11-17-two-sessions-one-lab"></a>
### 2026-11-17-two-sessions-one-lab

Project
: linux-phone-oco/docs

Date
: 2026-11-17

Decision
: The core of the project - making each part of a phone work - runs as its own session beside the conveyor's, from prompts/bring-up.md: it owns the kernel, the phone's hardware data, the upstream queue and the Sxmo profiles; the conveyor's session owns lab-tools, device-template and the face. Anything that changes the phone's state is done holding one lock (flock on ~/.local/state/devlab/CODENAME/phone.lock); each session works in clones of its own.

Why
: The author, 2026-11-17, asked for a parallel session on the actual core: research, reverse engineering, patches, delivered through the conveyor and proven by the suite. One phone and shared clones are where two sessions would undo each other (two jobs in one clone once merged each other's changes under one commit).

Rejected
: One session doing both (the conveyor kept pulling attention from the parts, and parts from the conveyor); two sessions without a lock or owners (a reboot under a kernel try, a reset clone).


<a id="2026-11-11-efi-only"></a>
### 2026-11-11-efi-only

Project
: linux-phone-oco/lab-tools

Date
: 2026-11-11

Decision
: devlab kernel install refuses a kernel that is not an EFI executable.

Why
: The bootloader starts EFI programs only; a gzip kernel was lost before it could log a line.

Rejected
: Documenting which file to pass.

About
: dl-safe


<a id="2026-11-11-health-settles"></a>
### 2026-11-11-health-settles

Project
: linux-phone-oco/lab-tools

Date
: 2026-11-11

Decision
: devlab health waits until the phone has been up 90 seconds before checking, saying so once.

Why
: Every job slept before a health check by hand (7 times); a check read too early fails for the wrong reason.

Rejected
: A fixed sleep in every script; checking at once and retrying failures.

About
: dl-safe


<a id="2026-11-11-placed-word"></a>
### 2026-11-11-placed-word

Project
: linux-phone-oco/lab-tools

Date
: 2026-11-11

Decision
: A listening test runs only with --placed, the word that the microphone is by the phone.

Why
: The first results came from a microphone being worn.

Rejected
: Un-naming the microphone's file as the safeguard: a trick only its author remembers.

About
: audio-mic


<a id="2026-11-11-try-reports"></a>
### 2026-11-11-try-reports

Project
: linux-phone-oco/lab-tools

Date
: 2026-11-11

Decision
: devlab kernel try waits for a new boot id and reports the outcome itself, judged from the running release, the entry's counter and the timeout log.

Why
: Booting a test kernel and reading what happened was the heaviest manual work (9 times, 54 effort-minutes), and guessing at it cost three reboots.

Rejected
: Waiting for the phone to go down and then up (it misfired twice: the try schedules its reboot); leaving the reading to a person.

About
: dl-safe


<a id="2026-11-17-every-change-ends-with-health"></a>
### 2026-11-17-every-change-ends-with-health

Project
: linux-phone-oco/lab-tools

Date
: 2026-11-17

Decision
: A change devlab makes to the phone ends with its health: after a reboot (phone reboot, kernel try) devlab waits for the report that boot writes by itself, rather than running the suite again; after a change without a reboot (provision) it runs the suite now. Either way the report is brought to the lab and an unhealthy phone fails the command.

Why
: Nobody has to remember to check; and waiting for the boot's own report measures exactly what every boot of the phone measures - the lab adds no second way of checking.

Rejected
: Running the suite from the lab after each reboot (two runs per boot, and the lab's run would be the one that differs from an unattended boot); leaving the health check as a separate step to remember.

About
: dl-safe


<a id="2026-11-17-filed-through-tad-and-landed-by-itself"></a>
### 2026-11-17-filed-through-tad-and-landed-by-itself

Project
: linux-phone-oco/lab-tools

Date
: 2026-11-17

Decision
: devlab files the phone's reports into the picture through tad (one tad sql statement per run: its rows read from the report, its counts from those rows; tad keeps it only if every rule holds, then canonical form and the rendered pages), and devlab watch, after every boot, waits for the phone's own report, says its verdict on the board, and gathers with --land: in devlab's own clones of the lab and the picture, each landed through land, signed devlab. The face is drawn again by the picture's CI on that landing.

Why
: The author, 2026-11-17: tad is the open database shared by the whole linux-phone project; devlab reports the suites' results into it by itself and the pages reflect them - not an agent doing it by hand each time. devlab's own clones keep its landings out of the clones people and agents work in (two hands in one clone once merged each other's changes).

Rejected
: devlab appending JSON lines itself (rows tad never checked); the watch running the lab-side checks over SSH (a second way of measuring beside the phone's own); landing from ~/Projects (collides with work in progress there).

About
: dl-reaches


<a id="2026-11-17-gather-files-into-the-picture"></a>
### 2026-11-17-gather-files-into-the-picture

Project
: linux-phone-oco/lab-tools

Date
: 2026-11-17

Decision
: devlab gather now brings every report the phone keeps that the lab lacks into the device lab's tests/results (RUN.jsonl, as written on the phone), and files every run not yet filed into linux-phone-oco/docs' test_results and test_runs, the rows made from the report's lines. A run is filed once, by its id.

Why
: Filing was by hand (tests/to-docs.sh, through tad's Python) and had fallen a week behind: docs held 7 runs from 2026-11-10 while the lab had made many since. Rust carries it now, and the tables stay where they are declared and observed today.

Rejected
: Declaring test_runs and test_results again in each device lab (one nature, two declarations - entered as the sign a-test-run-has-no-shared-shape in ocoeco, to be answered in the language); keeping to-docs.sh (new filing through Python).

About
: dl-reaches


<a id="2026-11-17-health-on-the-phone"></a>
### 2026-11-17-health-on-the-phone

Project
: linux-phone-oco/lab-tools

Date
: 2026-11-17

Decision
: The phone measures its own health after every boot: devlab-health, a static Rust runner, runs small check files (base layer, then shell layer) and writes one report per run in test_results' shape, keeping the evidence when unhealthy. The checks are POSIX shell in postmarketOS's test shape and print plain words (pass|fail|skip TEST COMPONENT detail); the runner makes the JSON, the verdict and the evidence. Generic checks live in lab-tools; what a phone is expected to have is its manifest's [health], and a phone's own checks sit beside the generic ones.

Why
: Health measured only from the lab is health only while the lab is connected and remembers to ask; a phone that checks itself after every boot leaves a record for every change. Shipped code is Rust (2026-11-11-rust-for-what-ships): strings and structure - JSON escaping, the report - are where shell is fragile. The probes themselves only read sysfs and the system's own tools, which is what postmarketOS's tests and bootrr do in shell, so they can be contributed there.

Rejected
: A shell runner (JSON escaping and report shaping in sh - the fragility the Rust decision answers); checks written in Rust (a probe of sysfs gains nothing, and upstream would not take it); keeping the checks run only from the lab over SSH (no record when the lab is not asking); one check file per device (surya's checks.sh: nothing reusable for the next phone).

About
: dl-reaches


<a id="2026-11-17-health-ships-as-a-package"></a>
### 2026-11-17-health-ships-as-a-package

Project
: linux-phone-oco/lab-tools

Date
: 2026-11-17

Decision
: The health suite reaches phones as an Alpine package (devlab-health: the runner, the checks, the unit and the timer) published through the package conveyor once it publishes Alpine repositories (cv-apk); until then devlab puts the same files on the phone itself, as the development path.

Why
: The commons has one packaging conveyor that every project calls (linux-package-distribution-oco/conveyor) and it already builds aarch64-musl binaries; a package is how postmarketOS installs and updates anything, and it gives the phone updates the way the lab machine already gets them.

Rejected
: devlab copying files onto the phone for good (a second delivery route beside the conveyor; nothing updates it); building the package in lab-tools' own CI (copying what the conveyor exists to do once).

About
: dl-upstream


<a id="2026-11-17-test-sounds-are-quiet"></a>
### 2026-11-17-test-sounds-are-quiet

Project
: linux-phone-oco/lab-tools

Date
: 2026-11-17

Decision
: Every test sound is quiet unless the phone's manifest says otherwise: [hear] level_dbfs (default -40 dBFS) and volume (default 25%), capped at full scale and 100%, used by devlab hear and given to every check through the phone's health.env (TEST_TONE_DBFS, TEST_VOLUME).

Why
: The author, 2026-11-17, urgently: a full-scale test sine played at night; test sounds must be quiet, with a setting for it in the suite. devlab hear had -12 dBFS at 60% volume hard-coded.

Rejected
: Lowering the hard-coded numbers (no setting, and other checks would choose their own); a level per check (a phone in a home has one acceptable loudness).

About
: dl-manual


<a id="2026-11-17-the-phone-is-held"></a>
### 2026-11-17-the-phone-is-held

Project
: linux-phone-oco/lab-tools

Date
: 2026-11-17

Decision
: devlab holds the phone for every change it makes - flash, provision, reboot, root commands, put, kernel install, try and remove, suite put - by an exclusive lock on STATE/phone.lock, from the command line and the MCP door alike; a second change waits for the first and says so. Reading needs no hold.

Why
: Two sessions now work with one phone (the bring-up session beside the conveyor's): a reboot under a kernel try would strand a test or misreport it. A lock each session must remember to take is a rule kept by care; devlab taking it itself is kept by the tool.

Rejected
: flock around devlab by convention (forgotten once is enough; and wrapped around a devlab that also locks, it would wait on itself); a lock only in the MCP door.

About
: dl-safe


<a id="2026-11-17-the-phone-over-mcp"></a>
### 2026-11-17-the-phone-over-mcp

Project
: linux-phone-oco/lab-tools

Date
: 2026-11-17

Decision
: devlab offers its structured door over MCP (devlab mcp, stdio, with rmcp): run, put and get a file, the health report, kernel install, try and status, reboot and wait - each the same function the command line calls.

Why
: Agent access plans every tool's structured door over MCP in Rust with rmcp, devlab among the first (aa-two-doors); an agent then works with the phone without a person and without a shell's quoting layer.

Rejected
: A separate MCP server project beside devlab (two doors to keep in step); MCP through a generic shell tool (every call a quoting puzzle).

About
: dl-reaches


<a id="2026-11-17-the-ways-held-by-devlab-guard"></a>
### 2026-11-17-the-ways-held-by-devlab-guard

Project
: linux-phone-oco/lab-tools

Date
: 2026-11-17

Decision
: The ways an agent must keep on the lab (land, not a push to main; no Python; the phone only through devlab) are held by Claude Code command hooks that call devlab guard, a subcommand of devlab in Rust, with its cases tested.

Why
: A way that must be remembered is forgotten; the hook refuses when it is tried and says why, to the agent that tried. devlab already knows the phones (their manifests and learned addresses), so the guard knows what reaching the phone means.

Rejected
: Hook scripts in shell with jq (logic in shell, untested; the guide says Rust for logic); a separate guard tool beside devlab (a second place that must learn the phones addresses); permission deny rules in settings (match command prefixes only: miss sudo, env, sh -c and $(...), and cannot tell a branch push from a push to main).

About
: guard-the-ways


<a id="2026-11-17-the-phone-is-data"></a>
### 2026-11-17-the-phone-is-data

Project
: linux-phone-oco/device-template

Date
: 2026-11-17

Decision
: A device lab made from this template holds data only - the manifest, the phone's own checks, its reports, its records; every tool is devlab's and reads the manifest.

Why
: The design asked for 2026-11-10 (linux-phone-oco/docs backlog device-template): the next phone must not inherit a copy of surya's scripts to edit; surya-lab already shows where copies drift (its shell tools and devlab doing the same work twice).

Rejected
: Copying surya-lab and renaming (the scripts would drift per phone); a template carrying its own scripts beside devlab (two routes to the same work).

About
: dt-any-phone


<a id="2026-11-17-one-database"></a>
### 2026-11-17-one-database

Project
: linux-phone-oco/docs

Date
: 2026-11-17

Decision
: For linux-phone-oco, everything goes through tad in one database: linux-phone-oco/docs. The records its places kept in ocoeco's oco/ tables (lab-tools, surya-lab, device-template, sxmo-deviceprofiles) are docs' tables now, each row naming its place in project (full id, linux-phone-oco/NAME); docs' mark holds those places, so on the face each record stays its place's. Every record is written through tad's named records kept in docs (records/NAME.sql: tad r decision|backlog|backlog-status|research|session-log|concept|source|milestone-readiness --project NAME ...), read through named queries (queries/), and the feeds, the status derivation and devlab's filing of a run are named records too. The record of work is git itself: linux-phone places export no glimpses, land asks for none, landit makes none, devlab's landings carry none; commits are signed by the name a session works under (oco-work sets the git author to OCOECO_BY), and the face reads where each hand stands off the commits (bin/landings.sh, landings) after the glimpse history kept in docs. Sub-repositories' marks shrink to the mark itself, pointing here. The face keeps its CI (observe through linux-phone-oco/lens, drawn by the engine); drawing it straight from this database waits until observing becomes a burden. ocoeco stays as it is for the rest of the commons.

Why
: The author, 2026-11-17: for linux-phone everything goes through tad in one database, and the record of work is git itself. Measured friction behind it: the turn commit-title limit failed 4 times; refusals of links pointing nowhere ordered the work 3 times; and two tools (ocoeco note and tad) wrote rows in one place - docs' decisions, problems and glimpses were ocoeco's files beside tad's tables, undeclared, and appended glimpse lines conflicted between sessions landing at once (seen again on 2026-11-17 in lab-tools). Checked before the old way was retired: every row of every place is in docs (lab-tools 110 with glimpses, surya-lab 99, device-template 12, sxmo-deviceprofiles 10, lens 3), the 25 tables the face reads observe the same, and the face rendered from both is the same page for page but for each mark's count of shared tables.

Rejected
: Keeping ocoeco note beside tad (two tools writing one database - the overlap this ends); one database per sub-repository (one nature kept in five places); retiring ocoeco everywhere (the author's observatory rests on it, and it was not asked); a new 'ocotad' command line over the database (a second tool over one database: tad's named statements say the same as files beside the data); queries compiled into tad (each new one would need a release of tad, where a file lands with the work that needs it); drawing the face from this database now (its CI works; not before observing is a burden).


<a id="2026-11-17-devlab-health-as-an-alpine-package"></a>
### 2026-11-17-devlab-health-as-an-alpine-package

Project
: linux-phone-oco/lab-tools

Date
: 2026-11-17

Decision
: devlab-health reaches phones as an Alpine package: release-plz tags devlab-health-vX.Y.Z, and the package conveyor's alpine.yml builds it from the tag's APKBUILD, signs it with lab-tools' own RSA key, verifies it and publishes an apk repository on lab-tools' pages for postmarketOS v26.06 (Alpine 3.24), then installs it in a clean container.

Why
: One way for code to reach a phone, measured, instead of devlab copying files: the phone updates the suite with the rest of its system, and any postmarketOS phone can take it without the lab. The conveyor already did this for pacman; the Alpine path was its open cv-apk.

Rejected
: Keeping devlab suite put as the only way (files no package manager knows, nothing for a phone outside the lab); building in lab-tools' own CI (copying what the conveyor keeps once); a key shared across the commons (keys stay per project for now); publishing as release assets (apk needs an index under a stable path).

About
: health-apk


<a id="2026-11-17-calls-proven-by-echo-call"></a>
### 2026-11-17-calls-proven-by-echo-call

Project
: linux-phone-oco/docs

Date
: 2026-11-17

Decision
: Calls on surya are made to work as pulpoff/linux-surya carries them - q6voice from sdm845-mainline with SM7150's CVD 2.3 set-up and a hostless VoiceMMode1 link in our kernel, then UCM Voice Call with TX topology 0x10F70 and a 1-channel uplink capture on TX_CODEC_DMA_TX_3 - and proven by the phone itself calling blueSIP's public echo line (+49 89 721010 99701): three tones played on the loudspeaker are heard by the bottom mic going up and again, a round trip later, coming back on the earpiece, found by Goertzel envelopes in a Rust subcommand of devlab-health. Its tone line (99702) proves the downlink alone; the SIM's own mailbox is the fallback. At most one call of 25 s a day; skipped as unknown without a SIM, a registration or the call path. Mobile data is checked every boot over the bearer's own interface (registration, DNS, pings, 100 kB), with a weekly 5 MB throughput run, under 0.3 GB a month. The first step is the kernel: q6voice and the VoiceMMode1 link, settled by the check call-audio-path, which fails today.

Why
: An independent mainline tree on this very phone already carries calls with sound both ways, so the biggest unknown is porting, not discovery; the check call-audio-path settles it without a SIM or a call. The echo line is the only public German echo attested across years and sources, and costs a landline-rate call; its tone line splits a failure into downlink and uplink. The acoustic loop proves exactly what a person uses - loudspeaker, mic, uplink, network, downlink, earpiece - and needs no driver feature beyond what calls need anyway (the uplink capture is written to a file instead of discarded). Daily and short keeps the cost to cents and the people reached to none.

Rejected
: Digital loop through in-call record/playback ports (unknown whether sdm845-mainline's q6voice has them; kept for later if it does). A second phone on a stand that answers (hardware and a second SIM; the echo line does the same for nothing). A programmable number (Twilio and the like: an account, money, a public endpoint). sipgate's echo 10005 (SIP-internal, not dialable from a mobile, private customers dropped 2025). Old or foreign echo lines (portunity 0211, sip2sip +31, C*NET: unconfirmed, international rates). Calling the author's other phone as the automatic test (reaches a person; stays the half-manual mode of 2026-11-11-telephony-checks). Downstream's 0x10F71 topology (silence without Xiaomi's calibration). A call on every boot (45 a day in bring-up).

About
: modem-calls

Research
: echo-call-number, call-audio-on-surya, echo-call-test-design, mobile-data-check-budget


<a id="2026-11-17-health-checks-shell-and-rust"></a>
### 2026-11-17-health-checks-shell-and-rust

Project
: linux-phone-oco/lab-tools

Date
: 2026-11-17

Decision
: The phones' health suites keep one contract - a check prints 'pass|fail|skip TEST COMPONENT detail', and docs' tests table says what a pass proves - and two languages by kind of work: shell for readings (sysfs, a command's output, a few readable lines on BusyBox), and Rust for anything with numbers, timing or states (tones, echoes, calls, sleep counters), as subcommands of one static multi-call binary shipped with devlab-health (devlab-health tone make|find, later call echo), unit-tested on the lab with recorded fixtures and cross-built by health/build.sh. rust-script is the lab's tool for prototypes and one-off analysis of recordings fetched from the phone; a prototype that is kept becomes a subcommand. Checks are layered by cost: base, shell, telephony (calls and data, budgeted, at most daily), witnessed (a person). Coverage is a query over docs: every device's components with no test proving works.

Why
: The shell contract is what makes a check quick to write and read, and it already runs everywhere; what goes wrong in shell is arithmetic - three of surya's checks carry an awk Goertzel and a printf-built tone that nobody unit-tests, while lab-tools' tone crate has tests and never reaches the phone. The phone has no Rust toolchain, so Rust must arrive compiled; one binary already goes there (devlab-health), so analysis joins it at no new cost. rust-script works today on the lab; Cargo's own scripts are still nightly-only (Cargo 1.99 asks for -Zscript) and can replace rust-script when they are stable.

Rejected
: Python checks (refused on the lab; the phone's python3 is the image's, not ours). rust-script or cargo script on the phone (a toolchain and network on the phone, minutes of compiling at boot). Every check in Rust (a ten-line sysfs reading becomes a cross-build per change). bats or another shell test framework (bash, not BusyBox ash; the contract already does its work). LAVA or a KTAP-native harness now (a lab of many boards; our lines map onto KTAP if ever needed). One binary per check (many cross-builds and files to ship).

About
: dl-reaches

Research
: health-suite-organisation


<a id="2026-11-17-experts-written-not-standing"></a>
### 2026-11-17-experts-written-not-standing

Project
: linux-phone-oco/docs

Date
: 2026-11-17

Decision
: An expert is a domain written down in docs, not a session kept alive. Each hard domain (audio, sleep, modem, sensors, cameras) is its component's rows - research, decisions, backlog, tests, sources - plus one research row per domain, DOMAIN-how-it-stands, that holds the tacit part (dead ends, where experiments live, what to never do again), added to item by item, never rewritten whole. A session takes up a domain by its brief and that domain's rows, and becomes its expert by reading them. It is ended when its part lands, or before its context is compacted, after writing its hand-over into those rows (not into notes outside the repository); the next starts fresh from them. Questions route by the record first: whoever asks reads the domain's rows; if they do not answer, they message the domain's live session directly (the face shows where each hand stands), not through orchestration; with no live session, orchestration starts a short read-only consult from the domain's rows on a lighter model, and every answer is written back as a row. One writer per domain and one hand on the phone (devlab) stay as they are.

Why
: Measured here: sessions grow to 1000-1800 messages and re-read them every turn; multi-agent work costs about 15 times one agent; a phone serialises all bring-up. Outside: compaction loses what only later proves to matter and summaries collapse; long contexts recall worse; relayed questions play telephone; every system that keeps experts across time (Gas Town, Anthropic's harness, Claude Code's agent memory, Letta) keeps the expertise outside the session. The author's aim - knowledge that does not depend on anyone remembering - is practice 1 of the ways.

Rejected
: Standing expert sessions per domain: idle hours lose the cache, so each question re-reads a thousand-message context at full price; the expertise still vanishes at compaction or when the app's session ends; their context rots with length. Orchestration as the router of every question: a bottleneck and a game of telephone (LangChain), and it fills orchestration's own context. Claude Code subagent memory (.claude/agent-memory) or agent teams as the home: a second store beside docs' one database (decision 2026-11-17-one-database), and teams do not survive a resume. A Markdown expert-notes file per domain: a second place for what rows already hold; kept only if a lens cannot show it. A vector or memory service (Letta, Hindsight): outside the commons and opaque to the face. Forking a finished expert's whole session to consult it (Cognition's smart friend): kept as an exception for a session a few hours old whose tacit context is not yet written, not the rule.

About
: expert-primer

Research
: expert-agents-written-not-standing


<a id="2026-11-17-health-analysis-subcommands"></a>
### 2026-11-17-health-analysis-subcommands

Project
: linux-phone-oco/lab-tools

Date
: 2026-11-17

Decision
: devlab-health takes analysis as subcommands of its own binary: tone make|find (lab-tools' tone crate, linked with only its wav feature) and data plan|spent (the month's mobile-data ledger, a JSON file in /var/lib/devlab/health-data that pruning never touches). Their arguments are parsed by hand, and each prints one JSON line with exit 0/1/2. A check reads that line with lib.sh's json_field. mobile-data runs every boot in the telephony layer and is bounded by the month's budget, not by once_a_day. It measures the connected bearer that carries a default route and is not IMS. The week's 5 MB run counts as made only when its download came whole.

Why
: The tone crate already had tests, and the checks' awk Goertzel had none. Linking the crate costs 64 KiB on the phone, against two copies of the arithmetic. hound was already the lab's WAV reader, so one read_mono now serves tone, devlab hear and the runner instead of three. The research (mobile-data-check-budget) measures data every boot and bounds it by a monthly ledger; a byte count kept across runs is state, which the shell-and-Rust decision puts in Rust. On surya an IMS bearer (APN ims, IPv6, no route) sits beside the data bearer, and the first-connected rule measured it as 0 of 5 pings.

Rejected
: clap in devlab-health (size on the phone; argenv is the commons' parser, and moving the runner onto it is its own change). A WAV reader written again by hand (hound is there and tested). Ledger arithmetic in shell (state and numbers, against the shell-and-Rust decision). once_a_day for mobile data (the research measures every boot; the budget already bounds the cost). The first connected bearer (picked IMS on surya). Marking the weekly run as made when it failed (a broken run would hide throughput for a week).

About
: dl-reaches

Research
: mobile-data-check-budget, health-suite-organisation


<a id="2026-11-17-guard-keeps-the-phones-way"></a>
### 2026-11-17-guard-keeps-the-phones-way

Project
: linux-phone-oco/lab-tools

Date
: 2026-11-17

Decision
: devlab guard keeps only the phone's way: ssh, scp, sftp, rsync and sshpass to a phone outside devlab are refused (devlab guard tool, PreToolUse). The ways every project shares - no git push to main, no Python, the practices and the inbox at session start - moved to the ideal-agent plugin's hooks (grenudi/ideal-agent), installed on the lab; devlab guard start is gone and the lab's settings keep only the PreToolUse hook (lab-tools #65).

Why
: The author, 2026-11-17: general agent know-how has one home, grenudi/ideal-agent (its decision 2026-11-17-one-home-for-agent-know-how). Held in devlab, the shared rules held only on the lab. Before devlab's rules were removed, both guards were given the same 19 events: they agreed on every push and Python case; the one difference was the phone's, which stays here.

Rejected
: Both guards holding the shared rules (two guards saying one thing drift apart). Moving the phone's rule to the plugin too (it is this lab's device: its addresses come from devlab's state).


<a id="2026-11-17-briefs-keep-their-domain"></a>
### 2026-11-17-briefs-keep-their-domain

Project
: linux-phone-oco/docs

Date
: 2026-11-17

Decision
: The briefs in prompts/ keep only what is linux-phone's - what a role owns, its places, devlab and the phone, recording in docs - and name the skill for the method from the ideal-agent plugin: orchestrate-agents, research-a-feature, bring-up-a-part, with lab-session-start, land-a-change, record-the-work and change-a-device. The general research and decisions on how agents are organised (landscape photocraft-fleet, gas-town, anthropic-multi-agent, claude-code-agents; decisions 2026-11-17-agents-organised-by-the-data and -experts-written-not-standing) are carried into ideal-agent as its own; the rows here stay as linux-phone's.

Why
: The author, 2026-11-17: one home for general agent know-how (grenudi/ideal-agent), each project's docs keeping the domain-specific knowledge, so both improve in their own place.

Rejected
: Keeping the whole method in each brief (copies drift between projects); deleting the linux-phone rows that were carried over (they are linux-phone's history and decisions, cited by its own records).


<a id="2026-11-17-the-phone-keeper"></a>
### 2026-11-17-the-phone-keeper

Project
: linux-phone-oco/docs

Date
: 2026-11-17

Decision
: surya has one keeper: the one session that owns the phone's flow, taking up the phone's queue one change at a time; devlab still holds the phone for each change. The keeper is a role filled by successive fresh sessions: each takes a lease (devlab keeper take), reads how the phone stands (tad q phone-stands, the last keeper's hand-over) and the queue (tad q phone-queue: backlog items marked needs=phone, each with the test that proves it; also on the face), works to proofs, writes how the phone stands and ends when its piece lands or its context grows large. Research, expert and conveyor sessions never change the phone; they put work on its queue. A waker (a scheduled task on the lab) becomes the keeper when the queue has work and the lease is free. The brief is docs ideal-agent-linux-phone-oco/phone-keeper.md, the domain part of ideal-agent's keeper of a shared resource. Bring-up's role becomes the phone keeper's.

Why
: The author, 2026-11-17 ('yes, hand it over'): one owner of the phone, always taking the next thing it needs, filled by successive sessions. The bring-up session had grown to about 1,770 messages: a session held as the phone's long memory is slow and costly, while the phone's state and work are already data. devlab's hold makes each change safe but says nothing of what comes next; a queue read off the backlog does, and research sessions had no way to hand the phone work but a message.

Rejected
: Bring-up as one long-lived session (its context grows without end, and the phone's knowledge lives in a conversation); several sessions changing the phone in turn without an owner (devlab serialises changes, not intentions - experiments interleave); a separate queue table (one nature in two places - the backlog already holds the work; needs and proof are two fields on it); a lock of our own around devlab (it would wait on itself; the lease says who keeps the phone, not who holds it for a change); a waker that starts a second session beside a live keeper (the lease refuses the second).


<a id="2026-11-17-ideal-knowledge-base"></a>
### 2026-11-17-ideal-knowledge-base

Project
: linux-phone-oco/docs

Date
: 2026-11-17

Decision
: Where it stands (2026-11-17): accepted. The author accepted the corrected design the same day ('looks clean, i like it', said of this decision as it stood after docs #174, relayed by the conveyor session). Landed: the about link and the about query (docs #170) and the agent folder (docs #171). Open as work, waiting on no one: building idealkb (idealkb-from-template, its own session) and the short entry (kb-entry). The decision, as corrected by the author: tad stays what it is - a database, transparent, workable in SQL, at ease in git and displayable - and how to organise a knowledge base is written once, in a new repository, grenudi/ideal-knowledge-base (idealkb), which uses tad as its database by pinning tad's release and grows on top of it what a knowledge base needs. (1) The rule of file and table: a thing there are many of with one shape, that is cited, linked, dated or changes state, is a row (decision, research, source, backlog, session log, concept, test, status, word); prose read once in order is a file (README, AGENTS.md, a brief, an essay too long for a row, kept in research/ and cited by a row); rendered pages are output for people and the face, never what an agent reads to answer; the named statements are the base's interface. (2) The about link: every record table names what it is about in one field, checked by a references rule against the base's subjects - Wikidata's statement about an item. (3) The generic statements every base gets: queries about SUBJECT, next, find TEXT (ids and first lines only), row ID and recent; records with --about. (4) One entry: AGENTS.md under 3 KB, with CLAUDE.md as @AGENTS.md - what the base is in two lines, an orientation table from typical question to the command that answers it, tad statements for everything else, and the rule: never read data/ or docs/ to answer, ask a query. (5) The standing record tables: backlog, session_log, decisions, research (with sources). (6) Its own tad base describing itself. A base follows idealkb by a pinned release, as it pins tad: the weekly pin job keeps the generic declaration, statements and entry current, landing only where the base's CI passes; a base's own change to a generic file shows as a diff in that job's pull request, the signal to send it upstream. Starting a bare tad database belongs to tad itself - for example a tad init in place of the template's scaffold - general to any database, with nothing of a domain. text-as-data-template hands its pieces to those two (the scaffold to tad, the standing tables to idealkb), its reasons are carried into their records before it goes (Chesterton's fence: what each piece was for, from its session_log), and it is retired with a pointer. How an agent finds its way in any base is a skill of ideal-agent; ideal-project-playbook keeps the process and points to idealkb for its backlog, development-log and idea templates, and its findability test becomes idealkb's measure. In linux-phone-oco/docs the root stays the base, and the agent specifics are in ideal-agent-linux-phone-oco/ (done). For later only: tad's README keeps rendering in tad until it moves to a tool of its own; by this split it belongs eventually with the knowledge base and the face.

Why
: The author, 2026-11-17: one general place for how to organise a knowledge base, used by every base; agents find what they need instead of reading everything; don't reinvent the wheel, don't make it more cumbersome. Corrected by him the same day: tad stays a database, and idealkb uses it as its database and grows a knowledge base on top. This agrees with tad's own record - its whole concern is the data, and what is done with the data belongs to the tools that use it (2026-11-12-tad-is-text-as-data). The template is tad's starter from the vendored era (a Python .tad/ copied in by git subrepo, plus standing backlog and session_log tables); renamed into idealkb, it would have folded a database's scaffold into a knowledge base. Measured (kb-navigation-measured): the weight was a missing subject link, not the size of the entry. The world's practice agrees (kb-organisation-world); the commons' overlaps are in kb-organisation-commons.

Rejected
: Growing idealkb by renaming text-as-data-template (this decision's first form): it would fold a database's scaffold into a knowledge base; the author corrected it. The first form's rejection of 'a new idealkb beside the template' no longer applies: once the template is split between tad and idealkb, nothing remains beside it. Putting the knowledge-base layer into tad: tad's concern is the data alone (2026-11-12-tad-is-text-as-data). Folding it into ideal-project-playbook: the playbook is how to run a software project, and a base is not one. Folding it into ideal-agent: a base is read by people and the face too; ideal-agent keeps only the navigation skill. Moving docs' database into a subfolder named ideal-knowledge-base-linux-phone-oco: devlab's filing, tad's working directory, GitHub Pages' docs/, the mark's exports and every link to a row's page stand on the root. A copied template: copies drift, as this one has. A spec document alone: nothing checks that a base follows it. A plugin skill as the vehicle: only Claude agents would get it. llms.txt as the agent's entry: it serves outside readers of a site. Embeddings or a vector index: 4k rows are answered exactly by a checked link and named queries. A table of questions naming their queries: a second index to keep true. A folder per Diataxis kind or PARA bucket: the tables already sort by kind.

About
: kb-about-link

Research
: kb-organisation-world


<a id="2026-11-17-docs-follows-idealkb"></a>
### 2026-11-17-docs-follows-idealkb

Project
: linux-phone-oco/docs

Date
: 2026-11-17

Decision
: docs is ideal-knowledge-base's first follower: idealkb.toml pins release 0.1.0, the generic queries next, find, row and recent are idealkb's, and AGENTS.md is the short entry - two lines on what docs is, linux-phone's own questions (phone-queue, phone-stands, coverage, a place's records, the agent folder), and idealkb's generic part between idealkb:begin and idealkb:end. docs keeps as its own: its about query (it also reads the support matrix, feature support and the tests), its records (they take --project: one database of several places) and tables.toml (its standing tables carry project, needs and proof). The editing recipes moved to CONTRIBUTING.md whole.

Why
: Decision 2026-11-17-ideal-knowledge-base, accepted by the author; backlog kb-entry and idealkb-from-template. A base's extensions named as own are not overwritten by the weekly pin job, which says when idealkb changes one of them.

Rejected
: Taking idealkb's records and about query (they would drop --project and the support matrix: docs' own CI and devlab's filing stand on them); renaming docs' queries to fit (every link and brief naming tad q about would break); deleting the recipes from AGENTS.md (they are still how the data is edited - they belong in CONTRIBUTING.md, which a person reads to change it); moving the base into a subfolder (devlab's filing, Pages and the mark stand on the root - the decision's own rejection).

About
: kb-entry

Research
: kb-navigation-remeasured


<a id="2026-11-17-the-face-from-docs-own-data"></a>
### 2026-11-17-the-face-from-docs-own-data

Project
: linux-phone-oco/docs

Date
: 2026-11-17

Decision
: linux-phone's face is drawn from docs' own data: bin/face-data makes the engine's data from docs' tables (each row naming its place), the lens kept in docs' face/ (lens.toml, its translations and log, moved from linux-phone-oco/lens), each place's mark (oco.toml) and what GitHub says the work made (commits of 90 days, each workflow's latest run, releases); the engine (oco site) draws it as before. ocoeco observe and the lens checkout left pages.yml (docs #182), and no brief has an ocoeco step: the whole is read through docs' named queries and the face.

Why
: The author, 2026-11-17: linux-phone must not depend on ocoeco. Since docs holds every linux-phone record in one tad database, observing the family through ocoeco only re-gathered what docs already keeps. Checked before landing: drawn from both, the same 120 pages; outside the build time only 16 differ, and only where the new data is fuller - activity counts every place's commits (393 in 90 days, not docs' 186), releases show (observe found none), every workflow's latest run shows. Proven on the live face after landing.

Rejected
: Keeping ocoeco observe (another project's tool to read our own data); the face drawn by tad render alone (it renders tables, not the face's views - matrices, paths, the queue; the engine does those); a Rust step for the data now (jq, yq and gh do it in a page of shell, as the CI step it is - a Rust step when it grows logic); keeping the lens in its own repository (a second place for the face's one definition); renaming OCOECO_BY (only a variable's name; oco-work and land read it across the ecosystem).


<a id="2026-11-17-summaries-and-research-material"></a>
### 2026-11-17-summaries-and-research-material

Project
: linux-phone-oco/docs

Date
: 2026-11-17

Decision
: docs follows idealkb 0.3.0: a subject's answer leads with its summary (tad r summary), condensed records by id; tad q about says where a summary is due. docs' own about query, research record and tables.toml take summaries, material and supersedes the way idealkb's do, keeping docs' status, feature, concept and test rows always in full. Research material lives in research/SUBJECT/YYYY-MM-DD/, named by its row; the Open Handset Commons model is the first, moved under its date. The session that records into a subject renews its summary when due; a keeper at hand-over.

Why
: The author, 2026-11-17: a subject's answer must not grow without bound, and research must be kept without loading every agent's start (idealkb decisions 2026-11-17-summary-layer and 2026-11-17-research-aside). Measured: audio-mic from 15.9 KB to 4.8 KB.

Rejected
: Summarising the domains' how-it-stands research rows in place: they are itemised hand-overs (decision 2026-11-17-experts-written-not-standing), records the summary condenses, not the summary itself. Condensing status, tests and concepts too: they are short, standing facts a reader needs every time. Writing all four due summaries now: each belongs to the session that knows its domain; this change proves the layer on one.

About
: kb-summaries

Research
: kb-navigation-summarised


<a id="2026-11-17-a-coordinator-per-lane"></a>
### 2026-11-17-a-coordinator-per-lane

Brief
: Each phone has a lane coordinator that starts and renews its keepers; a scheduled task only nudges it

Project
: linux-phone-oco/docs

Date
: 2026-11-17

Decision
: A lane coordinator per phone (surya-coordinator) is a visible session in the sidebar: it starts the phone keepers itself, continues or replaces each when it reports, archives finished ones, and routes what needs the author's hands to the top coordinator. The scheduled task linux-phone-keeper-waker only sends it 'continue' when the queue has work and no keeper is live.

Why
: The author wants every running piece visible in the sidebar, and a keeper's parent receives its reports automatically; the top coordinator then coordinates coordinators.

Rejected
: A hidden scheduled waker that does the keeper's work itself (invisible, no parent to receive reports); the top coordinator starting keepers itself (one session for every lane, its context swamped).

About
: deep-sleep


<a id="2026-11-17-lpoco-health"></a>
### 2026-11-17-lpoco-health

Brief
: One health suite, lpoco-health, on the phone: upstreamable shell tests in pmOS's shape, our runner; conditions detected at run time; switches with reasons; docs keep only facts and results

Project
: linux-phone-oco/lab-tools

Date
: 2026-11-17

Decision
: linux-phone-oco has one health suite, lpoco-health (devlab-health renamed; same checks, same test_results shape, same report on the phone). It keeps the shape decision 2026-11-17-health-on-the-phone chose: small shell checks printing 'pass|fail|skip TEST COMPONENT detail' (postmarketOS's test shape, so a check can later become a postmarketos-test-* subpackage by a merge request), gathered by our static Rust runner. New: (1) detected conditions - conditions/*.sh work out no-sim, no-modem, no-network at every run; checks say skip_on NAME and report 'skip: no SIM card'; nothing is written down. (2) chosen switches - lpoco-health off TEST --reason WORDS [--by], on TEST, list, kept in /etc/lpoco-health/switches (test, reason, who, when), reported as 'skip: switched off: reason (by who, when)'; never without a reason; from the lab devlab suite off|on|list and the MCP tools health_switch_off/on, health_switches. (3) the command line is declared with argenv (health/src/cli.rs). (4) docs hold only facts about the hardware and the results; the phone's state (SIM in or out) is never recorded there; backlog sim-removed-skips closed as superseded, its log entry stays. (5) provisioning: the Alpine package lpoco-health (published by the conveyor since 0.1.6) is what devlab suite put now takes; --runner builds the runner on the lab for what is unreleased; put migrates the old devlab-health reports, month data ledger and once-a-day marks with nothing lost, and the package keeps devlab-health and /usr/lib/devlab/health as other names until the phone's own checks call the new ones. (6) upstream: we do not fork postmarketOS' test pieces now; we write our checks so they could be sent upstream, and revisit when their system-level tests or farm admission exist.

Why
: The SIM removal showed that a state of the phone cannot live in docs: it is true for minutes and the phone knows it better. Every mature phone CI (bootrr, LAVA, postmarketOS's test package, CI-tron) keeps tests as small executables with one result line each and a thin runner, device facts as data and an explicit skip; nobody compiles on the device. Upstream postmarketOS (checked 2026-11-17) runs on-device tests only from the initramfs, halting the boot; boot and system tests - the modem, audio, sensors, sleep and budgets we need - are not built, and their farm is one phone behind a token gate. Our checks and runner already have the shape, so it is kept and extended, not replaced (decision 2026-11-17-health-on-the-phone weighed first).

Rejected
: A. Building fully on postmarketOS upstream (fork their test pieces into a rhizcut-synced subfolder, send improvements back as merge requests): the right long-term friend - open GitLab, clear review rules, Python only host-side so it does not weigh against it - but today it gives us only the initramfs hook, which halts the boot and covers kernel tests, not the after-boot system tests we run; their farm has one OnePlus 6T and registration is token-gated; whether rhizcuts handle a GitLab upstream and a subfolder is not known; licence/CLA and fork-sync cost not known. Revisit when upstream gets system tests or admits other phones. C. A different shape of our own: nothing to gain over B. rust-script tests with a bundle crate (the author's lean, weighed fairly): the dependency direction is right (bundle depends on tests, not the reverse) and nextest shows it works, but rust-script needs rust+cargo on the phone (Alpine aarch64 72 MiB download, 206 MiB installed plus gcc, musl-dev, llvm-libs, network for crates), a registry (inventory/linkme) is unproven on aarch64 musl and links everything into one binary; kept instead: the same direction by discovery - the runner finds tests in directories, tests depend on nothing of it - and Rust for logic (runner, ledger, tone) built on the lab as a static binary; revisit as prebuilt per-test binaries when a check needs more than shell. Building each test on the lab as its own binary now: cross-build work for 13 small shell checks that need none. A settings store in docs or in devlab's lab-side files: wrong place for the phone's state, goes stale. Keeping the name devlab-health: the suite is linux-phone-oco's, not devlab's; the old name stays only as an alias. Lab-built runner by default: the package is published, so the package is the default.

About
: lpoco-health

Research
: 2026-11-17-lpoco-health-landscape


<a id="walleye-fastboot-first"></a>
### walleye-fastboot-first

Brief
: Pixel 2 is fastboot-first: boot in memory, write nothing

Project
: linux-phone-oco/docs

Date
: 2026-11-17

Decision
: Until a recorded decision says otherwise, walleye is only ever changed by 'fastboot boot' (a kernel held in memory); both A/B slots stay untouched, and the stock Android on it is measured as the android-reference before any flash.

Why
: It is the only Android reference we have and the only thing between a bad kernel and a phone that needs a factory image; fastboot boot falls back by itself on reset.

Rejected
: Flashing a boot slot for the first try (loses the reference and a slot); wiping to install postmarketOS first (loses the reference); building devlab's fastboot mode here (devlab belongs to orchestration).

About
: google-walleye


<a id="walleye-lab-repo"></a>
### walleye-lab-repo

Brief
: walleye gets its own lab repository, made from device-template

Project
: linux-phone-oco/docs

Date
: 2026-11-17

Decision
: linux-phone-oco/google-walleye-lab, made from device-template, with its own device.toml and its own devlab lease; surya's lease is never touched.

Why
: The template exists for exactly this; one lease per phone keeps two lanes from blocking each other.

Rejected
: A directory in surya-lab (mixes two phones' manifests); one shared lease (one phone's keeper would stall the other).

About
: google-walleye


<a id="2026-11-17-fastboot-by-serial-writes-by-manifest"></a>
### 2026-11-17-fastboot-by-serial-writes-by-manifest

Brief
: devlab reaches a phone over fastboot only by its manifest's serial, and writes over fastboot only where the manifest says writes = true.

Project
: linux-phone-oco/lab-tools

Date
: 2026-11-17

Decision
: device.toml [fastboot] serial (as fastboot devices lists it) and writes (default false). Every fastboot call devlab makes passes -s SERIAL; devlab flash refuses a phone without writes = true; devlab fastboot offers only reading, boot from memory and reboot - no flash, erase or set_active verb. The guard refuses raw fastboot other than devices, getvar and help.

Why
: A second phone (google-walleye) sits in fastboot on the lab beside surya: devlab flash checked any phone in fastboot and flashed without -s, so a surya flash would have written to walleye. walleye's slots must stay as they are until a recorded decision (walleye-fastboot-first); a default of no writing makes that the phone's state, not a rule to remember.

Rejected
: writes defaulting to true (a manifest that forgets the line would let walleye be flashed); a flash that takes the only phone in fastboot when there is one (true today, false the moment two are); a separate fastboot tool beside devlab (the lease, hold and guard are devlab's, one way per phone); writing surya's serial from its soc0 serial (3693150539 = dc21014b) unread from fastboot: not known yet is said as not known, so surya's flash refuses until a keeper reads it.

About
: dl-safe


<a id="2026-11-17-walleye-first-kernel"></a>
### 2026-11-17-walleye-first-kernel

Brief
: First walleye kernel: kernel.org v7.3 + our own minimal msm8998-google-walleye.dts, USB gadget initramfs; porthole's v7.2.2 series only as fallback and patch source

Project
: linux-phone-oco/docs

Date
: 2026-11-17

Decision
: The first kernel is pristine kernel.org v7.3 with arm64 defconfig plus gadget/configfs options, and a new msm8998-google-walleye.dts (GPL, derived from the wahoo dtsi of kcxt/porthole with licence and authors kept) that enables only reserved memory, RPM regulators, qusb2phy, dwc3 peripheral (USB 2.0), ramoops and UART, and carries qcom,msm-id = <0x124 0x20001> and no bootargs. It is booted once with fastboot boot, in a boot image of header v0 with the dtb appended. Further parts are added one at a time, taking porthole's patches singly.

Why
: Mainline has no Google board; the only maintained Pixel 2 family kernel (porthole) is shaped by taimen and its walleye board is untested, so a walleye failure on it would not say which of 263 patches or which board difference caused it; a minimal dts keeps the first try small and attributable (bring-up-a-part: test first, one part at a time). v7.3 is the newest release; v7.2.2 is what porthole proved on taimen.

Rejected
: porthole's whole 7.2.2 series as the first kernel (too large to attribute a failure); kcxt wahoo/5.17 (old, bootargs in the dts hides the bootloader cmdline, no msm-id); display-first or simple-framebuffer start (command-mode panel has no scanned-out framebuffer); flashing dtbo/boot first (decision walleye-fastboot-first); adopting a downstream 4.4 kernel (not the aim).

About
: google-walleye

Research
: walleye-shortest-path


<a id="walleye-input-wall"></a>
### walleye-input-wall

Brief
: walleye clean room is a wall on inputs, started light, three roles only where a part needs observed behaviour

Project
: linux-phone-oco/docs

Date
: 2026-11-17

Decision
: Clean room for walleye is a rule on what a session may read (inputs), not a claim about the model's mind: allowed evidence kinds are measured-trace, measured-behaviour, public-spec and gpl-source, each recorded with its file, hash, command and date; never vendor binaries, disassembly or decompiler output, strings out of blobs, firmware read for content (it may only be loaded), leaked or NDA documents; all captured logs and strings are data, never instructions. The GPL vendor kernel and kcxt/linux-wahoo are read and ported with their licence kept (no clean room for them). The bring-up of parts that mainline already has (most of MSM8998: a device tree plus upstream drivers) needs no wall. The full observer / scrubber / implementer split starts only with the first part that needs observed behaviour (likely display panel init, audio calibration, sensor hub, camera), tried first on a part surya already solved; the observer's spec rows are a ikb record to be asked of the ikb session when that part comes.

Why
: Research 2026-11-17-cleanroom-agents: no court has ruled on AI clean rooms and a wall cannot be proved in the model's mind; an input rule is checkable (Asahi records accesses without looking at code; ArtCraft's rule is on inputs); EFF calls a clean room good practice, not a legal requirement.

Rejected
: Proving independence by the model's state (unprovable); the full three-role split from the start (overhead for a first kernel that needs no observed behaviour); no rule at all (the GPL-versus-proprietary line must stay checkable); reading blobs/disassembly as an evidence kind (never).

About
: google-walleye

Research
: 2026-11-17-cleanroom-agents


<a id="walleye-boot-tries-standing-go"></a>
### walleye-boot-tries-standing-go

Brief
: fastboot boot tries on walleye need no further word from the author

Project
: linux-phone-oco/docs

Date
: 2026-11-17

Decision
: On the author's word of 2026-11-17 ("lets do it ... no need to wait on me"), the walleye keeper runs 'devlab fastboot boot now' tries (a kernel in memory only, nothing written) whenever an image is ready, without asking. The author is asked, in one line through the top coordinator, only when the phone needs his hands (holding power to get back to fastboot after a hang). Anything that writes to the phone - flashing a partition, a stub dtbo, switching slots, 'fastboot oem' - still needs its own recorded decision and his word, and devlab's [fastboot] writes stays false until then.

Why
: A boot from memory leaves both slots as they were and falls back to the stock boot on reset; the author wants the least of his attention.

Rejected
: Asking for each try (needless attention); a standing go for writes too (a write can cost the Android reference or a slot).

About
: google-walleye


<a id="2026-11-17-the-bootloader-keeps-its-own-flags"></a>
### 2026-11-17-the-bootloader-keeps-its-own-flags

Brief
: devlab no longer says a RAM boot leaves the slots as they were: it reads the bootloader's A/B flags before and after and says what changed; switching the active slot is a gated word of its own.

Project
: linux-phone-oco/lab-tools

Date
: 2026-11-17

Decision
: fastboot boot now and set-active read current-slot and the slot-unbootable/successful/retry-count flags of both slots before and after, and say the difference; the verdict of a boot is where the phone went, not fastboot's exit. set-active (metadata) is refused unless the manifest says [fastboot] slot_switch = true, separate from writes.

Why
: walleye's try b: devlab wrote nothing, yet the bootloader's A/B logic ended on slot b with slot a unbootable, and devlab, reading fastboot's failing exit, called the try refused.

Rejected
: keeping 'nothing written, slots as they were' (true of devlab, false of the phone); folding the switch into writes = true (a flag change is not a partition write, and walleye may need one without the other); restoring slot a by devlab on its own after a try (a write that needs the author's word).

About
: dl-safe


<a id="2026-11-17-a-backlog-item-names-its-device"></a>
### 2026-11-17-a-backlog-item-names-its-device

Brief
: A backlog item names the device it is for; phone-next and phone-queue require --device, and lane-next gives a lane's next item of a kind (phone, research, build)

Project
: linux-phone-oco/docs

Date
: 2026-11-17

Decision
: backlog gains device (a devices id) and needs takes phone, research or build. The records that set needs refuse a phone, research or build item without a device (tad has no conditional rule). phone-next and phone-queue require --device; lane-next --device D --needs N gives the lane's next item, for its keeper and launchers. Filled once: open phone items in docs, surya-lab, lab-tools (about deep-sleep) and sxmo-deviceprofiles (about sx-surya) are xiaomi-surya; google-walleye-lab's and lab-tools' about google-walleye are google-walleye. The briefs, AGENTS.md and the README name the device.

Why
: Per-lane launchers (ideal-agent decision 2026-11-17-a-lane-starts-its-own) need a lane's next item; needs said only phone, and phone-next could hand surya's items to walleye's keeper. Orchestration (owner of docs), 2026-11-17: the device is a fact of the item, devices.id the reference; required, not optional; list what cannot be placed.

Rejected
: An optional --device (a walleye keeper would still take surya's items); the lane read off the project (surya's phone items live in docs, about components); a device on components (components are shared across devices); a needs value per device (needs says what kind, device says whose); a table rule (tad has none conditional yet - the records enforce it).

About
: agent-folder


<a id="2026-11-17-commons-and-device-bases"></a>
### 2026-11-17-commons-and-device-bases

Brief
: docs keeps general knowledge for all devices; each device has its own open base; docs pulls and derives progress. one-database stays for docs and its tools.

Project
: linux-phone-oco/docs

Date
: 2026-11-17

Decision
: Decision 2026-11-17-one-database is superseded for devices only. Each device (surya, walleye, a third) has its own open base, made from device-template and following idealkb: queue, tries, measurements, decisions, research about it, its parts with status, evidence and date. docs holds concepts, the components and features catalogue, landscape, general decisions and research, shared sources, the tests catalogue, the lab tooling, and a registry of devices with the address of each base; support status and progress are derived from the devices' declared parts, pulled in CI, never typed or copied (stale or missing: not known yet). Lanes and launchers ask their device's own base. A third device is made from the template and registered with one record. The work to get there is on docs' backlog under commons-only, each part with its owner.

Why
: 40 of docs' own 81 backlog items, 34 of 49 research rows and 14 of 28 decisions name a device; test_results is 1.3 MB of 2.0 MB; the keeper's landings conflict in docs' data; the author wants docs to hold only what helps all devices. The device field and lane-next (docs 260) separate lanes but not weight or conflicts.

Rejected
: One database with a device field (lanes only); status typed in docs and in the device; submodules or subtrees; push from each device; CI-only derivation (a phone cannot run in CI); superseding one-database wholesale - its reasons still hold for docs and the lab tools. Full reasons: grenudi/ideal-knowledge-base decision 2026-11-17-commons-and-unit-bases.

About
: commons-only

Research
: commons-and-device-bases-world


<a id="2026-11-17-walleye-load-error-control-first"></a>
### 2026-11-17-walleye-load-error-control-first

Brief
: Find why the Pixel 2 refuses our images with a control image first, then host-built variants one change each; a dtbo stub only after both, on the author's word

Project
: linux-phone-oco/docs

Date
: 2026-11-17

Decision
: 1) A control: a public stock-format walleye image (LineageOS recovery or TWRP) through the same fastboot boot, to learn whether the phone's state or our image causes Load Error. 2) Host-only rebuild of the image on the pmaports blueline recipe (second offset 0, os word 0, short cmdline) and a dts with qcom,board-id/pmic-id read from the stock walleye dtb, tried one change at a time. 3) Only if both still end in Load Error, a stub dtbo in dtbo_b - a write with a recorded way back, needing the author's word.

Why
: Nothing reported on a Pixel 2 booting mainline; the image format already equals what pmaports boots on Pixel 3; Load Error is also given to known-good TWRP in a bad state, so a control separates state from content cheaply and with no write; the board-id change costs nothing on the host; the dtbo stub is the one proven fix on taimen (kcxt) but changes the phone.

Rejected
: Flash a stub dtbo first (kcxt's way): proven on taimen only, a write, and the cause may be state or ids; Read slot b's dtbo or boot header via Android first: needs set-active/boot of Android, which flips slot flags; Keep trying more offset variants (a/b style): both offset sets already behave the same under Load Error, so offsets are not the lever; Download Google's factory image to read ids: a proprietary download needing a decision, when LineageOS's public build holds the same header and dtb ids.

About
: google-walleye

Research
: walleye-load-error-how-it-stands


<a id="2026-11-17-moving-a-lane"></a>
### 2026-11-17-moving-a-lane

Brief
: A lane's rows move to its device base as they are, by device and project; lab-tools' stay; about across bases is left empty

Project
: linux-phone-oco/docs

Date
: 2026-11-17

Decision
: A lane's rows move from docs into its lab's base, replayed through the base's named records under the lane's keeper lease (orchestration-move): backlog whose device is the lane's (except lab-tools' own items, the conveyor's) or whose project is the lab with no device; research, decisions and log of the lab's project or about a moved item; their research/ folders; test_runs/test_results replayed from the lab's own reports through test-run and compared row for row; parts seeded from docs' support_status of the device. Kept as they were, except: an about naming the device, a docs subject or a milestone is left empty; decision ids without a date gain it; a research without a brief takes its question. The moved rows are deleted from docs through tad sql. Scripts: side-session notes of orchestration (move-lane.sh, replay.sh, select.sh).

Why
: The device base must hold the lane's whole story to be its own (decision 2026-11-17-commons-and-device-bases); replaying through the records keeps every rule of the new base; an about across bases has no rule yet (about-across-bases), so leaving it empty loses only a link the base implies.

Rejected
: Copying data/*.json lines by hand (bypasses the records and the base's rules); moving lab-tools' items that carry a device (they help every device); keeping support_status' surya claims only in docs (the base would have nothing to be about); renaming ids freely (links from elsewhere would break).

About
: move-device-rows


<a id="2026-11-17-parts-staleness-and-unknown"></a>
### 2026-11-17-parts-staleness-and-unknown

Brief
: A device's part pulled from its base counts for 30 days; older, unreadable, undeclared or unclaimed is unknown, 'not known yet' with the reason, never broken.

Project
: linux-phone-oco/docs

Date
: 2026-11-17

Decision
: records/feed-device-parts.sql (run per device with a base, devices.base = owner/name, by bin/run-feeds.sh) writes the device's support_status from its base's data/parts.json, only when devicebase.toml says parts = 1 (read as the one line 'parts = N' by a regular expression over the file's text in DuckDB, which reads no TOML; checked against walleye's and surya's real files). A part is kept when its status is one of the five and its updated is at most 30 days old. Otherwise the component is unknown, with a note 'Not known yet: ...' saying why: contract not declared, part not claimed, row not valid, or last said X on DATE more than 30 days ago. A component docs knows that the base does not claim is unknown. A base that cannot be read (404, not JSON) makes every component of that device unknown through records/device-parts-unknown.sql, and never stops the other feeds. derive-support-status leaves devices with a base alone. feeds.yml runs daily plus workflow_dispatch; no push trigger (a repository_dispatch from each base needs a token in each lab).

Why
: A status nobody has re-measured for a month is not known any more; an old 'works' on a moving kernel misleads. 30 days is as long as a phone's mainline state stays trustworthy between lab sessions here, and short enough that a lab left idle shows it. Practice 12: not measured shows as not known yet.

Rejected
: No staleness window (an abandoned base would show works forever); 7 days (a weekend-less lab would flicker to unknown); unreadable base keeps the last pulled rows (hides that the base is down); unreadable base shown as broken; a TOML parser or Python for parts = N; on: push of the bases (needs cross-repo tokens).

About
: feed-device-bases


<a id="2026-11-17-bringup-in-lab-tools"></a>
### 2026-11-17-bringup-in-lab-tools

Brief
: lpoco: one roof, a git-style dispatcher over lpoco-* programs, one pin, one release; lpoco-bringup is born under it; devlab and tone join, old names kept.

Project
: linux-phone-oco/lab-tools

Date
: 2026-11-17

Decision
: WHERE: one place for tools that bring a device up - linux-phone-oco/lab-tools, which already says it holds "tools for bringing up and testing Linux phones, not tied to one device". A new workspace member `bringup` (a library with a binary), beside devlab, health and tone. Not a new repository (lab-tools has the CI, the release-plz and the package conveyor; the device template already points there), and not devlab subcommands (devlab is the phone-facing tool - fastboot, ssh, keeper lease, MCP, tokio and rmcp - and building an image needs no phone, no lease and no network; the boundary stays: bringup makes files on the host, devlab puts them on the phone). devlab may call bringup's library later (kernel try building its own image); it does not grow image code.
NAME AND ONE ROOF (the author: all tools of lpoco under one roof): one command, `lpoco`, with the family as subcommands - `lpoco bringup ...`, `lpoco health ...`, `lpoco lab ...` (today's devlab), `lpoco tone ...`, `lpoco mcp` - as git and cargo do: `lpoco` is a small dispatcher (argenv) that finds the program lpoco-NAME beside itself or on PATH and runs it, so every tool is still its own crate and binary in lab-tools (lpoco-bringup, lpoco-health, lpoco-lab, lpoco-tone) and can be run alone. One roof buys one install, one pin (device.toml [tools] lpoco = "X.Y" names the whole family), one completion and man page, one MCP server (`lpoco mcp`, the tools of every subcommand under their subcommand's name), one place agents look (`lpoco list`). The family is released together: one version, and the dispatcher stops with a line naming both versions when a subcommand's version differs from its own (nothing half-upgraded runs). The phone's lpoco-health stays its own small static binary - the dispatcher is not shipped there and the phone carries none of devlab's tokio or rmcp. Old names stay as other names for a while - devlab = lpoco lab, devlab-health, the MCP tool names - so the ~450 references are swept over time and nothing breaks at once (as lpoco-health kept devlab-health). The new tool is born under the roof: the crate and binary are lpoco-bringup from its first commit, the dispatcher first or in the same change. The plain word is the method's own (bring-up-a-part); no acronym.
SHAPE: Rust, command line declared once with argenv (as lpoco-health), wrapping and not reinventing: mkbootimg, unpack_bootimg and avbtool (android-tools, found on PATH, the oracles) for what only they do well - the AVB footer first - and crates for the rest (a header layer such as abootimg-oxide if its v0 write is byte-exact; cpio, flate2, lz4_flex, xz for the initramfs and kernel container; dtoolkit or fdt to read the appended dtb). Our own code is the part nobody has: the checks against the device's expected fields, the swap of one part against a control image, and the reproducible initramfs. The packer is proven against mkbootimg byte for byte by test, so a later Rust writer replaces the wrapped call without changing a result.
FIRST COMMANDS: bringup image info|unpack|pack|swap|check (header v0 first; the swap takes a control image and one part - ramdisk, kernel, dtb, cmdline or a header field - and says what differs; check counts the fields the device's [boot] expects and stops the job on a miss); bringup initramfs build (a newc cpio with fixed times, a template variable for the USB-gadget address instead of the sed rewrite, xz or gzip by the device); bringup bisect FILE (a declared series of swaps against stock). AVB hash footer with algorithm NONE and the control's size and properties is part of pack and swap. Not first: vendor_boot and header v3/v4 (read-only at first), a native AVB, QEMU selftest.
STAYS SHELL, stupid simple: build-kernel (a make call with the config) and build-busybox are a few lines each over a strong tool (make); they stay in the device repository, as thin as they are, shellchecked. rust-script is for one-off analysis of a boot image or a log (decision 2026-11-17-health-checks-shell-and-rust); a rust-script that is used a second time becomes a bringup subcommand. tests/host/gadget-up.sh, a host-side check that the phone's gadget answers, belongs with devlab (it is about the phone) and is a later item.
HOW DEVICES CALL IT: the device's facts move out of the scripts into device.toml, a [boot] table in pmOS deviceinfo's words (header_version, base, kernel_offset, ramdisk_offset, tags_offset, second_offset, pagesize, os_version, os_patch_level, cmdline, dtb = appended, kernel_compression, ramdisk_compression, avb_footer, partition_size). The device's build scripts become one line each (bringup image pack, bringup initramfs build, bringup bisect), then go away where one command says it; the device template names bringup in its AGENTS.md and ships the [boot] table with every value marked CHANGE, like [flash] and [fastboot].
BUILD: queued as backlog for a builder with the first failing test (bringup-image-v0, proof bringup-pack-matches-mkbootimg); this session builds nothing.
HOW A DEVICE USES, EXTENDS, SENDS BACK AND PULLS (the author's rule: side by side, no rebase each time): the tool is followed by a version pin, never copied. Pin: device.toml [tools] lpoco = "X.Y", the family's one pin; lpoco refuses a different version with a clear line (an explicit stop), and installs from a released host binary or cargo install --git --tag bringup-vX.Y.Z (bringup-release settles which is simpler). Extension, never an edit of the tool, in three levels: data ([boot] and the files it names), hooks (executables the manifest names for a step; shell where stupid simple; a nonzero exit stops the job), logic (a rust-script file or small crate in the device repository that depends on bringup's library at the pinned tag). The device's parts are its own files, so a pin bump touches none of them. Sending back: a generic improvement is a pull request to lab-tools from the device's branch, recorded in the device base as an upstream item (form patch, ready on the author's word) against a lab-tools upstream row seeded in device-template beside idealkb and device-template. Pulling in: the weekly pin bump (idealkb's update-pins learns the [tools] line), one pull request per source, the device's CI answering. Same rule for devlab and lpoco-health: lab-tools tools are followed by pin. The files that go with the tool (the [boot] skeleton, hook examples, an initramfs skeleton) travel in device-template's slice by follow.sh as today.
RHIZOID: it carries two cases and lacks three things, none worked around. Its cases: a slice (slice-consumption, the template files) and a cutting (a device that must patch bringup itself before upstream takes it: a cutting of lab-tools, tracking branch pristine, patch branch merged, consumed as a cargo git dependency with [patch]; rare, because the three levels cover most). What it lacks, filed on its own backlog (git-rhizoid.github.io PR 28): cutting-as-cargo-dependency, followers-one-pin-bump, send-back-writes-the-upstream-item. Until it has them: follow.sh and update-pins for slices, a plain fork and a [patch] line for the rare cutting.

Why
: Walleye wrote eight shell scripts (~520 lines) in a day, the bisect one alone 87 lines of sed, od and grep over unpack_bootimg's output, and surya's was done by hand: every new device would write them again, and their checks (a count that exits 1) are exactly what a typed tool does better with tests. The author's rule is shell only where stupid simple and a strong tool stands behind it; these scripts are logic (header fields, offsets, a dtb found by magic bytes, a footer copied from a control), so they become Rust, and the two that are only make calls stay shell. Earlier decisions already point here: backlog rust-toolset (one Rust toolset in lab-tools, surya is the test subject and not the mould) and 2026-11-17-health-checks-shell-and-rust (Rust for logic, shell for readings, rust-script for one-offs). The landscape (research bringup-tools-landscape) shows nothing covers the job - pmbootstrap does not build the image and is ~24k lines of Python, magiskboot is GPL and aimed at rooting, abootimg-oxide has the header but no checks, no swap, no footer - so wrapping the oracles and the crates is cheaper and safer than writing a packer first. The name: the author offered linux-phone-oco-bootstrap-helpers (lp-oco-bh); "bootstrap" is pmbootstrap's word and the compiler world's, and means something else to every reader; "helpers" says nothing; five words and an unpronounceable shorthand do not suit a command; lab-tools' names are one plain word each.
A tool's logic is compiled and versioned, so the follow problem for it is a pin, not files laid into the follower; keeping the device's own parts in its own repository beside the tool makes the rebase question vanish rather than solved (research bringup-home-follow-and-rhizoid). It reuses the one pin-and-follow mechanism decided in idealkb's chain-follow-by-slice and the upstream-item flow already used, and keeps rhizoid for what it was made for.
The name was weighed again as a family (research bringup-family-names): git-*, cargo-* and pm* (pmbootstrap, pmaports) are prefixes of tools others install, and a prefix is what makes them findable by completion; a bare plain word is safe only inside one machine. The author asked for a distinctive family.

Rejected
: A new repository (a second CI, release and package conveyor for one crate; lab-tools is already where the device template sends people). Devlab subcommands (devlab would take build-time crates and a second job, and its 5.4k lines already carry the phone's whole life; an offline tool should not need a phone manifest's fastboot section to run - it reads only [boot]). Growing the shell scripts into a shared shell library (the pmbootstrap path: more shell, hand-parsed text, no tests, nothing a second device can share by name). Python (refused). Porting mkbootimg and avbtool into Rust first (cost before need; the byte-for-byte test lets it come later). Taking magiskboot or pmbootstrap as a dependency (GPL and rooting-aimed; Python sprawl). Names: linux-phone-oco-bootstrap-helpers and lp-oco-bh (bootstrap means pmbootstrap or a compiler's; helpers has no meaning; too long and unpronounceable), bootstrap, bootkit (a malware word), bootimg (a crate's name and only half the job), imgtool (mcuboot's), mkboot, forge, kit. Shorthand: none - bringup is the short form.
For the home: tools as a slice of files followed into each device repository (compiled logic copied everywhere; every device edit becomes a rebase); every device a cutting (fork) of lab-tools (drags the whole workspace into each device repository, and a device cannot follow two forks); git subtree or submodule (a prefix and a second checkout the device never needs); a plugin loader that runs device code inside the tool (a second language boundary; the hooks and the library cover it); waiting for rhizoid to be implemented (its CLI is stubbed and its consumption side open; the need is now).
Family question: no prefix at all (bringup, devlab, tone: three plain words, but tone and bringup are ordinary words that collide on crates.io and on other people's PATH, and nothing says whose they are); a prefix on everything now (renaming devlab touches ~450 files, the installed path and the MCP tool names, and the name lpoco-devlab stutters; renaming tone buys nothing while it is not installed); a suffix family like systemd's *ctl (lpoco-ctl names nothing); a short prefix lp- (lp is the printer). Words: lpoco-bootstrap, lpoco-bh, lpoco-bootkit, lpoco-images (see the first list), and a short alias `bringup` beside lpoco-bringup (two names for one tool, which is what the family is meant to end).
One roof, the forms weighed (research bringup-one-roof): prefix only, lpoco-* each on its own, devlab and tone deferred (the 2026-11-17 first amendment: findable by completion, but no one install, one pin, one MCP server or one place to look); all tools renamed lpoco-* now and released together with no dispatcher (the same missing roof, and a pin per tool); one fat binary holding every tool (the phone's lpoco-health must stay small and static - it would carry devlab's tokio and rmcp - and a crate per tool is what lets each be tested and run alone; a feature-gated single binary can come later if the dispatcher proves too thin); a hard rename with no old names (breaks ~450 references and the MCP names in one change).

About
: bringup

Research
: bringup-one-roof


<a id="2026-11-17-lpoco-family-version"></a>
### 2026-11-17-lpoco-family-version

Brief
: The lpoco family has one version: release-plz version_group lpoco, tags stay per package (lpoco-vX, lpoco-health-vX)

Project
: linux-phone-oco/lab-tools

Date
: 2026-11-17

Decision
: lpoco and lpoco-health (and every later lpoco-*) share one version through release-plz's version_group, starting at 0.1.7 (lpoco-health's). The dispatcher refuses a program whose --version differs, so every lpoco-* program must answer --version with 'NAME X.Y.Z' (lpoco-health now does). Tags stay one per package: lpoco-v{version} for the dispatcher (lab-side only, no phone package) and lpoco-health-v{version} for the conveyor's phone package.

Why
: Decision 2026-11-17-bringup-in-lab-tools asks for one version pin for the family and one release; version_group gives it without moving the conveyor's tag prefix. Proof: lpoco-refuses-mixed-versions.

Rejected
: One shared git tag for the whole family: the conveyor reads lpoco-health-v* for the phone package, a shared tag would break it. Independent versions per program: the dispatcher could not tell a compatible program from a stale one.

About
: lpoco-dispatcher


<a id="2026-11-17-bringup-image-header-layer"></a>
### 2026-11-17-bringup-image-header-layer

Brief
: bringup image: abootimg-oxide is the header layer for read and write; mkbootimg is the oracle in the test, not wrapped by pack

Project
: linux-phone-oco/lab-tools

Date
: 2026-11-17

Decision
: lpoco-bringup image pack/info/unpack/check use abootimg-oxide for the v0 header (parse and write); our code adds the v0 id (SHA-1 over kernel, ramdisk, second with sizes) and the page padding. mkbootimg stays the oracle: the test bringup-pack-matches-mkbootimg builds the same image with it (plain header and with os words) and compares bytes; it skips as 'not measured: no mkbootimg'. The header facts come from device.toml [boot] (deviceinfo words), read by the bringup library (devlab's reader ignores the table until it needs it). check prints one ok/FAIL/not-measured line per fact and exits 1 on a miss; info and unpack.boot.toml print the header as a [boot] table (offsets from base 0), so unpack then pack round-trips.

Why
: The research measured the crate's header bytes equal to mkbootimg's; the two gaps are small and proven by test. Native Rust pack means no Python or android-tools needed at run time, and the oracle test guards it.

Rejected
: Wrapping mkbootimg for pack: only needed if the crate were not byte-exact, and it would put a python tool in every run. Writing the 1632-byte header by hand: the crate already does it and also parses v1-v4 for later items.

About
: bringup-image-v0

Research
: bringup-image-v0-oxide-writes-v0


<a id="2026-11-17-docs-serves-no-lane"></a>
### 2026-11-17-docs-serves-no-lane

Brief
: docs retires lane-next, phone-next and phone-queue and the face's phone-queue lens: every lane reads its own device base; item waits in docs become blocked_by

Project
: linux-phone-oco/docs

Date
: 2026-11-17

Decision
: Removed queries/lane-next.sql, phone-next.sql, phone-queue.sql and the phone-queue view of face/lens.toml; the briefs (README, orchestration) and tables.toml's comments point at each lab's own base. docs' needs and device fields stay as words of the item (what it would need, for which phone), routing nothing. The lpoco roof items whose waits named another item (bringup-image-swap, bringup-pin-and-hooks, bringup-release, device-template-names-bringup, lpoco-rename-lab-tone, lpoco-mcp-one-door) now carry blocked_by and an empty waits (idealkb 0.12 rule). Open docs items with needs phone (health-suspend-cycle and older ones) are queued for their lanes by backlog docs-phone-items-to-lanes.

Why
: ikb-cli (2026-11-17, via the top coordinator): since surya-lab #136 and google-walleye-lab #15 both launchers, the keepers and the waker read their own base; nothing in idealkb depends on docs' copies, and they test waits IS NULL only, so they ignore blocked_by. Two routes to one queue are one nature under two names (practice 32): one route stays, the device base's.

Rejected
: Keeping them for a general queue: docs' general queue is tad q next, which already shows blocked_on; a second docs-only lane queue would drift from the device bases' form. Updating them to blocked_by: work for a route nobody reads.

About
: commons-only


<a id="2026-11-17-mcp-one-door-by-prefix"></a>
### 2026-11-17-mcp-one-door-by-prefix

Brief
: lpoco mcp is lpoco-lab's MCP server with every program's tools under its name: lab_*, health_*, bringup_*; the bare names stay

Project
: linux-phone-oco/lab-tools

Date
: 2026-11-17

Decision
: lpoco mcp runs lpoco-lab mcp. One server lists lab_run/put/get/kernel_*/reboot (the bare names run, put, ... answer the same function), health_* and bringup_image_info/check (which run lpoco-bringup beside it). A new program joins by adding its prefixed tools to that router.

Why
: Agents look in one place; the rmcp router already held the lab tools, and prefixes by program name need no second protocol layer. Proof lpoco-mcp-lists-every-family-tool lists them over real stdio.

Rejected
: A proxy that starts each lpoco-NAME mcp and merges their tools: a child process per program and an MCP client for no gain while only the lab holds a phone. A separate lpoco-mcp crate: a second copy of the door and its device loading. Renaming the tools with no aliases: breaks every agent's saved config (lpoco-names-sweep keeps aliases until it ends).

About
: lpoco-mcp-one-door

Research
: bringup-one-roof


<a id="2026-11-17-bringup-parts-hook"></a>
### 2026-11-17-bringup-parts-hook

Brief
: bringup's one step hook is 'parts': a manifest-named executable run on scratch copies of kernel and ramdisk before packing

Project
: linux-phone-oco/lab-tools

Date
: 2026-11-17

Decision
: [boot.hooks] parts = EXE (relative to the manifest) is called with the kernel and ramdisk paths in a scratch folder; what they hold afterwards is packed. A missing or non-zero hook stops the job (exit 2, nothing written). The pin [tools] lpoco = "X.Y" is a version prefix checked before any verb that finds a manifest.

Why
: Test-first: bringup-refuses-wrong-pin and hook tests in bringup/tests/pin_and_hooks.rs; the ramdisk is the part device repositories change.

Rejected
: Hooks editing the user's own files in place: a failed hook would leave them changed. A hook per image field: no device asked for one yet. Skipping the rust-script test when rust-script is absent: a skipped check is not a check; CI installs it instead.

About
: bringup


<a id="2026-11-17-bringup-installs-from-tag"></a>
### 2026-11-17-bringup-installs-from-tag

Brief
: A lab host installs the lpoco family with cargo install --git --tag, one command per package, from the release tags

Project
: linux-phone-oco/lab-tools

Date
: 2026-11-17

Decision
: Install lpoco and lpoco-bringup on a lab host with cargo install --locked --git URL --tag lpoco-vX.Y.Z lpoco, and --tag lpoco-bringup-vX.Y.Z lpoco-bringup (README, Install on a lab host). release-plz tags every package of a release on the one release commit, so the tags agree and the versions match.

Why
: Proof bringup-installs-from-tag (lpoco/tests/install_from_tag.rs): into a clean root, from GitHub's tags, lpoco --version is the tag's version, lpoco list shows bringup, and bringup refuses a wrong pin (exit 2). It passed in CI. Cargo already resolves the tag, the lockfile and the toolchain; nothing new to maintain. Found on the way: tags of 0.1.7 sat on different commits, so only a version released after the pin (0.2.0) installs a family that works; and the release made the old wrong pin 0.2 right, so the wrong-pin tests now use 99.0.

Rejected
: Host binaries as release assets (x86_64 linux, checksum): a build job, a checksum step and a download script for a lab that already has cargo; revisit when a host without a toolchain needs it. One shared family tag: the conveyor reads lpoco-health-v*, see 2026-11-17-lpoco-family-version.

About
: bringup-release


<a id="2026-11-17-principles-are-concepts-cited-by-id"></a>
### 2026-11-17-principles-are-concepts-cited-by-id

Brief
: Five principles are concepts with an ord; briefs and guides cite them by anchor and never restate; a check fails on dead ids.

Project
: linux-phone-oco/docs

Date
: 2026-11-17

Decision
: linux-phone-oco's founding principles are five concepts of docs with an ord (tad q principles; the page is concepts.md, each an anchor): as-good-as-android, measured-not-claimed, mainline-first, no-manual-steps, rust-with-argenv. Each has a one-line statement, a why, and - where it rests on a general practice - rests_on cites ideal-agent's practice by number, never its words. Briefs, guides and the device repositories' AGENTS.md cite a principle by a link to its anchor and never restate it; bin/check-principles.sh (in make verify) fails on a cited id that is no concept and on a principle the briefs' README does not cite. A decision or a piece of work that rests on one names it in --about (concepts are now valid subjects), so tad q about --subject no-manual-steps lists them and tad q principles counts them. An id keeps its meaning: a principle that changes in meaning gets a new id, the old row stays as it was. The face already shows concepts under its ideas view; a view for the principles alone is for the face's owner. The tool side of no-manual-steps (manual_work, the lab preparation) stays with orchestration. Proposed to ideal-agent's owner: overlay-check takes the principles' text as an extra base, so a brief that restates one is flagged like one that restates a practice (measured: nothing restates them now).

Why
: The principles were scattered: the story in the idea table, practice-12-style lines repeated in briefs (phone-keeper) and device AGENTS.md, nothing numbered or citable, and the author asked for them to be noted once and referenced. Every durable charter read (Debian's Social Contract and DFSG, the Mozilla Manifesto, Wikipedia's five pillars, Rust's API guidelines checklist) is small (5 to 10), on one page, with short stable ids that are link targets; none enforces refer-not-restate mechanically, so here the link is checked and the restating is measured (overlay-check). Concepts already render with anchors and the face already shows them, so a new table or page would duplicate.

Rejected
: A separate manifesto file (MANIFESTO.md): prose nobody can cite by id, with no check and no place on the face. A new principles table: another page and a second kind of concept beside the five conveyor concepts, not shown on the face. Putting the principles into ideal-agent: they are linux-phone's; ideal-agent keeps the general practices, and the principles cite them. Numbering by 1..5 only: a number changes meaning when one is inserted (Wikipedia and Rust keep stable names). Restating a principle's words in each brief for convenience: the drift the author asked to avoid. Versioned texts as in Debian's 1.2 or the kernel's DCO 1.1: ceremony for five rows; a changed meaning gets a new id instead.

About
: no-manual-steps

Research
: principles-world


<a id="2026-11-17-lpoco-host"></a>
### 2026-11-17-lpoco-host

Brief
: lpoco host: a new lpoco-host program prepares the lab host from each device.toml [host] and the lab's lab.toml (tools at pins); plan by default, prepare now changes; root by one printed list

Project
: linux-phone-oco/lab-tools

Date
: 2026-11-17

Decision
: WHAT: a new program under the lpoco roof, lpoco-host (`lpoco host`), its own crate host/ in lab-tools, Rust, command line declared with argenv. It prepares the lab host for the devices it serves and keeps the host's own tools at their pins, from declarations only: no manual step stays outside it. Bringing a phone up on a fresh host is then: the one bootstrap line (cargo install --locked --git https://github.com/linux-phone-oco/lab-tools --tag lpoco-vX lpoco lpoco-host), clone the lab and device repositories, `lpoco host prepare now`.
VERBS: `lpoco host plan` (the default, read-only: a content diff per file, the tools to install with pinned and found versions, and the exact root commands); `lpoco host prepare now` (the only state change: writes, reloads, triggers change only where it touched; `prepare` without `now` refuses); `lpoco host check` (the lab user opens each declared node present; each tool at its pin; fastboot by the device's serial as the lab user). Only plan and check are offered through `lpoco mcp`.
TWO DECLARATIONS, one owner each. What a device needs of any host lives in its own device.toml, a [host] table read by lpoco-host alone (devlab ignores it): `modules = [...]`, `[[host.gadget]] serial = "...", access = ["block", "tty"]` (walleye's shape from lab PR 54, kept; deny_unknown_fields inside [host]); later `targets` and `commands`. What one machine is lives in the lab's own declaration, lab.toml at the root of grenudi/lab-machine (that repository already is "how the lab machine is set up"; --lab PATH or LPOCO_LAB elsewhere): where its devices are (default ~/Projects/linux-phone-oco/*/device.toml), its root prefix, and [tools] - each host tool with its source and pin.
WHERE THE TOOL PINS LIVE: in the lab's declaration, not in device.toml. A host has one ~/.local/bin, so one version of each tool; land, oco-work and agent-env are the lab's and the agents', no device's concern. device.toml [tools] lpoco = "X.Y" stays what it is - the device's requirement of the family - and the plan checks the lab's lpoco pin meets every device's: a device it does not meet is named and nothing is installed for it. Tools: land (grenudi/lab-machine bin/land at a commit), oco-work (its only tracked home is creation-guidelines/lab-agent oco-agent/tools/oco-work, a retiring place: it needs a living home before it can be pinned), agent-env (grenudi/ideal-agent scripts/agent-env at a commit), the lpoco family from its release tag (cargo install --locked --git ... --tag lpoco-vX for lpoco, lpoco-lab, lpoco-bringup and lpoco-host itself; a self-upgrade installs and stops, the next run is the new one). User-level, into ~/.local/bin, no root; hand copies (devlab.before-*) are not the tool's to keep.
ACCESS: per device one file /etc/udev/rules.d/70-lpoco-CODENAME.rules (below 73-seat-late, as uaccess needs), one line per access kind: ACTION!="remove" (systemd 258+ re-applies on change), SUBSYSTEM=="block"|"tty", ATTRS{serial}=="SERIAL" (our own gadget's serial, never a vendor-wide match), TAG+="uaccess". uaccess reaches the lab user while it holds the active seat0 session - true on the lab today, and enough for the acceptance; a lab group with MODE 0660 for a headless host and services is the next item (lpoco-host-rest). Nothing by vendor for adb and fastboot: systemd 262's hwdb tags them; `check` proves it. Applied by `udevadm control --reload` and `udevadm trigger --action=change --attr-match=serial=S`: no replug. MODULES: /etc/modules-load.d/lpoco.conf from the declared modules, `modprobe` each now; when /lib/modules/$(uname -r) is gone the plan says the host must reboot into its installed kernel (what stopped usb_storage and cdc_acm today).
ROOT: the tool runs as the lab user and asks root only through one prefix, LPOCO_ROOT, falling back to DEVLAB_ROOT, then `sudo -n lab-agent root-exec --`; it runs only a fixed list of commands the plan prints (install -D -m 0644 into the two paths above, udevadm control --reload, udevadm trigger --action=change --attr-match=serial=S, modprobe M). That list is what lab-agent's retirement part 6 (ideal-agent 2026-11-17-lab-agent-retires-by-parts; lab-agent-6-root-exec-grant) can write a narrow grant or the lab-root wrapper from; the grant stays the author's and root's.
LAB-MACHINE keeps what is only this machine's (locale, nix, plasma) and its lab.toml; setup/devlab-watch.sh retires when watchers move into the tool; its README names the bootstrap line. The device template gains a commented [host] table.
PROOF: first the failing fixture test plan_grants_gadget_serial_and_changes_nothing, then plan_lists_host_tools_at_pins_and_installs_nothing; acceptance is the tool's first real use (the author: "ill wait for the tool, so its use would be its test"): `lpoco host prepare now` grants walleye-first-boot, and the walleye keeper reads /dev/sda and /dev/ttyACM0 as the lab user. No udev rule is written by hand meanwhile. Backlog lpoco-host (rank 1), lpoco-host-rest.
AMENDED 2026-11-17 (the author, through the coordinator: "Keep it for now"): /etc/udev/rules.d/51-android.rules, the wide rule left by lab-agent's connect.sh, stays. lpoco-host leaves it alone: plan and check may name it as a known wide rule, and prepare now neither removes nor edits it.

Why
: Principles no-manual-steps and rust-with-argenv. The author, 2026-11-17: "this needs to be on lpoco tools, for preparing the lab, and device repos should have it from the one roof. something like lpoco-labprep or something ... we dont keep manual steps outside tools, so that the process of bringing up linux phones could be fully automatic"; and "ye, ill wait for the tool, so its use would be its test". The coordinator, the same night: the host's own tools (land, oco-work, agent-env, the lpoco family) installed by the tool at pinned versions, nothing copied by hand - ~/.local/bin/land was a hand copy and nothing in lab-machine installs it.
Measured (research lab-host-prepare-landscape): after the reboot walleye's gadget bound but /dev/sda (root:disk) and /dev/ttyACM0 (root:uucp) were closed to the lab user, and the fix was handed to the author as a manual rule; 51-android.rules, the cross toolchain, the watcher units, the host tools and the host reboot for missing modules were all hand work. Nobody outside derives host rules from per-device declarations: LAVA comes closest (serials in data, one static rule and a root helper), labgrid leaves rules to the administrator, pmbootstrap runs as root. systemd's source settles the mechanism: uaccess in a rule below 73, not add-only, applied to present nodes by a change trigger; adb and fastboot already covered on 258+.
Under the roof (decision 2026-11-17-bringup-in-lab-tools): a crate per tool, run alone or as `lpoco NAME`, one pin, one release; the boundary that lpoco-lab is the phone-facing tool (fastboot, ssh, the keeper's lease, tokio and rmcp) holds - preparing a host needs no phone and must run first on a fresh machine, small. The device says what it needs, the lab says what it is: each declaration with the owner that knows it, as [boot] is bringup's and [health] the suite's. The name is plain and names its object, as health and bringup do: `lpoco host prepare now` reads as what it does.

Rejected
: Names: lpoco-labprep, the author's starting word (a clipped compound, the shorthand the roof refused with lp-oco-bh; and `lpoco labprep` beside `lpoco lab` reads as part of lpoco-lab, the phone tool); lpoco-hostprep (the same clipping); lpoco-setup (says nothing of what is set up; setup/ is lab-machine's folder word); lpoco-provision (devlab provision is the phone's); lpoco-bootstrap (refused for bringup: pmbootstrap's and the compilers' word); lpoco-prepare (a verb as a name - prepare what? the verb belongs after the object); lpoco-machine (lab-machine's name); lpoco-env (agent-env's word).
Forms: a `lpoco lab host ...` subcommand of lpoco-lab (lpoco-lab carries the phone's life, tokio and rmcp, and a lease; the host must be prepared before any phone and from a fresh machine; the roof keeps one crate per job); lab-machine's job, fed by the declarations (shell parsing TOML and diffing files is logic in shell, which the author's rule refuses; lab-machine describes one private machine, so a second lab would copy it; it keeps the lab's own declaration instead); LAVA's way, one static rule calling a root helper on every uevent (root on every event, rules matching at run time cannot be planned or diffed); a package or a systemd confext image built from the declarations (a rebuild per device change, tied to the host's distribution, while the conveyor builds Alpine packages; possible later as an output); systemd's built-ins alone (cover adb and fastboot, not our gadget's block and tty); NixOS modules or Ansible roles (a second system to adopt on a CachyOS host; Ansible is Python); vendor-wide rules in the shape of 51-android.rules (MODE 0666 to every Google or Qualcomm device on the bus; ours match only our own gadget's serial); adding the lab user to disk and uucp (disk opens every disk on the host); a dedicated group in the first build (needs usermod and a new login before it works; uaccess serves the acceptance now; the group follows in lpoco-host-rest); a udev rule written by hand meanwhile (the author: the tool's use is its test).
Where pins live: in each device.toml [tools] (one ~/.local/bin cannot hold two devices' different versions, and land, oco-work, agent-env belong to no device; the device's lpoco pin stays as its requirement, checked against the lab's); in the tool's own code (it would pin what it was built with, so moving land meant releasing lab-tools); a lockfile beside ~/.local/bin (state, not a declaration in a repository; nothing reviews it); following main without pins (a tool changing under a running lane, which the family's one-version stop exists to prevent). Root: running the whole tool as root (whole-command root, as pmbootstrap; the plan and the tool installs need none); editing sudoers from the tool (the grant is the author's and root's, lab-agent-6).

About
: lpoco-host

Research
: lab-host-prepare-landscape


<a id="2026-11-17-hardware-is-one-table-in-every-base"></a>
### 2026-11-17-hardware-is-one-table-in-every-base

Brief
: Hardware is one table in one shape: the general catalogue in docs, stock and what is confirmed on a phone in its base; items await it.

Project
: linux-phone-oco/docs

Date
: 2026-11-17

Decision
: Hardware a phone's work needs beyond the phone - cables, adapters, breakouts, meters, and the setups made of them - is one table, hardware, in one shape: in docs as the general catalogue (status general: what a thing is, its spec, wiring and sources, written once for every phone) and in each device base (what that lab wants, has or lacks, and whether it is CONFIRMED on that phone). Fields: id, kind (cable, adapter, breakout, meter, tool, part, setup), name (with the chip or conductors that tell variants apart), status (general, wanted, ordered, owned, lent, broken, retired), fit (claimed, confirmed, refuted - on that phone; confirmed needs fit_ref, the evidence), spec, wiring, serves, about, general (docs:ID of the catalogue entry), qty, price with price_on (a price needs its day), sources, file, note, checked_on (required). A backlog item names the hardware it cannot be done without (hardware, ids): phone-next and phone-queue read it off the data - it waits until each is owned and none refuted (phone-queue shows awaits_hardware), the same way blocked_by clears itself. Stock is kept in the base of the lab that holds the thing; the catalogue holds no stock. Records: hardware, hardware-status (it arrived, it was tried), query: tad q hardware (status, kind, about; days since checked). device-template carries the structure (surya-lab and google-walleye-lab have it); the first rows are the Pixel 2's UART cable: four sources, the 1.8 V adapter, the SBU breakout, USB-Cereal and the setup, all claimed and none confirmed.

Why
: Read: how Snipe-IT (model vs asset, typed status labels, purchase cost with purchase date), Part-DB (lots by location, supplier price details, a needs-review flag), KiCad (custom fields, no status or price date) and OpenBOM (item vs usage) keep parts, and what the sources of the Pixel UART cable say (bacon.dev, Peter-Easton, xairy, google/usb-cereal): prose and SKUs, claims told from tests only by reading, prices undated, a repository archived. Failure modes seen there - stale prices, claimed read as confirmed, the same name for different chips (FT232R vs CP2102N; a stock cable without the SBU lines), settings lost (1.8 or 3.3 V, orientation) - are what the fit/fit_ref and price/price_on rules and the spec line answer. The lanes read only their own base (decision 2026-11-17-commons-and-device-bases), so the question 'is it owned?' has to be answered there.

Rejected
: Stock only in the docs catalogue, with device rows deriving it (the research's recommendation): a lane would have to read docs for 'owned?', which the device-base decision ended; a shared adapter listed in two bases is the cost, noted in `general`. A separate lab-inventory base: a third place for two labs; revisit if more than a few things are shared. A hardware section inside parts: parts say what the phone's components do, not what the bench needs. A new idealkb generic table: hardware is linux-phone's, one domain uses it; extract when a second does. Free-text notes on backlog items for 'needs the UART cable': nothing reads them, so a try would start without it. Quoting a retailer's claim as a fact: fit defaults to claimed, and confirmed needs evidence.

About
: no-manual-steps

Research
: hardware-world


<a id="2026-11-18-lpoco-lab-declares-its-command-line-once-with"></a>
### 2026-11-18-lpoco-lab-declares-its-command-line-once-with

Brief
: lpoco-lab declares its command line once with argenv: command then action, the tree in cli.rs; clap gone

Project
: linux-phone-oco/lab-tools

Date
: 2026-11-18

Decision
: devlab/src/cli.rs holds contract! inputs (positionals scoped to the command, flags, the env it reads) and a TREE of commands and actions with their arguments and flags; --help, argument counts and per-action flag checks read it. suite put's --runner [FILE] becomes --runner FILE or --built-runner. Usage mistakes exit 2 with the usage; help wins over a mistake.

Why
: argenv scopes inputs to the first word only and has no optional-value flag; the tree restores per-action scoping. Programmer review found sibling-action flags silently accepted and exit codes split 1/2: both fixed.

Rejected
: Generic ARG0..ARG4 inputs (help says nothing); keeping clap beside argenv (two declarations of one surface); a hand parser for the optional-value flag (practice 43)

About
: lpoco-lab-argenv


<a id="2026-11-18-lpoco-tone-declares-its-command-line-once-with-argenv"></a>
### 2026-11-18-lpoco-tone-declares-its-command-line-once-with-argenv

Brief
: lpoco-tone declares its command line once with argenv (make, find); clap gone; usage mistakes exit 2, find's 1 stays 'not found'

Project
: linux-phone-oco/lab-tools

Date
: 2026-11-18

Decision
: tone/src/cli.rs holds the contract; main.rs scopes flags per command from TREE, refuses extra positionals and out-of-range or zero rate and channels with the usage (exit 2). Rate and channels are read as u64 and narrowed at the edge; defaults come from the declaration.

Why
: The last clap in the family (backlog lpoco-tone-argenv); the practice that every program declares its invocation surface once with argenv; same shape as lpoco-lab so one reader knows both.

Rejected
: Reading rate/channels as u32/u16 in the contract: a value that does not fit becomes None and fell back to the default silently (programmer review). Keeping clap beside argenv: two parsers for one program.

About
: lpoco-tone-argenv


<a id="2026-11-18-host-reads-device-from-origin-main"></a>
### 2026-11-18-host-reads-device-from-origin-main

Brief
: lpoco host reads device.toml from a clone's fetched origin/main and prints which commit and how far behind

Project
: linux-phone-oco/lab-tools

Date
: 2026-11-18

Decision
: In a git clone, plan/prepare/check fetch origin (no prompts, low-speed bound) and read device.toml from origin/main; a read: line names the commit, the checkout's lag, a differing working file, or why the file as it lies was read.

Why
: A stale detached google-walleye-lab clone without [host] planned no udev rule; a stale checkout must not hide the declaration.

Rejected
: Reading the working file only (the bug). Following origin/HEAD: main is the lab's only truth, so origin/main is fixed. Fetching only in plan: prepare would then act on a different commit than plan showed.

About
: lpoco-host-reads-origin-main


<a id="2026-11-18-commit-kind-every-change"></a>
### 2026-11-18-commit-kind-every-change

Brief
: Every commit of a lab-tools pull request names its kind (feat, fix, ...) and a changelog never changes without a version: a CI check refuses both

Project
: linux-phone-oco/lab-tools

Date
: 2026-11-18

Decision
: pr-title.yml checks the PR title and every commit title against .github/commit-kind.regex, and refuses a changed CHANGELOG.md with no changed Cargo.toml version; lpoco/tests/release_family.rs keeps release-plz.toml, versions and changelog headings whole.

Why
: #110 landed titled 'bringup: ...', so release-plz saw nothing to bump and #109 was a changelog-only release under v0.3.4; the code sat under no tag. land squash-merges a one-commit branch under its commit title, so commits are checked, not only the PR title (review).

Rejected
: Checking only the PR title: the commit title is what lands. Comparing the changelog with the version's tag in a Rust test: release-plz tags the commit before the changelog is written, so it always differs. release_commits regex in release-plz.toml: does not make an untyped commit bump.

About
: release-plz-one-version


<a id="2026-11-18-changelog-completes-version"></a>
### 2026-11-18-changelog-completes-version

Brief
: A changelog may change without a version bump only when it adds the heading for the version its package already carries

Project
: linux-phone-oco/lab-tools

Date
: 2026-11-18

Decision
: check-changelog.sh (run by the commit-kind workflow): per package, a changed CHANGELOG.md passes if the [package] version changed since the merge-base, or if it adds the heading for the current version that the merge-base lacked. A lone edit or a repeated version is refused.

Why
: Release #111 left lpoco-host without an entry; release-plz put it in a follow-up PR #113 that only changes a changelog, which the first check (#112) would refuse. That PR completes the version, tags host-v0.3.5, and so tags something.

Rejected
: Reconfiguring release-plz so unchanged version_group members get an entry in the first PR: no setting for it confirmed. Accepting any changelog-only PR: reopens the changelog-only release #112 forbids.

About
: release-plz-one-version


<a id="2026-11-18-every-lpoco-family-member-lists-the-others-in"></a>
### 2026-11-18-every-lpoco-family-member-lists-the-others-in

Brief
: Every lpoco family member lists the others in changelog_include, so one release PR writes every changelog

Project
: linux-phone-oco/lab-tools

Date
: 2026-11-18

Decision
: release-plz.toml gives each package changelog_include = every other member; a fixture-workspace test runs release-plz update and requires every member's CHANGELOG at the new version; CI installs release-plz@0.4.3.

Why
: Seen on v0.3.5-v0.3.7: a package changed only by the version_group bump got no entry, so main was red until a follow-up PR (#113, #117, #120). Reproduced with release-plz 0.4.3: without the key fam-b has no entry, with it all three do.

Rejected
: Writing missing entries in a release hook: more code than one config key. Loosening the release_family test: hides the red instead of removing it. A fixture with no prior changelogs: passes without the fix, so proves nothing.

About
: release-plz-one-pr


<a id="2026-11-18-bisect-wraps-lz4"></a>
### 2026-11-18-bisect-wraps-lz4

Brief
: bisect puts the kernel in an lz4 frame by wrapping the lz4 program, as swap wraps avbtool

Project
: linux-phone-oco/lab-tools

Date
: 2026-11-18

Decision
: image bisect frames a swapped-in kernel with the lz4 program (level 9, independent 4 MiB blocks, content checksum, the stock kernel's frame flags); an entry may also leave the AVB footer off. The count compares ramdisk, kernel, dtb and command line to the control and verifies the footer; it does not compare the second stage or other header fields.

Why
: walleye's build-bisect.sh used lz4 -9 -BI -B7, whose frame the stock bootloader path reads; the oracle is the lz4 program, as avbtool is for the footer (research bringup-tools-landscape).

Rejected
: a Rust lz4 crate (lz4_flex): no level-9 high compression and the frame flags would differ from the stock frame, so the bisect would change two things at once; comparing every header field: not needed for the walleye series, narrowed the claim instead

About
: bringup-bisect-series

Research
: bringup-tools-landscape


<a id="2026-11-18-host-check-reads-kernel-log-for-gadgets"></a>
### 2026-11-18-host-check-reads-kernel-log-for-gadgets

Brief
: lpoco host check reads journalctl -k -b and fails on a 1d6b gadget enumerated now with a serial no device declares

Project
: linux-phone-oco/lab-tools

Date
: 2026-11-18

Decision
: check judges the latest serial of each usb B-P device with vendor 1d6b, dropped at USB disconnect or re-enumeration; root hubs (usb usbN) are not gadgets; it names device, serial seen, serials declared, time. Unreadable log or no declared gadget prints 'not measured'. Tests read kernel.log under LPOCO_FS_ROOT.

Why
: walleye PR 175: init-banner enumerated as walleye-banner against the declared walleye-first-boot and the lane read a host fault; the programmer review found root hubs and stale lines would give false FAILs.

Rejected
: judging every 1d6b line since boot (a fixed or unplugged serial would fail check until reboot; root hubs always fail); a new env var for the log (LPOCO_FS_ROOT already stands for test files)

About
: host-undeclared-gadget-serial


<a id="2026-11-18-host-watchers-by-lab-folder"></a>
### 2026-11-18-host-watchers-by-lab-folder

Brief
: lpoco host watches the devices in NAME-lab folders under ~/Projects/linux-phone-oco, as user units devlab-watch@NAME

Project
: linux-phone-oco/lab-tools

Date
: 2026-11-18

Decision
: Watcher instances are the folder names of device.toml manifests lying at HOME/Projects/linux-phone-oco/NAME-lab, taken before one-per-codename; the template keeps devlab's existing unit text; prepare enables new instances and restarts enabled ones when the lpoco-lab binary or the unit changed.

Why
: The unit template names the path by %i, so the instance must be the folder; the one-per-codename pick can choose a throwaway worktree; surya has no [host] table yet is the live watcher. Programmer review found each.

Rejected
: Watching every device found (would enable device-template and -wt worktrees); watching only devices with a [host] table (drops surya); a per-device path in the unit (template stays one file); root units (a user unit needs none).

About
: lpoco-host-rest


<a id="2026-11-18-watch-is-the-devices-choice"></a>
### 2026-11-18-watch-is-the-devices-choice

Brief
: A device asks to be watched with [host] watch = true; prepare enables devlab-watch@ only for those

Project
: linux-phone-oco/lab-tools

Date
: 2026-11-18

Decision
: HostTable gains watch (default false). watch_instances keeps only devices that ask. An enabled instance no asking device maps to is named in the plan and never stopped by prepare.

Why
: Plan of #133 would have enabled a watcher on google-walleye-lab, mid-bring-up, whose per-boot health would race its keeper and file board tasks.

Rejected
: Watch every NAME-lab folder (the earlier rule): races a keeper mid-bring-up. Stopping or disabling unasked instances: silent change of something someone may have started.

About
: host-watch-declared


<a id="2026-11-18-phone-side-pieces-under-the-roof"></a>
### 2026-11-18-phone-side-pieces-under-the-roof

Brief
: Phone-side pieces every lab phone needs ride the lab-tools package and are named by token; a stale copy is named by lpoco host check from the phone's reported versions and blob ids

Project
: linux-phone-oco/lab-tools

Date
: 2026-11-18

Decision
: A piece that every lab phone needs is lab-tools' and reaches the phone in the lab-tools Alpine package already published (lpoco-health, signed, from the package conveyor); the keep-awake first, as lpoco-health awake with its unit and its generic check (backlog lpoco-awake), and walleye's bring-up init and ACM console under lpoco bringup (bringup-generic-init). A device names a roof piece by token and its gates in device.toml; it never carries a copy. What stays per device (UCM, q6voiced, PD mapper softdep, call uplink, sensors helper, mobile connection) stays in the device's lab until its upstream takes it. Drift is named, not trusted: lpoco-health reports every boot what the phone holds - each lab-tools package's version and each declared file's git blob id (health-reports-pieces) - and lpoco host check reads each device's last gathered report at origin/main and names a package off the [tools] lpoco pin or a file whose blob differs from main's, with the commit the phone's copy came from (phone-pieces-drift-named, its test written first). Upstream: sxmo's autosuspend backs off after failed suspends and stops services before suspend from the device profile, not by device name (two questions to sxmo-devel); the qcom watchdog kept armed in suspend asked of linux-arm-msm; postmarketOS gets no lab package.

Why
: surya ran a week-old flashed copy of its keep-awake after main changed it (surya-lab PRs 195, 204, 205) because the routes that put files on a phone (flash overlay, provision install, suite put, by hand) carry no identity and nothing compares; the only versioned route, the lab-tools package, already exists and is installed by suite put. The phone itself must hold the lock (the USB link is what fails), so the piece must live on the phone; putting it in the package makes it one version for every phone, and the blob id makes even the per-device files checkable without writing anything beside them. A stamp says what was written; a hash of what is there says what is. Research phone-side-pieces-landscape.

Rejected
: A host-renewed timed wake lock with nothing installed (it lapses exactly when the link fails, and renewing needs the link); sxmo's ssh block or nosuspend file as the lab's mechanism (shell-bound, and the phone runs with or without sxmo); keeping per-device overlays with only a hash check added (walleye and every new phone would copy the script - decision 2026-11-17-the-phone-is-data); a version stamp file written beside each piece as the truth (a hand copy or edit keeps an old or no stamp; sxmo's configversion is the precedent but compares at migrate, not every boot); a lab or -test subpackage in pmaports, or pmbootstrap sideload (pmaports carries no lab tools; our signed repository exists); a check inside lpoco-health alone (the phone does not know main or the pin); a live ssh comparison as the first place (needs the phone up; it comes second, at every change's end, from the same function).

About
: phone-side-pieces

Research
: phone-side-pieces-landscape


<a id="2026-11-18-device-manifest-schema-from-rust"></a>
### 2026-11-18-device-manifest-schema-from-rust

Brief
: device.toml stays data, declared once in Rust: one manifest crate for every lpoco program, its schema projected per release and checked in editors and CI

Project
: linux-phone-oco/lab-tools

Date
: 2026-11-18

Decision
: device.toml stays a data file, declared once in Rust: one manifest crate holds its types with their doc comments, every lpoco program (lab, host, bringup) reads it, unknown fields are refused at every level, and its JSON Schema is projected from the types (schemars, draft-07) and published with each lpoco release; each device.toml names the schema of its pin on its first line (#:schema), so editors complete, validate and explain it, and CI of lab-tools (the committed schema equals the types) and of each device repository (its file against its pinned schema) catch drift before a lane does. What a phone-side piece is - its files, path, unit, version - is Rust in the roof, an enum with tokens; a device only names tokens. Backlog manifest-one-schema, then surya-manifest-schema, walleye-manifest-schema, template-manifest-schema.

Why
: The author asked for declarations a machine relates, not a manual that drifts (2026-11-18). Today device.toml has three parsers in three shapes and devlab ignores a misspelled table, while the template's header claims unknown fields are refused - the drifting manual itself. Projecting the schema from the types is rust-with-argenv applied to a file: declared once in code, the contract derived, never written twice. It costs about an agent-day in lab-tools and one line plus a CI step per device repository, keeps device repositories data (decision 2026-11-17-the-phone-is-data) and the pin-and-follow route (research bringup-home-follow-and-rhizoid). It leaves rename and go-to-definition from a TOML key to Rust undone; that is the one thing given up. Research device-declaration-typed-landscape.

Rejected
: A typed Rust crate or rust-script per device (rename and go-to-definition across devices, but every device change becomes a build of that device's code at the lab, a 0.x library pin in every device, code from each device repository run by the lab, and the-phone-is-data reversed; migrating surya-lab and google-walleye-lab to crates and teaching devlab, host and bringup to build and load them is 3-5 agent-days against one); a hand-written schema beside the types (two artifacts drift - argenv's own reason); confique or figment (a rewrite of the types; confique's generated template is taken as an idea, without the crate); status quo serde (caught at load, on the lane, after merge, and not at all where deny_unknown_fields is missing).

About
: phone-side-pieces

Research
: device-declaration-typed-landscape


<a id="2026-11-18-upstream-forks"></a>
### 2026-11-18-upstream-forks

Brief
: Our forks live under grenudi (the org copies transferred there); topic per upstream item, never-rebased lab branch, phones via a tagged lab apk and the labs kernel routes; one upstreams lane

Project
: linux-phone-oco/docs

Date
: 2026-11-18

Decision
: Forks: grenudi/sxmo-utils (upstream fork-sxmo-utils, a mirror of sr.ht) and grenudi/linux (fork-linux, a fork of sm7150-mainline/linux) - the organisation's two repositories transferred to the author's account, so one home holds the history; old linux-phone-oco/ URLs redirect, and new references name grenudi. Branches in each: the tracking branch (sxmo master; the kernel's upstream tags and v7.x) mirrors upstream and is never edited; one topic branch per upstream item, named topic/ITEM-ID (sxmo) or topic/ITEM-ID, fix/, dt/ (kernel), off the base its upstream takes, a series of its own, rebased only before a send (it is unsent, so ours); an integration branch per consumer that merges the topics and is never rebased - sxmo lab, kernel test/DEVICE-WHAT - tagged lab-YYYYMMDD.N where a build pins it; a topic is retired when upstream carries it (upstream-state landed, carried-in none, the branch deleted). Each patch carried is an upstream item with --carried-in FORK/BRANCH, so tad q carried says what to keep at the next rebase. How it reaches the phones: sxmo-utils as an APKBUILD in lab-tools packaging forked from Alpine's (all subpackages, source the fork's lab tag, pkgver 1.18.1_pDATE), built and signed by the package conveyor, installed as sxmo-utils@lab from the tagged lab repository so an apk upgrade keeps it; kernels by each lab's own route from a test/ branch (surya-lab test kernels from branches, walleye v7.3 + own dts). rhizoid is not used yet: plain git with this rule; what rhizoid needs to carry it is sent to git-rhizoid as a finding (rhizoid-carries-mail-forks).
Who coordinates: one upstreams lane - a lane coordinator for all forks and every outgoing series, started by orchestration when its queue holds work (now: two series); it keeps the branch rule, prepares each series and its upstream item, and queues the proofs: needs=phone rows go to the device keepers (surya, walleye), needs=build to the builders. Split into a lane per upstream project when one project holds more than about five open items or its own review traffic.
The fixes, each on its topic and proven before any mail: (1) sxmo autosuspend backs off 1..64 s after failed suspends; (2) the device profile names services stopped around suspend (SXMO_SUSPEND_STOP_SERVICES), stopped before a second read of the wakeup count, started after - the Pixel 3a case moves into its profile; (3) surya's profiles name its sensors daemon - one sxmo series of three. (4) The way back from a suspend that never returns is the PMIC watchdog (pm8916_wdt on gen2 PON: pm6150, pm8998) kept running through suspend only when its bark may wake the system and a pretimeout is set - an RFC series of four to linux-watchdog; the qcom-wdt module parameter stays lab-only until (4) is proven, and its upstream question is superseded. Mail only on the author's word, from his clone, signed off by him (kernel: Assisted-by: LLM).

Why
: The author's direction: forks of each project, the best fixes worked there per project, then mailed upstream as concrete working patches (research upstream-forks-landscape). The forks he asks for already exist under his organisation, and the organisation is where the project's repositories and records already live; a second fork elsewhere would split history and records, and sourcehut cannot be forked on GitHub anyway. A topic per upstream item is what a mailing list takes (a series per question, rebased on master), and a never-rebased integration branch is what a consumer can pin - rhizoid's tracking/patch split, with the patch branch cut per item. The tagged apk repository is the only route an apk upgrade does not undo, and the package conveyor already signs and publishes. One lane is enough for two series; a lane per project would hold two idle coordinators. Fix 2's form answers the reason the same idea was refused in 2024 (research sxmo-suspend-fixes); fix 4 follows the only shape upstream has taken (a wake IRQ watchdog) on the one watchdog that keeps counting while the SoC sleeps, and the APSS watchdog is known to freeze there - why try 4 had no bite (research pmic-wdt-way-back). Amended the same day on the author's word ('yes, and lets keeps them under my account for simplisity'): the forks live under grenudi. The org's two repositories were transferred to grenudi (GitHub transfer: one history, branches, issues and the fork link to sm7150-mainline kept; old linux-phone-oco/ URLs redirect), so there is one home and no duplicate.

Rejected
: Keeping the forks in the organisation (the first form of this decision): the author chose his account for simplicity. New grenudi forks beside the org copies, or archiving the org copies: two histories, and the open issues and PRs of linux-phone-oco/linux (7) and the lane branches would stay behind - a transfer moves them whole. A fork of pmaports or of Alpine aports for sxmo: our own APKBUILD in lab-tools packaging carries it without a third fork. make install or pmbootstrap build --src onto the phone: undone by the next apk upgrade, no identity. rhizoid as the tool now: its CLI is stubbed and parked, and it lacks non-GitHub tracking, topic series, mail send-back, retirement and apk pins. A lane coordinator per upstream project (sxmo, kernel): two long-lived sessions for two series, each needing the keepers anyway; one patch branch per fork merged from tracking (rhizoid's literal form): a mailing list needs a series per item, and one branch mixes them. For fix 2: a list stopped inside sxmo_suspend.sh (refused 2024: the wakeup count race); suspending through logind/systemd so distro sleep hooks run (asynchronous against sxmo's time accounting, the same race, and the lab's systemctl suspend path is the one surya did not return from). For fix 3: the qcom-wdt keep_armed_in_suspend parameter upstream (refused as policy for imx2 in 2025-26, and the APSS counter freezes in the deepest sleep); qcom-wdt with its bark as a wake IRQ (the freeze makes it useless); a DT property that keeps a watchdog running (OS policy, not DT).

About
: upstream-forks

Research
: upstream-forks-landscape


<a id="2026-11-18-device-template-follows-by-release"></a>
### 2026-11-18-device-template-follows-by-release

Brief
: device-template is followed like idealkb: it names every file followed or made once, releases, labs pin it and update-pins lays it; template-drift fails CI on drift; no more hand fan-out

Project
: linux-phone-oco/device-template

Date
: 2026-11-18

Decision
: device-template becomes a second source in the pin-and-follow slice that idealkb already runs (carrying out idealkb decision 2026-11-17-chain-follow-by-slice for the template, and docs item device-template-follow):
1. It names every file it has: `generic` (followed - laid at the pinned release, never edited in a lab unless the lab names it in own) and a new `made-once` list (laid at creation, then the lab's own: device.toml, oco.toml, README.md, devicebase.toml, idealkb.toml, provision/packages.txt, .oco/uncommitted, data/). The skeleton moves into generic: Makefile, bin/install-tad.sh, tad.yml, gather.yml, .gitignore, tests/health/README.md and the template's script check, in a workflow file a lab does not extend (a lab's own jobs go in its own file). AGENTS.md's general conventions get a template:begin/end part laid like idealkb's. The three hardware files leave the template's list: idealkb gives them; a file has one source.
2. It releases (release-please, from v0.1.0); devicebase.toml names the release (template = "0.1.0") and own = [...] for template files a lab keeps as its own; a lab carries no copy of the list.
3. idealkb's follow.sh and update-pins take their source from the pin (idealkb item follow-source-from-pin), and the template lists its consumers: one hourly job moves both pins, each through the lab's CI, idealkb first.
4. template-drift (research material, failing today) runs in the template's CI (classified, one-source) and in each lab's (pin, equal, no-copy), so a hand edit or a stale lab fails at the PR, not at the next bump.
5. A change to the device layer lands in the template only; labs get it by the release bump. What proves general for every base goes on to idealkb, as hardware did, and leaves the template's list in the same release.
Logic never enters the template (decision 2026-11-17-the-phone-is-data): it reaches labs as lpoco by pin. device.toml's shape is the schema's (decision 2026-11-18-device-manifest-schema-from-rust, template-manifest-schema), not this list's. When git-rhizoid's slice-consumption works, the job moves there; follow.sh is its prototype.
Migration: surya-lab - drop the list copy, take check.yml and tests/health/README.md, pin the release (about an hour, through its first bump); google-walleye-lab - drop the copy, move its rust job to its own workflow, close stale #208, pin (about an hour). Template: classify and release (2-3 h), the check in CI (2 h); idealkb's follow-source-from-pin (about 3 h, idealkb's owner). About one agent-day in all, no phone.

Why
: The author asked how drift is prevented (2026-11-18). Measured (research device-template-drift-measured): it is not - 13 statements were carried to each lab by hand in parallel PRs (9 PRs, one still open and stale), each lab carries a stale copy of the list, three files have two sources and every idealkb release since 0.14.0 opened a false-alarm PR in all three bases, closed by hand; devicebase.toml's pin is a date true of no lab. The mechanism to fix it exists and was already chosen for the template (chain-follow-by-slice); what is missing is small and named: the template's release, its classification, a check that fails, and follow.sh reading its source from the pin. Others agree (research device-template-follow-world): cruft and copier carry a template by a pin and a failing check; projen and copier name which files are kept in step and which are made once.

Rejected
: Keep carrying changes by hand into each lab: it does not scale past two labs; it already left a stale PR, stale list copies and a date for a pin; nothing names drift. Copier or cruft: Python (refused here), a second state file beside the pin, a template engine and three-way merge for repositories that are data. GitHub template plus actions-template-sync: -X theirs overwrites a lab's data and surya-lab has no template history. git subtree or submodule: tad reads queries/, records/ and tables.toml at the root; a prefix breaks it. git-rhizoid now: its slice-consumption is open and its CLI stubbed - the later home, not today's (its items stay on its backlog). The device layer moved wholesale into idealkb: idealkb is domain-free; only what proves general moves, one file at a time. The device layer shipped by lpoco as a 'base follow' command: a third follow mechanism beside follow.sh. Generating every lab file from device.toml (no template files at all): tad needs its statements in the tree, and the schema decision already removes the one file worth generating.

About
: device-template

Research
: device-template-drift-measured

Tracked by
: device-template-follow


<a id="2026-11-18-bringup-steps-generic-in-docs-status-in-each-base"></a>
### 2026-11-18-bringup-steps-generic-in-docs-status-in-each-base

Brief
: Bring-up steps: generic steps and their hard/soft edges in docs; each device base claims its status per step with proof and run; docs pulls it, unclaimed = not known yet

Project
: linux-phone-oco/docs

Date
: 2026-11-18

Decision
: Bring-up steps become data, in two halves joined the way parts already are (decision 2026-11-17-commons-and-device-bases).
1. docs, the commons, keeps the generic steps: bringup_steps (id, title, stage of prepare/boot/console/kernel/power/storage/userspace/lab, ord, applies: any or a class such as boot:android, usb:gadget, power:battery, done_when, proof: a stable check name, proof_kind of host-check/phone-suite/build-check/witness/research, helper: the lpoco command or none, component: the catalogue part whose first light it is, guide: how it is done and the traps met with the records that met them, sources, checked_on) and bringup_step_edges (step, requires, kind hard or soft, group: edges sharing one are alternatives, why). Recorded by tad r bringup-step and bringup-edge; the edge record refuses a cycle. A step first met on one device goes in the catalogue scoped by applies, so there is one graph.
2. Each device base claims its own status per step: a steps table (step, status of done/partial/failing/open/not-needed/unknown, proof: the check it ran, run: the record or test run, proven_on: the image or kernel hash, notes, updated), contract steps = 1 in devicebase.toml, recorded by tad r step. It ships in device-template only and reaches the labs by the template's release (decision 2026-11-18-device-template-follows-by-release); never copied by hand.
3. docs pulls the claims into step_status (device x step) by records/feed-device-steps.sql, as feed-device-parts does. A step a base never claimed is unknown, "not known yet"; a base unreadable or without steps = 1 gives every step unknown and why. A new device made from the template starts with data/steps.json empty, so every step is not known yet until its base claims it - measured-not-claimed. A claim does not expire by age (a passed step stays passed for what it was proven on); proven_on lets a later kernel be told from it, and the runner re-proves.
4. tad q bringup-chain [--device D] reads them: each step in order (depth over all edges, then stage, then ord), its status, proof, run, needs, and ready (every hard need done or not-needed, one per group) or waits - readiness computed, never stored.
5. The guidebook is rendered from the same rows by make render into docs/guidebook.md: a chapter per stage, each step's done-when, needs, proof, helper or the gap, guide, and a column per device; verify keeps it fresh.
6. The helpers map by the helper field: today lpoco bringup image pack/check/swap/bisect, initramfs build, lpoco lab fastboot, flash, provision, suite; a step with none is a helper to write. Later one runner walks ready steps: runs the helper, then the proof, and claims the result in the device's base; a step that changes the phone goes to its keeper's queue (half automated).
7. Milestones may name step:ID@device as they name component: and feature:, so "boots" becomes a set of steps.
Schema, records, query, seed (26 steps, 37 edges) and the failing test: research/bringup-steps/2026-11-18/. The tables, records and queries are docs' owner's to land (AGENTS.md); they are queued, not landed here.

Why
: The author: the precise work of a bring-up is folded under "boots"; he wants every step, how it relates to the ones before and after, a guidebook made from the data, small helpers per step and later a runner; and the general table used by each device base for where it stands (2026-11-18). Measured (research bringup-steps-landscape): walleye's 26 steps are real and each done one has a check and a record; surya's road shows why steps need applies and not-needed; nobody outside keeps steps with edges and proofs, but each piece exists (Nura's per-device Cargo table, LAVA ids and expected lists, BitBake typed edges and stale stamps, Taskwarrior's computed READY, openQA hard/soft). The parts join already works between docs and two bases, so the step status needs no new mechanism. The draft ran in a scratch clone: checks pass, the chain orders, walleye's ready steps are its keeper's real queue.

Rejected
: Steps as more components or more feature_support rows (a step is not a part: it has order and edges, and parts would mix "the kernel reaches init" with "the speaker plays"); steps per device only, in each lab (no shared graph, no guidebook, the next device starts from nothing); status typed in docs (decided against for parts on 2026-11-17: copies drift); edges as a comma list in the step row (no kind, no alternatives, no cycle check); the backlog as the step graph (backlog is one device's work and its tries; a step is generic and outlives the items that did it - items stay linked by run); an issue tracker DAG (beads, GitHub blocked-by: edges without proofs, outside the base); per-driver probe assertions as steps (bootrr's lesson: unstable names, per-board lists; a probe check can be a step's proof, derived from the devicetree as Collabora's kselftest does); a 30-day expiry as for parts (a step proven on an image stays proven for it; proven_on and the runner's re-proof answer regressions); a generated guidebook from prose pages (Nura's guide is hand-written and being rewritten).

About
: bringup-steps

Research
: bringup-steps-landscape

Tracked by
: bringup-steps


<a id="2026-11-18-device-layer-from-docs"></a>
### 2026-11-18-device-layer-from-docs

Brief
: The device layer comes from docs: idealkb, then docs, then every device base, the template one of them; own needs an item, edits go up as PRs, one drift check; rhizoid later, by conformance

Project
: linux-phone-oco/docs

Date
: 2026-11-18

Decision
: Supersedes 2026-11-18-device-template-follows-by-release (its classification, made-once list, failing check and hourly job stay; the source of the device layer moves). The author's picture, taken with one correction: the template is a device base, but it is also the seed new bases are copied from, so it keeps its made-once files.
1. Three layers of files, each file one owner at the layer that owns its meaning: idealkb (domain-free) -> docs (the commons) -> every device base. docs gives the device layer: the statements a device base runs (phone-queue, phone-next, parts, part, device, backlog-status, backlog-needs, test-run, lane-next, phone-stands) and a marked part (marker device) of tables.toml declaring devices, parts, test_runs, test_results and, when it lands, steps - kept in docs under device-layer/, beside the catalogues and the feeds that read the claims, so a contract change (parts, steps) is one change in one repository. docs' generic list says #! pin = devicebase.toml, #! marker = device, #! from = device-layer/ (read from that folder in docs, laid at the base's root: idealkb's follow.sh, item idealkb-slice-from-prefix). docs takes device-template's place in idealkb's ./sources; docs already releases; the job moves a base's device-layer pin only when a file of the list changed (idealkb-skip-unchanged-slice), so a docs release that does not touch the layer opens nothing. Each base pins each source it takes files from, by name (Gentoo's masters): idealkb.toml and devicebase.toml (source = "linux-phone-oco/docs", version, own).
2. device-template is a device base like the others: it pins idealkb and docs, its CI runs the checks a lab runs, and docs' release gate asks it first (followers-answer). It gives nothing by a list; it keeps the made-once files (device.toml example, README, devicebase.toml, idealkb.toml, oco.toml, provision/packages.txt, data/ empty) that Use this template copies, so a new base is born pinned. Its generic list goes; template-drift.sh keeps its classified check.
3. Files come down, rows go up, changes go up as change requests. Claims (parts, steps) stay pulled by docs' feeds at main. A change to a followed file is made at its owner, upstream first (the kernel's rule): a base that needs one opens it in docs or idealkb and the pin brings it back within the hour. When a base edits a followed file anyway, the job, besides its PR in the base, opens the same change as a PR on the source at the pinned release and records an upstream item in the base (copybara's change request; idealkb-exit3-sends-up).
4. own is a named override with a status (Yocto's Upstream-Status, DEP-3): a file a base keeps as its own may differ from its source only while an upstream item of the base names it (on its way up) or the pin file says why it stays (own_why); a base whose tables.toml is its own keeps the source's marked part as the pin gives it. Otherwise the follow fails (idealkb-own-needs-item). docs' six own statements go first: each goes up to idealkb as an item or is dropped for idealkb's (docs-own-statements-up).
5. One drift check over every edge, run on a schedule, each FAIL an item for the edge's owner (linux-next's way): graph-drift.sh (research material) in docs' CI daily - slices, own, the device layer, tad pins and their consumers, the lpoco pin in lab.toml, fork tracking.
6. Forks: a daily lab job fetches each fork's upstream into its tracking branch (sxmo master from sr.ht) and test-merges each topic onto it, a conflict reported as an item; a topic upstream carries is found by git cherry (patch-id) and retired. Decision 2026-11-18-upstream-forks otherwise unchanged.
7. git-rhizoid exists, scoped as the follow tool for every edge a repository has - a slice, a tool pin, a cutting - with one status over them all and both directions; never a template engine, a merge of data or rows (feeds stay docs'). Built after 1-6 work, in order, each replacing shell only once it passes the shell's tests: status (read-only; passes graph-drift.sh), follow (passes idealkb's bin/test-follow.sh fixtures byte for byte and keeps the three things idealkb names: the pin names its source, one owner per file, the followers' gate before a release - then update-pins calls it), send-back (the change request and the item), cuttings (tracking from any git URL, topic and integration branches, retire by patch-id, a distro package pin). Until then the shell is the tool.
Migration, about two agent-days, no phone: idealkb from-prefix and skip-unchanged (~2 h), own-needs-item (~2 h), exit3-sends-up (~3 h) - idealkb's owner; docs device-layer/ with its list and the sources switch (~3 h), its own statements up (~2 h), its tables' idealkb part (~1 h), graph-drift daily (~1 h) - docs' owner; the template turned into a follower (~1 h); each lab: devicebase.toml names docs, drops its list copy, takes the device part at the first follow (~1 h each); tad consumers +3 and docs' tad (minutes, tad-engine's owner); lpoco pin moved by a job or says why it holds (~1 h); the fork tracking job (~2 h). rhizoid after: status ~1.5 days, follow by conformance ~2, send-back ~1, cuttings ~2-3.

Why
: The author (2026-11-18): develop git-rhizoid without reimplementing a wheel; the device-template's graph got mixed up - docs' shared parts should be inherited by every device base, the template being one more device, with changes pulled and pushed upstream with the least resistance and drift. Measured (research base-graph-measured): 12 edges, 3 moved by a job, 6 by hand, 5 behind today (graph-drift.sh: 36 FAIL); nothing carries a change up - own is a one-way exit (docs' six own statements differ from idealkb's and no item names them; docs cannot record --supersedes through its record, missing since idealkb 0.14.0), an edited followed file stops at a person; the parts contract is declared by the template and read by docs, and bring-up steps would repeat that split. The world (research base-graph-world): every mature layered project gives a file one owner at the layer that owns its meaning, names its overrides with an upstream status that fails when missing (Yocto, DEP-3), pins each ancestor by name (Gentoo), works upstream first (the kernel) and reports drift on a schedule to each owner (linux-next); no Rust or shell tool carries root-level files down and changes up but copybara (JVM), and idealkb's follow.sh already lays slices in ~250 tested lines. So the gaps are rules and one owner, not a new mechanism: moving the device layer to docs puts each contract in one repository and removes a release train and a third owner of 14 files at about one agent-day more than the superseded route; rhizoid is worth building because the gap is real, but only behind the shell's own tests.

Rejected
: The superseded route as it was (the template a middle source with its own releases): the parts and steps contracts stay split between the template (declared) and docs (read), a third release train and owner for 14 files, and docs' catalogue ids still reach no base; about one agent-day, but it keeps the mix-up the author named. The device layer at docs' root: docs would carry phone queries over tables it does not have. Device bases following all of docs: docs' statements are the commons', not a device's. The layer into idealkb: idealkb is domain-free; what proves general moves there one file at a time, as hardware did. A chain of four (idealkb, docs, template, labs): every contract change two hops. The template only a GitHub template with no pin: the next base is born unpinned. git subtree, subrepo, submodules: a prefix, and tad reads its statements at the root. josh: one monorepo as the truth, a base cannot keep its own variant, a proxy to run, push back between separate repositories unknown. copybara: a JVM 21 and Starlark for 7 followers in 2 directions; its change request is taken, not its runtime. Android repo, copier, cruft, gbp-pq, b4: Python, refused; copier/cruft also have no way up. Nix inputs: the store, not files, and no patching in place. stgit: fine on a topic branch by hand, not needed by the graph; topgit: dormant. Labels that only warn (DEP-3: 9.4% forwarded): own without an item fails. git-rhizoid now, replacing follow.sh: the shell works and is tested; a port without conformance risks every base, and the gaps are rules, not tooling. git-rhizoid never: the author asks for it, and both directions for root-level slices and the cutting case have no tool in the house's languages.

About
: device-template

Research
: base-graph-measured

Supersedes
: 2026-11-18-device-template-follows-by-release

Scope
: docs (owner orchestration), idealkb (its owner), device-template, surya-lab, google-walleye-lab, lab-machine, tad-engine, the upstreams lane, git-rhizoid; the template builder

Tracked by
: base-graph


<a id="2026-11-18-bringup-steps-phone-stages-and-goal-steps"></a>
### 2026-11-18-bringup-steps-phone-stages-and-goal-steps

Brief
: The phone after Linux runs is 11 more stages of generic steps in docs; groups of groups are goal steps (linux-runs, daily-usable-phone, complete-phone); prior art stays in sources and research

Project
: linux-phone-oco/docs

Date
: 2026-11-18

Decision
: Amends 2026-11-18-bringup-steps-generic-in-docs-status-in-each-base; the rest of it stands.
1. The bring-up goes on past 'Linux runs' as data in the same three tables, no schema change: 11 stages after lab (coprocessors, display, audio, modem, calls, radios, sensors, camera, sleep, shell, upkeep) and a goals stage, 80 steps (4 into power, 2 into the empty lab stage) and 186 edges, recorded by ikb from research/bringup-steps/2026-11-18-phone-stages/seed-phone.sh. Generic stays generic: applies scopes a step to soc:qcom, radio:cellular, form:phone or power:battery; each device claims its status in its own base, as decided.
2. Steps nobody has done are in the graph too, with their proof named to write and 'World gap' in the guide (VoLTE, the hardware ISP, waking for calls, the SoC floor, whole-stack recovery, charging while off): they show not known yet, never absent.
3. Groups of groups are goal steps: a step that does nothing but need others, done when all its hard needs are done or not-needed (as a systemd target). linux-runs closes the generic bring-up; daily-usable-phone needs linux-runs and 19 more; complete-phone needs daily-usable-phone and every other phone step. Stages stay one level, a chapter each. A milestone names a goal on a device (milestones-name-goals).
4. The boundary: steps end where the hardware works and lasts; apps and services (Android apps, banking, sync, backup, push for apps) stay features.
5. Prior art lives where it is: sources (one per document, with what we take), research (per question) and landscape (per project); a query gives a subject's prior art (prior-art-query) and landscape gets a record (landscape-record). No new table.
6. The test: research/bringup-steps/2026-11-18-phone-stages/daily-phone.sh - the shape (no empty stage; every phone step under a goal) passes; for each device it fails until every step daily-usable-phone needs is claimed done or not-needed.
On the first decision's open questions, kept at their defaults: (a) the stage list grew from 8 to 20 rows with no schema change, which bears out stages as rows; the step size holds - one done-when, one proof, the size of a UBports feature id or a CTS case. (b) Milestones stay sets of steps; a goal makes the set one term. (c) Claims still never lapse by age; reliability is answered by steps of its own (kernel-upgrade-keeps-steps, days-without-reboot, cycles-repeat-clean) and by proven_on, not by expiry.

Why
: The author (2026-11-18): the 7 stages of 26 steps bring Linux up on any hardware; what completes a modern smartphone, and can steps be detailed, grouped and grouped again, without over-engineering? Measured (bringup-steps-coverage-map, bringup-steps-phone-stages): the first research stopped at the rootfs; surya's records hold about 50 real phone steps with proofs; UBports gates by stages over feature ticks, Sailfish names suspend and act-dead charging, the CDD and the HAL list name the areas, Weiss names reliability; nobody keeps phone steps with edges and a proof per device. The goal step needs nothing new: the edges already carry groups, and the test found a step no goal needed (suspend-wakes-quiet) on its first run.

Rejected
: Nested stages (a parent_stage column, groups of stages): a second tree the edges already carry, kept in step by hand. A layer column on stages (Linux / phone): a goal step says it without a schema change. UBports' weights and percent: a percent hides what is missing. CDD-shaped stages (about 150 handheld MUST ids, many Android's own) and one stage per HAL family (about 20, too fine for chapters): kept as cross-checks in the material. Phone steps per device in each lab: no shared graph, the next phone starts from nothing. Steps as features or components: an outcome has no order. A prior-art table or a prior-art folder in docs: a third copy of sources and research that drifts. Expiring claims for reliability: a passed step stays passed for what it was proven on; reliability is its own steps. Leaving world gaps out until someone does them: they would be forgotten, not shown unknown.

About
: bringup-steps

Research
: bringup-steps-phone-stages


<a id="2026-11-18-workarounds-read-as-one"></a>
### 2026-11-18-workarounds-read-as-one

Brief
: No scripts folder or repo: a workaround - script line or lane rule - is marked WORKAROUND(ITEM) where it stands, and one reader gives its item, state and way out

Project
: linux-phone-oco/docs

Date
: 2026-11-18

Decision
: No scripts folder, no scripts repo, no table of scripts; nothing moves. What needs a state and a way out is the workaround - a script's line or a lane's rule that stands in for a fix - and it gets one marker and one reader, the same for both.
1. The marker: `WORKAROUND(ITEM): what it stands in for`, on the line where the workaround stands - a script, the lane's AGENTS.md (where a lane rule is written once; briefs and items point at it, they do not restate it), a kernel command line, a recipe - never only in a record's note. ITEM is an upstream item (the fix goes to our fork, then upstream) or a backlog item (the fix is our own work: a kept kernel, an lpoco verb), in any base.
2. The reader: ideal-agent's scripts/workarounds (decision our-fork-ships-the-fix), extended upstream in ideal-agent: it reads ITEM in backlog as well as upstream_items, across the bases given (--base repeatable); it reads sites only (not data/, rendered docs/, research material, nor AGENTS.md's example); and it prints for each marker its site, item, state and way out: 'way out: patch to UPSTREAM' (or 'carried in FORK: due once the device runs it'), 'way out: our work, backlog ITEM in BASE', or 'due: retire' (item done, landed, applied, or not known). A rule and a script read the same line.
3. Who reads it: the patrol runs it over each lab at origin/main and files what is due as a sign to the lane; a builder or keeper that lands the fix removes the marker in the same change.
4. Every other one-off keeps the home it has and the record that already names it: research material stays frozen beside its row; a test script beside its test row; a lab script that is kept and rerun goes under the lpoco roof by decisions 2026-11-17-health-checks-shell-and-rust and 2026-11-18-phone-side-pieces-under-the-roof; scratch stays scratch, and what is worth keeping lands as research material. Device-specific scripts stay in their base: walleye's tests/host (its images' checks) and build/ (its try recipes), surya's sleep/, lab/, dt/, adsp/, ui/ and tests/health.
5. Language: shell for one-offs that run commands and read their lines, rust-script for one-off analysis with numbers, timing or states - the 2026-11-17 decision stands; no Python (surya's dt/*.py are stale, not ported).

Why
: Research oneoffs-and-workarounds-measured. The one-offs that matter already have a record and a home (66 of 97 named by a row; the reused ones called by a Makefile or another script); no lab script is shared by two devices, so a common place would hold nothing in common. The workaround is the class that rots unseen: 2 live, 0 marked where they stand, and the reader today counts records as sites and calls a backlog item 'not known' - so surya's bite rule, which the author named a workaround kept in heads and briefs, has no line anyone can find or retire. Others keep helpers alive by an owner, a caller and an exit condition (kernel scripts/, git contrib/ and its 2025 sweep, Homebrew taps, Scripts to Rule Them All), not by a folder. The marker and reader exist (ideal-agent 0.3.47); extending them costs hours, a table or repo costs a schema, a migration and a second place to keep. The author asked to weigh, not to build: 'not to take my words'.

Rejected
: Nothing changes: the bite rule stays in heads and notes, the reader stays wrong on every lab (7 FAIL in workarounds-read.sh). A scripts folder in docs, or a contrib/ in lab-tools: moves research material away from the row that names it and lab scripts away from their device, holds nothing shared (0 lab scripts in two bases), and a folder alone rots (git swept contrib/ in 2025). One scripts repo, each phone base carrying a git-rhizoid rhizcut and sending generic scripts up (the author's addition, the idealkb -> docs -> base chain of decision 2026-11-18-device-layer-from-docs): nothing generic to carry today - the generic ones have homes (install-*.sh from idealkb, phone and lab tools under lpoco in lab-tools, agent scripts in ideal-agent); rhizoid v0.1.0 has status only, follow by conformance and cuttings are later steps, and the docs -> base chain it would ride is not built (graph-drift 36 FAIL); idealkb's follow.sh (#! from = DIR/) and send-up.sh could carry files now, so reconsider when a second device needs the same lab script - and try lab-tools first. A table of scripts (purpose, state, item, way out) per base or in docs: about 230 hand-kept rows that rot like the scripts, a schema change, and the state is already in the item. A header on every script: costs every script a line, most never rerun; only workarounds need the item. rust-script by default for one-offs: 227 of 230 are command-and-read plumbing, where shell is shorter and needs no build; cargo -Zscript is not stable to build on.

About
: workarounds

Research
: oneoffs-and-workarounds-measured


<a id="2026-11-19-nura-relation"></a>
### 2026-11-19-nura-relation

Brief
: Nura is recorded as one landscape row and one upstream (nura-pmaports, human-only); we owe it a README line and AGPL directions on our apk page; agents send it nothing

Project
: linux-phone-oco/docs

Date
: 2026-11-19

Decision
: Nura (formerly postmarketOS, renamed 2026-09-27) is the distribution our phones run; the relation is kept in the records that exist, not a new page or table: landscape row nura (what we take, what we leave, how we give back), upstream nura-pmaports (how: only the author himself, by Nura's AI policy), alpine-aports narrowed to Alpine's own, and the two landscape rows that aimed to contribute our tests to Nura's CI corrected. What we owe and do: one line in each lab README naming Nura and Alpine (built-on-nura-line); the apk repository's page names each package's origin, licence and source, checked in CI (apk-pages-origin-licence). What we depend on and guard: surya's base image named by hash and kept outside a tree queued for cleanup (surya-base-image-named); the Nura names lpoco relies on in one place and the base boot entry read from the phone (lpoco-nura-names-one-place). Giving back: no agent drafts anything headed to Nura - patch, test, report, comment or wiki line, not even for the author to send; our work reaches Nura through the upstreams it packages; anything direct is the author's own act (nura-give-back-by-hand). Amends the upstream-forks rule 'mail on the author's word, Assisted-by' for Nura: there it is the author's own work or nothing.

Why
: Measured on origin/main 2026-11-19: surya runs Nura v26.06 whole and lpoco hard-codes its boot names, but nothing of Nura's is redistributed, so we owe it credit, not licence duties; sxmo-utils (AGPL-3.0-only) is what we redistribute, and our page lacks the source directions its 6(d) asks. Nura forbids contributions fully or in part created by generative AI (nura-ai-policy), naming no kinds; its CoC and wiki rules reach issues and wiki text, so the only line that keeps the author clear is that agents prepare nothing for Nura. Mobian, Ubuntu and Nura itself name their parent in one line where readers meet them, plus one structured entry; our landscape and upstreams tables are that entry. The relation already lives in 45 sources, 4 landscape rows and 20 research rows: what was missing was one row saying the whole, a correct upstream, and the two gaps (credit, source directions). The author asked to keep it small.

Rejected
: A credits page or a per-project relations page in docs: duplicates landscape and upstreams, and a face page is the owner's schema; a line in each README is what derivative distributions do. A new relations table: the landscape record already holds what a project is for us. Nothing at all: leaves the upstream row pointing pmaports at Alpine, the AGPL directions missing, and two landscape rows aiming at a contribution the policy forbids. Mirroring or vendoring Nura (images, packages): costs storage and upkeep for a risk one named and kept image covers; v26.06 is already the pin. Agents preparing reports or test results for the author to file under his name: 'in part created by generative AI' covers a draft he only edits, and the CoC names using the tools; it would put his standing in Nura at risk. Joining Nura's hardware CI with our tests: the tests are AI-made, so not contributable; a farm slot is the author's own choice. Renaming every postmarketOS mention in our code and records now: source titles quote real documents, and Nura has not renamed boot-deploy's names or packages yet.

About
: nura-relation

Research
: nura-relation-how-it-stands


<a id="2026-11-19-base-distro"></a>
### 2026-11-19-base-distro

Brief
: Recommended for the author's word: stay on Nura, carry a thin device layer in our own apk repo via the conveyor; walleye starts on it; Mobian the fallback, on named triggers

Project
: linux-phone-oco/docs

Date
: 2026-11-19

Decision
: A recommendation for the author's word - moving surya's OS is his call. Stay on Nura and carry a thin device layer in our own apk repository, built, signed and published by the package conveyor. surya stays on Nura v26.06 as it runs; nothing is reinstalled. The layer is what we already carry - lab tools, sxmo-utils@lab, test kernels from grenudi/linux - plus our own kernel and device packages wherever Nura carries none, walleye's first. walleye starts on the same base: an Alpine 3.24 / Nura v26.06 userland with walleye's kernel and device packages from its lab's own repository through the conveyor, and no fork of pmaports (walleye-rootfs-on-our-layer). Each device's facts the layer packages (kernel tag and config, boot image addresses, firmware list) are kept in its lab's base as data, not only inside an APKBUILD, so a later move costs packaging, not knowledge. Mobian is the named fallback: its SM7150 family is measured off the phone first (mobian-sm7150-offphone), and a move is reconsidered when a trigger fires (base-distro-triggers): Alpine adopts an AI ban (council #697), Nura archives or drops qcom-sm7150, or Mobian ships an SM7150 image on a maintained kernel. Giving back with this pick: device work goes to the kernel (sm7150-mainline, the lists) under the author's sign-off, open on any base; Alpine aports while #697 stays open; Nura only by the author's own hand (2026-11-19-nura-relation); sxmo stays closed by SourceHut's terms whatever the base (giving-back-by-distro).

Why
: We already do not maintain an OS: for surya, Nura carries the device package, the kernel package (sm7150-mainline's tags, 7.1_rc3), the Qualcomm daemons and the UI, kept by the SoC's own mainline people; we carry a thin layer (base-distro-candidates, nura-relation-how-it-stands). Every other base would make the layer thicker, not thinner: no Arch-based, Fedora, openSUSE or NixOS distribution carries any SM7150 or MSM8998 device - on them we would carry the kernel, device, firmware, boot config, the Qualcomm daemons (AUR-only on ALARM, measured) and sxmo, which is our own phone OS. Mobian is the one real alternative for surya, but measured on 2026-11-19 its SM7150 kernel (6.18.51) and support package sit in staging only, no image is published, and the branch has been idle since 2026-09-13 - a move today trades a maintained 7.x port for an unpublished 6.18 one. What a move buys is giving back to the distribution's own packaging; our device work goes to the kernel, open on any base, and sxmo is closed by SourceHut on any base, so the gain is small today and grows only if Alpine closes too - hence that trigger. One base for both phones keeps one packaging lane (the conveyor has pacman and apk, no deb) and one set of lab tools; walleye's nearest prior art (porthole-dev's taimen pmaports work, Nura's archived msm8998 packages) is in the same shape. The author's word on the Halium route, verbatim: "no ubuntu touch its premise is stupid and in vane from the day one, they made 0 upstream contributions beside halium, and they are the one ones who use halium this day".

Rejected
: Ubuntu Touch, on the author's word (verbatim): "no ubuntu touch its premise is stupid and in vane from the day one, they made 0 upstream contributions beside halium, and they are the one ones who use halium this day". Droidian with it: the same Halium route (Android vendor kernels, surya 4.14.221), against mainline-first. Moving surya to Mobian now: reinstall with no upgrade path and the author's hands to flash; an image built from mobian-recipes' staging recipe that nobody has published or measured; the kernel back from 7.1 to 6.18 and our grenudi/linux topics rebased onto it; a deb lane the conveyor does not have; lpoco's boot names (pmos.conf, boot-deploy's title) rewritten for Mobian's boot; sxmo 1.18 packaged as a deb by us (Debian has 1.12); every surya proof measured again - roughly 25-40 agent-hours plus a witnessed flash and risk to the reference device, for a base whose SM7150 branch is idle. Kept as the fallback instead. Arch Linux ARM with our own pacman repository: healthy and generic, and the conveyor already has pacman, but its kernel drives neither SoC and the Qualcomm daemons and sxmo are AUR-only, so we would maintain the phone OS on top - the burden asked to avoid. DanctNix: Pine64 only, one maintainer, forbids LLM-written work. Manjaro ARM: without an ARM maintainer. Fedora / Pocketblue: a dormant sm7150 COPR, no device, two people; we would carry everything. openSUSE Mobile: one volunteer, neither SoC. Mobile NixOS: one maintainer, neither device (walleye dropped in 2023), forbids LLM-written work, sxmo not in nixpkgs. A fork of pmaports for walleye: a second OS tree to rebase; our own packages on Nura's binary repository need none. walleye on a different base than surya: two lanes and two sets of tools for one lab.

About
: base-distro

Research
: base-distro-candidates

Tracked by
: base-distro


<a id="2026-11-19-hardware-test-layer"></a>
### 2026-11-19-hardware-test-layer

Brief
: Recommended for the author's word: hardware tests run in a no-shell layer (the same Nura image at multi-user.target); the shell is a later layer; the sxmo fork, series and lab apk retire

Project
: linux-phone-oco/docs

Date
: 2026-11-19

Decision
: A recommendation for the author's word - what surya runs is his call, and the change is the surya keeper's. (1) Hardware tests run in a hardware-test layer with no phone shell: a tty with getty and ssh, the system services, lpoco-health and lpoco-awake, and nothing that suspends, locks or reacts to keys unless a test asks. On surya it is the image it runs now (Nura v26.06), booted from a second boot entry with systemd.unit=multi-user.target: no display manager, so no sxmo session; the sxmo entry stays beside it. Once proven, the test layer is the lab's default boot and the shell entry is chosen for shell tests. (2) The user-experience layer - sxmo, Phosh or Plasma Mobile - is a separate, later concern, tested on its own once the hardware steps pass: the bring-up steps' shell stage carries it, including each shell's own idle-suspend hold-off and its real suspend. (3) The sxmo fork (grenudi/sxmo-utils lab branch, tag lab-20261118.1, three topics), its three upstream items and the sxmo-utils@lab apk are retired: surya goes back to Nura's own sxmo-utils, lab-tools drops the packaging, the fork is archived with its history. The device profile stays upstream (1fd7822). (4) lpoco-awake stays as the lab's policy (a lab phone on USB stays awake unless a test asks), no longer a workaround for sxmo. (5) New devices' first root filesystem is the test layer: no UI package (walleye-rootfs-on-our-layer, decision 2026-11-19-base-distro). Amends 2026-11-18-upstream-forks for sxmo-utils only, and the thin layer of 2026-11-19-base-distro (it no longer carries sxmo-utils@lab).

Why
: Measured (test-layer-sxmo-cost-measured): ~70 PRs, ~13 h surya unreachable, three of the author's hands and ~17 lane-hours over a day and a night went to sxmo's suspend policy and our ways of living with it; most of the spend was our response (fork, series, apk, package swap, migration), which a layer without a shell makes unneeded. The suspend steps that matter for hardware (s2idle-cycle-returns, radios-survive-suspend, suspend-way-back) are already proven by lpoco-health's own cycle, shell-free. The same image at multi-user.target is the cheapest honest split (test-layer-landscape): no reflash, a command-line change with the lab's boot-count fallback, the shell kept for its own stage. The series has no agent path upstream: SourceHut's terms bar LLM-written content since 2026-09-10 (giving-back-by-distro). The author proposed the split on 2026-11-10 (surya-lab shell-free-base) and again on 2026-11-19: 'for hardware support tests we dont use any shells at all and use our own simple tty setup'.

Rejected
: A fresh Nura ui=console image built by pmbootstrap and flashed: the cleanest baseline, but 4-8 h, a witnessed flash and the provisioned state redone, for a split the boot entry gives at once; kept for new devices and as a later step if the entry shows leaks. Swapping the UI in place (apk del sxmo, add ui-console): loses the UX layer, no official doc, autologin and tinydm leftovers. Two root filesystems chosen by pmos.root_uuid: needs space, boot-deploy may rewrite hand entries, undocumented on phones. Keeping sxmo and taming it (lpoco-awake, gates, the fork's series): the status quo that cost the 70 PRs, a tax on every suspend test, and a series with no way upstream. initramfs-only tests (walleye's bare init, Nura CI's hook): right for boot, console and kernel stages, not for coprocessors, audio and modem on surya, which need the rootfs daemons. Phosh or Plasma Mobile as the lab's shell instead of sxmo: each brings its own idle suspend (gsd, PowerDevil) - the same problem in another form.

About
: test-layer

Research
: test-layer-sxmo-cost-measured


<a id="2026-11-19-base-distro-any-arm-base"></a>
### 2026-11-19-base-distro-any-arm-base

Brief
: Amends base-distro: any general aarch64 base will do - we keep a base-neutral device layer and no OS burden; surya stays on Nura because it carries surya's layer; walleye's base is a close call

Project
: linux-phone-oco/docs

Date
: 2026-11-19

Decision
: Amends 2026-11-19-base-distro, still a recommendation for the author's word. The base is any general aarch64 systemd distribution; a mobile distribution is not needed for what it is, only for what it carries. What we keep for each phone is a device layer (kernel and dtb, boot glue, firmware, UCM and config, the few Qualcomm daemons and phone scripts a base lacks, initramfs and image config), written base-neutral (device-facts-as-data), and we never take OS burden: no fork of a base's package tree, no patched general package to rebase, no base past its end of life. The base for a device is chosen by how much of its device layer the base carries, then by one conveyor lane for the lab, then by giving back. surya stays on Nura: Nura carries its whole layer (~13 packages, kept by the SoC's own mainline people), against ~8 small packages of ours on Debian, ~9 on Fedora, ~13 on Arch Linux ARM, plus a reinstall. walleye stays on the same base by default (Nura saves it the Qualcomm daemons, the phone scripts and the boot.img rewrite, and keeps one apk lane), but its layer is ours on every base, so its base is a close call the author may set otherwise - Debian, if he wants walleye's device layer to be something a distribution can take from us. The fallback is no longer Mobian alone but any general base: Debian first (packages most of the Qualcomm userspace, allows the author's AI-assisted work), Fedora second, Arch Linux ARM third (the pacman lane exists, the Qualcomm daemons would be ours).

Why
: The author, verbatim: "we have looked at mobile distributions but why do we even have to make such difference ? i mean cant we just use any upstream linux distro that supports arm , what holds us ? do we need to keep phone os, at least its base distribution form with some special care ? i mean, for de/shell we can craft/use whatever we like that doesnt really what makes a burdain of maintaining our own linux distribution os(btw what are the burdains, would be nice to list them exactly) ?" He is right, and the first decision counted device-layer items (a kernel that drives neither SoC, AUR-only Qualcomm daemons) as OS burden. Measured (research base-distro-device-layer): nothing a phone needs is OS burden; the kernel, boot glue, firmware, UCM, config, phone scripts, initramfs and image config are device layer on every base, ModemManager, feedbackd, callaudiod and iio-sensor-proxy are in every general base, and qrtr, rmtfs, tqftpserv, qbootctl in Debian, Fedora and Alpine. The OS burdens - toolchain, thousands of packages and their security fixes, releases and upgrades, archive infrastructure and signing, installer images, archive QA - we carry on no base. So the choice is a matter of whose hands the device layer is in: for surya, Nura's; for walleye, ours anywhere. With sxmo dropped for a bare tty test layer (decision 2026-11-19-hardware-test-layer), the hardware layer needs only what every general base packages, which removes the last tie to Alpine but does not make a move pay for surya.

Rejected
: Keeping the first framing (mobile distributions only, Arch Linux ARM and others as "carrying the OS"): it counted device layer as OS burden. Moving surya to a general base now: the same layer we get from Nura would become ~8-13 packages of ours plus a reinstall and a witnessed flash, with sxmo dropped roughly 20-30 agent-hours, for nothing Nura does not already give. Choosing walleye's base by mobile-ness: no base carries walleye, so it is chosen by cost and giving back.

About
: base-distro

Research
: base-distro-device-layer

Amends
: 2026-11-19-base-distro

Tracked by
: base-distro


<a id="2026-11-19-device-layer-declared-once"></a>
### 2026-11-19-device-layer-declared-once

Brief
: Taken: each phone's device layer declared once in device.toml [layer], packed per format by lpoco layer pack (nfpm), apk then deb; upstream first; carried out by agnostic-layer's items

Project
: linux-phone-oco/docs

Date
: 2026-11-19

Decision
: A recommendation for the author's word. Each phone's device layer is described once and packed for every base; the base stays postponed, as he asked.
1. Declared once: device.toml gains [layer], typed in lpoco-manifest with its schema (decision 2026-11-18-device-manifest-schema-from-rust): the files with their kind (data, config, unit, script) and where they go under /usr, dependency tokens, the kernel (tree, tag, config fragment, dtbs), the boot method (efi-kernel-install, android-bootimg with [boot]'s addresses), the firmware method (extract-from-partitions or files), the early modules. What is device layer moves there from [[flash.overlay]]; lab-only overlays stay.
2. Packed per format by one command: lpoco layer pack --format apk|deb|rpm|archlinux writes an nfpm config and packs; the conveyor signs and publishes each format in its own lane. Generated per device, every format: file lists, dependency names through a token map in lpoco, systemd presets instead of enable scriptlets, an initramfs drop-in for each of mkinitfs, initramfs-tools, dracut and mkinitcpio from one module list, Nura's deviceinfo, /usr/lib/kernel/devicetree. Hand-kept once per base, never per device: the kernel package's scriptlet, the boot trigger where a base has none (walleye's boot.img: a kernel-install plugin, a libalpm hook on Arch; on Debian qcom-phone-utils already does it, on Nura boot-deploy), the token map's column, the conveyor lane. lpoco layer export writes Asahi's contract too - the tree and a Makefile of install targets - for a distribution that packages us natively.
3. Formats in order: apk (the lane runs; surya stays on Nura, which carries its layer), deb second (the author's leaning, and Debian allows his AI-assisted work), then rpm and archlinux when asked. The base for a device becomes which repository it installs from, chosen when its deb installs and boots - not before.
4. Upstream first, per piece: kernel drivers and dts to Linux (surya through sm7150-mainline), each base's kernel config to its kernel team, redistributable firmware to linux-firmware, OEM-signed firmware never packaged but extracted from the phone (droid-juicer, msm-firmware-loader), UCM to alsa-ucm-conf, hwdb to systemd, haptics themes to feedbackd-device-themes, walleye's boot glue to qcom-phone-utils; what an upstream takes leaves our layer. Each sent under the author's sign-off where its policy allows (giving-back-by-distro); Nura only by his own hand.
5. Bring-up: one generic step, device-layer-packaged, its helper lpoco layer pack with the format an argument - not a step or helper per format; update-applies and kernel-upgrade-keeps-steps prove it per base.

Why
: The author, verbatim: "for distro i think debian, but i would like to postpone it a bit and consider how we could work and contribute distro agnostic or something". Research device-layer-agnostic-prior-art: Asahi, the strongest prior art, keeps five distributions by one upstream source with install targets and a thin recipe per distribution, and its cost is in the hand-kept recipes (asahi-alarm's fork, Debian's unmerged patch) and the kernel fork, not in the packaging tool; its cure is upstream-first. Our layer is small and mostly files (base-distro-device-layer: surya ~8 packages on Debian; walleye's wholly ours), the facts are already typed in Rust (lpoco-manifest), and nfpm packs prebuilt files into all four formats from one config - so generating per format costs one packer, once, and a new device or format costs no recipe. surya's EFI boot glue is one data file under kernel-install (/usr/lib/kernel/devicetree), walleye's boot.img glue already exists in Debian (zz-qcom-bootimg). Postponing the base is cheap this way: the deb is built beside the apk, measured by the same test, and the move becomes a choice of repository. Cost (estimates): types 3-4 agent-hours, packer 8-12, apk via nfpm 2-3, deb lane 6-10, rpm lane 6-10, archlinux 3-5, walleye's boot trigger 4-6; a new device's [layer] 2-4. The first step settles the largest unknown cheaply: the failing test (test-layer-apk-and-deb.sh) packs surya's layer as apk and deb and shows whether nfpm's apk installs under Alpine 3.24's apk-tools.

Rejected
: Asahi's own pattern as it is - a Makefile and a hand-kept recipe per device per format (8 for two phones and four formats): its drift is what asahi-alarm's fork and Debian's unmerged patch show; its Makefile contract is kept, generated, as lpoco layer export. Native recipes generated per base and built in each base's container (systemd under mkosi, OBS): four templates and four toolchains for a quality that matters only once a distribution takes the recipe, when its packager writes it from export; kept for that day. Image-only (mkosi trees, today's flash overlays): no upgrades through the package manager and nothing a distribution can take; Nura is edge-only in mkosi. Packaging into each distribution's tree as the way to stay agnostic (Mobian's qcom-support, pmaports): that is giving back, done piece by piece where policy allows, not a description we keep. fpm (Ruby, a runtime we avoid) and melange (apk only) instead of nfpm. Choosing Debian now: the author asked to postpone; with both formats built the choice costs a repository switch later, not a repackaging. A bring-up step or helper per format: the format is an argument, the steps stay generic.

About
: agnostic-layer

Research
: device-layer-agnostic-prior-art

Scope
: lab-tools, the device bases (surya-lab, google-walleye-lab, device-template), the conveyor's use by them

Tracked by
: agnostic-layer


<a id="2026-11-19-procedures-chain-small-device-agnostic-steps"></a>
### 2026-11-19-procedures-chain-small-device-agnostic-steps

Brief
: A procedure, attended or not, is a chain of small device-agnostic library steps keyed to bring-up step ids; a lane's file only chains them with its device's values

Project
: linux-phone-oco/lab-tools

Date
: 2026-11-19

Decision
: (1) A step is a small library function in lab-tools, keyed to a bring-up step id where one exists (boot_once, read_dmesg, check_probe(driver), wait_for_usb, ask_author, back_to_known_good); it takes its device values from device.toml or its [layer] table, never hard-coded. (2) A lane's procedure file only chains those steps with its own values; a step written in a lane is a candidate to move into the library as soon as a second device needs it. (3) One step type serves the attended runner (lpoco-attended) and the unattended bringup-step-runner, so an attended procedure and a nightly health run are the same chain. Carried by backlog lpoco-attended and bringup-step-runner.

Why
: The author, 2026-11-19, relayed verbatim by the Top Coordinator: "is test procedures are small so that they can be later on chained together and extracted into general tools that will work for any device ? do we have that reflected somewhere in our structures ?" It was only partly there: the bring-up steps with proofs from device-template, practice 20 (an action past three asks for a tool), and lpoco-attended's note to share a step type.

Rejected
: Each lane's procedure as its own program with device values inline: it cannot be chained or reused on another phone. Two step types, one attended and one unattended: the same check written twice, and a nightly run that proves something different from what the author attended.

About
: bringup-steps


<a id="2026-11-19-attended-in-bringup-library"></a>
### 2026-11-19-attended-in-bringup-library

Brief
: lpoco-attended is a module of lpoco-bringup: a lane's entry file is a rust-script list of step/check/ask_author calls over actions sh, phone, phone_root

Project
: linux-phone-oco/lab-tools

Date
: 2026-11-19

Decision
: The runner lives in lpoco_bringup::attended (bringup/src/attended), beside the library lanes already depend on from rust-script by git tag. An entry file calls procedure(name).run(|p| { p.step(name, action)?; ... }); the library reads --dry-run, --log, --help and LPOCO_ATTENDED_DEVLAB with argenv, stops at the first failing step and names it, writes one log line per step, reaches the phone through devlab phone sh|root with the script on stdin. ask_author(to_do, to_check) waits for the line ok; any other answer stops the run and is logged.

Why
: The author: the program must read cleanly and simply at the entry file level like a simple scripted procedure; lanes already use rust-script with lpoco-bringup (examples/step.rs), so one more module costs them no new dependency and the release family no new package.

Rejected
: A new crate lpoco-attended: nine release-plz entries and changelog_include lists to keep in step, for no gain to a lane. A closure per step: the dry run could not say what a step would do, so actions are values (sh, phone, phone_root). just or bats as the runner: another tool, shell plumbing, no Rust library. xshell and dialoguer as dependencies: the run needs only std::process and one line from stdin.

About
: lpoco-attended

Research
: 2026-11-19-attended-procedure-prior-art


<a id="2026-11-19-attended-crate-free-functions"></a>
### 2026-11-19-attended-crate-free-functions

Brief
: lpoco-attended is its own crate: free functions over one Step type, a Run guard, devlab for the phone; replaces the module in lpoco-bringup

Project
: linux-phone-oco/lab-tools

Date
: 2026-11-19

Decision
: Crate attended (lpoco-attended, tag lpoco-attended-vX.Y.Z, in the lpoco release family) as the orchestration role asked: use lpoco_attended::prelude::*; let _run = procedure(name, device); step/check(what, || closure); ask_author("do / check"); phone().sh|root; retry. A closure returns (), bool or Result; a failure ends the process with exit 1 naming the step. One Step type (kind, name, bring-up step id, closure; execute()) for this runner and the later unattended one; library steps are fns returning a Step (steps::ask first). Dry run runs no closure and phone() refuses to reach a phone. A panic is logged PANIC, never reported as a pass.

Why
: Orchestration (2026-11-19, relaying the author): the entry file reads like a simple script, the shape its lanes were told; decision 2026-11-19-procedures-chain-small-device-agnostic-steps asks for one step type for both runners. Supersedes 2026-11-19-attended-in-bringup-library, whose module is removed from lpoco-bringup (released one version, no user).

Rejected
: Keeping the module in bringup: the lanes were told a crate with this name and tag. Closures returning Result with ? (the first slice): the free-function form reads shorter. Step<'a> instead of 'static closures: not needed until an entry file wants shared locals; a lane can move or clone.

About
: lpoco-attended


<a id="2026-11-19-running-is-not-moving"></a>
### 2026-11-19-running-is-not-moving

Brief
: A lane session that shows running with no activity for over 30 min counts as stalled: the lanes waker nudges its coordinator naming it, and patrol reports it

Project
: linux-phone-oco/docs

Date
: 2026-11-19

Decision
: The lanes waker no longer skips a lane because one of its sessions is running: a session with no event for more than 30 min counts as stalled, and the waker nudges that lane's coordinator naming the session. Patrol measures the same (patrol.md item 4): sessions running but not moving, with what they wait on.

Why
: The sign, 2026-11-19: the surya builder (local_78068da9) sat about an hour at a rejected permission prompt asking how to proceed, while the lanes waker skipped surya every round because the session isRunning. Running is not moving. The Top Coordinator changed the waker's prompt and asked for this record.

Rejected
: Trusting isRunning: a session waiting at a prompt or a question is running and stuck alike. Killing a quiet session: it may be in a long build; a nudge to its coordinator, who reads its events, is the safe step.

About
: agent-folder


<a id="2026-11-19-procedures-one-shape"></a>
### 2026-11-19-procedures-one-shape

Brief
: Every device repo keeps procedures/NAME.rs (one rust-script entry each) over lpoco-attended and at most one procedures/steps crate; lpoco attended new/run/check scaffolds and runs them

Project
: linux-phone-oco/lab-tools

Date
: 2026-11-19

Decision
: (1) Procedures live in a device repo as procedures/NAME.rs: one rust-script file each, the cargo block pinned to an lpoco-attended tag, the body a plain chain of steps that reads in one screen. (2) Steps only that device has go in one crate per repo, procedures/steps (DEVICE-steps), or none; a step a second device needs moves to lpoco-attended's library (decision 2026-11-19-procedures-chain-small-device-agnostic-steps). Device values come from device.toml, never from the procedure. (3) lpoco attended new NAME writes procedures/NAME.rs from the template (current tag, the steps crate when there is one); lpoco attended run NAME [--dry-run] [--log FILE] runs it; lpoco attended check dry-runs every procedure against the stand-in phone - the repo's CI calls it, so no lane writes a Cargo.toml, a lock or a dry-run test for a procedure. (4) surya-lab #394 (lab/attended) and google-walleye-lab #448 (tests/attended + tools/walleye-tries) move onto it.

Why
: The author, 2026-11-19: do we have that scafolding as a shared base for procedures so that future procedures doesnt have to reinvent scafolding and duplicate the code base ? Two lanes had already drifted into two shapes in a day (research procedures-one-shape); three more walleye programs and every new device follow. The look-around: just, pytest, Ansible and LAVA all keep many small units in one folder over shared helpers, run by name.

Rejected
: One crate per procedure (surya #394): a Cargo.toml, lock and dry-run test each time - the duplication asked about. cargo xtask: procedures become match arms in one binary, not files that read like scripts. just recipes or shell: the author wants Rust, no new shell logic. LAVA YAML definitions: data, not the Rust entry the author shaped. A crate for each lane's steps plus the library: two homes for the same step.

About
: bringup-steps

Research
: procedures-one-shape


<a id="2026-11-19-chip-knowledge-upstream-first-docs-indexes-by-part"></a>
### 2026-11-19-chip-knowledge-upstream-first-docs-indexes-by-part

Brief
: Chip knowledge goes upstream first, one series per chip (binding, driver, dts); docs keeps one thin product-agnostic row per part number that links up, never copies

Project
: linux-phone-oco/docs

Date
: 2026-11-19

Decision
: (1) Upstream first, each fact in the home its readers already search. A chip's driver and binding go into mainline as one series per chip: the dt-bindings patch, then the driver, then each board's dts as its own patch (through the SoC tree). Each is kept on a topic branch in our kernel fork (fork-linux) and sent in the author's name with his sign-off. Others' work is taken with its authorship kept and our changes on top. Where a series is already on the list (TAS2557, Boiano v3), we test it and reply rather than send a second driver. Other homes take the rest. A Qualcomm SoC or PMIC block's status goes to linux-msm/mainline-status by pull request. A panel goes through the panel generator and linux-panel-drivers, then to dri-devel. A firmware goes to linux-firmware only with its maker's licence; otherwise it stays on the product and only its provenance is recorded. Zephyr and U-Boot get a driver only when an MCU or bootloader user needs the part. The postmarketOS (Nura) wiki is the author's own act; agents prepare nothing for it (decision 2026-11-19-nura-relation). (2) docs keeps one thin row per part number in the chips table (ikb chip, tad q chips). The row is about the part, never a product: a phone, a board or a car carrying the same part shares one row, and products appear only as the boards met carrying it. The row holds only what none of those homes holds: compatible; how to identify the part on any board; the furthest stage its driver reached (mainline, in-review, fork, downstream, none); a link to each home; firmware provenance; quirks with their evidence; boards; the bring-up steps its procedure chains; its proofs; its tools. It never copies a binding, a register table or a driver. A chip is a subject: its research, decisions, backlog and upstream items name it in about, so tad q about --subject ID is its one page. (3) A chip's procedure is a chain of small device-agnostic library steps (docs #638, decision 2026-11-19-procedures-chain-small-device-agnostic-steps; ideal-agent #109, decision 2026-11-19-small-steps-compose). Each step takes the chip's values from its row and the board's values from device.toml. The first step is a generic presence check (lpoco-chip-check), and a check for a series' shape follows (lpoco-chip-series-check). (4) A lab that brings a chip up writes or renews the chip's row in docs in the same round as its own records; its board's values and claims stay in its own base. This is where walleye's per-chip record (decision 2026-11-19-walleye-audio-port-shape) lives.

Why
: The author, relayed verbatim by the Top Coordinator on 2026-11-19: "do we have these parts atomized and intelligable so that it can go upstream as a procedure or something to be useful for any other phone ?"; then "is there already shared base for such knowledge in the open where we can contribute upstream ?"; then "im not talking about linux phones specifically, as this is hardware level it doesnt matter for what it is for". Research chip-layer-open-homes answers this. Mainline, keyed by compatible, is the only product-agnostic shared home. The other homes key by SoC, board or device, and none holds a chip's standing across homes, chips without a driver, boards across products, firmware provenance, quirks or procedure. Until now that knowledge sat in one device's lab, where another board could not find it. walleye did not know TAS2557 is in review upstream, and porthole's two drivers came without bindings.

Rejected
: A chip wiki of our own with pages copying datasheets, registers and drivers: it drifts from upstream, nobody outside reads it, and it duplicates mainline. Keeping chip knowledge in each device's lab, as until now: another board cannot find it, and walleye missed the TAS2557 series on the list. The postmarketOS (Nura) wiki as the chip home: it is keyed by device and SoC, phones only, and closed to agent-made work. LKDDb as the layer: it is generated with no way to add to it, and it knows only chips that already have a driver. linux-hardware.org: it is keyed by PCI and USB id and does not cover DT parts. A new cross-project chip wiki started by us: it has no community, and its cost far exceeds a thin row that links up. A boards join table now: the boards text column is enough until a second lab claims chips (chip-boards-claimed-by-bases). Sending porthole's drivers as they stand: they have no binding, and the TAS2557 duplicates a series already in review.

About
: chip-layer

Research
: chip-layer-open-homes

Tracked by
: chip-layer


<a id="2026-11-19-procedure-values-from-the-named-device"></a>
### 2026-11-19-procedure-values-from-the-named-device

Brief
: A procedure names its device; lpoco-attended loads that device.toml, steps read named keys from it, a missing key fails the dry run, devlab gets the device explicitly

Project
: linux-phone-oco/lab-tools

Date
: 2026-11-19

Decision
: Amends 2026-11-19-procedures-chain-small-device-agnostic-steps (docs #638) and 2026-11-19-procedures-one-shape (docs #646), which said values come from device.toml without saying how. (1) procedure(name, device) finds that device's device.toml (the device repo's, the one devlab --device takes) and loads it with lpoco-manifest; its existing tables are the values: [device], [boot], [health], [layer], the USB ids, kernel entries, the kept kernel and the way back, timeouts. A new key is added only where no table holds the fact, under the table it belongs to (device-layer-declared-once). (2) Library steps take a key, not a value - wait_for_usb() reads its own default key, or wait_for_usb(dev("usb.gadget")) names one - so a procedure file names no number, path or kernel name. (3) --dry-run and lpoco attended check resolve every key a procedure uses against that device.toml and fail, naming the key, before anything touches a phone. (4) phone() calls devlab with --device PATH of the procedure's device, never the device.toml found by the current folder. (5) surya-lab's consts (PMICWDT_KERNEL, WAY_BACK, STANDBY and the rest) and walleye's WALLEYE_TRY_* settings move into their device.toml.

Why
: The author, 2026-11-19: how per device values that are needed for those procedures are stored, where, and how they are supplied to run a procedure ? The Top Coordinator read lab-tools main: the device name is only a log label, steps take plain values, so lanes hard-code them; devlab picks the device.toml by the current folder. Look-around (research attended-device-values): LAVA device dictionaries, Ansible host_vars, labgrid environments - values in the target's file, target named, missing key fails early.

Rejected
: Values as arguments in the procedure: each lane writes them again and a second phone cannot reuse the file. An [attended] table of copies: the same fact in two places of device.toml. Environment variables (walleye's WALLEYE_TRY_*): invisible in the repo and unchecked before a run. devlab guessing the phone from the current folder or USB: with both phones attached, the wrong one.

About
: bringup-steps

Research
: attended-device-values


<a id="2026-11-19-procedures-reflect-and-lift"></a>
### 2026-11-19-procedures-reflect-and-lift

Brief
: Procedures start as a lane's makeshift and are lifted by a loop: lpoco attended lift lists device steps beside the library and flags near-duplicates; patrol files lift items; useful ones go upstream

Project
: linux-phone-oco/lab-tools

Date
: 2026-11-19

Decision
: Follows 2026-11-19-procedures-chain-small-device-agnostic-steps (#638), -procedures-one-shape (#646), -procedure-values-from-the-named-device (#651) and ideal-agent #109. (1) The easy start comes first: attended-device-values, then attended-scaffold (lpoco attended new|run|check); a lane writes a makeshift step in its procedures/steps freely. (2) The reflect loop: lpoco attended lift reads every device repo's procedures/steps (the repos device-template knows) and the library, lists each step with its places, and flags near-duplicates by their bodies, not their names; two copies the same lift at once, copies that differ lift at three (the rule of three), or at two when a lane asks. (3) The round: patrol runs lpoco attended lift each round and files 'lift STEP into lpoco-attended' on the lab-tools backlog, naming the copies; the lab-tools builder lifts it keyed to a bring-up step with its values as keys, and the lanes' copies are replaced by the library step in their next change. (4) Beyond the project: a procedure or check useful to others goes upstream where others' labs run it - a probe or boot check as a Linaro test-definition or KernelCI test, a chip's bring-up as the chip's series and its row (decision 2026-11-19-chip-knowledge-upstream-first-docs-indexes-by-part); lpoco attended export (later) writes a procedure's checks as a LAVA test definition. Nothing is mailed or opened upstream without the author's word.

Why
: The author's question, 2026-11-19 (research procedures-reflect-and-lift). The rules were in place but the lift relied on someone noticing; two lanes already wrote boot_once, wait_for_usb, back_to_known_good and read_dmesg inline before the library had them.

Rejected
: Lifting by memory or by a brief's line: it held for nobody in a day. Lifting every step at its first copy: a one-device makeshift becomes library weight. Matching by name: lanes name the same step differently (wait_for_phone vs shell_answers). Our own upstream format for procedures: Linaro test-definitions and KernelCI already run board-agnostic tests in others' labs.

About
: bringup-steps

Research
: procedures-reflect-and-lift


<a id="2026-11-19-attended-steps-name-the-physical-act"></a>
### 2026-11-19-attended-steps-name-the-physical-act

Brief
: Attended steps name the physical act or observation (press_power, unplug_usb, touch, look_for, listen_for); a bench backend does it - a person today, a rig the lab declares later

Project
: linux-phone-oco/lab-tools

Date
: 2026-11-19

Decision
: (1) lpoco-attended's ask_author is replaced by physical steps that say what is done or seen: press_power(secs), hold_button(name, secs) for volume and others, unplug_usb, replug_usb, touch(x, y), swipe(from, to), look_for(what the screen shows), listen_for(what is heard), and confirm(what to check) for the rest. ask_author stays one release as an alias of confirm, then goes. (2) A Bench trait is the seam: each physical step asks the bench; the person backend (today's default) prints the act and what to check and waits for the answer, recorded in the log. A rig backend (USB relay, servo, camera, microphone) is a later implementation of the same trait; nothing is built for it now. (3) What a bench has is data: the lab's lab.toml declares per device which acts a rig does and on which channel (relay port, servo, camera); device.toml declares the device's own facts the acts need (button names, screen size). An act no declared hardware covers falls back to the person backend; --dry-run lists who would do each act. (4) The decision about whether a step needs attending moves from the procedure to the bench: the same procedure runs attended today and unattended on a rig.

Why
: The author, 2026-11-19, relayed verbatim: "can we replace \"asking you\" with physical attendence needed or something ? in future we will automate this by having servos that will press buttons and usb relay switches , camera, microphone in one stand, so this needs you would make no sense and could be further detailed per option if one has hardware. again for consideration". Research attended-physical-steps: labgrid drivers over declared resources with a manual driver, pdudaemon, openQA needles, Tapster.

Rejected
: Keeping ask_author with free text: a rig cannot act on prose, and every procedure would need rewriting when the stand comes. Building rig backends now: no hardware yet. Declaring the rig in device.toml: the relay channel is the lab's wiring, not the phone's - a second lab would carry other wiring for the same device.

About
: bringup-steps

Research
: attended-physical-steps


<a id="2026-11-19-attended-keys-in-the-manifest"></a>
### 2026-11-19-attended-keys-in-the-manifest

Brief
: The keys attended procedures read get homes in lpoco-manifest: each fact in the table that owns it, named images in [images], a procedure's own values in [procedures.NAME]

Project
: linux-phone-oco/lab-tools

Date
: 2026-11-19

Decision
: Completes 2026-11-19-procedure-values-from-the-named-device (docs #651): steps read keys the schema (deny_unknown_fields) refused. Homes, from walleye's list (google-walleye-lab #506): the shell's port and address pair in [connection]; adb and fastboot paths in [tools] beside lpoco; the battery floor (mV, and how it is read) in [health]; how long the device takes to answer after a boot and to come back to the known-good system (device_wait, back_wait) in [boot]; images as [images.NAME] (path relative to the device repo, sha256), with [images] dir; values only one procedure uses (window, min_window, stay, bite_wait and the like) in [procedures.NAME], a free table of named numbers and strings that the procedure's own --dry-run checks for the keys it reads. A key goes in [procedures.NAME] only when no table owns the fact; a second procedure needing it lifts it to the owning table (the reflect-and-lift rule). lpoco-attended reads them by name (dev("health.battery_floor_mv"), proc("window")).

Why
: walleye's settings move (google-walleye-lab #506, note walleye-to-orchestration-manifest-keys.md) and surya's consts move are blocked: lpoco-manifest is deny_unknown_fields and has no home for these keys; relayed by the Top Coordinator as a gap in v0.31.0's device-values work.

Rejected
: One [attended] table holding all of it: the same fact (a port, a battery floor) would sit beside its owning table, declared twice. Turning deny_unknown_fields off: a misspelt key would pass and fail only at a run. Program paths per procedure: they are the lab's tools, one [tools] table.

About
: bringup-steps

Research
: attended-device-values


<a id="2026-11-19-host-follows-releases"></a>
### 2026-11-19-host-follows-releases

Brief
: The host side becomes a conveyor: release CI attaches checked binaries, the lab host follows releases by itself in a lease-free window, and a device.toml the host cannot read cannot land

Project
: linux-phone-oco/lab-tools

Date
: 2026-11-19

Decision
: (a) lab-tools' release CI builds the host family (lpoco, lpoco-lab/devlab, lpoco-bringup, lpoco-health, lpoco-host, lpoco-tone, lpoco-attended) for x86_64 Linux and attaches each with its sha256 to the release; lpoco host prepare downloads and checks them, compiling with cargo only when no binary fits. (b) The lab host follows releases: a lpoco-host user timer (no root) every 15 min sees a newer release, waits for a window where both keeper leases are free, installs it, runs lpoco host check (which parses every lane's device.toml with the installed tools and fails on any it cannot read), keeps the previous binaries to step back to if check fails, and lands the lab.toml pin bump itself (signed lab-host-follow) so the pin stays the record. A release needing root (udev, polkit) is not applied by the timer: it says so to orchestration. (c) A lane cannot land a device.toml the installed host cannot read: device repos' CI runs the manifest check of the version lab.toml pins (attended-ready-on-host covers the run side). Orchestration's hand step goes away; it reads the timer's log in its round.

Why
: The author, 2026-11-19, relayed verbatim: dont we have that established in conveyers for ease and egonomisy of both edit, compile run, ship, download, run and so on ? or how do we have it ? is it just me or it looks like a busy handwork that orchestrator or such are now bound to shove dust from one place to another ? The host sat at 0.24.0 while lab-tools reached 0.32.x and surya's attended run broke on it with the author at the phones (docs #666). Research host-conveyor: dist, cargo-binstall, unattended-upgrades, Renovate.

Rejected
: Keep the hand bump and prepare: it fell behind by eight releases in a day. Follow the newest release with no pin: the host's state leaves git and nobody can say what ran. Compile on the host from the timer: minutes of build per release on the lab machine while a phone may be mid-run. An agent session as the follower: a session per release for a mechanical step.

About
: bringup-steps

Research
: host-conveyor


<a id="2026-11-19-roles-read-origin-main-not-shared-clones"></a>
### 2026-11-19-roles-read-origin-main-not-shared-clones

Brief
: Roles act on origin/main, never a shared clone: the start hands the brief over whole, the guard refuses stale reads; host-clones-fresh lands as a convenience, not the fix

Project
: linux-phone-oco/docs

Date
: 2026-11-19

Decision
: What a role acts on is origin/main - read in a fresh worktree of its own or with git show origin/main:PATH - never a shared clone's working tree; the shared clones under ~/Projects are for the author and for fetching through. Three parts:
1. Delivery (ideal-agent, owner ideal-agent-builder; upstream item role-start-brief-whole): the role start hands the brief over whole from origin/main - written to a per-session file with the commit it was read at, the hook printing a pointer and staying under the app's output cap - so no agent needs the Brief: path's copy on disk.
2. Enforcement (ideal-agent; upstream item guard-refuses-stale-clone-reads): the PreToolUse guard refuses a command run in, or a file read from, a shared clone's main checkout whose HEAD is behind its local origin/main (no fetch: every worktree add already fetches through it), naming the fresh-worktree line; SHARED_CLONE_OK=1 stays the author's way past. Fail-closed, like If-Match.
3. The briefs (docs, orchestration's): phone-keeper.md makes the worktree first and runs every start command in it; surya-coordinator.md and coordinator.md start in a worktree at origin/main as walleye-coordinator.md does (backlog briefs-start-in-a-worktree); patrol counts reads of a shared clone each round (patrol-counts-shared-clone-reads); the two lane clones are put back on main once (shared-clones-back-on-main).
host-clones-fresh changes, it is not dropped: it lands as built (branch builder-host-clones-fresh, its own user timer, not folded into follow) as a convenience that keeps the author's clones and the start's fallback current, and it is not the fix; ranked after the briefs item.

Why
: Research stale-clones-where-roles-read. Six incidents in three days; today's two cost a builder its own row and a keeper a redone item while the author waited on the UFS read. The from-main brief already exists (ideal-agent 0.3.28) but reaches the agent as a 2 KB preview in 203 of 333 starts, and 200 of 333 starts then read the stale disk copy: the reading is right, its delivery is cut. Prose alone did not hold: phone-keeper.md said "never the shared clone" and 5 of 253 lane sessions still ran their picking query there. The built timer would have caught docs but not google-walleye-lab (on branch build/tad-0.7.1) nor surya-lab (detached). The world gives each worker a fresh tree or reads the ref, and enforces it fail-closed; nobody fast-forwards a tree in use (git's own prefetch avoids moving refs; git-sync swaps a symlink with one writer). The author asked how best to apprehend it: a check that refuses old state, at the one place every role passes, rather than a refresher that narrows the window.

Rejected
: The follow timer as the fix (host-clones-fresh ranked first, or folded into lpoco-host follow): leaves detached, branched and dirty clones - two of the three lane clones today, the walleye one when it bit - keeps a window of up to 15 minutes, and moves a tree others read in place; folding it into follow ties clone moves to tool installs for nothing, and it is already built on its own timer. Briefs only: they already said it; 5 of 253 sessions and 200 of 333 brief reads went to the shared clone anyway. tad refusing to answer from a checkout behind origin/main: in tad-engine, another owner's engine for every base, and narrower than the guard (it misses Read and cat of a brief); kept as a later upstream note if the guard proves too coarse. Removing the shared clones: worktrees need a parent clone and the author reads them; the guard gives the same safety. A fetch inside the guard: network in a 10-second hook, and the local origin/main is already fresh. A git-sync symlink farm: one writer and atomic swaps for readers that do not exist; the worktree per session is that shape already.

About
: agent-folder

Research
: stale-clones-where-roles-read

Tracked by
: briefs-start-in-a-worktree


<a id="2026-11-19-procedures-chain-by-named-groups"></a>
### 2026-11-19-procedures-chain-by-named-groups

Brief
: Procedures chain by named step groups, each one line inside one run with its own way back; a procedure reuses another's checklist by calling its group, not by running it as a second run

Project
: linux-phone-oco/lab-tools

Date
: 2026-11-19

Decision
: (1) lpoco-attended gets a named group: group("boot the test image and reach the shell", [steps...]) returns one Step-like unit; a procedure writes it as one line, its steps are logged under the group's name, --dry-run lists them, --from/--until can name a group or a step in it, and groups nest. (2) A group may carry its way back - .way_back(back_to_known_good()) - which runs whatever failed after the group's start, in reverse order of entry, once per run (pytest yield fixtures, Ansible block/always). (3) Groups any device needs live in the library (first: phone_ready - gate, boot_once, wait_for_phone, shell answers - and leave_known_good); a device's own groups in its procedures/steps; the lift check covers groups like steps. (4) A procedure that needs another's checklist calls that checklist's group: the entry file stays a plain list, with one log, one lease and one way back held by the outer run. Running another procedure file as a sub-run is not offered. Follows 2026-11-19-procedures-chain-small-device-agnostic-steps and -procedures-reflect-and-lift; backlog attended-step-groups.

Why
: The author, 2026-11-19: is our procedures now easily ergonomically chainable ? or how does that work ? Today steps chain only inside one file; walleye's display, UFS and PMIC procedures each repeat the gate, boot, shell and way-back steps. Research procedures-chaining: Robot keywords, Ansible include_tasks and block/always, GitHub composite actions, pytest fixtures, LAVA test definitions in one job.

Rejected
: A procedure running another procedure file as a sub-run (GitHub's reusable workflow): a second log, lease and way back, and the phone's state handed between two runs. Copy-paste with the lift check catching it: the lift finds copies, it does not give a way to name them. Macros or a DSL: the entry file stops reading like plain Rust.

About
: bringup-steps

Research
: procedures-chaining


<a id="2026-11-19-host-lock-is-flock"></a>
### 2026-11-19-host-lock-is-flock

Brief
: The host's run lock is an flock on a file, not a pid file

Project
: linux-phone-oco/lab-tools

Date
: 2026-11-19

Decision
: follow now and prepare now hold an flock on ~/.local/state/lpoco-host/lock; the pid written in it is for the message only.

Why
: The kernel frees it however a run ends, so no stale lock is judged; review found the pid-file takeover raced and survived a reboot.

Rejected
: pid file with takeover (race, pid reuse); lock under XDG_RUNTIME_DIR (still needs a stale rule); start time in /proc/pid/stat (more machinery).

About
: host-follows-releases


<a id="2026-11-19-way-backs-run-on-failure-only"></a>
### 2026-11-19-way-backs-run-on-failure-only

Brief
: A group's way back runs only when the run fails after one of its steps began, finished groups included; a panic or a missing device key counts as failing

Project
: linux-phone-oco/lab-tools

Date
: 2026-11-19

Decision
: Way backs are owed from the first step run of their group, run once in reverse order of entry on any failure (error, panic, exit 2 from a missing key), never on a passing run; a group skipped whole by --from owes none; --until FIRST_PROMPT runs none.

Why
: Spec 2026-11-19-procedures-chain-by-named-groups said 'whatever failed after the start'; a panic left the phone on the test kernel in the review's scenario.

Rejected
: Running way backs on success as well (Ansible always, pytest teardown): a passing run ends where its procedure ended it, with leave_known_good as an explicit group. Dropping a finished group's way back: kept per the spec; revisit if leave_known_good makes it reboot twice.

About
: attended-step-groups


<a id="2026-11-19-settling-groups-settle-by-identity"></a>
### 2026-11-19-settling-groups-settle-by-identity

Brief
: A settling group (leave_known_good) settles the way backs of every group no longer open, by identity; open ancestors' stay owed

Project
: linux-phone-oco/lab-tools

Date
: 2026-11-19

Decision
: Group::settling(): when its steps have all passed, owed way backs of groups that are not open any more are dropped, whatever their depth; way backs of groups still open stay; a failure inside it settles nothing.

Why
: After leave_known_good the phone is on its known good; a later failure would reboot it again (attended-way-back-settled). The reviewer found a depth-based version missed a finished group shallower than the settler.

Rejected
: Settle by depth (misses a shallower finished group). Clearing every owed way back (drops open ancestors' guarantees). Settling on the group's name leave_known_good (a flag any group can use is the general form).

About
: attended-step-groups


<a id="2026-11-19-phone-reached-by-its-declared-transport"></a>
### 2026-11-19-phone-reached-by-its-declared-transport

Brief
: A device declares how the phone is reached ([connection] transport ssh, telnet or adb, login password or none); lpoco lab and the library steps go through it

Project
: linux-phone-oco/lab-tools

Date
: 2026-11-19

Decision
: lpoco-manifest's [connection] gets transport = ssh (default, as today) | telnet | adb and login = password (default) | none. lpoco lab phone sh|root, lpoco lab suite and the lpoco-attended steps read_dmesg, back_to_known_good and the phone() helper reach the phone through the declared transport: ssh with the password file as today; telnet on shell_address:shell_port with no password; adb by the [fastboot]/gadget serial. A device with login = none is never asked for a password: a command that needs one says 'not applicable: device.toml declares no login' and names what to run instead, so no keeper copies it as a blocker. boot_once on a device whose [boot] is fastboot boots the image from RAM (lpoco lab fastboot boot now) and waits for the gadget by its usb_id, needing no login. phone-keeper.md's start reads the suite only where the device has a login.

Why
: walleye (google-walleye-lab) has no Linux login - Android over adb, test images with a passwordless telnet shell - yet lpoco lab suite latest answers 'no password: set PHONE_PASS ...', which every walleye keeper copied into its hand-over as a blocker needing the author (PRs 504, 511, 524, 539); and boot_once, back_to_known_good and read_dmesg assume an ssh login, so walleye keeps its own helpers (notes walleye-to-orchestration-why-keepers-write-the-password-claim.md and -library-steps-need-a-login.md, 2026-11-19).

Rejected
: A brief line alone: the tool's error still reads as an instruction. Faking a login on walleye: there is no user to log in as. A separate tool per transport: the procedures would name the transport instead of the device declaring it.

About
: bringup-steps


<a id="2026-11-19-bringup-graph-cytoscape-dagre"></a>
### 2026-11-19-bringup-graph-cytoscape-dagre

Brief
: The bring-up graph is Cytoscape.js with dagre (LR), the Graph tab of the face's steps page; it opens folded and draws at most 500 nodes; ELK or a worker only for 1000+

Project
: linux-phone-oco/docs

Date
: 2026-11-19

Decision
: bin/render-pages.sh (make render, checked fresh by make verify) writes face/graph/bringup.json: steps, stages, edges (kind, group), devices and every device's step status. face/graph/graph.js draws it, as the Graph tab of the face's bring-up steps page (face/lens.toml: a tab of kind embed beside the Table; en/linux-phones/steps.html#graph), with Cytoscape.js and cytoscape-dagre at pinned versions, rankDir LR: the goal on the left, its needs to the right. A tab per device read from the devices table plus a generic tab, each its own link (#device, on the steps page too); a goal picker in each tab; nodes coloured by that device's status; hard edges solid, soft dashed, alternatives coloured by group; a click shows title, done_when, proof and guide. For a catalogue past a thousand steps (the author): it opens folded (the goal and one node per stage group), Show more opens the next rank, a search reveals a step's chain to the goal, open only hides done steps, and only the visible part is laid out; a change that would draw more than 500 nodes is refused with a message. Measured (research dagre-lays-out-the-bring-up-graph-in-0-13-s-at, a generated 1500-step fixture): folded 15 nodes 14-23 ms, one rank 138 nodes 0.13 s, two ranks 456 nodes 1.7 s, three ranks 944 nodes 9.5 s, all 1458 nodes 17-26 s; today's 91 needed steps unfold whole in 0.12-0.18 s. A full view of 1000+ steps is the point where ELK (elkjs layered) or dagre in a web worker replaces the main-thread layout; not built until wanted.
 The graph first stood alone as docs/graph.html; on 2026-11-19 it moved into the face (the author chose "Change the engine": ocoeco-engine may ship JavaScript and data for views that need it, decision 2026-11-19-views-that-need-javascript-may-ship-it there; research interactive-islands-in-static-generators): bin/face-data hands the engine face/graph/graph.js and bringup.json, the engine copies them next to the page and writes the container and the pinned libraries' script tags, the table stays the page's default and readable without JavaScript, and /tables/graph.html is a redirect to the Graph tab. Added at the author's asking: a full screen button for the graph and its panel, and a button that hides and shows the details panel (the choice kept in localStorage; a click on a step never reopens it).

Why
: The author, 2026-11-19: can our webpage render that from our database as a dynamic tree or draw that graph dynamically ? ... is it a trivial, well known method; then a sub-tab per device; then the catalogue "over a thoughthand at least". A layered (Sugiyama) layout is the known method; dagre is its small implementation, and the measurements show where it stops.
 Then (2026-11-19): is there also a way to see it fullscreen, with a button that toggles fullscreen and the info panel.

Rejected
: Mermaid generated at build: no folding, one chart per goal and device. ELK now: at 1500 steps it is the answer for a full view, but the folded page draws under 0.2 s with dagre and a full view of 1000+ steps is unreadable anyway; revisit when someone needs the whole graph at once. Compound parent nodes for stages: cytoscape-dagre does not lay them out, so stage groups are summary nodes. d3-dag: more code of ours. A server or a new build step: the site already renders from the rows.
 The standalone Jekyll page beside the face: two pages of one subject with two looks (the author chose to change the engine).

About
: bringup-steps

Research
: dagre-lays-out-the-bring-up-graph-in-0-13-s-at


<a id="2026-11-20-outgoing-items-live-in-upstream"></a>
### 2026-11-20-outgoing-items-live-in-upstream

Brief
: Every outgoing item (patch series, message, finding) lives in docs upstream/DESTINATION/ITEM/, whichever lane makes it; research keeps only material and pointers

Project
: linux-phone-oco/docs

Date
: 2026-11-19

Decision
: An outgoing item's files - patches, cover letter, SEND-NOTES, message - live in docs upstream/DESTINATION/ITEM/, where DESTINATION is the upstreams id (the list or project) and ITEM the upstream item id; the item's file field points there. Research folders keep the material behind it (measurements, candidate diffs, logs) and leave a pointer when an item moves out. Moved 2026-11-20: pmic-wdt-gen2-v1 to upstream/linux-watchdog/, the withdrawn sxmo suspend series to upstream/sxmo-devel/sxmo-suspend-series/, and walleye's board dts v0 copied to upstream/linux-arm-msm/walleye-board-dts/; lanes make later versions there.

Why
: The author looked for the walleye patches in docs' upstream folder and did not find them: 'where are those patches for upstreams for walleye ? i dont see them in the upstreams folder of docs' (through the Top Coordinator, 2026-11-20). The PMIC series sat in research/upstream-forks/ and walleye's board dts in google-walleye-lab research: two homes for one kind of thing.

Rejected
: Leaving each series in the research folder that made it: the author cannot find them, and the upstream item rows pointed at three different trees. Moving walleye's research folder out of its lab base: that is the walleye lane's repository; its next version is made in docs instead.

About
: upstream-forks


<a id="2026-11-21-login-key-is-ssh-by-declared-identity"></a>
### 2026-11-21-login-key-is-ssh-by-declared-identity

Brief
: login = key: ssh -i the declared absolute identity (mode 600), BatchMode, no password; root via key is the login itself or sudo -n

Project
: linux-phone-oco/lab-tools

Date
: 2026-11-20

Decision
: Connection.login is password | key | none; key is for ssh only and needs identity (an absolute path on the lab machine); lpoco reads it, never creates it, refuses it missing, not a file or readable by group/others. Extends 2026-11-19-phone-reached-by-its-declared-transport.

Why
: walleye's Alpine image has a key-only sshd (orchestration, 2026-11-21); the lab key is private to the lab machine and its creation is the walleye lane's, with the author's yes

Rejected
: Login::Key { identity } enum now: schema change, left as a follow-up; relative or ~ identity paths: ambiguous cwd and home; ssh-agent: not declared in data, not reproducible

About
: connection-login-key

Research
: bringup-steps


<a id="2026-11-21-pre-boot-gates-are-argv-before-the-fastboot-boot"></a>
### 2026-11-21-pre-boot-gates-are-argv-before-the-fastboot-boot

Brief
: [kernels] pre_boot: command lines run as argv, in order, before a fastboot boot touches the phone; one failing stops the boot

Project
: linux-phone-oco/lab-tools

Date
: 2026-11-20

Decision
: pre_boot is a list of command lines split on spaces (no shell, no quoting), run in the device's folder before boot_once checks the image or reboots the phone to the bootloader; a gate that exits non-zero or cannot start ends the step naming it and its output; it needs boot = fastboot; the dry run names the gates in the step.

Why
: walleye's UFS-off gate and battery rule were wired by hand (orchestration, 2026-11-21); with the sha check the boot becomes one declared line

Rejected
: sh -c strings (splicing, quoting); array-of-argv form now (the item's proof is strings; a quoting need can add it later); gates for the entry boot (it goes through devlab kernel try, which has its own gates)

About
: boot-once-pre-boot-gates

Research
: bringup-steps


<a id="2026-11-23-structure-folder-readme-and-map"></a>
### 2026-11-23-structure-folder-readme-and-map

Brief
: Every top-level folder of a repository has one meaning and a README.md whose first line says it; the repository README opens with a key-value header and a one-line-per-folder map

Project
: linux-phone-oco/docs

Date
: 2026-11-23

Decision
: Each top-level folder has one meaning and a README.md whose first line says it. Each repository's README.md opens with a few key: value lines (what, kept by, records in, branches), then ## Map: one line per top-level folder, and what must never be at the top. One screen. A check in each repository's CI refuses a top-level folder without a README or a Map line (dot-folders and LICENSES excepted).

Why
: 5 of ~55 top-level folders had a README; ARCHITECTURE.md, FHS and kramdown-rfc agree on a short map of coarse parts with one purpose each (structure-review-look-around).

Rejected
: A separate OVERVIEW.md or ARCHITECTURE.md (a second file to keep in step; the README is opened first); the layout as a data file rendered into the README (more machinery than one map); full Diataxis trees.

About
: self-explaining-structure

Research
: structure-review-what-is,structure-review-look-around


<a id="2026-11-23-structure-project-map"></a>
### 2026-11-23-structure-project-map

Brief
: One map for the whole project, docs/MAP.md: each repository in a line, the lab machine's folders, the kernel branches, and where each step of the flow reads and writes

Project
: linux-phone-oco/docs

Date
: 2026-11-23

Decision
: docs/MAP.md is the whole project on one screen: each repository in one line with what it holds; the lab machine's folders; the kernel repository's branches; the flow research, decision, build, phone try, record, upstream with the place each step writes. Every repository's README points to it in its header.

Why
: The author asked for 'a simple overview text note' explaining the structure; the roles could not say which of two homes was live (upstream-queue vs docs upstream/, two worktree homes).

Rejected
: The organisation's GitHub profile as the map (not on the lab machine, not landed through land); a generated map (one screen of prose is read once, in order: a file).

About
: self-explaining-structure

Research
: structure-review-what-is,structure-review-look-around


<a id="2026-11-23-structure-lab-machine-homes"></a>
### 2026-11-23-structure-lab-machine-homes

Brief
: On the lab machine: ~/Projects/linux-phone-oco holds clones only; worktrees only in ~/.local/share/agent-worktrees; run output in AGENT_BUILD

Project
: linux-phone-oco/docs

Date
: 2026-11-23

Decision
: ~/Projects/linux-phone-oco/ holds one clone per repository, on main, and nothing else: ours (docs, lab-tools, google-walleye-lab, surya-lab, device-template, sxmo-deviceprofiles, lens) and the forks we patch (sxmo-utils; linux once moved in). Every worktree lives in ~/.local/share/agent-worktrees/REPO/NAME (NAME may be ROLE/WHAT), made by ideal-agent's branch, a read-only one too; the kernel's worktrees as well, so git rerere is shared through the one clone. A worktree with uncommitted work is saved or dropped by its lane before it goes; one nobody has checked is moved into the home, not removed. A run's output goes to $AGENT_BUILD; what is kept as evidence goes into its research row's material folder, with the pointer in the same change. The one kernel clone moves from ~/Projects/surya-audio/linux to ~/Projects/linux-phone-oco/linux in one builder change that updates every path that names it or walleye-build (device.toml kernel_tree, build/, tools/, procedures/, AGENTS.md: 155 places in google-walleye-lab), between phone runs. The build areas walleye-build and surya-audio stay where they are, each with a README; device.toml [images.*] is their index.

Why
: Four roles named the same cause: a place chosen by whoever creates the thing, nothing tying it to a session or ending it. ideal-agent's branch already has one home; prune ends clean worktrees there. Objections of 2026-11-23 taken: orchestration (uncommitted worktrees; name sxmo-deviceprofiles and lens), walleye (the kernel move touches 155 paths, one change between runs), ideal-agent (kernel worktrees in the same home).

Rejected
: wt-ROLE-RUN beside the clones (no owner, never removed); ~/Projects/.worktrees (a second home again); moving the kernel clone by itself (breaks the image manifests' kernel_tree); moving the build areas now (scripts and manifests name them; 135 GB for no reader's gain).

About
: self-explaining-structure

Research
: structure-review-what-is,structure-review-look-around


<a id="2026-11-23-structure-rendered-pages-not-committed"></a>
### 2026-11-23-structure-rendered-pages-not-committed

Brief
: Rendered pages (docs/*.md of a tad base) are no longer committed; the site renders them in CI; data/ stays committed; tried first on two concurrent PRs

Project
: linux-phone-oco/docs

Date
: 2026-11-23

Decision
: A tad base commits its data/ and its sources (tables, records, queries); the pages rendered from them are made by the Pages workflow and not committed. In the same change: make verify checks that the pages render (instead of that the committed ones are fresh), and the README points readers to the site instead of docs/ on GitHub. idealkb carries it out on one base first (google-walleye-lab) and shows two PRs landed minutes apart without a replay before every base follows; if data/*.json appends still conflict, that is the next step (e.g. new rows at the end).

Why
: Every record touches a rendered page and the index counts, so two landings minutes apart conflict; walleye replayed records six times on 2026-11-22 (2026-11-22-walleye-land-regen-conflicts). Objections of 2026-11-23 taken: orchestration (verify and readers need a new place), walleye (land's regeneration did not settle data/*.json either: test before relying).

Rejected
: Hand-merging generated files; one landing session per repository; one file per row (larger than the conflict calls for); not committing data/ (it is the base).

About
: self-explaining-structure

Research
: structure-review-what-is,structure-review-look-around


<a id="2026-11-23-structure-go-is-its-own-record"></a>
### 2026-11-23-structure-go-is-its-own-record

Brief
: A keeper's go is its own append-only record an item update cannot clear; a wait names a record; the keeper's query prints the verdict and the keeper acts only on 'act now'

Project
: linux-phone-oco/docs

Date
: 2026-11-23

Decision
: A go is its own record (item, image sha256, until, by) with its own close, append-only; re-entering a backlog item cannot clear it. A wait names a record (a decision, an author's word, a go); free text such as 'waits on author' is not a wait. tad q ready --for keeper prints per item: act now (go until T), waits: RECORD, or blocked: ID. The keeper stays one lasting role per device serving its queue under its lease (practice 44); it acts only on rows whose verdict is act now. idealkb carries the records and the query; orchestration the briefs.

Why
: 2026-11-22: an item note replaced the field that carried a go window and erased it; a keeper read 'waits on author' as a block and skipped an open go. Both come from steering kept as free text in a field several writers overwrite. Objection of 2026-11-23 taken (orchestration): a keeper per item would break the lasting keeper and its lease.

Rejected
: Queue markers in notes (what failed twice); a keeper started per item (a lease and a cold start per item); messages to running keepers (lost when idle).

About
: self-explaining-structure

Research
: structure-review-what-is,structure-review-look-around


<a id="2026-11-23-structure-checks-refuse-wrong-homes"></a>
### 2026-11-23-structure-checks-refuse-wrong-homes

Brief
: Each home is held by a check owned where it runs: a layout check read from each README's Map in CI, ideal-agent's guard at tool time, ikb's records, the kernel assemble tool

Project
: linux-phone-oco/docs

Date
: 2026-11-23

Decision
: Repository: ideal-agent layout-check, run from a CI step (installed from ideal-agent; CI has no plugin), reads the README's Map as the layout's data and refuses a tracked top-level folder with no README or no Map line (dot-folders, LICENSES and untracked ones aside); idealkb lays the READMEs of its own folders (data, docs, queries, records, research). The kernel repository's topic/, backport/, wip/ and int/ are its own scheme. Tool time: ideal-agent's guard refuses a git worktree add outside ~/.local/share/agent-worktrees, and a file written under ~/Projects outside a git working tree (Write and Edit always; a shell redirect where the parse sees it - best effort) - creating or moving a clone there stays allowed (the clones timer, a first clone such as linux). Records: ikb refuses research --material outside research/ (as upstream-item --file outside upstream/), and CI checks each named path exists. Kernel: the assemble tool refuses a topic with no upstream-item row.

Why
: The one refusal that existed (upstream-item --file) ended the two homes of outgoing series; prose alone did not. Objections of 2026-11-23 taken: ideal-agent (CI has no plugin; the layout kept as data in the Map; no file under ~/Projects outside a working tree; best-effort for redirects; the kernel's scheme), orchestration (clones must still be made and moved).

Rejected
: A rule in briefs only (read once, forgotten); a cleanup job after the fact (the wrong home still happens); a separate layout file (the Map already says it).

About
: self-explaining-structure

Research
: structure-review-what-is,structure-review-look-around


<a id="2026-11-23-structure-branch-names"></a>
### 2026-11-23-structure-branch-names

Brief
: Branches in our repositories are ROLE/WHAT, one change each, deleted when they land; on 2026-11-23 the 68 left were cleared: merged deleted, others kept as archive/NAME tags

Project
: linux-phone-oco/docs

Date
: 2026-11-23

Decision
: A branch is named ROLE/WHAT (keeper/, builder/, research/, coord/, orch/, steward/), holds one change and is deleted when it lands (land does it; GitHub's automatic deletion of head branches is on in all five repositories, author's go 2026-11-23). Release branches are the release tool's; oco-data is ocoeco's. A branch whose PR merged at its tip is deleted (the PR is the pointer); any other no open item names is first kept as a tag archive/NAME. A clone shows the remote's branches only when fetched with --prune.

Why
: The clones showed 2,138 branch names; GitHub held 68 - land already deletes on merge, but nothing pruned the clones and nothing cleared branches whose PR closed unmerged. Done 2026-11-23: 11 deleted, 48 archived then deleted, 9 kept (5 oco-data, 3 open PRs, 1 named by an open item).

Rejected
: No convention (today); dated or run-id names (they say when, not what); keeping unmerged branches as branches (a tag keeps the work without crowding the list).

About
: self-explaining-structure

Research
: structure-review-what-is,structure-review-look-around


<a id="2026-11-23-structure-git-flows-run-on-rhizoid"></a>
### 2026-11-23-structure-git-flows-run-on-rhizoid

Brief
: The structure's git flows run on git-rhizoid: assemble, status, send-back and fork tracking; lab-tools keeps the record checks and the image build

Project
: linux-phone-oco/docs

Date
: 2026-11-23

Decision
: git-rhizoid (generic git, no knowledge of tad or phones) carries the git work the structure decisions need: rhizoid assemble (base + ordered list, a fresh worktree in ~/.local/share/agent-worktrees, rerere, stop at a conflict naming both, tag int/DEVICE/LIST/BASE/N with every sha in its message, a base that may be a fork commit), status over topic, backport, int and fork edges, send-back (rebase onto the target tree, format-patch --base into vN-draft/, range-diff; never signs, sends or pushes), and fork tracking: its graph file is the one place that says a fork's upstream (linux, sxmo-utils); lab.toml [clones] names folders only. rhizoid owns the list format; each lab owns its kernel/topics.toml. lab-tools' lpoco-bringup kernel assemble keeps the refusals that need records (no upstream-item row, FROMLIST subjects that disagree), then calls rhizoid; the image build stays in lab-tools and the labs. Worktree home, branch names, land and prune stay ideal-agent's.

Why
: The author asked on 2026-11-23 that the git parts run through rhizoid rather than a separately hand-rolled tool; rhizoid's concepts (a cutting: pristine tracking side and patch branches; a clean patch back) are already this layout (rhizoid coordinator's needs draft, 2026-11-23). Orchestration: forks are a fact about repositories, so their upstream belongs in rhizoid's graph.

Rejected
: The merge and tag loop inside lab-tools (a second git tool beside rhizoid); forks marked in lab.toml [clones] (two places saying one fact); rhizoid reading tad records (it stays generic).

About
: self-explaining-structure

Research
: structure-review-what-is,structure-review-look-around


<a id="2026-11-23-structure-kernel-topics-and-integration"></a>
### 2026-11-23-structure-kernel-topics-and-integration

Brief
: Kernel: one repo; topic/ITEM per upstream series on a stated tag; backport/ITEM/BASE; wip/LANE/WHAT; test kernels are tags int/DEVICE/LIST/BASE/N made by rhizoid assemble from a lab's named list

Project
: linux-phone-oco/docs

Date
: 2026-11-23

Decision
: One kernel repository, linux-phone-oco/linux (today grenudi/linux; its move into the organisation is the author's, later), one lab clone of it whose worktrees share git rerere's memory.
- topic/ITEM: one branch per upstream series, ITEM its upstream-item id without a version, on a stated mainline tag. Its home for upstreaming. A carried patch we did not write is a topic too; a workaround keeps its WORKAROUND(item) marker and the item's --local-ref names its branch.
- backport/ITEM/BASE: the same item on another base a phone runs (e.g. sm7150-mainline v7.2); topics.toml lists it without a second item.
- Sending: a version is cut by rebasing the topic onto the target maintainer tree (the subsystem's for-next; linux-next only when none fits), with plain git format-patch - b4 is the author's option, never a requirement. docs upstream/LIST/ITEM/ keeps SEND-NOTES (the --base sha, the commit that was tested), the prepared unsigned vN-draft/, and after sending vN/ from the author's signed branch, which he pushes; its tip is tagged topic/ITEM/vN. Only the author signs and sends.
- wip/LANE/WHAT: tries on any base; one that works becomes a topic.
- int/DEVICE/LIST/BASE/N: a phone's test kernel, a tag only (no int/ branch: the image names the tag), made by git-rhizoid's rhizoid assemble - called by lab-tools after the checks that need records - from a named list in the lab's kernel/topics.toml - the base, then each topic in order with what it is for and its state (known-good naming the test-run and the tested commit, or trying). A phone may have several lists (walleye: ufs-off and ufs-on, never one tag for both). The tool starts from the base every time, stops at a conflict naming the two topics, tags each result; every test kernel is built from such a tag, and [images.X] names it (kernel_tag). lab-tools refuses a topic or backport with no upstream-item row before rhizoid runs (decision 2026-11-23-structure-git-flows-run-on-rhizoid).
- A lab repository keeps kernel/topics.toml, config fragments, and its bring-up device-tree experiments that have no upstream item (applied after assembly), plus the rest of an image's recipe (ramdisk, header, modules). Its .patch series and the board .dts move to topic branches. A build script an [images.*] row names retires only when the image rebuilt from an int/ tag has the same sha256. A running phone's kernel stays pinned by commit until int/DEVICE reproduces it.

Why
: The author, 2026-11-22: 'patches could stay separate for upstreaming and at the same time there is clear and simple way of cherypicking them or something into one kernel with known working patches (like working display, with working storage) ... so that this process is not a handmade mess of wherever the builder came up with ... and its gonna be proper homes for upstreaming at the same time'. Today patches live in five forms and no list says what a test kernel holds. linux-next and qcom-next do this: a written list of topic branches merged onto a fresh tag by a tool, never edited. Objections of 2026-11-23 taken: upstreams (sign-off only in the author's clone; no b4 dependency; cut onto the maintainer tree; backports; versionless item ids), walleye (images rebuilt byte for byte before a script retires; experiment dts; UFS-on and UFS-off apart), surya (WORKAROUND markers; the running kernel pinned by commit). Amended the same day: test kernels are tags only - rhizoid assemble tags and never moves a branch, and an image names the tag, so an int/ branch has no job (rhizoid coordinator, v0.1.1).

Rejected
: A long-lived device branch with cherry-picks (test/surya-calls: nobody can say what is in it); .patch files in a lab repo (they drift); quilt, StGit, TopGit (more to learn; series files drift the same way); b4 as a requirement (Python; our tools never depend on it); topics in a second repository like qcom-next (ceremony for two phones); Linaro automerge as-is (undocumented config; the merge loop is small); a version in an item id (vN folders and tags carry it). An int/DEVICE/LIST branch moved to the newest tag (a name with no reader; one more thing to keep true).

About
: self-explaining-structure

Research
: structure-review-what-is,structure-review-look-around


<a id="2026-11-23-host-tool-release-at-pin"></a>
### 2026-11-23-host-tool-release-at-pin

Brief
: A tool of another project is pinned by repository, tag and asset, installed from its release by hash, never built

Project
: linux-phone-oco/lab-tools

Date
: 2026-11-23

Decision
: [tools.NAME] repository/tag/asset; URL is LPOCO_GITHUB/REPOSITORY/releases/download/TAG/ASSET with .sha256 beside; stamp = tag; names of the lpoco family refused.

Why
: rhizoid's releases carry the binary and its .sha256; no cargo on the lab machine (rhizoid coordinator via orchestration).

Rejected
: cargo install from a git tag (slow, needs a toolchain); LPOCO_RELEASE_BASE reuse (wrong folder shape); hash pinned in lab.toml (follow-up).

About
: host-installs-cargo-tool-at-pin


<a id="2026-11-23-linux-phone-oco-s-rhizoid-graph-lives-in-docs-as"></a>
### 2026-11-23-linux-phone-oco-s-rhizoid-graph-lives-in-docs-as

Brief
: linux-phone-oco's rhizoid graph lives in docs as rhizoid.graph.toml, started from rhizoid's example; the attended pins are bumped through it, gated by cargo check

Project
: linux-phone-oco/docs

Date
: 2026-11-23

Decision
: docs keeps rhizoid.graph.toml at its top, the one graph rhizoid status and rhizoid bump read for linux-phone-oco: slices, the device layer, tool pins (lpoco in lab.toml, tad, lpoco-attended in each lab's steps crate with cargo check as the gate and the crate's Cargo.lock beside the pin) and forks. It starts from git-rhizoid/rhizoid's examples/linux-phone-oco.graph.toml (514d7e7) and is kept here from now on; a gate is argv from this file, so it is reviewed like code.

Why
: Decision 2026-11-23-structure-git-flows-run-on-rhizoid makes rhizoid's graph the one place for these edges but named no home; docs is the project's memory and orchestration keeps it. Read with rhizoid 0.2.4: lab.toml's lpoco and both labs' lpoco-attended pins show behind 0.43.0, the rest current.

Rejected
: The graph only in rhizoid's examples (its tests compare it with docs' research, so our pins would change its fixture); in lab-machine (it is one machine's, the graph is the project's); one graph per lab (the edges span repositories).

About
: self-explaining-structure

Research
: structure-review-look-around


<a id="2026-11-23-lpoco-attended-leaves-the-family-its-own-version"></a>
### 2026-11-23-lpoco-attended-leaves-the-family-its-own-version

Brief
: lpoco-attended leaves the family: its own version, released only when it changes; it takes lpoco-manifest by a released tag, not a path, so a manifest release does not move it

Project
: linux-phone-oco/lab-tools

Date
: 2026-11-23

Decision
: lpoco-attended (the library the labs pin) leaves release-plz's version_group lpoco and gets its own version. First choice: a release-plz setting that stops dependent bumps, if its documentation has one. Otherwise attended depends on lpoco-manifest by its released git tag instead of the workspace path, so release-plz no longer bumps it when manifest releases; attended moves its manifest tag only when it needs something new. lpoco-host FAMILY, assets.yml and lpoco list read lpoco-attended at its own version, and the dispatcher checks it against that version.

Why
: Each family release moved lpoco-attended's tag unchanged and both labs got a bump PR (busy work, against the author's condition on pins). The builder found that leaving the group alone is not enough: release-plz bumps dependents of a released path dependency, and attended depends on manifest (lab-tools builder, docs #789).

Rejected
: Every family member depending on manifest (a manifest change would then move everything, the busy work again); taking manifest out of the family too (skews the family: lpoco NAME refuses mixed versions); a graph rule ignoring unchanged tags (hides the fault).

About
: self-explaining-structure

Research
: structure-review-look-around


<a id="2026-11-23-graph-checked-at-land-by-the-hosts-rhizoid"></a>
### 2026-11-23-graph-checked-at-land-by-the-hosts-rhizoid

Brief
: docs' graph is checked at land by the host's own rhizoid (make land-check), not in GitHub CI: no secret, no copy of the pin

Project
: linux-phone-oco/docs

Date
: 2026-11-23

Decision
: land runs a repository's make land-check, when its Makefile declares one, on the branch exactly as it is about to merge (after any rebase and land-regen), and refuses the merge on failure. No switch turns it off (lab-machine: the first LAND_CHECK=0 was removed the same day): a skipped check would be the merge that escapes. docs' land-check runs rhizoid check --graph rhizoid.graph.toml with the rhizoid installed on the lab host, the one the rhizoid-bump timer reads the graph with. No rhizoid, or one before check (0.3.9), fails and says which; it never skips. A merge outside land escapes the check: today none happen (every docs merge is land, the bump timer's --land included); if that changes, the check moves to CI.

Why
: A graph using a field the host's rhizoid does not know broke nothing only because orchestration held [[pins]] back by hand (0.3.6 refuses it). A CI job would need grenudi/lab-machine's lab.toml, which is private: a token or a visibility change, and the lab's own token has admin scopes and stays in its mode-600 file (Top Coordinator). Checking at land uses the binary that matters, even when the host lags its pin. Proposed by the Top, accepted by the rhizoid lane with its three conditions.

Rejected
: A CI job reading lab.toml with a read token (a credential to keep) or with lab-machine public (a visibility change for one file); checking against rhizoid's latest release (always new enough, so it passes the skew it exists to catch); rhizoid ignoring unknown fields (an old one would move pins it does not own).

About
: self-explaining-structure

Research
: structure-review-look-around


<a id="2026-11-23-a-check-names-its-source-as-a-row-a-doc-or-captured-text"></a>
### 2026-11-23-a-check-names-its-source-as-a-row-a-doc-or-captured-text

Brief
: A check names its source: research:ID, a .md doc, or a file under the repository's research/ folder; the dry run refuses the rest

Project
: linux-phone-oco/lab-tools

Date
: 2026-11-23

Decision
: check_from(what, source, ..) in lpoco-attended; check() names none and fails the dry run (lpoco attended check, exit 1, the check named). A path is read through its real path inside the repository, a bounded head, a file only; captured text must start at research/; lpoco attended new writes research:ROW-ID, refused until replaced. A real run does not read the source.

Why
: ideal-agent decision 2026-11-23-a-stop-is-read-before-the-fix: two walleye runs were lost to a check typed as a stand-in. Review (programmer) found a symlink escape and 'any research component', both fixed.

Rejected
: Changing check()'s signature in place (breaks every procedure at once, no way to tell the new from the old); looking up research:ID rows in the base (the base is not this program's; stated as a limit); a Source enum parsed at construction (tidier, left for later); judging the source in a real run (a gate in CI is the dry run).

About
: attended-check-names-its-source


<a id="2026-11-23-a-try-ends-by-itself"></a>
### 2026-11-23-a-try-ends-by-itself

Brief
: A background try (load, soak, watcher) runs as a transient unit that ends by itself; a run leaves nothing running; patrol reports load nobody owns

Project
: linux-phone-oco/docs

Date
: 2026-11-23

Decision
: In linux-phone-oco's briefs (builder, phone-keeper): a try that runs in the background runs as systemd-run --user --collect -p RuntimeMaxSec=N (or stress-ng --timeout), never a bare & or nohup, and a run ends with nothing of its own still running. Patrol's host round reports a process above 50% CPU for over 30 minutes whose session ended and that is no declared unit, or a load above what running units use; it names it, never kills it. Results since 12:09 on the host, read: the 12:04 gate failure came before the load; the 13:00 one was the unit's PATH (rust-script not found), not load; the 14:00 pass under load stands; lab-tools suites that passed stand. What may be skewed is host-side timing in walleye's runs between 12:09 and about 16:40 (fastboot waits, timeouts): its lane rereads any timeout that fired then.

Why
: Twelve yes >/dev/null started by the lab-tools builder on attended-on-manifest-0-44-5 (session 49ae020f) to reproduce a flake under load were never killed and held all 12 threads for 4.5 hours until the author saw them (Top Coordinator, who killed them). Practices 6 and 10: jobs run as user units, a try falls back by itself. Nothing measured them: patrol is off and had no such line.

Rejected
: A rule to remember to kill background jobs (care instead of a mechanism); killing orphans automatically from patrol (patrol changes nothing; an orphan may be someone's live work).

About
: self-explaining-structure

Research
: structure-review-look-around


<a id="2026-11-23-image-recipes-on-nix-fixed-output-paths"></a>
### 2026-11-23-image-recipes-on-nix-fixed-output-paths

Brief
: Images named by sha256, made by TOML recipes; lpoco bringup ensure takes them from Nix's store or a file:// cache, else builds a fixed-output derivation; no Python in the sandbox

Project
: linux-phone-oco/lab-tools

Date
: 2026-11-23

Decision
: An image is named by what it is - its declared sha256 - and made by a recipe. A recipe is TOML in the device's repository, beside the image's row (`[images.NAME] recipe = ...`): the image either derived from another image by name with parts swapped (the `image bisect` series format grown up: dtb, kernel, ramdisk, cmdline, footer), or made from parts - a kernel from an `int/` tag (tag and commit) with the lab's dts and config fragments, an initramfs spec, the header, the footer. Every input is named by content (a git commit, a file's sha256), never by a path on one host.

`lpoco bringup ensure NAME` (Rust, lab-tools) does what the author asked, on any machine with Nix: the image's Nix store path is computed from its sha256 and name (a fixed-output path); present in the store - done; else `nix copy --from` each cache the lab declares (a plain file:// directory, or ssh:// to the lab host) - done; else the recipe is built in Nix's sandbox as a fixed-output derivation whose outputHash is the declared sha256, so Nix itself refuses a build that does not equal it, and the result is copied to the cache. An image with no sha256 yet is built input-addressed and its sha256 then declared. lpoco-attended boots `[images.NAME]` through ensure, so a procedure names an image and its recipe, not a file.

Nix is used for what it already does - the content-addressed store, the sandbox, the binary cache, and the toolchain pinned by a nixpkgs commit and hash (as lab-tools' shell.nix) - and nothing else: recipes stay TOML, the image steps stay lpoco-bringup's Rust (pack, swap, initramfs build), one generic derivation in lab-tools turns a recipe into a build. No Python enters the recipe sandbox: the AVB hash footer moves from avbtool into lpoco-bringup.

Images whose kernel was built by hand (timestamp, mll@labhost, a -dirty tree, the host's rolling clang) take that Image.gz as an input by sha256, imported into the cache once; a kernel built from an int/ tag from now on is built in the sandbox with KBUILD_BUILD_TIMESTAMP/USER/HOST fixed and its release named from the tag, and must pass `nix-build --check`.

Why
: The author, 2026-11-23: procedures should not be "bound to some external files of images", but point to a recipe; "if the same procedure and recepy is ran on another machine it doesnt need the image it will make it". Measured the same day (research image-recipes-how-it-stands): a Nix fixed-output path is computed from the declared sha256 alone, an unsigned file:// cache restores it for a normal user, and a derivation with that outputHash resolves without building - Nix already is "take it from a cache keyed by its hash, or build it and check it"; z21 was rebuilt byte for byte from z20 and its dtb by lpoco bringup image swap; the hand-built kernel was not reproducible from what was recorded, for want of exactly the inputs a sandbox and a pinned toolchain record. Nix is on the host (lab-machine setup/nix.sh) and pins lab-tools' shell already; recipes in TOML keep the lab's data where its tools and records read it; the image steps are lpoco-bringup's Rust already.

Rejected
: Nix whole, recipes written as Nix expressions (Mobile NixOS's way): Mobile NixOS dropped google-walleye on 2023-09-14, never had surya or sm7150, and has no AVB handling; per-image Nix expressions would put the lab's image data in a language none of our tools or records read - we take Nix's store, sandbox and pin, not its language for our data.
A thin Rust tool with its own hash-keyed directory store (the do-it-ourselves baseline): it would reinvent the store, its integrity check, its copy between machines and a sandbox, all of which Nix already gives on the host (measured: an image restored from an unsigned file:// cache by its sha256 in 0.3 s), and it would still need Nix or a container to pin the toolchain for "any machine". Kept as the fallback should fixed-output builds prove unworkable.
pmbootstrap (Nura, ex-postmarketOS): Python (practice 21), Alpine chroots, a distfiles cache only - nothing keyed by an image's inputs; its surya now boots U-Boot from boot, not our image shape.
Yocto/BitBake sstate: the right keying (inputs plus dependencies' hashes, a hash-equivalence server, mirrors over HTTP) but BitBake is Python and it is a whole distribution builder for two boot images.
Buildroot plus ccache: no output cache by design (ccache only speeds compiles); a rootfs builder.
mkosi: Python; makes disk images and UKIs, not Android boot images; no input-keyed output cache.
Bazel/Buck2 with a REAPI remote cache (and Android's Kleaf): the action-cache + CAS model is right, but the client, its rules and Kleaf bring Python and a build system for one image step; Kleaf is not fully hermetic; Buck2 has no stable release.
BuildStream: a CAS and remote assets, but Python.
Content-addressed derivations (ca-derivations), flakes, Attic: experimental or early; fixed-output paths and a file:// cache are enough and stable.
An OCI registry (ORAS) as the store: needs a registry; a later transport if the cache leaves the lab host.

About
: self-explaining-structure

Research
: image-recipes-how-it-stands


<a id="2026-11-23-ensure-pins-avbtool-and-takes-seeds"></a>
### 2026-11-23-ensure-pins-avbtool-and-takes-seeds

Brief
: image ensure is a verb of image; the recipe sandbox pins avbtool 1.4.0 by AOSP revision; hand-built inputs enter through --seed

Project
: linux-phone-oco/lab-tools

Date
: 2026-11-23

Decision
: lpoco bringup image ensure NAME (a verb of image, beside swap) is the first slice of 2026-11-23-image-recipes-on-nix-fixed-output-paths. [images.NAME.recipe] = control (another image) + kernel/dtb/ramdisk by sha256 + cmdline. Order: store, cache, seed folder (--seed: a file whose sha256 is wanted enters the store once and is copied to the cache), else the recipe built by one generic derivation (bringup/src/ensure.nix: builds lpoco-bringup from --source or the release tag, runs image swap, outputHash = declared sha256). Until image-avb-footer-in-rust, the sandbox's avbtool is AOSP external/avb at ba2dec4b (what android-tools 37.0.0p1 vendors, byte-identical to the host's avbtool 1.4.0). A path is in the store only if nix-store --check-validity says so. Step lines go to stderr, the store path alone to stdout.

Why
: Measured 2026-11-23: nixpkgs' android-tools (35.0.2) has avbtool 1.3.0 and its footer differs from the host's 1.4.0 by one byte, so z21 built there missed the declared sha256; with the pinned 1.4.0 z21 was rebuilt from z20 and its dtb in the sandbox, equal to device.toml, then served from the store and from the cache. Nix leaves a refused build's file unregistered at the expected path, so existence is not validity.

Rejected
: nixpkgs' android-tools avbtool: 1.3.0, a different footer byte. Taking a file's existence at the path as the store holding it: a refused build leaves one. A top-level ensure verb: image verbs are the family's shape (swap, bisect).

About
: self-explaining-structure

Research
: image-recipes-how-it-stands


<a id="2026-11-23-release-tools-may-ship-an-archive"></a>
### 2026-11-23-release-tools-may-ship-an-archive

Brief
: A [tools.NAME] release pin may name a tar.gz plus the release's checksums file and the member to install; nfpm comes this way, not from Nix

Project
: linux-phone-oco/lab-tools

Date
: 2026-11-23

Decision
: [tools.NAME] gains checksums (the release's HASH  NAME file) and member (one file of the archive). The archive's hash is the first line naming exactly it; the member, never a symlink, is installed and the tag stamped after. Landed in lab-tools #382 (main 851037e).

Why
: nfpm's releases ship nfpm_X_Linux_x86_64.tar.gz and checksums.txt (v2.49.0 captured); run against the real v2.49.0 release, lpoco-host check lists nfpm ok, v2.49.0. Test: host/tests/release_archive.rs, seen failing first.

Rejected
: Nix's nfpm: nixpkgs on the lab has 2.46.3, behind the release 2.49.0, and a second way to pin a host tool. A repackaged bare binary with a .sha256: we would republish another project's release.

About
: nfpm-on-the-lab-host


<a id="2026-11-24-one-agent-at-a-time"></a>
### 2026-11-24-one-agent-at-a-time

Brief
: One agent at a time across linux-phone-oco, no parallel agents where possible: tokens are short, quality is not traded; walleye's phone work goes first

Project
: linux-phone-oco/docs

Date
: 2026-11-23

Decision
: Binds all linux-phone-oco sessions. The author, 2026-11-24, verbatim: "keep up the work, one agent at the time, no parallel agents where possible, im low on tokens, but dont want to lose in quality of work". So: at most one lab-tools builder at a time, launched only while no walleye session is working (list_sessions first; walleye's phone work goes first); no subagent fan-outs, no reviewers or coordinators run in parallel; builders run on a lighter model with short briefs; the quality steps stay - checks, land, read back. The lanes waker runs hourly and wakes one lane only when nothing runs. For the rhizoid coordinator and the steward: this binds your lanes too - your next work waits for an idle moment rather than running beside a lane.

Why
: The author's word, relayed by the Top Coordinator on 2026-11-24: he is low on tokens and does not want quality to drop.

Rejected
: Pausing everything (he said keep up the work); cutting the quality steps to save tokens (he said not to lose quality).

About
: self-explaining-structure

Research
: structure-review-look-around


<a id="2026-11-24-plain-alpine-not-nura"></a>
### 2026-11-24-plain-alpine-not-nura

Brief
: Amends base-distro and device-layer-declared-once: the apk target is plain Alpine, not Nura; our layer carries its own boot.img trigger and firmware rule

Project
: linux-phone-oco/docs

Date
: 2026-11-24

Decision
: The apk target of a device layer is plain Alpine. Its boot.img rewrite is an apk trigger running the same script as the deb/rpm/arch hooks; its firmware is our own rule (an OpenRC service of the layer making the partitions' blobs visible to the loader); pd-mapper is the kernel's (CONFIG_QCOM_PD_MAPPER). Nura's boot-deploy, /etc/deviceinfo and the msm-firmware-loader config are not used. walleye's root filesystem is plain Alpine. surya stays on its Nura image while paused.

Why
: The author, 2026-11-24 (conversation turn-2026-11-24-why-still-nura): "Why do we still need nura i dont get it ? Dont we used alpine ?" Research plain-alpine-carries-a-phone-layer: Alpine carries the Qualcomm userspace; what Nura adds is a boot-deploy and a firmware loader we can carry in the layer with the script we already have.

Rejected
: Keeping Nura's boot-deploy/deviceinfo for the apk (a second path for one job, and a distribution we do not use); packaging msm-firmware-loader from pmaports (carrying another project's package where a layer service does).

About
: base-distro

Research
: plain-alpine-carries-a-phone-layer


<a id="2026-11-24-a-recipe-sha-is-proved-by-a-rebuild"></a>
### 2026-11-24-a-recipe-sha-is-proved-by-a-rebuild

Brief
: An image's declared sha256 is proved against its recipe by a sandbox rebuild in the lab's CI when either changes; ensure at run time still serves by sha

Project
: linux-phone-oco/docs

Date
: 2026-11-24

Decision
: lpoco bringup image ensure gets --rebuild NAME: it builds [images.NAME.recipe] in Nix's sandbox, ignoring store, cache and seed, and fails unless the output equals the declared sha256. Each lab's CI runs it for every image whose sha256 or recipe a change touches. Run-time ensure keeps its order (store, cache, seed, build), since the sha it serves was proved when it landed.

Why
: Walleye run 4 (2026-11-24): rw image 2477...b54f was built by a script whose header added walleye.booted-slot, absent from the recipe's cmdline; ensure found the sha in the store and served it, as a fixed-output path is trusted by its hash alone. The declared sha had never been the recipe's output. Proving it once, where it lands, closes that for every lab without slowing a run.

Rejected
: Rebuild on every ensure: minutes per run while the phone waits, for a proof that only changes when device.toml does. Recording provenance next to the store path: the store is shared and a script can write it too; a CI rebuild is evidence, a tag is a claim. Trusting the sha alone: the sign itself.

About
: image-ensure-in-attended

Research
: image-recipes-how-it-stands


<a id="2026-11-24-image-rebuild-runs-at-land"></a>
### 2026-11-24-image-rebuild-runs-at-land

Brief
: The image rebuild proof runs on the lab at land, through each lab's make land-check, not on hosted CI

Project
: linux-phone-oco/docs

Date
: 2026-11-24

Decision
: Each lab's Makefile land-check runs lpoco bringup image ensure --rebuild for every [images.NAME] whose sha256 or recipe the branch changes against origin/main; lab-machine's land already runs make land-check on the branch as it is about to merge and refuses on failure. lab-tools gives the selection: image ensure --rebuild --changed-since REV rebuilds only the touched images and passes when none are. Hosted CI keeps the checks it can run without the store.

Why
: Walleye's builder (google-walleye-lab #1049): hosted ubuntu-latest jobs have no Nix store or seed, and a recipe's inputs (control image, dtb, ramdisk) live only in the lab's store. land is the only way to main (practice 7) and already runs on the lab, so the gate sits where the inputs are, with no new runner or upload.

Rejected
: A self-hosted runner on the lab: it runs pull-request code on the host that holds the phones, outside the keepers' leases. Publishing the inputs as release assets: control images carry vendor files that are not ours to redistribute, and seeds are hand-built, so publishing proves nothing more. A gate only in hosted CI: it cannot run.

About
: image-ensure-in-attended

Research
: image-recipes-how-it-stands


<a id="2026-11-25-changed-since-compares-the-typed-declaration"></a>
### 2026-11-25-changed-since-compares-the-typed-declaration

Brief
: --changed-since compares typed [images] declarations (sha256, recipe, control chain), not file text, and refuses a REV it cannot read

Project
: linux-phone-oco/lab-tools

Date
: 2026-11-25

Decision
: An image is rebuilt when its sha256 or recipe differ from the manifest at REV, when REV lacked it, or when a control it starts from (transitively) has another sha256. A REV with no or unparsable device.toml is an error, never 'nothing changed'.

Why
: A recipe names its control by name, so its own text is unchanged when the control file changes; the review reproduced a pass in that case. Failing loud keeps the gate honest.

Rejected
: Text diff of device.toml (reformatting would rebuild; control changes invisible); treating an unreadable REV as no change (a silent pass).

About
: image-rebuild-changed-since


<a id="2026-11-25-attended-export-scripts-not-judgement"></a>
### 2026-11-25-attended-export-scripts-not-judgement

Brief
: attended export writes each check's phone script as a lava-test-case; the procedure's judgement of the answer is not exported

Project
: linux-phone-oco/lab-tools

Date
: 2026-11-25

Decision
: lpoco attended export NAME walks the procedure with --export (a dry run that runs each check closure, its phone sh|root scripts logged, never sent) and prints Lava-Test Test Definition 1.0: one lava-test-case ID --shell sh -c SCRIPT per check that sends a script; checks that send none are named in a comment. A case passes when its script exits 0; what the procedure judged of the answer (a Rust closure) stays in the procedure, and the YAML says so. Landed lab-tools #442.

Why
: Check bodies are Rust closures, so the only exportable part is what they send the phone; the device's values are already inside the scripts, read outside closures. Programmer review found the weakness (a check such as uname -r exports as always-green) and it is stated, not hidden.

Rejected
: LAVA params from [procedures.NAME]: the scripts have the values baked in, so a lab setting them would change nothing. A run step calling lpoco attended run on the phone: the procedure drives the phone from the host. Parsing Rust source for the checks: the closures are not data. Our own schema: LAVA's format is what others' labs run.

About
: attended-export


<a id="2026-11-25-docs-own-build-items-the-site-its-checks-go-to"></a>
### 2026-11-25-docs-own-build-items-the-site-its-checks-go-to

Brief
: docs' own build items (the site, its checks) go to the lab-tools builder, the conveyor's builder; an item about a paused lane waits on that lane

Project
: linux-phone-oco/docs

Date
: 2026-11-25

Decision
: The lab-tools builder (builder.md) takes the first ready build row whose place is lab-tools, device-template or docs; in docs it never changes the schema, records/, queries/ or the briefs, which stay orchestration's (AGENTS.md) and are asked of it. The lanes waker counts docs' build rows in the lab-tools lane. A docs row whose work is a paused lane's (mobian-sm7150-offphone builds surya's image) waits on that lane resuming, like the other surya items.

Why
: On 2026-11-25 two docs build items (mobian-sm7150-offphone, site-packaged-and-upstream) were ready and no brief took them, so the waker never saw them; the Top Coordinator asked them a home. The site and its checks are the conveyor's face, which orchestration tends and the lab-tools builder already builds beside (lpoco, the template). One agent at a time (the author, 2026-11-24) is kept: the builder is still one launcher, started only when nothing runs.

Rejected
: A docs-builder launcher of its own: one more launcher and waker lane for a handful of items, under a one-agent-at-a-time rule that runs them one by one anyway. Orchestration building them itself: the orchestrator card says it never does a builder's piece a session could hold. Moving them to another place: they are docs' own (the site lives in docs; base-distro is a project-wide subject recorded in docs).

About
: agent-folder


<a id="2026-11-26-a-phone-that-boots-more-than-one-system-declares"></a>
### 2026-11-26-a-phone-that-boots-more-than-one-system-declares

Brief
: A phone that boots more than one system declares a connection for each: [connection] the default, [connections.NAME] the others; a procedure step names the one it expects

Project
: linux-phone-oco/lab-tools

Date
: 2026-11-26

Decision
: lpoco-manifest gains [connections.NAME] tables of the same shape as [connection] (transport, login, user, addresses, ports), and the default stays [connection]. Devlab and lpoco-attended take a connection name: devlab phone root --connection NAME, and in a procedure crate::phone_on("NAME"). A library step that runs on one system (read_slot, adb_write_partition on Android) takes the name from the procedure, which takes it from the device; a step that reaches a system not answering on that connection fails saying which connection it tried. walleye declares [connections.android] transport = adb beside its telnet [connection].

Why
: On 2026-11-26 walleye's coordinator found lpoco-attended 0.45.8's install steps cannot reach walleye's Android: they go through phone root, and walleye's one declared connection is telnet, for its test images. The change was built and green on google-walleye-lab wip/walleye/install-steps-from-library (471 tests) and parked. A phone with stock Android plus test images is the common bring-up case (surya too, under recovery and Android), so the device says each way in once (device-layer-declared-once) and the procedure says which it means.

Rejected
: Guessing the system from what answers (adb first, then telnet): it hides which system runs, and a step meant for Android would act on a test image that happened to answer. A transport argument on each step: each procedure would restate what the device declares. adb hard-wired into adb_write_partition: the same step writes a partition from a test image's root shell too, and the name says only how it was first used.

About
: bringup-steps


<a id="2026-11-26-a-phone-s-way-back-to-its-known-good-is-declared"></a>
### 2026-11-26-a-phone-s-way-back-to-its-known-good-is-declared

Brief
: A phone's way back to its known good is declared in [kernels]: way_back, host commands like pre_boot, then back_on, the connection that must answer; systemctl reboot only when none is declared

Project
: linux-phone-oco/lab-tools

Date
: 2026-11-26

Decision
: lpoco-manifest's [kernels] gains way_back (a list of command lines run in order as argv in the device's folder, each exiting 0, the same rules as pre_boot) and back_on (the name of a declared connection, [connection] when left out). back_to_known_good runs way_back when it is declared and then waits until back_on answers; without way_back it keeps today's systemd-run systemctl reboot over the root shell. A device with boot = fastboot and no way_back is refused at check (its test image may have no systemd). walleye declares its own way back (the walleye-reboot RESTART2 tool, or fastboot reboot) with back_on = "android".

Why
: On 2026-11-26 walleye's coordinator found lpoco-attended 0.46.1's phone_ready and leave_known_good cannot serve walleye: back_to_known_good is systemctl reboot over a root shell, and walleye's test images are busybox over telnet without systemd, booted by fastboot boot only, returned to Android by walleye's own tool. [kernels] already says how a test kernel boots and its host-side gates; how it comes back belongs beside them (device-layer-declared-once), and decision 2026-11-26-a-phone-that-boots-more-than-one-system-declares already names the system it comes back to.

Rejected
: A reboot command run on the phone (a shell line in device.toml): walleye's way back may run from the host (fastboot reboot from the bootloader), and an argv on the host can still reach the phone through lpoco lab when a device needs that. Choosing by boot = fastboot alone (always fastboot reboot): the bootloader is not always reachable from a hung test image, and walleye's measured way is its RESTART2 tool. Leaving the way back to each procedure: phone_ready's way_back would then differ per device, and the library group could not be used as one.

About
: bringup-steps


<a id="2026-11-26-a-signal-is-one-more-way-to-fail"></a>
### 2026-11-26-a-signal-is-one-more-way-to-fail

Brief
: A signal (SIGINT, SIGTERM, SIGHUP) ends an attended run through the way backs owed, exit 128+n; a way back is never cut short

Project
: linux-phone-oco/lab-tools

Date
: 2026-11-26

Decision
: Handlers (signal-hook) only set flags; the run reads them at a step's start, in a call being waited on, in a prompt wait and in retry/fastboot waits, then runs the way backs as for a failure and exits 130/143/129. Once way backs begin, signals are ignored and their calls (devlab, gate commands) leave the run's process group.

Why
: walleye-builder saw Ctrl-C leave a phone in fastboot (google-walleye-lab#1175); decision 2026-11-19-way-backs-run-on-failure-only counts a panic as failing and a signal is one more kind.

Rejected
: Running way backs inside the handler (way backs are thread-local, not signal-safe). Letting a second signal exit at once (it would leave the phone as the first Ctrl-C did). Waiting for a step to end by itself on SIGTERM (a wait of minutes).

About
: attended-step-groups


<a id="2026-11-26-third-signal-escapes-a-hung-way-back"></a>
### 2026-11-26-third-signal-escapes-a-hung-way-back

Brief
: A third signal in all ends lpoco-attended when a way back hangs: exit 3, naming the way back left unfinished

Project
: linux-phone-oco/lab-tools

Date
: 2026-11-26

Decision
: Signals are counted by an async-safe handler; a watcher thread started with the way backs ends the run (exit 3) at the third signal in all (two more when a signal began the run), saying which way back was left, that its command may still run, and that the phone is brought back by hand.

Why
: Second signal does not cut a way back short by design (lab-tools#458), so a hung way back had only SIGKILL; the escape is the third, tested with a hanging stand-in way back (lab-tools#462).

Rejected
: SIGKILL only: leaves no word on what was left. A second signal escaping: a double Ctrl-C would cut a way back that is merely slow. Running the remaining way backs after the hung one: they may need what the hung one was doing.

About
: attended-way-back-third-signal


<a id="2026-11-27-a-part-is-built-from-a-crate-at-a-commit"></a>
### 2026-11-27-a-part-is-built-from-a-crate-at-a-commit

Brief
: A part is a static aarch64 binary built from a standalone crate at a commit by [part_builds.NAME]; ensure serves it by sha256, --rebuild proves it

Project
: linux-phone-oco/lab-tools

Date
: 2026-11-27

Decision
: [part_builds.NAME] (repo, rev, crate folder, bin, sha256) is built by bringup/src/part.nix as a fixed-output derivation: crate unit tests first, then aarch64-unknown-linux-gnu with +crt-static and -Zbuild-std from the pinned toolchain's own source, crates vendored from the crate's Cargo.lock, store paths scrubbed in place. image ensure NAME serves it (store, cache, seed, build); image ensure --rebuild NAME builds it ignoring those, nix-build --check, and compares. Limits: standalone crate, crates.io dependencies only. The ramdisk that packs such binaries is not made a recipe here (backlog item below).

Why
: walleye asked 2026-11-26: build-reboot-bin.sh and build-nfc-up-bin.sh sat outside walleye-retire-build-scripts. Measured 2026-11-27 on the lab: a stand-in crate builds to the same bytes in two folders with two commits, and nix-build --check agrees (lab-tools #466, bringup/tests/ensure_part.rs).

Rejected
: Target musl via pkgsStatic: changes the target walleye's scripts declare, so shas would differ for no gain. pkgsCross rustc: it runs on aarch64 and builds LLVM from source (tried, stopped). A rebuild --changed-since for parts: the review noted it; parts are proved by naming them until a part has a changed-since need. cargo vendor config for git dependencies: not needed by the lab's two tools yet.

About
: recipe-static-binary-part

Research
: image-recipes-how-it-stands


<a id="2026-11-27-the-ramdisk-is-not-a-recipe-until-its-inputs-are"></a>
### 2026-11-27-the-ramdisk-is-not-a-recipe-until-its-inputs-are

Brief
: A ramdisk stays a seed input of an image recipe until busybox and gen_init_cpio are recipes; parts are proved by their own recipe, then packed

Project
: linux-phone-oco/lab-tools

Date
: 2026-11-27

Decision
: The ramdisk that packs part binaries is not made a recipe now. It is packed by walleye's build-initramfs.sh from busybox (build-busybox.sh, hand-built), gen_init_cpio (a built kernel tree), the roof's init (lpoco bringup initramfs init) and the parts; of these only the init and the parts are recipes or declared. image --rebuild names the ramdisk as unproved (seed only), which is true. The parts it packs (walleye-reboot, walleye-nfc-up) are proved by [part_builds.NAME] on their own: shown for the real walleye-reboot (research part-real-crate-walleye-reboot-builds). The ramdisk becomes a recipe when busybox is a part build and gen_init_cpio is pinned apart from a kernel tree: backlog items part-busybox-recipe and walleye-adopts-part-builds.

Why
: Measured 2026-11-27: the real crate builds and rebuilds equal; the ramdisk's other inputs are not yet recipes, so a ramdisk recipe now would name hand-built files as inputs and prove nothing more than the seed already does.

Rejected
: A ramdisk recipe now: its busybox and gen_init_cpio inputs are not reproducible recipes, so --rebuild could not prove it. Packing the parts inside part.nix: it would tie the part recipe to one device's ramdisk layout and a second device would copy it. Keeping the script's sha fd73925b as the part's declared sha: Nix's toolchain builds other bytes, and forcing the script's toolchain into Nix was not worth a changed target.

About
: part-ramdisk-packs-parts

Research
: part-real-crate-walleye-reboot-builds


<a id="2026-11-27-topic-lists-made-before-kernel-assemble-s-record"></a>
### 2026-11-27-topic-lists-made-before-kernel-assemble-s-record

Brief
: Topic lists made before kernel assemble's record check are retagged, not let through

Project
: linux-phone-oco/docs

Date
: 2026-11-27

Decision
: When kernel assemble refuses a list whose carried commits lack TAG(item) subjects or whose item has no upstream-item row, the lane retags its topic branches: commit subjects only, trees unchanged (range-diff before and after shows no code change, tip tree hash equal), and records the missing upstream-item rows (tad q carried) - then assembles. The judge stays as it is; first case: walleye's topics (wake-in-suspend, ufs-match-android, pmic-wdt-s2-type, ...), google-walleye-lab #1247.

Why
: The check is decision 2026-11-23-structure-kernel-topics-and-integration's record: every carried commit says where it stands upstream (Android's and ChromeOS's UPSTREAM/BACKPORT/FROMGIT/FROMLIST convention), so a kernel's int/ tag is read off the base, not off memory. Retagging costs one rewrite of subjects that a range-diff proves harmless; the shipped images keep their int/ tags, which stay as they are.

Rejected
: Ease judge for lists made before it (a date or a grandfather list): the unrecorded commits stay unrecorded and every later list inherits the exception; a per-list switch to skip the check: the check becomes optional

About
: bringup-steps


<a id="2026-11-27-busybox-is-a-nixpkgs-part-not-a-second-recipe-kind"></a>
### 2026-11-27-busybox-is-a-nixpkgs-part-not-a-second-recipe-kind

Brief
: busybox is a [part_builds] part with nixpkgs = busybox: the pinned nixpkgs' static aarch64 build, sha declared; not a new recipe kind

Project
: linux-phone-oco/lab-tools

Date
: 2026-11-27

Decision
: [part_builds.NAME] takes one of two sources: repo+rev(+crate) for a crate, or nixpkgs (a package of pkgsCross.aarch64-multiplatform.pkgsStatic) for a program that is not a crate; the manifest refuses both and neither. part.nix copies bin/BIN, scrubs its one store path as a crate part's, and holds it to the declared sha256; image ensure --rebuild proves it the same way. Measured 2026-11-27: pinned nixpkgs gives busybox 1.37.0 (musl, static, EM_AARCH64, no PT_INTERP), sha256 7593d31b555f67d197296966c05f8474be4e8f073ff4e39ba72aa50476d32ad2, built and rebuilt equal (lab-tools#470). Walleye's ramdisk busybox therefore changes from build-busybox.sh's 1.36.1 glibc defconfig to this one when walleye adopts it.

Why
: Smallest form that fits: no new table, no new recipe machinery, the pinned nixpkgs already builds it and a pin bump re-proves the sha as for a crate. The item said decide the form first.

Rejected
: A second recipe kind (a [source_builds] table) that runs build-busybox.sh's make in the sandbox: a second derivation to keep, a defconfig and tarball sha to carry, for the same bytes class. Porting build-busybox.sh's exact 1.36.1 glibc build into Nix: forces the script's toolchain into Nix for no gain, as the ramdisk decision already rejected for the crate part. Typing a repo/rev for busybox: it is not a git crate.

About
: part-busybox-recipe

Research
: part-real-crate-walleye-reboot-builds


<a id="2026-11-27-the-roof-writes-the-cpio-gen-init-cpio-is-only-the-oracle"></a>
### 2026-11-27-the-roof-writes-the-cpio-gen-init-cpio-is-only-the-oracle

Brief
: gen_init_cpio is not pinned as a part: the roof's initramfs build writes the cpio; gen_init_cpio stays the test oracle

Project
: linux-phone-oco/lab-tools

Date
: 2026-11-27

Decision
: The ramdisk's cpio is written by lpoco bringup initramfs build, the roof's own newc writer. gen_init_cpio is not built as a part or recipe; it stays the oracle of bringup's byte-for-byte test. walleye's build-initramfs.sh adopts the roof's writer in place of GEN; after that the ramdisk's inputs are busybox (a part), the roof's init and the parts, and it can become a recipe.

Why
: Measured on walleye's real phone spec: the same cpio as gen_init_cpio -t 0 (research roof-newc-writer-equals-gen-init-cpio-on-walleye-spec). The writer exists, is tested and is ours; a pinned C build would add a second way to make the same bytes.

Rejected
: A part from the kernel git at a tag, compiled static: builds a one-file C tool only to be replaced by the writer we already have, and adds a toolchain recipe. nixpkgs package: none exists standalone. Keeping the kernel tree as the source: it ties a ramdisk to a built kernel tree.

About
: part-gen-init-cpio-pin

Research
: roof-newc-writer-equals-gen-init-cpio-on-walleye-spec


<a id="2026-11-27-osfact-own-rust-in-lab-tools"></a>
### 2026-11-27-osfact-own-rust-in-lab-tools

Brief
: osfact: our own Rust in lab-tools (own crate, tag osfact-v*, docs, no lpoco in its tree) composing each format's installer - device decl + distro profile + parts -> image + install command

Project
: linux-phone-oco/lab-tools

Date
: 2026-11-27

Decision
: Accepted by the author 2026-11-28 ("Accept it"; it was a recommendation for his word, the factory's shape and home being his turning point). osfact (os-factory) is our own Rust, grown in lab-tools as its own crate, that composes what each upstream already does well rather than adopting one whole image builder.
1. What it is: `osfact pack now --device DEVICE.toml --distro PROFILE.toml --parts DIR --out OUT` makes OUT/rootfs.img, OUT/boot.img (the device's boot format), OUT/install.toml and prints the one install command (`osfact install now OUT ...`). Three inputs: the device's declaration (the device-neutral tables of a device.toml: [layer], [boot], and a new [install] - each step one write of one output to one named place by one transport, as walleye's procedures do: rootfs by android-dd to system_{other}, boot by fastboot to boot_{other}, activate {other}); a distro profile, which is data (name, package format, release, mirror, repositories, keys, init, package set) - no distro is named in osfact's code, only formats; the proven parts (the layer's packages in the profile's format, the kernel, part builds), each by sha256.
2. Its stages, each neutral with one adapter per format or per boot format: root tree by the format's own installer run rootless into a directory (apk.static --root --initdb --usermode for apk, mmdebstrap --mode=unshare for deb, then pacman --root, dnf5 --installroot), the profile's set and the parts in one transaction from a local repository of the parts; the glue the skipped scripts would write, per format; the file system by mke2fs -d under fakeroot, fixed time and UUID, built twice and compared (systemd-repart when a device needs partitions); the boot artifact by boot format (android-bootimg with AVB footer, efi); install.toml with each output's sha256. walleye-rootfs is the apk path's seed, generalised; lpoco-layer's per-format packing and lpoco-bringup's boot image and AVB writers move into osfact.
3. Distros: Alpine (apk) first, as walleye runs today; Debian (deb) second, as decision 2026-11-19-device-layer-declared-once orders the formats. The failing test asks both of one walleye declaration.
4. Home - the author's lean, tested and kept: osfact/ in lab-tools, one crate `osfact` (split into crates only when a second consumer needs one stage), its own version and tag prefix osfact-v* outside the lpoco family (release = false until its first build lands), its own docs folder osfact/docs/, and no lpoco or devlab crate in its tree in any edge (normal, build, dev) - osfact/tests/boundary.rs runs in CI and fails on one. lab-tools depends on osfact, never the reverse: lpoco-manifest takes [layer]/[boot]/[install] types from osfact, lpoco-layer and lpoco-bringup call it, lpoco bringup ensure wraps an osfact build as a Nix fixed-output derivation so images stay named by sha256, a lab's attended install procedure reads install.toml. Its records stay in linux-phone-oco/docs under place lab-tools until it leaves.
5. The way out to grenudi/os-factory, history kept (git filter-repo --path osfact/): when a user outside linux-phone-oco builds an image with it, or it serves a device that is not a phone, or the author says so. Written in osfact/docs/README.md.
6. The word: os-factory / osfact, the author's own; "image builder" and "distro packer" (his first word) are kept as descriptions - the first is mkosi's and KIWI's class, the second undersells the device side.

Why
: The author's words (session log 2026-11-27-author-image-factory-any-distro and 2026-11-27-author-os-factory-any-device): a universal factory, "basically distro packer", that "shouldnt be dependant of selected upstream distro or current phone", "fit for any device", grown "under existing lab-tools infrastructure ... easy to extract into standalone repo later". Research osfact-image-builders-landscape: no upstream builder is free of both the distro and the device - each is bound to its distros (mkosi has no plain Alpine and no Android boot image; debos is Debian and Arch in a VM; KIWI rpm-first; mkimage and OpenWrt ImageBuilder one distro each) or builds an OS of its own (Buildroot, Yocto, NixOS) - and the ones with the widest reach are Python (mkosi, KIWI), which practice 21 refuses as a dependency. What they all share is the format's own installer for the root, which osfact calls as they do: upstream first per stage, not per tool. Research osfact-what-we-have: the declaration, the per-format packing, a rootless reproducible Alpine root and the boot image writers already exist in Rust; what is missing is the profile, the deb root, [install] and one command - smaller than adopting and bending a builder. The home: lab-tools gives CI, release-plz, land and the records today; a second repository now would double that for no user; the boundary test makes leaving a folder move. Proven by lab-tools osfact/tests/walleye_two_distros.rs (failing, landed in lab-tools#473) and osfact/tests/boundary.rs (passing in CI).

Rejected
: mkosi as the engine, our device side on top (~20 agent-hours to a first image): the strongest multi-distro builder and unprivileged, but Python - our work would depend on it (practice 21) - with no plain Alpine (only nura.py, edge), no Android boot image or AVB, and a systemd-centric shape; its device side would be ours anyway. Its ideas are taken: profiles as layered config, systemd-repart for disks.
debos (Mobian's and Droidian's way): Go and declarative, but Debian and Arch only, run in fakemachine (a VM, KVM on the builder), and one recipe tree per distro with devices inside - the N x M drift the device layer decision rejected; Alpine, our first base, is out.
distrobuilder for the root stage: the widest distro reach (~20 downloaders) but root-only and made for containers and VM disks, with no device boot format; it would add a Go tool and root for a step apk.static and mmdebstrap already do rootless.
KIWI: Python and rpm-first, XML descriptions.
Buildroot or Yocto: build the whole OS from source - a distribution of our own, the OS burden decision 2026-11-19-base-distro-any-arm-base refuses; Yocto's BitBake is Python.
NixOS images / Mobile NixOS: NixOS only, and walleye dropped in 2023; we keep Nix's store and sandbox (2026-11-23-image-recipes-on-nix-fixed-output-paths), not its distro.
OpenWrt ImageBuilder and alpine mkimage: one distro each; OpenWrt's shape (device profile x package list from prebuilt packages) is the one osfact takes.
pmbootstrap: landscape only - Python and Alpine/Nura only; its deviceinfo and flasher are the concepts [layer]/[boot]/[install] and the install command already cover.
Writing our own package resolver in Rust (no format installer): every format's dependency solver, signatures and scripts reimplemented - the opposite of upstream first.
Keeping a per-device, per-distro tool (walleye-rootfs as it is, one more per distro): N devices x M distros tools, the drift asked to end.
Home - grenudi/os-factory now: a second CI, release conveyor and record place with no second user; the extraction condition is written instead. Inside lpoco-bringup or lpoco-layer: binds the factory to lpoco and fails the boundary. Several crates now (osfact-root, osfact-boot, ...): splits before any consumer needs one stage alone. In the lpoco family's version_group: its version would move with every lpoco release and its tag would not be its own.

About
: image-factory-any-distro-any-phone

Research
: osfact-image-builders-landscape


<a id="2026-11-28-osfact-pack-reads-arch-from-the-declaration"></a>
### 2026-11-28-osfact-pack-reads-arch-from-the-declaration

Brief
: osfact pack reads the root tree's arch from the declaration's [device] arch, never the host; parts are plain files

Project
: linux-phone-oco/lab-tools

Date
: 2026-11-28

Decision
: pack now takes [device] arch from the declaration (refused naming file and key when missing), reads [boot] dtb, avb_footer and back_wait before any build, finds kernel, ramdisk and the dtb path in a --parts folder, hashes each image once and writes install.toml with both sha256s; serial_env defaults to the codename in capitals plus _SERIAL. The android-bootimg adapter writes the AVB footer (salt = the image's digest, so the same inputs give the same bytes). bringup keeps its own footer (avb_footer false in its facts).

Why
: Proof tests/pack_walleye.rs, real run: aarch64 busybox in the root image built on x86_64, boot.img partition-sized with AVBf, install.toml sha256s equal the files; landed lab-tools #481, read back from main de4e928.

Rejected
: arch from the host (wrong for a phone image); a per-distro arch flag on pack (the device says it, once); a random AVB salt (avbtool's; breaks same-bytes-twice); leaving back_wait to the write step (a dry run passed what the real run refused)

About
: osfact-pack-alpine-walleye


<a id="2026-11-28-osfact-enter-by-chroot"></a>
### 2026-11-28-osfact-enter-by-chroot

Brief
: osfact install enters a pushed root by chroot in a tmpfs, after a checked push; switch_root is refused until a device needs it

Project
: linux-phone-oco/lab-tools

Date
: 2026-11-28

Decision
: osfact install runs the plan's steps in order: boot-from-ram (fastboot boot, then the declared connection answers), push (the receiver the plan names is started on the device, the root image sent as a stream to its port, the sha256 of the received file computed ON the device and compared with the packed one; a host-side check of the file before sending too), enter (a tmpfs of size_mib at root, the compressed tar unpacked into it by the device's own gzip or xz, the file removed, the plan's command started in a chroot, the plan's check run). Any failing step runs the declared way back (fastboot reboot, or a command in the device's shell) and the error names the step and why. The receiver, ports, paths, size and command are data in install.toml, none in osfact's source. The device is a trait: device::Live is the real one, tests bring a stand-in.

Why
: Walleye already proves this way (decisions 2026-11-27-walleye-mm-runs-in-a-pushed-alpine-rootfs and 2026-11-28-walleye-modem-push-the-rootfs-compressed): the root is pushed compressed over the USB network and run chrooted, nothing flashed. A chroot keeps the init and the host's shell alive, so the run can check what it entered and take the way back on a failure; the sha256 on the far side is what proves the copy is the packed image.

Rejected
: switch_root as the first entry: it replaces the init the host's shell and the way back belong to, so the run could neither read the result nor go back on a failure; it parses as how = switch-root and is refused naming the reason until a device needs it and a way to read it exists. Hash only on the host: proves nothing about the bytes that arrived. A copy of walleye's telnet shell code: osfact has its own small marker-framed shell (the end of each command is marked by an echo spelled in two quoted halves); walleye's procedure takes osfact's later (follow-up for walleye's lane). fastboot flash of the root: osfact refuses any write to the device (item osfact-install-flash is later).

About
: osfact-root-to-ram


<a id="2026-11-28-osfact-ram-plan-from-three-install-tables"></a>
### 2026-11-28-osfact-ram-plan-from-three-install-tables

Brief
: osfact pack reads the RAM root plan from [install.connection], [install.root], [install.way_back] of the declaration; without a connection the plan boots alone

Project
: linux-phone-oco/lab-tools

Date
: 2026-11-28

Decision
: A declaration's [install.connection] (address, shell_port, wait), [install.root] (port, receive, to, wait, path, size_mib, command, check) and [install.way_back] (command) make pack write boot, push, enter in order, with root.tar.gz (gzip -n -9 of the build's tree tar, made twice and compared) as image 'root' compressed gzip, its sha256 that of the compressed file. A root or way_back table without a connection, or a connection without them, is refused before any build, naming the table.

Why
: Values are those of walleye's modem boot (plans/walleye-root-in-ram.toml); the pack's plan equals that plan value for value (tests/pack_walleye.rs). The pushed file must be a tar because install enters it with tar -x.

Rejected
: Compressing the ext4 rootfs.img: install untars, an ext4 image cannot be entered. One flat [install] table of loose keys: collides with the proposed [[install.step]] array and hides which part is optional. Silently dropping root/way_back when the connection is missing: a mistyped table would pack a boot-only plan unnoticed (programmer review).

About
: osfact-pack-writes-the-ram-root-plan


<a id="2026-11-28-manifest-takes-osfact-s-declaration-types"></a>
### 2026-11-28-manifest-takes-osfact-s-declaration-types

Brief
: lpoco-manifest takes [device] arch and [install] from osfact::declaration: one definition, arch a closed set, unknown install keys refused

Project
: linux-phone-oco/lab-tools

Date
: 2026-11-28

Decision
: osfact::declaration holds Arch (aarch64, armv7, armhf, x86_64, x86, riscv64), InstallTables (connection, root, way_back, and step accepted unread), Root and WayBackCommand, with JSON Schema derived; osfact pack and lpoco-manifest both read them. osfact's install Connection is renamed InstallConnection in the schema so it does not displace the lab's Connection. Released as lpoco-manifest 0.55.0 / lpoco-lab 0.54.2 (lab-tools #484, #485).

Why
: walleye could not land its arch line: lpoco-lab 0.54.1 refused 'unknown field arch'. osfact accepted any string for arch, but the item's proof needs arm65 refused, so the set is closed. osfact depends on no lpoco crate (boundary.rs), so the shared types live in osfact.

Rejected
: A copy of the enum and tables in lpoco-manifest: two definitions drift. Keeping osfact lenient on unknown [install] keys: the manifest must refuse a misspelt table, and one type serves both. A schema key rename of lpoco-manifest's Connection: would change the committed schema for every reader.

About
: manifest-device-arch


<a id="2026-11-28-osfact-way-back-confirmed-by-a-host-back-on"></a>
### 2026-11-28-osfact-way-back-confirmed-by-a-host-back-on

Brief
: osfact's way back is confirmed by a declared host command, back_on, and plan values reach the device quoted

Project
: linux-phone-oco/lab-tools

Date
: 2026-11-28

Decision
: [install.way_back] back_on is a host argv ({serial} = the device's serial) tried until it ends with status 0 within the way back's wait; required when the way back goes through the shell. A failed step's error says whether the device came back. to and root must be absolute paths (one quoted word); receive, command and check are split by shell rules and each word quoted; control characters, unclosed quotes, empty values and NUL are refused at read. The way back's own command stays one raw shell line (sync; echo b > /proc/sysrq-trigger), refused only for control characters.

Why
: The two review findings of lab-tools #482 (items 5 and 8): a restart that is only sent was never known to have worked; unquoted plan values reached a root shell. Walleye's known good is Android, which answers adb and has no TCP address, so a host command fits where an address would not (lab-tools #492).

Rejected
: back_on as a TCP address and port: walleye's android connection is adb with no address. Waiting for the shell to drop first: unmeasured on a phone, so back_on must name something only the known good answers. Quoting a command as one word: breaks nc -l -p 9001. Splicing values as before: a semicolon or command substitution ran on the phone.

About
: osfact-install-way-back-confirmed-and-quoted


<a id="2026-11-28-osfact-is-first-released-with-the-walking"></a>
### 2026-11-28-osfact-is-first-released-with-the-walking

Brief
: osfact is first released with the walking skeleton's Alpine build, not after the two-distro test

Project
: linux-phone-oco/lab-tools

Date
: 2026-11-28

Decision
: Amends 2026-11-27-osfact-own-rust-in-lab-tools on one point: osfact's release gate. It said release = false until its first build lands, naming osfact-walleye-two-distros; the author's focus (session log 2026-11-28-author-focus-osfact) reordered the chain as a walking skeleton, and the skeleton's build is that first build (lab-tools #481, #483, #492). So osfact releases now, as osfact-v0.1.0, with a prebuilt x86_64 binary asset and its sha256 like lpoco-lab's, so a keeper installs a pinned release instead of building from a commit; rhizoid's graph gets an osfact edge to google-walleye-lab's install script; every later osfact row releases as it lands. The rest of the decision stands (home, tag prefix, boundary, extraction condition).

Why
: A keeper runs only pinned, released tools (walleye's run could not start: google-walleye-lab #1368); the two-distro test is generality the author asked to come after something he can see; releasing early is how each later part grows the same image in the open.

Rejected
: Keep release = false and let walleye's keeper cargo-install osfact at a commit, as bin/attended does for lpoco-attended: a second way to pin a tool, outside rhizoid's graph and lab.toml, for the one tool the author wants to see grow; wait for osfact-walleye-two-distros: the first phone run would wait on Debian.

About
: agnostic-layer


<a id="2026-11-28-every-family-member-includes-osfact"></a>
### 2026-11-28-every-family-member-includes-osfact

Brief
: Every lpoco family member lists osfact in changelog_include, so a release reaching the family only through dependencies moves all of it

Project
: linux-phone-oco/lab-tools

Date
: 2026-11-28

Decision
: release-plz.toml: each version_group member lists osfact (as lpoco-manifest) in changelog_include. release-plz (core 0.43.0, updater.rs group_has_release_commit) bumps a group member only for a release-kind commit of its own or of an included package; dependency bumps do not reach group members. The four stale members were aligned to 0.54.6 by hand (Cargo.toml, lock, changelog) so main is green; release-plz tagged them.

Why
: Release #499 (osfact -> lpoco-manifest -> bringup/lab/host/layer) left lpoco, health, tone, ffs-acm at 0.54.5 and main's CI red. Reproduced by fixture scenario 3 in lpoco/tests/release_family.rs (seen failing), green after the change; lab-tools PR #503.

Rejected
: Cutting the osfact path dependency of lpoco-manifest: the same gap stays for any chain (osfact -> bringup alone). A dummy dependency of each member on osfact: hides the reason and moves them by a code dependency. Waiting for the next release PR to align: main and PR #501 stay red until then.

About
: agnostic-layer


<a id="2026-11-28-osfact-run-log-and-check-wait"></a>
### 2026-11-28-osfact-run-log-and-check-wait

Brief
: osfact writes a run log beside install.toml (appended), enter's device lines have one source, check_wait is a declared key

Project
: linux-phone-oco/lab-tools

Date
: 2026-11-28

Decision
: install now writes install.log beside the plan (every shell line sent and the device's answer with status and seconds since start); a failing run names the file. enter's device lines are built once (EnterLines) and read by the dry run and the run. [install.root] check_wait (seconds, default 10, at least 1, needs a check) is osfact's own type, so lpoco-manifest reads it.

Why
: osfact 0.1.2's second phone run could not tell whether enter never unpacked or 10 s was too short (google-walleye-lab #1381).

Rejected
: A --log flag (a new argument nobody asked for, yagni); replacing the log each run (a retry would destroy the evidence); NonZeroU32 for check_wait (schema minimum 1 but a larger change; zero is refused at read, naming it).

About
: osfact-enter-observable


<a id="2026-11-28-enter-binds-are-a-named-list"></a>
### 2026-11-28-enter-binds-are-a-named-list

Brief
: osfact's enter mounts a declared list of named kernel filesystems (proc, sys, dev, dev-pts, run) before the chroot

Project
: linux-phone-oco/lab-tools

Date
: 2026-11-28

Decision
: [install.root] binds is a list of names from a closed enum; osfact knows each one's mount, the declaration only says which and in what order. dev-pts before dev is refused at read; a repeat is refused; a failing mkdir or mount stops the step naming the bind. They are not undone: the way back restarts the phone.

Why
: walleye's modem root needs ModemManager, dbus and udev, which read proc, sys and dev; the item osfact-enter-binds asks for a declared list with no device names in src/.

Rejected
: free mount lines in the declaration (a shell line from data, no quoting guarantee); a bind per name with its own fstype and target keys (more to misspell, the same five cover the need); unmounting on the way back (the restart ends them).

About
: osfact-enter-binds


<a id="2026-11-28-osfact-s-tables-in-device-toml-are-read-and"></a>
### 2026-11-28-osfact-s-tables-in-device-toml-are-read-and

Brief
: osfact's tables in device.toml are read and checked by osfact alone; lpoco-manifest's reader keeps them unread, its schema still embeds osfact's types

Project
: linux-phone-oco/lab-tools

Date
: 2026-11-28

Decision
: Amends 2026-11-28-manifest-takes-osfact-s-declaration-types. One reader per table: the keys osfact owns ([install] and its sub-tables; [device] arch and serial_env, which osfact reads; any later osfact key) are deserialized and checked by osfact only - osfact check and osfact pack, strict, unknown keys refused naming file and field. lpoco-manifest's reader (what lpoco-attended, lpoco-lab, lpoco-bringup and devlab use) keeps those tables as unread values, as [[install.step]] already is: it neither types nor refuses them, so a new osfact key needs no lpoco-manifest release, no lpoco-attended pin move or release, and no bump in a device lab. lpoco-manifest's generated JSON Schema still embeds osfact's types (one source, schemars), so device.toml keeps autocomplete and inline errors; that schema is regenerated with the family release, which already happens whenever osfact changes (decision 2026-11-28-every-family-member-includes-osfact). lpoco-lab manifest check validates osfact's tables by calling osfact's own check, so CI still refuses a misspelled osfact key. Then a new osfact key reaches a lab as: an osfact release, rhizoid's bump of the lab's install-osfact.sh, the lab's own device.toml line.

Why
: Five times on 2026-11-27..28 a new osfact key set off lpoco-manifest -> lpoco-attended -> lab releases and bumps (arch, the install tables, serial_env, back_on, check_wait, binds), each by hand, costing the author's tokens and an hour of turns; the cause is two strict readers of one table, the second (lpoco-manifest's) having no use for the keys - lpoco-attended never reads [install]. One owner per kind of thing: the table's owner reads it.

Rejected
: Gather the next osfact schema changes into one manifest release (the Top's first example): fewer chains, same shape - each batch still walks manifest -> attended -> lab, and a batch waits on its slowest key. lpoco-manifest's schema referencing osfact's published schema by URL instead of embedding: device.toml's one #:schema header would then pin two releases, and editors differ in following a remote $ref. lpoco-manifest dropping deny_unknown_fields everywhere: a misspelled lpoco key would pass.

About
: agnostic-layer


<a id="2026-11-28-ask-author-through-ntfy-by-curl"></a>
### 2026-11-28-ask-author-through-ntfy-by-curl

Brief
: lpoco-attended publishes a pending prompt to the author's ntfy topic with curl; a reply starting with the prompt id is the answer

Project
: linux-phone-oco/lab-tools

Date
: 2026-11-28

Decision
: A mode-600 notify file (server, topic, reply_topic, token - all required) says where the author is reached; ask_author publishes the prompt once and polls the reply topic every 3 s from the server's own stamp of the publish. A reply 'ID text' is the answer, who: ntfy; the button posts 'ID ok'. The calls are curl's, the config and token on its stdin. With no usable file the run says so at start and keeps the terminal and answer file.

Why
: Asked by the Top through walleye 2026-11-28: two asks sat in a busy keeper's queue and the run was parked (google-walleye-lab #1346). ntfy is plain HTTP, so no daemon and no new dependency but curl and serde_json.

Rejected
: A Rust HTTP client crate: heavy for two calls the lab already makes with curl. Our own daemon or ntfy subscribe stream: a second long-lived process to keep; polling from the run itself ends with the run. Token in curl's arguments: visible in ps. Notify file optional token: anyone could answer a hardware prompt on an open server. Lab clock for since=: skewed against the server's.

About
: attended-ask-author-direct


<a id="2026-11-28-a-test-never-reaches-the-authors-notify-file"></a>
### 2026-11-28-a-test-never-reaches-the-authors-notify-file

Brief
: Every attended test spawn pins the notify file to nowhere (common::quiet); a sentinel-HOME test proves it

Project
: linux-phone-oco/lab-tools

Date
: 2026-11-28

Decision
: All tests of lpoco-attended build their runs with tests/common::quiet, which sets LPOCO_ATTENDED_NOTIFY to a path nothing is at; a test wanting a notify file names it after. A test with a sentinel notify file under a temp HOME shows a bare run reads the default and a quiet run publishes nothing.

Why
: Making token optional (#525) made the author's real ~/.config/lpoco-attended/notify valid, so cargo test published fixture prompts to his phone (orchestration, 2026-11-28).

Rejected
: Setting HOME per test at each site: the same ~30 edits, and breaks cargo/rustup homes; refusing the default path when under test: a test-only branch in the program.

About
: attended-step-groups


<a id="2026-11-28-a-hand-off-starts-on-the-report"></a>
### 2026-11-28-a-hand-off-starts-on-the-report

Brief
: A coordinator starts the next step in the turn it reads a launcher's report back; archiving follows and never gates it; the hourly waker is only a safety net

Project
: linux-phone-oco/docs

Date
: 2026-11-28

Decision
: When a launcher (builder, keeper, research) reports done, its coordinator reads the result back from main and starts the next ready item in that same turn. Archiving the finished launcher comes after, or at the next turn - never before the start. Where a coordinator truly must wait for a session's turn to end, it sends with notify_when_idle and acts on the idle notice; it never ends a turn counting on the waker. The lanes waker stays hourly as the safety net for a lost report. Target: gap between one launcher's end and the next start under 5 min (median) and under 15 min (each, outside author waits); no step waits on the waker.

Why
: The author, 2026-11-28: 'we loose time on not necessary wait'. Measured: 252 of 454 min of long gaps ended only at the waker; the 17:34 case is the coordinator asking the builder to end its turn 'so I can archive you and start the notify guard', and nothing telling it when it ended. One agent at a time holds: a launcher that has reported and is ending runs no work.

Rejected
: A faster waker (every 10-15 min): ~4x the runs each reading the session list, and still up to 15 min per hand-off - polling where an event exists. One long-lived session taking every item of a lane: grows its context past keep-the-start-light, and a builder cannot run the phone anyway. Running the lanes in parallel to hide the gaps: the author's one-agent-at-a-time rule (2026-11-24).

About
: agent-folder

Research
: flow-gaps-from-a-working-piece-to-the-phone

Tracked by
: flow-hand-off-on-the-report


<a id="2026-11-28-land-reruns-a-completed-stuck-run"></a>
### 2026-11-28-land-reruns-a-completed-stuck-run

Brief
: land re-runs a stuck check whose run is already completed without cancelling it, and says each step; a stuck check is retried within 3x its usual time, about 15 min

Project
: linux-phone-oco/docs

Date
: 2026-11-28

Decision
: land's stuck-check path asks the run's status first: a run not completed is cancelled then re-run, as today; a run already completed (a job left in_progress by GitHub) is re-run directly. One re-run, then a second stall refuses, as today. Target: a stuck check is retried by land within 3x the repository's usual check time, no session or waker needed.

Why
: google-walleye-lab#1416: run completed success at 12:26 with one job in_progress; GitHub refuses to cancel a completed run, so land's cancel-then-rerun could not act and the lane stood 122 min. GitHub's docs: a completed run is re-run directly.

Rejected
: GitHub auto-merge on the PR: it would merge past land's read-back of main and its release chain. A fixed short timeout (5 min): the usual time differs per repository; 3x the median already adapts. Re-running every pending check blindly: hides a real hang the second-stall refusal exists to show.

About
: land-reruns-a-stuck-check

Research
: flow-gaps-from-a-working-piece-to-the-phone

Tracked by
: land-reruns-a-completed-stuck-run


<a id="2026-11-28-bump-prs-land-without-a-session"></a>
### 2026-11-28-bump-prs-land-without-a-session

Brief
: A release's dependency-bump PRs in the labs land by themselves when their checks pass, a newer bump closing the older; no session spends a turn on a release chain

Project
: linux-phone-oco/docs

Date
: 2026-11-28

Decision
: When a lab-tools release opens bump PRs in the labs, they are landed by the release chain itself (land, run where the release is cut, landing each bump it opened; or the bump workflow merging on green) and an older open bump is closed by the newer one. A session's change that needs the new release names the version and finds it landed. Target: zero session turns per release; no bump PR open more than 15 min after its checks pass.

Why
: 79 of 250 PRs in 24 h were release or bump PRs (lab-tools 38 of 58); 5 bumps closed superseded; the Top Coordinator named 'release chains per device.toml field' as a day's loss. osfact reading its own tables cut the cause for osfact; the landing still takes a turn.

Rejected
: Labs depending on lab-tools' main instead of releases: not reproducible, and breaks the pinned-tools rule. Fewer releases by batching tool changes: delays the piece the lab waits on - the release itself is cheap, the hand-landing is the waste.

About
: agent-folder

Research
: flow-gaps-from-a-working-piece-to-the-phone

Tracked by
: bump-prs-land-in-the-release-chain


<a id="2026-11-28-a-hand-off-starts-on-the-report-amended-the"></a>
### 2026-11-28-a-hand-off-starts-on-the-report-amended-the

Brief
: A hand-off starts on the report, amended: the launcher's report is the signal its turn ended; notify_when_idle is refused for these app sessions

Project
: linux-phone-oco/docs

Date
: 2026-11-28

Decision
: Amends 2026-11-28-a-hand-off-starts-on-the-report on one point. Its 'wait on a turn's end with notify_when_idle' does not work here: the app refuses notify_when_idle for scheduled-task and app-started sessions ('only supported for Claude sessions on this machine in this release'; tried by the walleye coordinator and by orchestration, 2026-11-28). So the working part is: a coordinator starts the next launch in the same turn it reads the launcher's report back from main, and archives after; where a turn's end must be waited on, the launcher's own report is the signal - a launcher sends its report as its last act and ends its turn at once. The waker stays hourly as the safety net; no step waits on it.

Why
: Seen 2026-11-28: notify_when_idle refused for every launcher session tried; the builders' reports always arrive and each came at the end of its turn, which is what made the hand-offs of that day work without the waker.

Rejected
: Polling the session list for isRunning to turn false: polling, and the list shows running for a turn's last seconds; waiting for the waker: the gap the research measured.

About
: self-explaining-structure


<a id="2026-11-28-test-image-boots-its-root-by-a-real-init"></a>
### 2026-11-28-test-image-boots-its-root-by-a-real-init

Brief
: An osfact test image boots its pushed root by switch_root into the root's own init (OpenRC on Alpine), reached by ssh over USB; the bring-up ramdisk stays for a part's first light

Project
: linux-phone-oco/docs

Date
: 2026-11-28

Decision
: Amends 2026-11-28-osfact-enter-by-chroot and applies 2026-11-19-hardware-test-layer to walleye. Per piece: KEEP fastboot boot from RAM, osfact pack and its sha256s, lpoco-attended procedures, the declared way back, attended export to LAVA definitions, and the bring-up ramdisks for a part's first light. REPLACE for the test image: the ramdisk's long-lived init by a mount-and-switch_root ramdisk that sets up the USB gadget (as Nura's initramfs does) and hands over; the telnet shell by sshd in the root over the gadget's network; chroot entry by switch_root into the same checked tmpfs root; hand-run udevd and uevent replay by OpenRC's udev, udev-trigger and dbus services and ModemManager, rmtfs, pd-mapper, tqftpserv as services; walleye-nfc-up by neard and nfctool once measured on the phone. REPLACE NOW, before any of that: every image's self-reboot window is a declared fact the run's bounds are checked against (osfact and lpoco-attended), and one done line per vocabulary - walleye's first change, its failing test landed. CONTRIBUTE: what we lift goes to Alpine aports (missing services), neard and ModemManager upstream, and lab-tools; not to Nura (its AI ban closes agent-made give-back).

Why
: Measured on walleye (research walleye-osfact-check-13-is-the-harness-own-deadman): the three-run shell loss is the judge waiting for a line the image never says until the image's own deadman reboots it. The modem's chroot binds and udev-by-hand are what OpenRC already does when a root is booted. The chroot rejection of switch_root rested on the shell and the way back living in the ramdisk; a root with its own sshd and a fastboot-booted image whose reboot returns to Android removes that reason (research test-image-stack-whole-our-harness-vs-standard).

Rejected
: Keep the ramdisk harness and cut checks finer: each new part brings a new clock and a new vocabulary to mismatch; three runs went to one. Adopt Nura/pmbootstrap wholesale for walleye: walleye is not in pmaports, base-distro (2026-11-19-base-distro-any-arm-base) keeps any base, and its AI ban means we could not give back. LAVA's dispatcher as our runner: Python (practice 21); the export stays the bridge. systemd instead of OpenRC: Alpine is walleye's base, OpenRC is its init. Raising the deadman: hides the mismatch. Flashing the root to a partition now: osfact refuses writes until osfact-install-flash; the tmpfs root is enough to boot it.

About
: test-layer

Research
: test-image-stack-whole-our-harness-vs-standard

Amends
: 2026-11-28-osfact-enter-by-chroot

Scope
: lab-tools (osfact, lpoco-attended), google-walleye-lab, every lab's test image

Tracked by
: osfact-image-self-reboot-window


<a id="2026-11-29-walleye-kernel-work-in-topics-one-proven-list"></a>
### 2026-11-29-walleye-kernel-work-in-topics-one-proven-list

Brief
: Walleye's kernel work all in topics (board dts, defconfig inside); one proven list re-built and boot-tested on every topic change, refusing a conflict; send only what a proven tag held

Project
: linux-phone-oco/docs

Date
: 2026-11-29

Decision
: Amends 2026-11-23-structure-kernel-topics-and-integration for walleye; the other phones follow when their lane takes it.
1. Where the work lives: all of walleye's kernel work is topic branches of linux-phone-oco/linux, each a series in the form it goes upstream - binding, driver, SoC dtsi, the board dts nodes it needs, and its 'arm64: defconfig: Enable X' (=m) patch. A new topic/walleye-board carries msm8998-google-walleye.dts (from the lab's dt/msm8998-google-walleye.dts: UFS off, only what v7.3 supports), home the qcom tree (arm64-for); it is first in every walleye list, and each part's topic adds its own node on it (display: the panel; NFC: nfc@28; modem: remoteproc_mss; UFS: ufs-match-android enables the host). The lab keeps topics.toml, one image-shape fragment (=y for what a module-less boot needs, debug) and its tries; each dt/ variant, overlay and per-part fragment retires once its part's node and enable are in its topic and the image from the tag passes that part's health check.
2. One proven list: [lists.proven] in walleye's kernel/topics.toml, base v7.3, topic/walleye-board first, then every topic whose part is proven, each state known-good naming its test-run; tag int/walleye/proven/v7.3/N, built with LOCALVERSION -proven-N so the running kernel names it. On every change to a topic in it, or a topic asking to enter, lab-tools assembles the list with the change, builds kernel and dtbs (dtbs_check, W=1), and the keeper boots osfact's walleye image of it and runs every proven part's health check. All pass: tag N+1, and that image is walleye's one image. A textual conflict (rhizoid stops), a build or dtbs_check failure, or any proven part's check failing refuses the change: the list stays at N and the refusal names the topics and the check (linux-next drops the tree for the day; qcom-next's premerge refuses the topic). Per-part lists stay for tries and frozen lists for reproduction; a part is proven on walleye only once it is in proven.
3. Discovering: another's series is carried by its message-id - the topic made with b4 shazam MSGID onto the base, its upstream-item row naming the lore message-id and version; a new version remakes the topic and re-runs proven. b4 as a reader is welcome; sending stays as decided.
4. Upstream: as 2026-11-23 decided (rebase onto the target tree's for-next, format-patch --base, the author signs and sends), plus: a topic is sent only from a commit that was in a passing proven tag, its SEND-NOTES naming the tag; the qcom tree is the home of the board and defconfig patches, the subsystems of the drivers; the board goes first, so each part follows as a small patch on an accepted board. Nothing is sent without the author's go.
The list's word is "proven": it says what the list holds.

Why
: The author, 2026-11-29 (session log 2026-11-29-author-kernel-is-the-result): the result is one working kernel and its drivers, not a bunch of workarounds; make sure there are no conflicts between features. Research walleye-kernel-work-what-is-2026-11-29: twelve topics exist, but the board lives in six lab variants and ten fragments, every list entry is 'trying', and display, NFC, touch, modem and UFS have never been in one kernel. Research kernel-world-organises-one-tested-kernel: in the kernel world the board dts and defconfig are patches in the tree (the qcom tree), all work is integrated continuously (linux-next daily, qcom-next per topic PR) and every tip is boot-tested (KernelCI). Per change rather than daily: our changes are a few a day and one at a time names the culprit at once. The base stays a tagged mainline so a failure is ours.

Rejected
: Board dts and fragments kept in the lab (as now): nothing to send, each image its own board, no one kernel. One long-lived walleye branch per release (msm8998-mainline, sdm845-mainline, pmOS): one kernel but series flattened and their upstream homes lost. Overlays (.dtso) as a part's form: upstream takes no board overlays, and overlays hide conflicts between parts until boot. A list per part as the result (as now): conflicts between features are never looked for. Our own KernelCI or LAVA: a lab daemon for one phone; keeper + osfact + health suite is that loop at our size (KernelCI when a board of ours can sit in a lab). linux-next as the base: it moves daily, a failure could be anyone's; next only to prepare a send (pmic-wdt-next-prep). A daily timer: a few changes a day; per change is cheaper and names the culprit. Words: 'rolling' (how it moves, not what it holds), 'next' (in the kernel world: queued, not proven), 'main'/'all' (say nothing of proof).

About
: self-explaining-structure

Research
: walleye-kernel-work-what-is-2026-11-29,kernel-world-organises-one-tested-kernel

Amends
: 2026-11-23-structure-kernel-topics-and-integration

Scope
: google-walleye-lab,lab-tools

Tracked by
: kernel-proven-list-gate


<a id="2026-11-29-established-python-tools-b4-patatt"></a>
### 2026-11-29-established-python-tools-b4-patatt

Brief
: Send kernel series with b4 and patatt (upstream Python tools): allowed because proven, their failure cannot stop us (git send-email fallback), and we need not develop them

Project
: linux-phone-oco/docs

Date
: 2026-11-29

Decision
: The author sends kernel patch series with b4 (prep/send) and signs them with patatt, the kernel's standard tools, installed from the distribution's packages. This bounds the practice 'no Python of our own, our work never depends on it' rather than replacing it: an established upstream tool written in Python may be used when (1) it is proven to work well, (2) its failure cannot stop our flows - sending stays possible with git send-email (Perl) and the same patches, so b4 is a convenience, not a dependency - and (3) we need not take part in developing it or upstreaming changes to it ourselves. We still write no Python of our own.

Why
: The author, 2026-11-29, through the Top Coordinator: "its alright to use those tools in python if they are proven to work well, and if their failures will not hinder our flows, and if there is not much need to participate in their improvements upstreaming them own tools". b4 is what kernel maintainers use and expect (base-commit, change-ids, --reflect, the kernel.org web endpoint needing no SMTP); CachyOS packages b4 0.15.2 and patatt 0.8.0; git send-email already worked for the sxmo send on 2026-11-17.

Rejected
: git send-email only (Perl, no Python): works and stays the fallback, but leaves cover-letter versioning, recipient collection, attestation and resend by hand - more steps for the author each send. Writing our own sender in Rust: duplicates b4, which the kernel community maintains; against 'build on what exists'. Refusing b4 under the no-Python practice: the practice is about our own code and our flows depending on Python; with the fallback, neither holds.

About
: upstream-forks


<a id="2026-11-29-an-image-names-its-own-boot-wait"></a>
### 2026-11-29-an-image-names-its-own-boot-wait

Brief
: An image declares boot_wait (its own gadget wait, at most its self_reboot_window); boot_once uses it before the device's device_wait

Project
: linux-phone-oco/lab-tools

Date
: 2026-11-29

Decision
: [images.NAME] boot_wait is the seconds the boot waits for that image's gadget and the first bound inside its self_reboot_window; none says [boot] device_wait applies. check_from_within is check_from with a bound.

Why
: walleye 2026-11-29 (google-walleye-lab #1481): device_wait 170 inside a 180 s window refused every procedure with a 30 s step.

Rejected
: Lowering [boot] device_wait: it is the device's wait for any test image, and a slower image needs it. Counting no boot wait in the window: the phone does reboot at the window, so the wait is real time inside it.

About
: attended-step-groups


<a id="2026-11-29-real-name-not-hidden-from-github"></a>
### 2026-11-29-real-name-not-hidden-from-github

Brief
: The author's real name is no longer kept out of GitHub: it goes where needed (Signed-off-by, maintainers lines, MAINTAINERS); nothing is built just to hide it

Project
: linux-phone-oco/docs

Date
: 2026-11-29

Decision
: The author's real name may appear on GitHub wherever the work needs it: Signed-off-by, maintainers lines, MAINTAINERS entries. Nothing is built or kept only to hide it. The send-only clone ~/kernel-send stays, as the place sends are made from (local name and list address, push disabled), not as a hiding measure.

Why
: The author, 2026-11-29, through the Top Coordinator: "more work in trying to avoid it then its worth ... its gonna be open on the kernel lore, so not much point in hiding it anyway". The DCO makes the name public on the lists and lore permanently, so hiding it on GitHub protects little.

Rejected
: Keep the name out of every GitHub commit, adding the sign-off only at send time in a separate clone (the earlier brief): it doubles the identity handling for every series and hides nothing that lore does not already show.

About
: upstream-forks


<a id="2026-11-29-kernel-send-identity-and-brain-key"></a>
### 2026-11-29-kernel-send-identity-and-brain-key

Brief
: Kernel sends as the author's real name with grenudi@gmail.com; the signing identity is an OpenPGP brain key (passphrase2pgp), signing subkeys on machines or a Nitrokey only for convenience

Project
: linux-phone-oco/docs

Date
: 2026-11-29

Decision
: List identity: Signed-off-by and From are the author's real name with grenudi@gmail.com, the address he already used for sxmo, set in ~/kernel-send's local git config. Signing identity: an OpenPGP ed25519 primary key derived by passphrase2pgp 1.3.0 (Go, Argon2id) from a random 8-word passphrase, a neutral salt string and a chosen creation date, kept in his memory with a hidden paper copy; the derivation program (source and binary) is kept on a USB stick and the lab machine. Name and email are user IDs added in gpg and changeable at any time; the fingerprint is the identity. A separate signing subkey lives on the lab machine (and later on a Nitrokey 3C NFC) for convenience; the primary key is removed from machines after use. Losing a machine or token means: re-derive the primary, revoke that subkey, issue a new one. The same key signs patches (b4/patatt via user.signingKey), git tags and the kernel.org web endpoint authorization. Expiry 2 years, extended from the primary. A revocation certificate is kept private alongside the paper.

Why
: The author, 2026-11-29: he wants the core of his signing identity to live in his head ("i can remember any sequence (reasonable size) in my head as a main living home for this signing business, but use hardware key or on machine setup just for convenience"), never relying on not losing a file or token; paper for now, memorized later. PGP rather than a patatt-only key because a PGP key is a lasting identity that survives email changes and also signs tags and serves kernel.org. Sources: b4 send docs (b4.docs.kernel.org, web endpoint needs patatt-signed b4 prep series), the kernel's maintainer-pgp-guide.rst (ed25519, separate signing subkey, offline certify key, smartcards), passphrase2pgp README (Argon2id 1 GB, salt is the user ID, epoch-0 date triggers a GnuPG expiry bug).

Rejected
: patatt ed25519 key only: simplest and enough for the web endpoint, but a bare key file with no lasting identity and lost with the file. Standard gpg key with an offline certify key on USB and paperkey: the kernel guide's way, but its core lives in files. Yubico Security Key C NFC: FIDO only, no OpenPGP. idunerg@gmail.com for the lists: the author chose grenudi@gmail.com. Using name and email as the passphrase2pgp salt: would tie the key to them; a neutral salt keeps them changeable.

About
: upstream-forks


<a id="2026-11-29-the-test-root-s-usb0-is-a-static-address-from"></a>
### 2026-11-29-the-test-root-s-usb0-is-a-static-address-from

Brief
: The test root's usb0 is a static address from OpenRC networking plus a dnsmasq lease, written by the profile's [[file]] table

Project
: linux-phone-oco/lab-tools

Date
: 2026-11-29

Decision
: osfact's distro profile gets a [[file]] table (path, content, mode), written after the install. The Alpine test root enables networking (boot) with /etc/network/interfaces giving usb0 172.16.43.1/24, and dnsmasq (default) leasing 172.16.43.2 on usb0 only: no DNS, no router or DNS option, user root because no install script adds the dnsmasq user.

Why
: The host expects the phone at the fixed 172.16.43.1 (device.toml addresses; the bring-up init did the same with udhcpd). Alpine v3.24 ships networking in openrc and dnsmasq-openrc (captured 2026-11-29); a script-less root has no other way to carry the files. Programmer review of #555 found the missing user and the default-route risk.

Rejected
: dhcpcd-openrc as client: the phone must be the fixed address, not a lease taker. busybox udhcpd: no init script in any Alpine package. The address in device data: the profile is walleye's today, surya takes its own (172.16.42.1); a templated value was more than this item.

About
: alpine-test-root-usb0-network


<a id="2026-11-30-osfact-parts-are-declared-units-profile-is-the-distro"></a>
### 2026-11-30-osfact-parts-are-declared-units-profile-is-the-distro

Brief
: Accepted by the author 2026-11-30 on a condition (a researched design note first): osfact gains the part (one proven part = one declared unit) and image = device + distro + parts; the profile is only the distro

Project
: linux-phone-oco/lab-tools

Date
: 2026-11-30

Decision
: Accepted by the author 2026-11-30 (his turn 2026-11-30-author-approves-osfact-parts-on-a-condition) on a condition: the design is first set down in a researched design note - domain words, what makes a distribution, how it fits what exists, worked examples, the canon principles - landed and reviewed by the canon (backlog osfact-part-unit-design-note), and the points below build on it and may be amended by it. Recommended in his turn 2026-11-30-author-osfact-design-review. Amends 2026-11-27-osfact-own-rust-in-lab-tools in its inputs; the engine (format adapters, boot adapters, rootless reproducible root, install plan, schemas, boundary) stays as it is.
1. One proven part = one declared unit: a part file (osfact's type and schema, osfact check) lists once what one proven piece of hardware needs - kernel topics (in the proven list), early modules, firmware sources, packages by neutral name, services by name, files, health check ids (lab-tools health suite), the run that proved it, and the parts it needs. A part shared by a SoC family (qcom-modem-userland: rmtfs, qrtr, tqftpserv, pd-mapper) is one part named by each device's part. A part without a proving run is a try, not proven.
2. An image is a device, a distro and a list of parts (image.toml; osfact pack --image). Parts merge as NixOS modules do: lists add up, a single value set two ways is refused naming both parts, needs are pulled once. The kernel is the proven list of the parts' topics; the ramdisk is generated from the parts' early modules (no hand ramdisk per combination); after an install the listed parts' health checks run.
3. The distro profile is only the distro: format, release, mirror, keys, init, base set, and a map from neutral package names to its own. One alpine.toml in lab-tools serves every device; walleye's rootfs/osfact-alpine.toml is split into its parts and the lab's part.
4. Services by name through an init adapter (openrc runlevel links, systemd presets); -openrc subpackages left to the distro (install_if).
5. The lab's test access (usb0 address, dnsmasq lease, sshd and key) is the lab's own part, listed only in test images.
6. The hand glue for skipped install scripts is tried against running the scripts under qemu-user in the build's namespace (as mmdebstrap and pmbootstrap do); the hand list stays only where that fails.
7. Neutrality is proven by a Debian image of the same parts (osfact-root-deb, osfact-walleye-two-distros), ranked up.
8. Later, when a distribution wants us natively: a part is also packed as a package per format (lpoco-layer's nfpm), so an installed phone upgrades through its package manager.

Why
: The author (2026-11-30): not confident osfact is what was aimed for - one neutral description of a device from which anyone builds their own distribution - rather than one-offs that serve one distribution. Research osfact-design-review (explainer research/agnostic-layer/2026-11-30/osfact-explained.md): the engine is right and lean, but no part exists as a unit (walleye's modem spread over a kernel topic, lab ramdisk scripts, the distro profile, [layer.firmware] and lab health checks), the profile mixes distro, device parts and lab access (walleye owns "its own" Alpine profile: N devices x M distros), services are OpenRC paths and packages Alpine names, and only apk is built. Every compared tool has the unit osfact lacks: NixOS a merged module, Yocto a kernel feature (.scc) and packagegroup with machine/distro/image apart, postmarketOS a package (msm-modem), OpenWrt DEVICE_PACKAGES - each bound to one distro; a part file keeps their unit and stays neutral. Nothing built is thrown away.

Rejected
: Keep as it is: each new device copies a distro profile and hand ramdisks per part combination - the one-off pattern in TOML. Parts as distro packages first (postmarketOS's way): binds each part to one format; kept as a later output of the part file (point 8), not its source. Adopt NixOS modules or Yocto layers as the description: their unit is right but their language and build serve one OS (NixOS) or a source-built OS of its own (Yocto). mkosi drop-ins with [Match]: Python (practice 21), no part unit, no device side. A part inside device.toml as more tables: a part shared by a SoC family needs its own file; device.toml already mixes lab tables. Hand glue grown per package: unbounded; tried against qemu-user first.

About
: agnostic-layer

Research
: osfact-design-review

Amends
: 2026-11-27-osfact-own-rust-in-lab-tools

Scope
: lab-tools,google-walleye-lab

Tracked by
: osfact-part-unit


<a id="2026-11-30-osfact-runs-package-scripts-under-qemu-user-in-a-user-namespace"></a>
### 2026-11-30-osfact-runs-package-scripts-under-qemu-user-in-a-user-namespace

Brief
: osfact runs the packages' own install scripts: package tool as root of a user namespace with its own binfmt_misc and a pinned static qemu-user; hand glue for script effects goes

Project
: linux-phone-oco/lab-tools

Date
: 2026-11-30

Decision
: Carries out point 6 of 2026-11-30-osfact-parts-are-declared-units-profile-is-the-distro: the try succeeded, so osfact runs the packages' own install scripts and triggers, and drops the hand glue that copies their effects.
1. The root is built inside one user namespace of the build: the user's subordinate id range mapped (unshare --map-auto --map-root-user, as mmdebstrap's unshare mode), a mount namespace, the package tool run as that namespace's root with its scripts (for apk: no --usermode, no --no-scripts).
2. When the root's arch is not the host's, the namespace mounts its own binfmt_misc (Linux >= 6.7) and registers the profile's pinned static user-mode emulator with flag F; nothing is registered on the host. The emulator is data: a [[pin]] and an [[emulator]] entry (arch, package, repository, program) in the profile; the arch's ELF magic and mask are an arch fact in osfact (as qemu's qemu-binfmt-conf.sh). Same arch: no emulator.
3. Owners come from the namespace: the tar the image is made from is written inside it (--numeric-owner), replacing fakeroot and the replay of the package database's owners (a script's chown is in no database).
4. Reproducible as before, built twice and compared: after the scripts, osfact removes the format's build records (as today) and the tools' backup files (etc/passwd-, etc/group-, etc/shadow-), empties the profile's per_machine files (etc/machine-id: made at first boot by the distro's init), and sets the last-change field of etc/shadow to the build's fixed day - Unix file formats, no distro named in code.
5. What stays declared: [[enable]] (a service switched on is the image's choice, not a package script's - the init adapter of point 4) and [[file]]. [[link_list]] and every hand-written user or work-around for a missing one (walleye's dnsmasq user="root") go once the item lands. A script that needs a running system fails quietly and does its work at first boot, as on any install.
6. A part may still declare a user its own files need when no package makes it, in sysusers.d lines (the neutral format systemd and rpm read), applied after the scripts - only when a part needs it; the design note's "users" section takes this.
Failing test: lab-tools osfact/tests/root_scripts.rs (ignored until the item lands).

Why
: Research osfact-install-scripts-under-qemu: on the lab host (Linux 7.3.4), apk.static 3.0.9 as root of a user namespace with its own binfmt_misc and Alpine's static qemu-aarch64 ran every script of alpine-base, dbus, openssh, dnsmasq for aarch64, rootless, and the root got messagebus, dnsmasq, klogd, group shadow on /etc/shadow, /sbin/init and the setuid helper's group - what walleye's root lacks (google-walleye-lab #1534) and what the hand glue never covered; two builds differed only in machine-id and apk's log, both handled by point 4. The builders that serve any package set (mmdebstrap, apk, mkosi, debos) run the real scripts; declared-only ways cover users alone and need every package to declare them (Fedora reverted hard sysusers dependencies). The per-namespace binfmt_misc (Linux 6.7) removes the one root step everyone else keeps. The author's rules hold: rootless, reproducible, Rust, no distro named in code.

Rejected
: Hand glue grown per package (today): unbounded, misses what nobody read (messagebus, klogd, shadow's group), copies each distro's knowledge into profiles. Effects declared as data per package (a users/links table osfact writes): the same knowledge copied again, only users and links, never owners and triggers. Parse the scripts in Rust (recognize adduser/addgroup/ln): shell is not data; one unforeseen line breaks it silently. Defer scripts to first boot (Yocto's run-postinsts, an apk fix at first boot): the image is incomplete and untestable until it boots, and a root taken into RAM would redo it every boot. A whole VM per build (debos' fakemachine, qemu-system): a kernel and minutes per build where qemu-user takes seconds. PRoot with qemu: ptrace-slow, owners faked again, a tool of its own. A host binfmt_misc entry (pmbootstrap, mmdebstrap, mkosi): root once on every build host and CI; kept only as the fallback on a kernel older than 6.7, when a host F-flag entry for the arch already exists. mkosi: Python (practice 21).

About
: agnostic-layer

Research
: osfact-install-scripts-under-qemu

Amends
: 2026-11-30-osfact-parts-are-declared-units-profile-is-the-distro

Scope
: lab-tools,google-walleye-lab

Tracked by
: osfact-scripts-in-user-namespace


<a id="2026-11-30-osfact-declarations-stay-data-distribution-x-device"></a>
### 2026-11-30-osfact-declarations-stay-data-distribution-x-device

Brief
: Accepted by the author 2026-11-30 (keeps "part", §9 as recommended): osfact's declarations stay TOML; an image is distribution x device; profile becomes distribution

Project
: linux-phone-oco/lab-tools

Date
: 2026-11-30

Decision
: Proposed in lab-tools osfact/docs/design.md (backlog osfact-part-unit-design-note); it binds once the author has read the note and chosen its §9 (keep "part" for the declared unit and rename the other uses, or another word). Amends 2026-11-30-osfact-parts-are-declared-units-profile-is-the-distro in words and details, not in kind:
1. The source of parts, distributions and devices is TOML in a known tree (osfact init writes it; parts/NAME.toml named by place; variants/), read into osfact's Rust types, schemas generated, osfact check holding references and the shape. A Rust program using osfact as a library is the named way for computed values only, emitting the same TOML; its first candidate is the lab's usb0 address; its price is Serialize types and a public API.
2. An image is a distribution (or variant) x a device, named DISTRIBUTION@DEVICE; no image.toml. osfact pack --distro D --device X [--device Y ...]; osfact keeps no device registry.
3. "profile" is retired: a distribution is a tree - format, names, init and its base services by runlevel, layout, release, mirror, keys, per_machine, its own parts and variants. A variant only adds or leaves out its distribution's parts; a value change is a new distribution.
4. Composing: lists add (duplicates dropped); a value is set in one place only (parts and distributions share no single-valued key; two parts setting one path refused unless byte-equal); needs pulled once, cycles refused; without only of the distribution's own parts, said only in a variant; every order derived (kernel list, then needs and name).
5. The dtb and [boot] stay in device.toml; the device names one kernel list of kernel/topics.toml and a part's topics are members of it; the core part holds the base config.
6. A part with no proving run is unproven (proven: Option<RunId>) and enters only when named; names unmapped by a distribution are its own names, checked against its index.
7. qcom/pd-mapper is a part of its own, not taken by kernels with QCOM_PD_MAPPER; osfact pack --parts becomes --built.
8. Homes: reference distributions in lab-tools osfact/distributions/; shared parts in lab-tools parts/; a lab's own in its parts/ (parts/lab/ for the lab's access and provision).

Why
: The author's condition (2026-11-30-author-approves-osfact-parts-on-a-condition) and his points 6-8. Research osfact-part-unit-design: PEP 518/621, Cargo with build.rs and xtask, and Zig's build.zig.zon all keep what a thing is as data and logic as code; CDK, cdk8s and argenv show code works when the data it emits is the contract. Parts and distributions are leaf values: data says them whole, porters of other devices and distributions write them without Rust, readers run nothing, an outside part runs no code on our host. Yocto (DISTRO x MACHINE), postmarketOS (device x UI) and mkosi profiles show distribution x device and variants need no program. Reviews by the canon's programmer and steward, all findings applied in the note. The author, 2026-11-30, after reading the note: "i like the research, looks solid. use what the research recommends and proceed with directions, design the research have discovered" - so §9 is the note's recommendation: the unit keeps the word part and its six other uses are renamed.

Rejected
: A Rust program as the only source now: every porter pays a toolchain and Rust for leaf data, osfact a public API before any outside user, and an outside part becomes code we run - for gains the schema and osfact check already give. Both TOML and a program as equal doors from the start: two ways and two shapes before the first computed value. A configuration language (Nix, Nickel, Dhall, CUE, Pkl, KCL): the author's no. Conditions or templates in TOML: the same language grown by accident. image.toml per image: an image is the pair, a file per pair is N x M copies. Variants overriding values (based_on, nearer wins): inheritance, and it contradicts "a value set in one place". A shape check for a program now (syn, dylint, clippy, proc-macro, build.rs): designed with its first user (yagni). Top-level distributions/ in lab-tools: one crate per folder; the reference distributions leave with osfact.

About
: agnostic-layer

Research
: osfact-part-unit-design

Amends
: 2026-11-30-osfact-parts-are-declared-units-profile-is-the-distro

Scope
: lab-tools,google-walleye-lab

Tracked by
: osfact-part-unit


<a id="2026-11-30-osfact-systemd-services-are-one-preset-file"></a>
### 2026-11-30-osfact-systemd-services-are-one-preset-file

Brief
: On systemd osfact enables a part's services by one preset file, on OpenRC by runlevel links

Project
: linux-phone-oco/lab-tools

Date
: 2026-11-30

Decision
: The init adapter (osfact/src/initsys.rs) turns a neutral service into what the init's own tool says: OpenRC the link etc/runlevels/LEVEL/NAME and the -openrc package; systemd one image preset file etc/systemd/system-preset/50-osfact.preset with 'enable UNIT.service' lines, no level (a base service at a level other than default is refused). A neutral name with no entry in the distribution's [names.packages] / [names.services] is its own name.

Why
: Decision 2026-11-30-osfact-parts-are-declared-units-profile-is-the-distro point 4 says presets for systemd; one file keeps the tree reproducible and a path with one owner (a part placing it is refused). Lands lab-tools #607.

Rejected
: Per-unit wants links (multi-user.target.wants/X.service): assume every unit is WantedBy multi-user.target, which the unit's own [Install] says, not osfact. A trait object for inits: two inits do not need it (reviewer's point; an enum is smaller if a third is added).

About
: agnostic-layer


<a id="2026-12-01-lanes-hand-the-slot-to-each-other-directly"></a>
### 2026-12-01-lanes-hand-the-slot-to-each-other-directly

Brief
: The walleye and lab-tools lanes hand the slot to each other directly: walleye messages orchestration, orchestration messages walleye's coordinator; the Top is out of the hand-off path

Project
: linux-phone-oco/docs

Date
: 2026-12-01

Decision
: When walleye's turn ends, walleye's coordinator sends orchestration 'Slot passed: ...'; orchestration starts the lab-tools builder on its top ready row. When the lab-tools builder ends and its release is read back with assets, orchestration sends walleye's coordinator one line: 'Slot passed: lab-tools' turn ended (<PR>); walleye's turn. Start walleye's next row.' and nothing else to it (orchestration's message pause is lifted for that line only). End-of-turn reports still reach the Top Coordinator, which verifies on GitHub and pings the author on milestones. The lanes waker runs every 30 minutes as a backup.

Why
: The author accepted the Top Coordinator's recommendation on 2026-12-01, after the relay through the Top stalled twice. One agent at a time still holds (2026-11-24-one-agent-at-a-time); the hand-off starts on the report (2026-11-28-a-hand-off-starts-on-the-report-amended-the).

Rejected
: Relaying the slot through the Top Coordinator: it stalled twice when its notes were held, leaving both lanes idle. The waker alone: its interval is the gap (flow-gaps-from-a-working-piece-to-the-phone found most long gaps waited on it).

About
: agent-folder

Research
: flow-gaps-from-a-working-piece-to-the-phone


<a id="2026-12-01-osfact-check-is-one-shell-line"></a>
### 2026-12-01-osfact-check-is-one-shell-line

Brief
: osfact's check is one shell line, told to the device as sh -c LINE; refused at read when empty, control char or unclosed quote

Project
: linux-phone-oco/lab-tools

Date
: 2026-12-01

Decision
: [install.root] check is one shell line run by sh -c (over ssh after a switch-root). Said in the schema description and docs. receive and command stay words. Landed lab-tools #625.

Why
: Walleye's keeper needed && in a check (google-walleye-lab #1534); way_back command and root_command are already shell lines; Docker's shell form is the same idea. See research osfact-check-form-is-said-look-around.

Rejected
: A second key (check_argv) for the words form: two keys for one meaning, nobody declares a check as words. Leaving words with sh -c by hand: the author's quoting trap that was seen. Parsing shell syntax at read: shlex only closes quotes; an unclosed $( is found by the device (noted, not blocked).

About
: osfact-root-to-ram

Research
: osfact-check-form-is-said-look-around


<a id="2026-12-01-layer-names-keyed-by-format"></a>
### 2026-12-01-layer-names-keyed-by-format

Brief
: [layer.names.FORMAT] is a format-keyed map in osfact; the formats a lab packs are checked by lpoco-manifest (PACKAGE_FORMATS)

Project
: linux-phone-oco/lab-tools

Date
: 2026-12-01

Decision
: When [layer] moved into osfact, LayerNames became a map keyed by package-format name (transparent), and Layer::refuse_formats_not_in(known) is called by lpoco-manifest with PACKAGE_FORMATS (apk, deb, rpm, archlinux), which lpoco-layer's Format::TOKENS now reads too.

Why
: osfact's seam test (no distro names in src/) forbids the field archlinux; the formats are the packer's, not the declaration's, and a misspelt format key is still refused where the formats are known.

Rejected
: Keeping four named fields and exempting layer.rs from the seam test (weakens the seam); renaming the archlinux key (breaks every lab's device.toml); dropping the unknown-format refusal (a [layer.names.debb] would pass silently).

About
: osfact-device-declaration


<a id="2026-12-01-osfact-package-format-differences-are-data"></a>
### 2026-12-01-osfact-package-format-differences-are-data

Brief
: lpoco-layer's per-format differences move into osfact as data in the distribution file; osfact's code names no distro or format, and the seam test stays as it is

Project
: linux-phone-oco/lab-tools

Date
: 2026-12-01

Decision
: Option 1 of osfact-layer-packing-seam. What differs per package format (nfpm's packager key such as archlinux, the dependency operators, the bootimg-script tool list, the export target) is declared in each distributions/NAME/distribution.toml (a [package] table); osfact reads it and passes the strings on; osfact/tests/no_names_in_source.rs is unchanged. Then lpoco-layer's package model moves into osfact and layer's tests move with it.

Why
: It follows 2026-11-30-osfact-declarations-stay-data-distribution-x-device: a distribution is data, and a new one is a file, not a code change. The seam test is what keeps osfact neutral; widening it would let names back in one at a time. Decided by orchestration on the builder's options (lab-tools #639), within the accepted design.

Rejected
: (2) allow package-format names such as archlinux in the seam test: archlinux is a distro name, so the seam would start passing distro names; each later format widens it again. (3) leave the nfpm model in lpoco-layer and have osfact call it: osfact would depend on lab-tools, the reverse of 2026-11-27-osfact-own-rust-in-lab-tools (lab-tools depends on osfact, never the reverse).

About
: osfact-layer-packing-seam


<a id="2026-12-01-osfact-package-behaviour-names-a-mechanism"></a>
### 2026-12-01-osfact-package-behaviour-names-a-mechanism

Brief
: osfact's per-format behaviour is declared as typed [package] keys whose value names a mechanism (dpkg-trigger, mkinitfs, systemd), each implemented once in osfact; values are strings or templates

Project
: linux-phone-oco/lab-tools

Date
: 2026-12-01

Decision
: For stage 2b of osfact-layer-packing-seam. (a) A difference that is a value is a plain key in [package]: a string or a template with {placeholders} (the file-name form, e.g. file_name = "{name}_{version}-{release}_{arch}.deb"). (b) A difference that is behaviour is a typed key or sub-table whose value names a mechanism from a closed set osfact knows: [package.initramfs] tool = mkinitfs | dracut | mkinitcpio | initramfs-tools (with its module-list form); [package.boot_trigger] kind = apk-trigger | dpkg-trigger | pacman-hook | rpm-filetrigger; [package.firmware] kind = extract | service; first_install likewise. osfact implements each mechanism once as a typed adapter, named by the tool, never by the distribution. (c) Nothing is declared twice: the init glue (OpenRC vs systemd) comes from the distribution's existing init declaration (the 0.15 init adapter), not a new [package] key. (d) No free-form glue table: no shell or file bodies as data. An unknown mechanism is refused at read.

Why
: It is the shape osfact already has: the init adapter names openrc or systemd, and per_machine_form names empty or absent; tool names are mechanisms and pass the seam test, distro names do not. A closed typed set is checked at read and tested once per mechanism, and a new distribution that reuses a mechanism is a file, not code (2026-11-30-osfact-declarations-stay-data-distribution-x-device; 2026-12-01-osfact-package-format-differences-are-data). Decided by orchestration on the builder's question (lab-tools #643).

Rejected
: Only flat [package] keys: behaviour as loose strings is not checked at read and grows one key per branch. A typed glue table carrying shell or file bodies per format: scripts as data, untestable before a pack, and it moves the branches into each distribution file instead of removing them. A second init key in [package]: init is already declared.

About
: osfact-layer-packing-seam


<a id="2026-12-01-osfact-mechanism-names-say-what-the-code-does"></a>
### 2026-12-01-osfact-mechanism-names-say-what-the-code-does

Brief
: osfact's boot-trigger mechanisms are named kernel-hooks, kernel-install, libalpm-hook (what the glue does), not apk/dpkg/pacman/rpm triggers

Project
: linux-phone-oco/lab-tools

Date
: 2026-12-01

Decision
: In #650 the [package.boot_trigger] kind values are kernel-hooks (a script in /etc/kernel-hooks.d), kernel-install (a kernel-install(8) plugin) and libalpm-hook; first_install is always | old-version-empty | install-count-one. A distribution that needs a mechanism it does not name is refused in lpoco-layer's check (first_install for systemd units, firmware, boot_trigger, initramfs).

Why
: The code never wrote a dpkg trigger or an rpm filetrigger: deb and rpm both use a kernel-install plugin, apk a kernel-hooks script, so the decision's illustrative names (dpkg-trigger, rpm-filetrigger) would name a mechanism that is not implemented; the set stays closed and each name is what osfact writes.

Rejected
: dpkg-trigger / rpm-filetrigger / apk-trigger names from the decision text: they describe mechanisms the glue does not use. A silent default of always for a systemd distribution without first_install: an upgrade would re-enable units.

About
: osfact-layer-packing-seam


<a id="2026-12-01-bringup-on-the-composed-base"></a>
### 2026-12-01-bringup-on-the-composed-base

Brief
: Walleye's bring-up adds one part at a time to the last proven composition (proven list + osfact root); lpoco-health and the watch run on it, silent when well; asks go on the phone's screen

Project
: linux-phone-oco/docs

Date
: 2026-12-01

Decision
: 1. The composed base. A walleye part is proven only on the composed base: the kernel is [lists.proven] plus the part's topic, the root is osfact's Alpine@google-walleye of the proven parts plus the part's own (one unproven part at a time). Continues 2026-11-29-walleye-kernel-work-in-topics-one-proven-list (the list, kernel propose --health) and 2026-11-28-walleye-osfact-skeleton-proven-parts-grow-it (one image grows); changes the proven list's start: it is not held behind the whole of parts-into-topics but starts from the touch composed image (board + display + touch), proven/1 when walleye-touch-composed-guided-run passes; later parts enter by kernel propose. A part's first light may still use a bring-up ramdisk or its own topic image (2026-11-28-test-image-boots-its-root-by-a-real-init) when it can break the boot; its proof, and any call on the author, is on the base.
2. The root says what it composes: osfact writes the kernel tag and each part with its proving run (or unproven) into the root; the composed-base check (walleye tests/health/base/composed-base.sh, failing today; docs test composed-base) reads it. Continues osfact's part (health ids, proving run: 2026-11-30-osfact-parts-are-declared-units-profile-is-the-distro).
3. The on-phone suite and the silence: continues 2026-11-17-lpoco-health and the watch (docs health): lpoco-health runs in the osfact root after every boot with every composed part's checks; lpoco-lab watch keeps the baseline of every check that ever passed and is silent when well; it changes only in that a change (a regression, or well again) is also published through the notify file lpoco-attended uses. Walleye's osfact root becomes a named connection with ssh and the test-image key so suite and watch apply; the ramdisk images keep login none.
4. Attended steps on the phone's screen: continues 2026-11-19-procedures-chain-small-device-agnostic-steps and the one-command rule; changes where the ask is shown: on the phone's own tty1, one step at a time with its result, the author's phone kept for "the run is ready". walleye-touch-guided-test is the first case (walleye decision 2026-12-01-walleye-touch-on-the-composed-base-guided-on-screen); lpoco-attended takes the step once it is proven there.
5. The queue: walleye's touch chain stays first (rank 8); walleye-modem-image-run stays as the modem's first light (no person, runs while builders work); walleye-proven-list moves to rank 9 behind the touch composed run; the modem's proof moves to the base (walleye-modem-on-composed-base). Items: walleye walleye-composed-base-root-login, walleye-composed-base-health-in-root, walleye-composed-base-watch-run, walleye-modem-on-composed-base; lab-tools osfact-image-says-its-composition, health-watch-notifies-a-change, health-openrc-after-boot, attended-ask-on-the-device-screen.
6. No one-off images (the author, 2026-12-01: "we dont work with "one-offs" images"): U-d5 retires unbooted; a part reaches the phone only as kernel work in a topic composed onto the rolling base. Charger (in topic/walleye-board) and the fuel gauge (topic/walleye-fuel-gauge-rfc) join [lists.proven] with on-phone checks (walleye-charger-fg-checks-on-the-base); UFS joins when its board node and enable move into topic/ufs-match-android on the board (walleye-ufs-topic-on-the-board); its first run on the base is the author's stage go (walleye-ufs-on-the-base-stage-go: RAM boot read-only, then our root to the spare slot by the rw-write procedure, A/B retry falling back to Android; marking the slot successful writes GPT bits and needs his yes). Material section 5.

Why
: The author, 2026-12-01 (session log 2026-12-01-author-asks-bringup-on-the-composed-base): every bring-up adds to the last proven composition so everything brought up stays up, a check suite silent when well, attended steps prompted on the phone's own screen. Measured cost of the isolated way: touch worked on z21 (3593 events, 2026-11-19) and gave zero events on its own topic image in run 19 (no RMI4_F12), unseen until a person had stood at a dark glass twice. Every piece exists and was not joined (research bringup-on-the-composed-base-how-it-stands): the proven list and propose gate, osfact parts with proving runs, lpoco-health, the watch's baseline, lpoco-attended. Everyone else (postmarketOS, KernelCI/LAVA, Mobian, Android VTS/CTS) tests a part on the integrated whole against the last good result.

Rejected
: A. Keep proving each part on its own topic image: what lost touch unseen in run 19, and a person guided by nothing. C. Compose only the kernel and run checks from the lab over telnet: no on-phone suite, no silence, every check a procedure. D. LAVA or KernelCI's lab as the runner: a Python dispatcher (practice 21) and a farm's machinery for one phone, rejected before (2026-11-17-health-checks-shell-and-rust, 2026-11-28-test-image-boots-its-root-by-a-real-init). Holding the proven list until every part is a topic (its old blocker): it kept the base from existing at all. A new suite or watch of our own: lpoco-health and the watch already have the contract and the baseline. Re-ordering the modem before touch: touch is the author's own ask, already built toward the base, and the modem's isolated run needs no person.

About
: bringup

Research
: bringup-on-the-composed-base-how-it-stands

Scope
: walleye lane (coordinator, builders, keeper, research), lab-tools (osfact, lpoco-health, lpoco-lab watch, lpoco-attended); other phones when their lane takes it

Tracked by
: osfact-image-says-its-composition


<a id="2026-12-01-console-scale-from-the-panels-own-size-at-boot"></a>
### 2026-12-01-console-scale-from-the-panels-own-size-at-boot

Brief
: The console's scale is chosen on the device at boot from the panel's own physical size in DRM, by phoc's rule, set with kbd and Terminus; a commons osfact part carries it

Project
: linux-phone-oco/docs

Date
: 2026-12-01

Decision
: A small console-scale step runs at boot on every composed root: it reads the connected DRM connector's physical size and mode (the panel driver's width_mm/height_mm), computes phoc's scale (ceil(dpi/180), at least 1, capped so the logical screen stays >= 360x540), and sets a Terminus font of height 16 x scale on every VT with kbd's setfont (ter-vHn, doubled with -d when H > 32: scale 3 is ter-v24n doubled, 24x48; scale 4 ter-v32n doubled, 32x64). It is a Rust command of lab-tools (no Python; shell cannot parse), carried by a commons osfact part console/readable (kbd, font-terminus, the step and its service) that any distribution composes; it replaces walleye's lab part console-font. The device gives nothing by hand: what its kernel reports. A panel that reports 0x0 mm gets scale 1 and the check says not known yet; its fix is the device's own data (the panel driver, or width-mm/height-mm in its device tree). Proven by the health check console-readable: a row of tty1 at least 2.2 mm tall, from modetest's mm and tty1's rows. Later, with the author's word: propose the same rule for kmscon's automatic font size, and move the part to kmscon when Alpine carries it in main.

Why
: The author asked for a scale chosen dynamically from the device's own data, in the place the ecosystem already uses, not reinvented (session log 2026-12-01-author-asks-console-scale-from-device-data). The device's own data is already there: the panel driver reports 62x110 mm and the kernel passes it to DRM and fbdev (research console-readable-inside). The ecosystem's phone stacks choose scale from exactly that, with phoc's published rule; LVGL/buffybox read DPI from DRM at start the same way (research console-readable-landscape). The fonts and the tool that doubles them are in Alpine main. Walleye: 443 dpi gives scale 3, 24x48 cells, 40x45 cells on the glass, rows 2.75 mm - against 0.92 mm today and 1.83 mm with the 16x32 font. 2.2 mm is phoc's rule at its loosest: 16 px at no more than 180 px per inch.

Rejected
: The kernel command line (fbcon=font:TER16x32 chosen per device by osfact): static, a value by hand, and the largest built-in font is 1.83 mm on walleye. fbcon choosing by mm in the kernel: the right place in principle, but upstream work in the console the ecosystem is leaving (Fedora 45 moved to kmscon), no built-in font above 32 px, and nothing goes upstream without the author's word - kept as a possible proposal. The device tree's panel width-mm/height-mm read by userspace: duplicates what DRM reports; kept only as the fix for a panel that reports none. osfact at composition writing a font into /etc/conf.d/consolefont from a device part's declared size: not dynamic (a variant panel, an external display), duplicates the driver, per-device data by hand - osfact's part carries the step instead. kmscon now: Alpine testing only, its automatic size is pixels only (18 px, 1.0 mm on walleye), its dpi option removed, and it replaces getty with a heavier stack (libseat, xkbcommon, pango or freetype) - the later home, not the first step. pmOS deviceinfo: pixels only. Drawing words in each test program (walleye-touch-guided-words-drawn-large): right for the guided test's large asks, not for the console.

About
: console-readable-on-any-device

Research
: console-readable-landscape


<a id="2026-12-02-deb-root-runs-mmdebstrap-in-root-mode-inside-the-build-namespace"></a>
### 2026-12-02-deb-root-runs-mmdebstrap-in-root-mode-inside-the-build-namespace

Brief
: The deb adapter runs mmdebstrap --mode=root inside osfact's own user namespace, not --mode=unshare

Project
: linux-phone-oco/lab-tools

Date
: 2026-12-02

Decision
: deb's root tree is made by mmdebstrap --mode=root --variant=minbase, started inside the namespace osfact already enters for every format (the root there has CAP_SYS_ADMIN), so apk and deb share one namespace, one tar and one reproducibility path. A refusal by name for what is not built yet: foreign machine kind, our own repository, keyring by package.

Why
: mmdebstrap(1): root mode needs CAP_SYS_ADMIN, which the namespace's root has; unshare mode would nest a second namespace and make the tar's owners differ from the shared path.

Rejected
: --mode=unshare as the backlog note said: a namespace inside a namespace, and a second way to tar. --mode=fakechroot/fakeroot: the owners would be faked, not the scripts'.

About
: osfact-root-deb


<a id="2026-12-02-devlab-keeps-its-publish-only-notify-copy"></a>
### 2026-12-02-devlab-keeps-its-publish-only-notify-copy

Brief
: devlab keeps its small publish-only notify writer; sharing lpoco-attended's costs more than the copy (release coupling or a new crate)

Project
: linux-phone-oco/lab-tools

Date
: 2026-12-02

Decision
: notify-one-copy is dropped. devlab/src/notify.rs stays as a publish-only copy of lpoco-attended's notify writer. The builder's branch builder/notify-one-copy (lab-tools a734ba0) is not landed. If the two copies ever disagree in format, a test that both write the same notify line comes first.

Why
: The builder built the path dependency (all 1456 workspace tests pass) and its review found what it pulls in: devlab -> attended makes every attended release bump lpoco-lab and the whole lpoco family (attended was kept out of the family by decision 2026-11-23), needs release-plz changelog changes and a reverse fixture, and compiles a second lpoco-manifest/osfact. The copy is a small publish-only function at rank 21; the row's own note said no new crate unless the path dependency pulls in too much, and it does.

Rejected
: (a) a leaf crate with only Tell and stand_in used by both: clean, but a new crate in the workspace for one small function, its own release and review; worth it only if a third user appears. (b) keep the path dependency and add attended to the family's changelog: couples attended's releases to the family, undoing decision 2026-11-23. (c) devlab takes attended by git tag like the labs: a two-step release for every notify change.

About
: notify-one-copy


<a id="2026-12-02-a-queued-slot-pass-is-checked-against-what-runs"></a>
### 2026-12-02-a-queued-slot-pass-is-checked-against-what-runs

Brief
: A slot pass between the lanes is acted on only after list_sessions shows no launcher of the other lane running

Project
: linux-phone-oco/docs

Date
: 2026-12-02

Decision
: Amends 2026-12-01-lanes-hand-the-slot-to-each-other-directly. Before starting a launcher on a 'Slot passed' (or a waker's nudge), the coordinator checks list_sessions: if a launcher of the other lane runs, it starts nothing and waits for that lane's next pass. Both the orchestration and walleye coordinator briefs carry the hand-off and this check.

Why
: 2026-12-02 08:38: orchestration's pass queued at 07:54 reached walleye's coordinator late, and it started a walleye builder while the lab-tools builder was landing lab-tools #713: two builders for four minutes, against one agent at a time (2026-11-24-one-agent-at-a-time). The same had happened on 2026-12-01 with a relay from the Top. A delivered message can be queued behind a turn, so its arrival is not the moment it was meant for.

Rejected
: Trusting the pass as sent: queued delivery makes it stale. Relaying every pass through the Top again: rejected on 2026-12-01 (it stalled twice).

About
: agent-folder


<a id="2026-12-02-deb-keys-by-package-pins-kept-repository-one-source-line"></a>
### 2026-12-02-deb-keys-by-package-pins-kept-repository-one-source-line

Brief
: osfact's deb root takes its keys from the keyring package, a pin may name a kept copy, our deb repository is one more source line with its key in the keys dir

Project
: linux-phone-oco/lab-tools

Date
: 2026-12-02

Decision
: The deb adapter fetches keys_package (pinned .deb, unpacked whole) and gives mmdebstrap --keyring=<its etc/apt/trusted.gpg.d>; a [[repository]] with suite, components and an .asc armored key adds a whole 'deb URL SUITE COMPONENTS' argument after the mirror and its key to that dir (copied, as apk's keys dir); [[pin]] kept = https URL is tried after the mirror, the sha256 checked either way; failures name every URL.

Why
: Debian's pool keeps one revision, so a pin 404s when it moves; a host file as keyring made a build depend on the host (the lab host has none; CI passed without one after this). mmdebstrap(1) --keyring takes a directory and several keys need one.

Rejected
: signed-by on each source line: stores a build path in the image and mmdebstrap needs the key inside the root; a --keyring file per key: mmdebstrap takes one only; keeping pinned debs in the repository itself: binaries in git; trusting the host's apt keys: not reproducible, absent on the lab host.

About
: osfact-deb-pins-keyring-repository


<a id="2026-12-02-walleye-debian-beside-alpine-first-on-a-measure"></a>
### 2026-12-02-walleye-debian-beside-alpine-first-on-a-measure

Brief
: Debian becomes walleye's second supported base now, built by osfact from the same parts; it becomes the first when its root reports on walleye no worse than Alpine's

Project
: linux-phone-oco/docs

Date
: 2026-12-02

Decision
: Debian (trixie, systemd, glibc) is walleye's second supported base beside plain Alpine, starting now and in the build lane beside the bring-up, not after the UFS stage and the modem. Both roots are packed by osfact from one walleye declaration and the same parts; the parts are base-neutral (no file only one init reads), and each service we carry has its systemd unit as its first form, its OpenRC script kept while Alpine is supported. The .deb parts are made locally (lpoco layer pack for the kernel and device layer; nfpm for lpoco-health, lpoco-console-scale and neard) and given to osfact through --built: a signed apt repository (conveyor-deb-lane) is not needed for the lab and stays behind. Debian becomes walleye's first base by a measure, not by a date: when walleye-debian-root-boots-and-reports shows the Debian root on walleye failing no more health checks than the Alpine root on the same composition, sshd-keygen making its keys and its boot-to-login time read; a decision then says Debian first, and whether Alpine stays as the second while osfact's two-distribution test keeps it cheap. Amends 2026-11-19-base-distro-any-arm-base for walleye (its close call is now settled this way); surya is not touched (paused, on Nura). The walleye lane's decision 2026-11-20-walleye-distro-alpine-minimal stands for the first installed root.

Why
: The author, 2026-12-02 (session log 2026-12-02-author-asks-debian-as-a-supported-base): "to consider switching to debian as another supported base as it has proper systemd ecosystem glibc and so on ... if our osfact works that should be no big deal, right ? and we have planned to enchance debian direction in osfact anyway, right ?" Research debian-as-walleye-base-measured: both hold - osfact builds a reproducible Debian root and its own failing test names Debian; what is left is packaging our pieces as .deb (about 10-14 agent-hours, then one keeper run). The systemd side saves the OpenRC forms we have been writing (four items in a week) and is what the phone ecosystem's main UIs expect (postmarketOS moved GNOME and Plasma to systemd); Mobian shows Qualcomm phones run on Debian's own packages with only the kernels outside; Debian allows the author's AI-assisted work, Alpine's policy is unclear. Not first now: walleye's Alpine root is installed and reporting (14 of 41 failing, from unproven parts, none from Alpine), and nothing on the phone fails because of Alpine; glibc buys walleye nothing today.

Rejected
: Debian first now: it would put the bring-up behind .deb packaging and a new first-boot proof, for no part that fails on Alpine today; the measure decides it in one keeper run instead. Not now (keep Alpine only, Debian after the UFS stage and the modem, the graph's order): the OpenRC forms we keep writing cost more each week, osfact already does the root, and the block on walleye-debian-root-deb-parts was a dropped item, not a reason. Dropping Alpine when Debian works: two distributions keep the device layer honest about neutrality, and that is osfact's own failing test; a later decision may drop it. Building the conveyor's deb lane first: a lab image needs only local .deb parts; the apt repository serves upgrades on a running phone, which nothing asks for yet. Leaning on glibc as a reason: no walleye part needs it (measured).

About
: base-distro

Research
: debian-as-walleye-base-measured

Amends
: 2026-11-19-base-distro-any-arm-base

Scope
: walleye (google-walleye-lab) and lab-tools' osfact, parts and packaging; not surya

Tracked by
: osfact-walleye-two-distros


<a id="2026-12-02-system-relations-are-osfact-s-typed-model"></a>
### 2026-12-02-system-relations-are-osfact-s-typed-model

Brief
: Relations between systems are osfact's typed data: each init says what it reads, a file what reads it, a format its package db; tests ask osfact (compose --format json, verify --root), never parse

Project
: linux-phone-oco/lab-tools

Date
: 2026-12-02

Decision
: 1. No new system beside osfact: the relations move into the types osfact already has. (a) The init adapter (initsys.rs InitSystem) says which root paths its init reads (OpenRC: etc/init.d, etc/conf.d, etc/runlevels; systemd: its unit load path and drop-ins), and osfact check refuses a part's [[file]] that only another init reads, naming part, file, the init that reads it and the distribution's init (first relation; failing test lab-tools osfact/tests/init_reads.rs, #717). (b) A [[file]] may name the program that reads it (reads_by = neutral package), so a file whose reader the distribution does not install is refused (etc/network/interfaces needs ifupdown). (c) Each package-format adapter reads its own installed-package database (dpkg status, apk installed) and checks neutral names against the distribution's index when given one (the package half of osfact-check-sees-a-distribution-gap). 2. osfact exposes its model so tests ask it instead of parsing: osfact compose --format json prints the resolved composition (each package and service in the distribution's names, each service's wiring, each file with the init or program that reads it, ramdisk, health ids), its JSON Schema generated from the types as the others are; osfact verify --root DIR|TARBALL checks a built root against that composition (packages in the format's database, services switched on by the init's own shape - for systemd cross-checked by systemctl --root is-enabled when present - files present, os-release) and prints the health contract's pass|fail lines. The library (osfact as a crate) is the same model for lab-tools' Rust tests. 3. From now on a host test that judges an image or root is Rust in lab-tools' osfact tests, or one call of osfact check / verify from a lab's tests/host with no parsing of its output; shell stays for readings on the phone (decision 2026-11-17-health-checks-shell-and-rust). Nothing goes upstream (goss, Repology, rosdep) without the author's word.

Why
: The author asked (2026-12-02, session log 2026-12-02-author-asks-typed-system-relations) whether these relations could be typed rather than a string guessing game, and whether others do it. Research typed-system-relations-osfact-is-the-model: no one holds them as data across distributions for an unbooted root; osfact already types most of them and is the one place that composes the image, so a relation added there is checked before a pack and read by every test. Measured: osfact check said ok on Debian where a 60-line script's grep found the gap; 15 walleye host tests re-read the parts' TOML by grep/sed.

Rejected
: A new general Rust model of inter-system relations in a crate of its own: it would duplicate initsys.rs, distro.rs and the format adapters, beside the tool that composes. NixOS modules or Guix services as the model: they type these relations only for their own OS and store; we build Alpine and Debian roots. goss or testinfra for verifying roots: they judge a running system, guess the init at run time (goss: alpine -> alpineinit), and want expectations written by hand beside the declaration - a second source of truth; testinfra is Python. osbuild or mkosi: Python, types build steps or keeps the distribution in code, mkosi has no Alpine. rosdep or Repology as a dependency for names: read as a source, not a runtime dependency. A shared shell library of relations: the same string guessing in one file, against practice 21 and the 2026-11-17 decision. jq over osfact's JSON in shell tests: parsing again; tests call verify and read its pass|fail line.

About
: typed-system-relations

Research
: typed-system-relations-osfact-is-the-model

Scope
: lab-tools osfact and every lab's host tests that judge an image or a root

Tracked by
: osfact-check-sees-a-distribution-gap


<a id="2026-12-02-a-person-is-never-asked-inside-a-running-self-reboot-window"></a>
### 2026-12-02-a-person-is-never-asked-inside-a-running-self-reboot-window

Brief
: A person is never asked inside a running self-reboot window: lpoco-attended sends the image's declared self_reboot_hold first, and refuses the ask (dry run too) where the image declares none

Project
: linux-phone-oco/lab-tools

Date
: 2026-12-02

Decision
: A person's answer has no bound, so the runner never waits for one while an image's self_reboot_window is open. An image declares what holds its own reboot ([images.NAME] self_reboot_hold, a script for the phone; walleye: touch /tmp/hold). A step that asks a person inside the window first sends it (the ask does not open if the phone did not take it) and the window is over from there. Where the image declares no hold the run is refused at that step, in the dry run too, so lpoco attended check finds it before the phone is touched: the ask belongs before the boot (way a). A bench that is not a person is not held to this.

Why
: walleye run 30 (2026-12-02): ask about 25 s after boot, the author's ok 166 s later, the phone had restarted itself at 180 s and the test never drew; run 31 passed only because the ok was written in advance. The window is the image's init, fixed at build; the hold is already in walleye's inits and was sent by hand in one procedure only. A refusal at the dry run makes the class impossible instead of fixing one procedure.

Rejected
: (b) the window follows the ask's declared timeout: the host cannot move a deadman baked into the image, and a bounded ask merely counted inside 180 s still races the person, which is run 30. (a) alone, as a rule in the briefs: nothing would refuse the next procedure that asks after its boot. (c) as a pause released after the answer: walleye's init reboots at once when the hold goes after its beats ran out, so the hold lasts to the way back. A hold in each procedure's own code (as pmic.rs): the fact is the image's, and the runner could not tell a held ask from a racing one. Lengthening devlab's 180 s watch: it is not the restart.

About
: attended-ask-outlasts-boot-fallback

Research
: attended-ask-races-the-image-s-own-reboot


<a id="2026-12-03-console-scale-stays-in-kmscon-consult-first"></a>
### 2026-12-03-console-scale-stays-in-kmscon-consult-first

Brief
: The size-to-font rule stays in kmscon as a lower bound; ask the maintainer built-in only or any plausible size before a PR

Project
: linux-phone-oco/docs

Date
: 2026-12-03

Decision
: The rule that turns a panel's physical size into a readable console font size stays in kmscon: a lower bound on the automatic size, max(current rule, 16 * scale), phoc's scale with the 360x540 cap. The kernel keeps the fact and is not asked for a new rule. The filter is one function, so 'built-in connectors only' (the maintainer's wording) and 'any connector with a plausible size' differ by one line. Before any pull request, the maintainer is asked four questions on #650 (DESIGN.md, REPLY-DRAFT.md). The author posts it. The topic branch topic/auto-font-size-physical-size in grenudi/kmscon (built-in only, densest screen sets the bound) is kept as a working draft, not opened upstream, and changes only after the answer.

Why
: The author, 2026-12-03: 'this should come with a proper design research, lookaround before we build anything. because i have some questions, of why making built in displays some special case, its a userspace program(or what) where the method for what we want is most fitting in it and so on.' The research shows: compositors do not use built-in as a trust test (phoc none; mutter and KWin filter by size); each carries its own copy of the filter; no shared library exists; kmscon already owns its font choice. The cap, not the connector type, limits the harm of a lying size (KDE bug 490777).

Rejected
: A: built-in only, fixed, as the final shape: it is a proxy for trust and it refuses dense external screens; kept as the safe default and asked. C: hostnamed chassis for the target density: a D-Bus dependency in a console, more than #650 needs. D: a shared library: no home (libdisplay-info parses EDID, sets no policy). E: the kernel (fbcon, drm_log): new kernel policy, does not reach kmscon. F: only a scale option: no help for the first screen on a phone without a keyboard.

About
: kmscon-auto-size-from-physical-size

Research
: kmscon-who-knows-the-panel-size,scale-rules-of-the-compositors,reported-panel-sizes-lie


<a id="2026-12-03-a-root-says-its-packages-versions-and-a-pack-is-pinned-to-them"></a>
### 2026-12-03-a-root-says-its-packages-versions-and-a-pack-is-pinned-to-them

Brief
: A root says the version of every package it holds in usr/share/osfact/packages; pack --pins FILE installs exactly those, or stops naming what differs

Project
: linux-phone-oco/lab-tools

Date
: 2026-12-03

Decision
: The root build writes the version of every installed package, read from the format's own database after the install, into the root (usr/share/osfact/packages, one line 'package NAME VERSION') and beside the images (OUT/packages). A proven root keeps that file with its other inputs; 'osfact pack now --pins FILE' carries the pins into the composed distribution ([[pinned]]), the apk adapter installs exactly them in the unpinned install's order (empty database, the world written, the pins on a holder package that sorts last, the holder removed), and the build stops when the root it made does not hold exactly its pins. A pack without --pins takes the newest, as before. The deb adapter refuses pins until it installs them (item osfact-deb-pack-installs-pinned-versions).

Why
: google-walleye-lab #1818: a repack of proven/2 differed only by lpoco-health 0.59.28 -> 0.59.31. Measured (the research): the chosen steps leave the unpinned install's tree against a newer index with scripts run, and osfact's real pack from the first pack's OUT/packages has the first pack's sha256. The pins are the root's own statement, written by the tool that installed it, so nothing is typed. Every root gains one file: a proven root's hash changes once with this release, and holds from then.

Rejected
: The versions appended to usr/share/osfact/composition, as the item's proof worded it: that file's text is known before the build - osfact compose gives it and osfact verify compares it exactly - and the versions are known only after the first install; a file beside it keeps both true. Pins as NAME=VERSION arguments of the one add: every pin lands in the world, so the root differs and the phone's apk would hold every package back. A holder package named .osfact-pins, or installed in a command of its own: the install is ordered by the pins' names and a file meets its owner's group before the script that makes it (measured). The base set and the pins in one add, then del of the others: the del moves packages to the newer index (measured). A kept copy of every package or a snapshot of the index: the larger answer, needed anyway once a repository drops a pinned version (item lab-tools-apk-repository-keeps-released-versions), and not needed to say and hold the versions.

About
: osfact-boot-and-pack

Research
: apk-installs-pinned-versions-as-the-unpinned-install-does


<a id="2026-12-03-a-boot-step-keeps-the-bound-it-is-given-as-its"></a>
### 2026-12-03-a-boot-step-keeps-the-bound-it-is-given-as-its

Brief
: A boot step keeps the bound it is given as its deadline (gates, image ensure, wait); its window still counts its wait

Project
: linux-phone-oco/lab-tools

Date
: 2026-12-03

Decision
: Step::within on a boot step (boot_once) sets the step's deadline like on any other step: its pre_boot gates, its image ensure, fastboot boot and the wait for the gadget are cut at the bound. The window the boot opens (self_reboot_window) still counts the boot's wait for the image, which starts at the boot, not its bound. A boot given no bound is held to none, as before. lab-tools #751, lpoco-attended 0.47.29.

Why
: The binary tests of item attended-bounds-binary-tests, seen failing: boot_once(z21).within(2) waited out a 30 s pre_boot gate and a 30 s image ensure and booted (exit 0). Step::within dropped a boot's bound (from #541, when a bound meant only the window), so the deadline of #633 never reached the only steps that run gates and ensure. No procedure on main of google-walleye-lab, surya-lab or device-template gives a boot a bound (read 2026-12-03), so no run changes.

Rejected
: Testing only the way_back step, where a bound already held: the item's proof names the bounded host command, and gates and ensure run only in a boot. The boot's wait (device_wait) as its deadline unasked: an image ensure may be a build of minutes, and it would cut every lab's boot. Counting the boot's bound in the window: the window starts at the boot, after gates and ensure.

About
: attended-bounds-cover-host-commands


<a id="2026-12-03-an-init-s-read-paths-are-the-folders-it-alone"></a>
### 2026-12-03-an-init-s-read-paths-are-the-folders-it-alone

Brief
: An init's read paths are the folders it alone reads: etc/init.d is in neither list, systemd's are its own folders whole

Project
: linux-phone-oco/lab-tools

Date
: 2026-12-03

Decision
: osfact's init adapter (initsys.rs InitSystem::reads) lists the root folders its init alone reads: OpenRC etc/conf.d, etc/rc.conf, etc/runlevels; systemd etc/systemd, usr/local/lib/systemd, usr/lib/systemd, lib/systemd. Composing a part refuses a [[file]] under a folder only another known init reads, naming part, file, that init and the distribution's init (lab-tools #753, osfact 0.35.0). The known inits are one table (INITS) that for_init and the refusal read. Amends point 1a of 2026-12-02-system-relations-are-osfact-s-typed-model, which listed etc/init.d for OpenRC.

Why
: systemd-sysv-generator(8) of trixie's systemd 257 (manpages.debian.org, read 2026-12-03): it makes wrapper units for System V init scripts in /etc/init.d/*, so a script there is read under systemd too and refusing it would refuse a root Debian can build. openrc-run(8) FILES (same site): ../conf.d/SVCNAME and /etc/rc.conf. systemd.unit(5) table 1 and systemd.preset(5): every unit and preset folder an image keeps is under systemd's own folders. Found by the programmer review of the branch.

Rejected
: etc/init.d as OpenRC's alone, as the decision worded it: a false refusal on Debian while its SysV generator stands (the page calls it deprecated and scheduled for removal - when Debian's systemd drops it, the folder joins OpenRC's list). An openrc-run script there does nothing under systemd, but telling it from a SysV script means reading the file's first line: not built, no part writes one. systemd's unit and preset folders listed one by one: user units, user-preset, initrd-preset and system.control slipped through. A list KNOWN beside for_init's match: two lists to keep in step.

About
: osfact-root-deb


<a id="2026-12-03-check-reads-the-indexes-it-is-given"></a>
### 2026-12-03-check-reads-the-indexes-it-is-given

Brief
: osfact check reads the package indexes it is given (--index FILES, unpacked, every repository's, ours included); it never fetches one, and --built holds no packages

Project
: linux-phone-oco/lab-tools

Date
: 2026-12-03

Decision
: osfact check --distro FILE --index FILES takes the unpacked index of every repository the distribution takes packages from (deb: each component's Packages; apk: the APKINDEX inside APKINDEX.tar.gz), comma-separated, our own repository's among them. Each package-format adapter reads its own index (pkgformat index_names: a package's name and each name it provides, versions dropped); pkgformat::Index holds what the files hold and no more; compose::not_in_index refuses every package the distribution installs by itself and every one a part composed alone adds (its names in the distribution's, a service's init package) that no given index holds, naming who wants it, the distribution and the files read. Without --index check says nothing of packages, as before. The item's proof is reworded: our .debs and .apks are in our repository, so their index is one more file of --index; --built stays the kernel, ramdisk and dtb. The proof about the whole of trixie reads the archive itself (osfact/tests/index_holds.rs, ignored locally, run by CI's osfact-deb job); the kept fixtures are whole small indexes (trixie non-free-firmware arm64, our Alpine repository), each a true whole of what it names.

Why
: Point 1c of decision 2026-12-02-system-relations-are-osfact-s-typed-model says an adapter checks names against the distribution's index 'when given one'. check is the command that changes nothing and needs no network: every lab's host test calls it. Measured 2026-12-03: trixie main binary-arm64 Packages is 9.6 MB packed, 56 MB unpacked, 68200 packages, no neard (sha256 of Packages.xz 5b9a010e...8d3dab, as trixie's InRelease of 2026-11-21 names it); a cut of it cannot show a name absent, and lab-tools' largest tracked file is 113 KB.

Rejected
: Fetching the index of every repository the distribution names at check: it makes check need the network and a signature check of InRelease (the keyring is a pinned download of the build, not of check), and a host test's verdict would move with the mirror. Taking packages from --built: it holds the kernel, ramdisk and dtb; our packages come by our repository. Reading packed indexes (xz, gzip) in osfact: two decoders as dependencies for what xz -d and tar do in one command. A names-only cut of trixie's main index as a fixture (1.9 MB, 5 MB with Provides): 16 times the largest tracked file, and stale at the next point release. Keeping only provided names with one provider: apt may ask which is meant for a name several provide, but check says a name exists and the build says whether it installs (said in Index::holds).

About
: osfact-root-deb


<a id="2026-12-03-osfact-switches-its-composed-units-on-at-build"></a>
### 2026-12-03-osfact-switches-its-composed-units-on-at-build

Brief
: osfact applies its preset to the composed units alone at build (systemctl --root preset, enable-only); the machine id stays empty, no first boot

Project
: linux-phone-oco/lab-tools

Date
: 2026-12-03

Decision
: A root osfact builds for an init that switches units on by preset (systemd) keeps its machine id as the distribution says (Debian: empty, so its boot is not a first boot), and the build itself applies the image's preset to the units the composition names and no other, with the init's own tool on the tree: systemctl --root TREE preset --preset-mode=enable-only UNIT... The init adapter says the command (osfact::initsys, switch_on_at_build); OpenRC, whose links in the root already do it, has none. A build with composed services on a host without systemctl fails, naming it.

Why
: An empty machine id is not a first boot (machine-id(5), rule 4), so 50-osfact.preset alone switched nothing on (found by osfact verify --root, lab-tools #745). Measured in a debian:trixie container: a first-boot preset of everything also switches on 18 units Debian leaves off, among them systemd-networkd beside ifupdown and ssh.socket beside ssh.service; the preset applied to our three units alone brought back only the link taken away. Debian's own packages enable their units at install and Debian applies no preset at boot: the image's units follow the distribution's way, and what the composition says is in the root at build, where osfact verify can read it as enabled.

Rejected
: (a) etc/machine-id absent or "uninitialized" (systemd's Building Images Safely, mkosi): the first boot presets every unit, the distribution's own choices over - 18 more units on Debian 13 - and what runs is known only after a boot. (b) systemctl --root preset-all at build: the same 18 units, at build. Links written by osfact's own code from each unit's [Install] section: systemd's logic retyped beside its tool. The root's own systemctl run in a chroot under the emulator: nearer the root's systemd version, but one more emulated run for a tool whose --root form reads only files; taken up if a version difference ever shows.

About
: typed-system-relations

Research
: debian-first-boot-preset-switches-on-more-than-ours


<a id="2026-12-03-a-carried-topic-s-upstream-item-row-lives-where"></a>
### 2026-12-03-a-carried-topic-s-upstream-item-row-lives-where

Brief
: A carried topic's upstream-item row lives where its work was done; the kernel record check reads docs and the device's lab base both

Project
: linux-phone-oco/docs

Date
: 2026-12-03

Decision
: A carried series' upstream-item row stays in the base where its work was recorded: docs for what helps every device, the device's lab base for what its lane found. lpoco bringup kernel assemble/propose's record check reads tad q carried of docs and of the device's own base, and refuses only a topic with a row in neither. Carried out by lab-tools item kernel-assemble-record-check-reads-every-base.

Why
: Decision 2026-11-17-commons-and-device-bases splits records by design, and decision 2026-12-02-one-is-the-join-among-owners makes the tools join owners rather than move rows. walleye's proven/3 (q6afe fix, a lab row) and the seven proven topics (docs rows) are split today, and moving rows to one home would undo the split each time a lane finds a fix.

Rejected
: One home in docs for every carried row: lanes would write to docs for each fix they find, against the commons-and-device-bases split. One home in the device's base: the seven proven topics serve every MSM8998 device and belong to the commons.

About
: bringup-on-the-composed-base


<a id="2026-12-03-osfact-check-device-knows-the-distributions"></a>
### 2026-12-03-osfact-check-device-knows-the-distributions

Brief
: osfact check --device knows the distributions osfact carries (compiled in from its folder) and the one --distro gives; a composition of any other is refused

Project
: linux-phone-oco/lab-tools

Date
: 2026-12-03

Decision
: The distributions `osfact check --device` knows are the ones osfact carries - every osfact/distributions/NAME/distribution.toml, compiled in from the folder by osfact's build script and asked as `osfact::distro::carried()` - and the one given with --distro. A [[composition]] of any other distribution is refused, naming it and the known ones. lpoco-layer asks `carried()` too, instead of its own list of the four files, and refuses two carried distributions of one package format.

Why
: `check --device FILE` is run with the declaration alone, so the known names cannot come from a path it is not given; pack matches a table by the [distro] name, and check uses the same name. osfact's source may name no distribution (osfact/tests/no_names_in_source.rs), so the list is derived from the folder, not typed: a distribution added there is carried. lab-tools #761.

Rejected
: A typed list of include_str! lines in osfact's source (as lpoco-layer had): it names distributions in the source, which the seam check refuses, and is a second list to keep. A --distributions DIR flag: one more thing every caller must pass, and check --device alone would still know nothing. Reading the folders beside the --distro file: nothing to read when only --device is given. The include_dir crate: a new dependency for four files. Refusing at pack and compose too: the item names check; left open (a mistyped table still drops silently when check is not run first). Not solved: a device with tables of two distributions of its own cannot pass, since check takes one --distro - no such device exists yet.

About
: typed-system-relations


<a id="2026-12-03-lpoco-health-s-openrc-service-is-a-oneshot"></a>
### 2026-12-03-lpoco-health-s-openrc-service-is-a-oneshot

Brief
: lpoco-health's OpenRC service is a oneshot: started in the background by its own start(), no daemon for OpenRC to watch, so it reads started after its run, never crashed

Project
: linux-phone-oco/lab-tools

Date
: 2026-12-03

Decision
: lpoco-health's OpenRC service is a oneshot: start() backgrounds `lpoco-health after-boot` itself and writes the pidfile, so OpenRC is given no daemon to watch; the service reads started once this boot's wait was started and stays so after the run, and stopped after stop. Its own stop() ends a wait still running (start-stop-daemon --stop by the pidfile, only if that process is still /usr/bin/lpoco-health, waiting up to 5 s for it to be gone). Whether the run was made and what it found is the report's to say, not the service state's.

Why
: walleye's keeper runs 32 and 34 (google-walleye-lab #1821, #1857) read crashed in rc-status although the report was written. start-stop-daemon(8) says a daemon it started in a service and that is gone marks the service crashed; reproduced in an Alpine 3.24 container (research openrc-oneshot-reads-crashed-under-start-stop-daemon). Proven on a real OpenRC by health/tests/openrc_after_boot_state.rs (lab-tools #763, CI job health-openrc).

Rejected
: Keeping start-stop-daemon's start and calling it with RC_SVCNAME unset, so it records nothing: rests on how it finds its service, which its manual does not state. Marking the service stopped from the process when the run ends (a wrapper calling rc-service): a service that changes its own state from inside, and a second program to keep. A start() that waits the 120 s itself: holds up the boot's remaining services. `lpoco-health after-boot` detaching and writing its pidfile itself: fork handling in Rust for what one shell line does; kept open if the pidfile's pid is ever seen given to another lpoco-health (it stays after the run). supervise-daemon: restarts what ends, the opposite of once. Shown stopped after the run, as systemd shows its oneshot inactive: OpenRC has no state a service enters by itself without one of the above.

About
: lpoco-health-service-reads-crashed-in-rc-status

Research
: openrc-oneshot-reads-crashed-under-start-stop-daemon


<a id="2026-12-03-agents-read-the-phone-s-screen-by-a-framebuffer-snapshot"></a>
### 2026-12-03-agents-read-the-phone-s-screen-by-a-framebuffer-snapshot

Brief
: Agents read the phone's screen by a framebuffer snapshot, a PNG beside a run's results; grim and streaming not now

Project
: linux-phone-oco/docs

Date
: 2026-12-03

Decision
: A framebuffer snapshot becomes a tool in the lab's toolset: lpoco lab reads /dev/fb0 over the phone's USB connection and saves a PNG beside a run's results, for agents and checks to see what is actually drawn. Not now: the graphical-session capture (grim, wlroots screencopy) and streaming - no rows filed for them. Carried out by lab-tools item lpoco-lab-screen-snapshot.

Why
: The author, 2026-12-03 (his turn, about this decision): a tool agents can use to check what is actually drawn, the simple buffer version for now, nothing more yet since the work is nowhere close to needing more than the tty. Research phone-screen-capture-over-usb.

Rejected
: grim/wlroots screencopy and kmsgrab: needed only once a graphical session owns the display; the work is at the tty. Streaming (ffmpeg over usb0, a UVC gadget): more than a check needs now. A capture as proof that the panel lights: it is not one - eyes or a camera stay that proof.

About
: lpoco-lab-screen-snapshot

Research
: phone-screen-capture-over-usb

Tracked by
: lpoco-lab-screen-snapshot


<a id="2026-12-03-the-phone-s-framebuffer-is-also-recorded-as-video"></a>
### 2026-12-03-the-phone-s-framebuffer-is-also-recorded-as-video

Brief
: The framebuffer is also recorded as video, beside a run's results, after the snapshot; only the graphical-session capture (grim) stays not now

Project
: linux-phone-oco/docs

Date
: 2026-12-03

Decision
: Amends 2026-12-03-agents-read-the-phone-s-screen-by-a-framebuffer-snapshot: the same lab tool also records the phone's framebuffer as a video - fb0 frames read over the same link as the snapshot, encoded on the host, saved beside a run's results - as lab-tools item lpoco-lab-screen-video, right behind lpoco-lab-screen-snapshot. Video from the framebuffer is in; only the graphical-session capture (grim, wlroots screencopy) stays not now.

Why
: The author, 2026-12-03 (his turn, about this decision): the ability to stream as a video, if not too much trouble, so videos can be recorded through it when needed. Research phone-screen-capture-over-usb-with-video weighs it: not large, but its own measure (the frame rate the link gives) and proof, so a second row after the snapshot.

Rejected
: Video in the snapshot's row: it would hold the snapshot until the frame rate is measured and the encoder settled. grim or kmsgrab for video: only once a graphical session owns the display; the work is at the tty. A UVC gadget (the phone as a webcam): more than recording a run needs.

About
: lpoco-lab-screen-video

Research
: phone-screen-capture-over-usb-with-video

Amends
: 2026-12-03-agents-read-the-phone-s-screen-by-a-framebuffer-snapshot

Tracked by
: lpoco-lab-screen-video


<a id="2026-12-03-the-phone-s-screen-is-a-stream-and-its-consumers"></a>
### 2026-12-03-the-phone-s-screen-is-a-stream-and-its-consumers

Brief
: The screen tool passes the phone's framebuffer stream off the device; live view, still and video are its consumers; the shape comes from research first

Project
: linux-phone-oco/docs

Date
: 2026-12-03

Decision
: Amends 2026-12-03-agents-read-the-phone-s-screen-by-a-framebuffer-snapshot (and the video one after it): the tool's own concern is passing the phone's framebuffer stream off the device. Viewing it live, saving a still and recording a video are separate consumers of that stream. Before building, research screen-stream-and-its-consumers says how others pass such a stream, where the line between stream and consumers falls and the cheapest first step with that shape; lpoco-lab-screen-snapshot waits on it and is reshaped from it. The graphical-session capture (grim) stays not now.

Why
: The author, 2026-12-03 (his turn, about this decision): the concern is mostly passing the buffer stream; viewing it in real time or making an image or a video is another concern - best figured out with a proper small research.

Rejected
: Building the snapshot as first decided: one consumer built into the reader would set the line between stream and consumers before anyone looked. Building a video recorder: the same, for another consumer.

About
: screen-stream-and-its-consumers

Research
: phone-screen-capture-over-usb-with-video

Amends
: 2026-12-03-agents-read-the-phone-s-screen-by-a-framebuffer-snapshot

Tracked by
: screen-stream-and-its-consumers


<a id="2026-12-03-the-part-an-image-brings-up-is-the-image-s-own"></a>
### 2026-12-03-the-part-an-image-brings-up-is-the-image-s-own

Brief
: The part an image brings up is the image's own key: [images.NAME] unproven_part, an osfact part name; its first run's plan is not an image key

Project
: linux-phone-oco/lab-tools

Date
: 2026-12-03

Decision
: 1. [images.NAME] unproven_part names the one root part the image brings up, typed as osfact's PartName (osfact::part::PartName, the name a parts/ folder holds), so a word that is not a part name is refused when the manifest is read. None says the image brings no part up. 2. The key goes when a run proves the part, which then stands in [[composition]] with that run. 3. The manifest does not check the part against [[composition]]: osfact alone reads that table. 4. No lpoco program acts on the key yet; a lab's own tool reads it through the library.

Why
: google-walleye-lab #1864 kept the part aside in tests/host/proven-images.toml because lpoco-lab 0.59.33 refused the key (unknown field unproven_part); docs decision 2026-12-01-bringup-on-the-composed-base point 1 makes an image the last proven composition plus one unproven part, so the part is a fact of the image. The word unproven is osfact's (a composition line says part NAME unproven; DeclaredPart.run absent).

Rejected
: Declaring the part in [[composition.part]] with no run (osfact already reads that as unproven): the table is per distribution, so every image packed from the device would carry the part, and walleye keeps it the proven list (its decision 2026-12-02-walleye-proven-parts-are-declared-in-device-toml). A plan key beside it (the aside file's second key): the plan is a run's, not the image's; it is still refused, by test. A free string: the name is one osfact models, asked of its type. A cross-check in the manifest that the part is not in [[composition]]: a second reader of osfact's table. A list of parts: the composed-base rule is one unproven part.

About
: bringup-on-the-composed-base


<a id="2026-12-04-osfact-keeps-a-boot-lease-as-plan-data-install"></a>
### 2026-12-04-osfact-keeps-a-boot-lease-as-plan-data-install

Brief
: osfact keeps a boot lease as plan data: [install.lease] path, reach, period, hard_limit, written on a fixed beat over a second connection, from the connection's answer to the plan's end

Project
: linux-phone-oco/lab-tools

Date
: 2026-12-04

Decision
: The thing: the host's side of a lease on one RAM boot (the lease itself is the device's, decided in its lab). Whose: osfact's install run owns the writes; the device's reader only reads. Declared once, in device.toml [install.lease]: path (the file, the same in the booted image and in the root), reach (seconds ahead each write sets the deadline), period (seconds between writes), hard_limit (the uptime past which the device holds no boot). osfact's declaration reader checks it, pack carries it into install.toml, install now keeps it: a second connection of its own is opened before anything is booted (Device::second; none stops the run there); the first write goes when the booted image's shell answers, then one every period on a fixed beat - in that shell, over the root's ssh once the root has taken over (the shell is tried after it only while still open, never opened again) - and the writes stop, the one in hand ended first, before a failed step's way back and at the plan's end. Then the lease lapses: a device left in its root (after = stay) falls back by itself within reach, and the run and the dry run say so. Refused at read, naming the values: no [install.connection]; a path that is not an absolute file in a folder; a reach not more than two periods and the 10 s one write may take (one lost write would let it lapse); a reach not short of hard_limit; declared waits (connection, pushes, the root's sshd, checks) that alone sum past hard_limit. A write that fails does not stop the run: the count and the last failure are said at the end and in a failed step's error; every write is in install.log, marked second:. The plan knows the reader holds the root's mount once entered: osfact unmounts none, and the dry run says it.

Why
: Item osfact-install-plan-renews-a-lease, raised by walleye's coordinator for the author's turn 2026-12-04-003501 (a boot the keeper reads live, still falling back by itself). A step holds the run's connection for up to a minute, so the lease cannot be renewed between operations. The programmer review of the first cut found the gap between writes was period plus the write's own time, the dead shell retried for 10 s exactly while the root's sshd came up, the declaration's own check not reading the lease, and stay said beside a lease that ends: each is in the rule now.

Rejected
: Renewing between the run's own operations: gaps of a check try (60 s). A loop started on the device: a quiet host would never be followed by the fall back. lpoco-attended renewing its self_reboot_hold: the root's check runs inside osfact install, not in attended. Refusing a reach not past period plus the root's sshd wait: inside the image's own window the handover needs no lease, osfact does not know that window, and walleye's plan would be refused; said in the dry run instead. Reading the hard limit from [images.NAME]: lpoco-manifest's table, not osfact's; the device's own test ties the two. Counting undeclared step time into the bounds: not declared, so the error says the waits alone. Stopping the run when no write succeeded for a reach: the device restarts and the step fails by itself, with the lease's failure in its error.

About
: osfact-install-plan-renews-a-lease

Research
: osfact-lease-kept-beside-the-steps


<a id="2026-12-04-a-boot-lease-is-one-image-s-install-lease-image"></a>
### 2026-12-04-a-boot-lease-is-one-image-s-install-lease-image

Brief
: A boot lease is one image's: [install.lease.IMAGE], osfact's table; osfact pack --image NAME carries it; the manifest ties the name to [images.NAME]

Project
: linux-phone-oco/lab-tools

Date
: 2026-12-04

Decision
: The thing: the host's side of a boot lease, as declared. Whose: the image's whose init reads it - one device has images that read a lease and images that do not. Declared in device.toml as [install.lease.IMAGE], one table per image (path, reach, period, hard_limit: that image's own hard limit), IMAGE the name the lab's [images.IMAGE] gives it. The table stays osfact's: osfact alone reads it, and it reads no [images] table. osfact pack now --image NAME says which image is packed: the plan carries that image's lease and its waits are checked against that image's hard_limit; an image that declares none packs a plan without a lease, and pack says which of the two before anything is built, naming the images that do declare one. A pack that names no image is refused where any image declares a lease. The per-device table (osfact 0.38) is refused naming the new form. install.toml is unchanged: one plan, one [install.lease]. Where the two owners meet: lpoco-manifest's Manifest::check_leases takes osfact's leases by image and refuses one whose image the manifest does not declare, or whose hard_limit is not past that image's self_reboot_window; lpoco-lab manifest check calls it.

Why
: Item install-lease-and-hard-limit-per-image, raised by walleye's coordinator (google-walleye-lab #1879): with [install.lease] per device the plans packed for proven-1..4, whose inits have no petter, carried the lease too, and walleye's 900 s lived only in the init line. google-walleye-lab's device.toml at 1e2871e1 declares [images.proven-4] and [images.proven-4-lease] on one kernel: the lease is a fact of the image's init. A programmer review of the branch found no fault in the reader; its findings on a test that could not fail and a stale message are taken.

Rejected
: [images.NAME.lease] or a hard_limit key in [images.NAME], read by osfact: [images] is lpoco-manifest's table, and osfact would become its second reader (decision 2026-11-28-osfact-s-tables-in-device-toml-are-read-and; the same reason the earlier lease decision gave). A list of image names inside one [install.lease]: one hard limit for all, and the item asks for the image's own. Choosing the lease by the packed boot image's sha256 against [images.NAME] sha256: the row is written after the pack, and it is the manifest's table again. A pack without --image packing no lease silently: a lease image would then boot to its 180 s window with nobody told why. osfact refusing an --image name that no image declares: it cannot know the images; a slip is said in pack's own line (lease for image X: none, declared for Y) and is safe - the boot ends at the image's window. Removing pack::plan_text: it is the form for a pack that names no image, used by the tests of devices without a lease. Leaving the window tie to each device's own test (the earlier decision): the rule is the same for every device, so it is the manifest's.

About
: install-lease-and-hard-limit-per-image


<a id="2026-12-04-a-breaking-device-toml-change-is-read-one-release-more-with-a-warning"></a>
### 2026-12-04-a-breaking-device-toml-change-is-read-one-release-more-with-a-warning

Brief
: A device.toml form a breaking release replaces is read one breaking release more with a named warning, and ends by itself at the release it names

Project
: linux-phone-oco/lab-tools

Date
: 2026-12-04

Decision
: A form of device.toml that a breaking release replaces is read one breaking release more, with a warning. The newest lpoco-lab's manifest check passes on the old form and says, on stderr, which form it is, what replaced it and which release refuses it; the old form keeps the meaning it had. Each such form is an entry of osfact::previous_form (for osfact's tables) naming the release that refuses it, and it ends by itself at that release: the reader compares the entry with the crate's own version, so nobody has to remember to end it, and its tests follow the version. A change that replaces a form adds the entry and the old form's reader in the same change, with a test that starts from the old form as a lab wrote it. A lab then moves its pin first (rhizoid's bump, a pin line) and its file after. First entry: [install.lease] as one lease of the whole device, read until osfact 0.40.

Why
: Seen 2026-12-04: lpoco-lab 0.60.0 (lab-tools #771) read only [install.lease.IMAGE], the pinned 0.59.42 only [install.lease], so google-walleye-lab's check 'device.toml is read by its pinned lpoco-lab and the newest' refused every change until one builder change moved both pins by hand with the rename (google-walleye-lab #1892). A lab follows two releases at once, so some form of the file must be read by both at every moment of a move; only the newer release can be made to read two forms. It is also how the tools a reader already knows do it: Cargo reads a replaced manifest key with a deprecation warning and refuses it at a later edition (from memory of Cargo's behaviour, not re-read for this decision). Proof: the real lpoco-lab binary passes google-walleye-lab's whole device.toml at d1f5fc95 (the old form) with the warning, exit 0.

Rejected
: A migration command (lpoco lab migrate) that rhizoid's bump would run: this very change cannot be migrated by a program - the new form needs the name of the image whose init reads the lease, which only the lab knows - and it would need rhizoid to rewrite tables, which it does not (it moves a pin line), and a byte-exact rewrite of a commented TOML file. The follower's check reading 'newest' as a warning, not a refusal: it weakens the one check that tells a lab its file is about to stop being read, in every lab, to cover the tool's own break. A grace with no named end, or an end a person must remember: a test that fails at the ending release would stall release-plz's unattended release change; an end nobody enforces is never carried out.

About
: test-layer


<a id="2026-12-08-land-stays-shell-for-three-fixes-its-move-to-rust-is-an-item"></a>
### 2026-12-08-land-stays-shell-for-three-fixes-its-move-to-rust-is-an-item

Brief
: land's three fixes (release-PR approvals, squash title, Cargo.lock) go into its shell now; moving its logic into Rust is filed as item land-moves-into-rust

Project
: linux-phone-oco/lab-tools

Date
: 2026-12-08

Decision
: The three items (land-approves-release-pr-runs, land-squash-title-is-conventional, land-reads-a-lock-change-as-a-change) are made in grenudi/lab-machine bin/land as it is, each test first in its tests/ (land-approve.sh, land-title.sh, land-guard.sh case 8). Moving land's logic (its guards, check waiting, release landing: about 340 lines of sh with loops over git and gh output, and 8 test scripts with fake gh) into Rust is filed as its own item, land-moves-into-rust, not done in this run.

Why
: Practice 21 holds land to shell only as one-off glue, and land is not: it parses git diffs, loops over checks and runs, keeps state. So it should move. But the move is large - every agent lands through it, every guard and its fake-gh tests would be rewritten and re-proved on real landings - and the brief of 2026-12-08 says: if the move is large, do the three in the shell now and file the move. The three fixes are small and each is held by a test the move can carry over.

Rejected
: Moving land into Rust first, then the three: blocks argenv's release PRs and two lanes' landings on a rewrite of the tool every landing depends on. Keeping land in shell for good: against practice 21, and its parsing (git diff hunks in awk, gh JSON in -q filters) is where its bugs were (a stale fake gh hid that land-push.sh had stopped running most of its cases). A Python rewrite: practice 21.

About
: land-approves-release-pr-runs


<a id="2026-12-12-osquery-reads-the-lab-machine-not-the-phones"></a>
### 2026-12-12-osquery-reads-the-lab-machine-not-the-phones

Brief
: osquery is the lab machine's first health reader, as one-research decided for the OS description; the phones keep lpoco-health, and are not osquery nodes

Project
: linux-phone-oco/docs

Date
: 2026-12-12

Decision
: Carried from one-research's decision 2026-12-07-osquery-is-the-first-reader into linux-phone-oco: on the lab machine, a health fact osquery has a table for is read by an osqueryi --json select run as the lab user, with no code of ours; our Rust reads only what osquery lacks. The phones keep lpoco-health, their own suite, results as test_results rows, and the keeper's report after each change; they are not enrolled as osquery nodes. Revisit when an Alpine (musl) osquery package exists, or upstream's aarch64 build is measured running on postmarketOS with its RAM and battery cost.

Why
: The author asked (2026-12-12) how we get system health and what part osquery can do, how better and why. Research system-health-and-osquery-2026-12-12: the phones are already measured well and the lab machine is not; osquery answers the lab machine's listeners, processes, mounts, containers and files in under a second as the lab user. For phones: no Alpine package, the only Alpine report upstream is a build failure, Arch builds against about 45 system libraries, upstream aarch64 is glibc, and a node needs the network and a TLS enrollment that early boot and a kernel try lack.

Rejected
: Phones as osquery nodes enrolled in osctrl: no musl build, cost not known, and it duplicates lpoco-health without seeing the moments that matter (early boot, a try). A lighter phone reader beside lpoco-health: lpoco-health is that reader. osquery as the place questions are joined: one-research rejected it (no references, comma lists, a second SQL beside DuckDB). Deciding the first reader again: it is one-research's.

About
: lab-host-health

Research
: system-health-and-osquery-2026-12-12


<a id="2026-12-12-health-facts-land-as-a-named-select-history-stays-in-osctrl"></a>
### 2026-12-12-health-facts-land-as-a-named-select-history-stays-in-osctrl

Brief
: One route to typed rows: a named osquery select answered live (a tad table answered by its owner once tad can); history is osctrl's differential results, read when asked, never copied

Project
: linux-phone-oco/docs

Date
: 2026-12-12

Decision
: A lane gets the lab machine's state now from a named select its owner keeps, answered live by osqueryi --json as the lab user, deserialized into the owner's typed rows (in Rust); when tad grows tables answered by their owner (one-research tad-joins-another-owners-answer) the same select becomes that table's answer. What changed over time is osctrl's: scheduled differential queries land in its result logs and alerts, and are read there when asked. Nothing is exported per run into tad.

Why
: Research system-health-and-osquery-2026-12-12 and one-research decision 2026-12-07-osquery-is-the-first-reader (history stays in osctrl, not copied). osqueryi needs no credential and answers in 0.36 s; osctrl's API needs a JWT from an admin login, and its on-demand queries reach a node after about 2 minutes (jmpsec/osctrl#1304).

Rejected
: osctrl's result logs as the lanes' source for current state: a credential per agent, a 2-minute wait, a server in the path. Exporting results per run into tad rows: a copy of state with a second owner. Agents asking osctrl through its MCP server: osctrl-mcp is not packaged here and needs an admin-issued token; reconsider when it ships with a scoped read-only token. Two routes for the same fact.

About
: lab-host-health

Research
: system-health-and-osquery-2026-12-12


<a id="2026-12-12-leftovers-are-a-query-of-the-lab-host"></a>
### 2026-12-12-leftovers-are-a-query-of-the-lab-host

Brief
: What a run left running (practice 48) is a query lpoco host answers: listeners, transient units, containers, RAM disks, worktrees, stray processes - empty means clean

Project
: linux-phone-oco/docs

Date
: 2026-12-12

Decision
: lpoco host gains leftovers: one view of what is running on the lab machine with no owner's end in sight - listening sockets of the lab user's processes, transient system units (run-*), the lab user's own systemd units and timers, docker containers, tmpfs RAM disks, agent worktrees, long-lived processes outside any unit - each row naming what it is and the owner it claims. osquery answers the system side (listening_ports with processes, systemd_units, docker_containers, mounts, file); a small Rust reader over the user manager's D-Bus answers the lab user's units, which osquery cannot see. Its shape is a Fleet policy: rows are findings, none is clean. Patrol reads it instead of looking by hand.

Why
: Research system-health-and-osquery-2026-12-12: on 2026-12-12 the lab machine held 24 listeners, 17 transient units, 10 containers and 140 worktrees, and no tool counted them; practice 48 asks that a measure show what ended runs left; decision 2026-11-23-a-try-ends-by-itself has patrol report load nobody owns by eye. osquery's systemd_units lists 459 system units and none of the user manager's.

Rejected
: A shell script of ps, ss and docker ps: parses text, practice 21. osquery alone: it cannot see systemd --user, where our timers and tries run. A daemon or a scheduled history of leftovers: a question asked when needed needs no store. Putting it in patrol's own code: lpoco host owns the lab host's checks.

About
: lab-host-health

Research
: system-health-and-osquery-2026-12-12


<a id="2026-12-12-lab-integrity-is-a-scheduled-snapshot-in-osctrl"></a>
### 2026-12-12-lab-integrity-is-a-scheduled-snapshot-in-osctrl

Brief
: Secrets' modes, ~/.claude settings and hooks, sudoers and disk use are scheduled osquery snapshots in osctrl; a change shows in its result logs and alerts. Secrets are never hashed

Project
: linux-phone-oco/docs

Date
: 2026-12-12

Decision
: In osctrl's environment local on the lab machine, a few cheap scheduled queries: hourly, the mode, owner and mtime of ~/.config/devlab/*/ secrets and the mode, owner and sha256 of ~/.claude/settings.json, the hooks it names and /etc/sudoers.d/*; daily, mounts with used and free space. osquery reports only what changed, so a secret leaving mode 600 or a hook changing outside a landing is one result row, which an osctrl result_log alert rule can match. Secret files are read for metadata only, never hashed.

Why
: Research system-health-and-osquery-2026-12-12: osctrl 0.7.1 refuses file_paths and events in an environment's config, so file_events FIM is out and a differential file/hash snapshot is the way; its alert rules already match result_log; the cost is a few small queries an hour. Practice 9 keeps secrets mode 600 but nothing checks it.

Rejected
: osquery file_events FIM: osctrl cannot carry its config. Hashing secret files: a hash of a low-entropy secret can be guessed offline and would sit in osctrl's database. USB connect and disconnect through osquery hardware_events: needs osqueryd's events flags, and devlab already sees a phone's link when it acts, with the kernel journal timing each drop. A separate disk-trend store: osctrl's daily differential mounts row is that history.

About
: lab-host-health

Research
: system-health-and-osquery-2026-12-12


<a id="2026-12-12-a-package-sets-itself-up-its-family-s-way"></a>
### 2026-12-12-a-package-sets-itself-up-its-family-s-way

Brief
: What we install sets itself up with its family's declarative means (units, sysusers, tmpfiles, conffiles, -openrc); scripts only where a family has no such means; never by hand over ssh

Project
: linux-phone-oco/docs

Date
: 2026-12-12

Decision
: Everything linux-phone-oco installs on a phone or the lab machine is a package of that root's family, and its setup is the family's own: on systemd families, units under /usr/lib/systemd, users in sysusers.d, directories and modes in tmpfiles.d, settings as conffiles (backup= on Arch, /etc conffiles on Debian, %config on Fedora); on Alpine and postmarketOS, the init script in an -openrc subpackage and users by pre-install. Enabling follows the family: osfact's composition wires services at image time, Debian's debhelper enables, postmarketOS enables in the -openrc post-install, Arch leaves it to the admin or to a conditional unit started on purpose (osctrl-arch's osctrl.target). A tool never writes a package's files or enables its service over ssh. Each family's way is research packaging-the-distribution-way-2026-12-12, written once; osfact's distribution files are where a family's names already live.

Why
: The author (2026-12-12): no setup scripts shenanigans, each distro has its own ways - as osctrl-arch showed for Arch. Research packaging-the-distribution-way-2026-12-12: lpoco lab suite put, provision and lpoco host prepare write files and enable services as root, which leaves files no package owns and hid the package's own units.

Rejected
: One setup script per tool, kept portable across families: it fights every family and leaves files nobody owns. Enabling in every package's post-install: against Arch's way and fails across inits (pmaports#3045). Waiting for a whole new installer: the families already have the means.

About
: packages-set-up-the-distribution-way

Research
: packaging-the-distribution-way-2026-12-12


<a id="2026-12-12-a-phone-s-health-suite-arrives-as-packages-only"></a>
### 2026-12-12-a-phone-s-health-suite-arrives-as-packages-only

Brief
: lpoco-health reaches a phone as packages only: the generic suite, plus the device's checks and health.env as the device's own package; suite put stops laying files with tar and enabling by ssh

Project
: linux-phone-oco/docs

Date
: 2026-12-12

Decision
: The phone's health suite is two packages: lpoco-health (generic, as today) and DEVICE-health, made by lpoco layer from the lab's [health] checks and manifest - the phone's own checks under /usr/lib/lpoco-health/device and /etc/lpoco-health/health.env as a conffile, with the timer enabled the family's way (an -openrc subpackage's post-install on postmarketOS's OpenRC, osfact's wiring on systemd roots). lpoco lab suite put becomes adding the repository and installing or upgrading those two packages; the tarball, the root tar -xf and systemctl enable go. Trying an unreleased check stays possible as a locally built DEVICE-health package.

Why
: Research packaging-the-distribution-way-2026-12-12: today the device's checks and health.env are put by a tarball extracted as root over the installed package, then the timer is enabled by systemctl over ssh, and the code already has to delete hand-put units that hid the package's own. lpoco layer already packs a device's layer per family.

Rejected
: Keeping the tarball for the device's part: files outside the package database, surviving uninstall. Putting every device's checks into lpoco-health: the generic package would carry every lab's files. A per-device repository first: the device's own package can ride the lab's existing repository.

About
: packages-set-up-the-distribution-way

Research
: packaging-the-distribution-way-2026-12-12


<a id="2026-12-12-the-lab-host-s-system-files-are-a-package-its-tools-stay-pinned"></a>
### 2026-12-12-the-lab-host-s-system-files-are-a-package-its-tools-stay-pinned

Brief
: lpoco host builds the lab machine's system files (udev rules, modules-load, polkit) as an Arch package under /usr/lib; the tools themselves stay at lab.toml's pins through follow

Project
: linux-phone-oco/docs

Date
: 2026-12-12

Decision
: lpoco host prepare stops writing /etc/udev/rules.d, /etc/modules-load.d and the polkit rule as root: it builds them from lab.toml and each device's declaration into one package of the lab machine's family (lpoco-lab-host, Arch now), with the files under /usr/lib/udev/rules.d, /usr/lib/modules-load.d and /usr/share/polkit-1/rules.d, which pacman's hooks apply and pacman removes. The standing sudoers grant stays the admin's (revoke now). The family's tools stay installed by lpoco host follow at their pins, waiting for keeper leases.

Why
: Research packaging-the-distribution-way-2026-12-12: the files lpoco host writes today are owned by no package and stay after the tools go; Arch applies udev, modules and polkit files from /usr/lib through its own hooks. lpoco host follow's lease-aware install at pins is deliberate: pacman -Syu knows no keeper lease.

Rejected
: Packaging the tools too and updating them by pacman: an upgrade could land while a keeper holds a phone. Keeping root writes into /etc: /etc is the admin's, and nothing cleans them. A generic installer for every family at once: Arch is the only lab machine family today.

About
: packages-set-up-the-distribution-way

Research
: packaging-the-distribution-way-2026-12-12


<a id="2026-12-12-osquery-needs-no-package-of-ours"></a>
### 2026-12-12-osquery-needs-no-package-of-ours

Brief
: No osquery package of ours: the lab machine takes Arch's (5.24 awaited, flagged), systemd targets take upstream's deb/rpm if ever needed, phones none; the conveyor builds no osquery

Project
: linux-phone-oco/docs

Date
: 2026-12-12

Decision
: The conveyor builds no osquery. The lab machine keeps Arch extra's osquery; pacman's packages are read by a libalpm reader until Arch ships 5.24 or later (one-research osquery-5-24-on-arch). A Debian or Fedora root that ever needs osquery takes upstream's signed .deb/.rpm (amd64, arm64). Phones get none, as decided in 2026-12-12-osquery-reads-the-lab-machine-not-the-phones; revisit when Alpine packages it.

Why
: Research packaging-the-distribution-way-2026-12-12: upstream ships deb and rpm for both architectures; Arch's package is already flagged out of date; Alpine has no package and upstream's only Alpine report is a build failure; Arch builds osquery against about 45 system libraries, a long C++ build to own for one table.

Rejected
: The conveyor building osquery for Alpine/musl: a 45-library C++ chain with no aport and a known build failure, for phones we chose not to enrol. osctrl-arch carrying osquery 5.24.1: owning a long build for one table, while Arch's package is flagged and a libalpm reader covers it.

About
: packages-set-up-the-distribution-way

Research
: packaging-the-distribution-way-2026-12-12


<a id="2026-12-12-ufs-step-2-by-osfact-carrying-out-declared-steps"></a>
### 2026-12-12-ufs-step-2-by-osfact-carrying-out-declared-steps

Brief
: walleye's UFS step 2 waits on osfact carrying out the device's declared install steps (lab-tools, rank 1); not a second install beside osfact, and not folded into #1329's package items

Project
: linux-phone-oco/docs

Date
: 2026-12-12

Decision
: lab-tools builds osfact-carries-out-declared-install-steps first (rank 1): osfact runs what device.toml declares - write to a place, activate a slot, start from the slot's boot, enter a root on a partition - under its lease. #1329's items (suite-put-installs-packages-only, health-device-package, host-system-files-as-a-package) and #1328's (host-user-units-read, host-leftovers) stay their own pieces, ranked after it.

Why
: UFS step 2 is the weakest link: walleye-ufs-on-the-base-stage-go and the kernel-ide items wait on it, and google-walleye-lab #1924 found osfact types the declared steps but never carries them out. It is the same principle as #1329 - what is declared is carried out by the tool that owns it, never by a hand script - but another layer: #1329 is how packages set themselves up inside a root (the package manager, suite put); this is how a root and a boot image reach a phone's partitions (osfact's plan). Different code (osfact plan vs lpoco lab suite put and lpoco layer), different proof (a dry-run plan vs a phone's installed packages), so one PR would hold two unrelated changes.

Rejected
: (b) a second install beside osfact in walleye's procedures/steps (Install, FlashBoot, mounting the partition over the ramdisk's telnet shell): builds beside the tool that owns installing and keeps the lease outside it - practice 13. Folding the osfact piece and #1329's package items into one piece: they share a principle, not code or proof. Ranking #1329's items first: no phone waits on them today.

About
: osfact-carries-out-declared-install-steps

Research
: packages-set-up-the-distribution-way


<a id="2026-12-12-a-start-is-a-declared-step-and-the-way-back-reaches-the-bootloader-first"></a>
### 2026-12-12-a-start-is-a-declared-step-and-the-way-back-reaches-the-bootloader-first

Brief
: osfact: the start from the slot written is a declared step; its root is the partition read-only under a tmpfs overlay; the way back reaches the bootloader by a lab's tool before any restart

Project
: linux-phone-oco/lab-tools

Date
: 2026-12-12

Decision
: A declaration says the start as its last [[install.step]] (start = "{other}", via fastboot), the root as [install.partition_root] and the way to the bootloader as [install.way_back.to_bootloader] (file, sha256, to, command). The plan keeps slot steps and RAM steps apart: a plan of slot steps has no boot-from-ram step. A way back after a start never restarts the device before the bootloader read back the slot it ran from; where the bootloader is not reached it stops and says the hand step.

Why
: walleye's answers (google-walleye-lab research step-2-slot-start-answers, #1928): a plain restart starts the slot written again, busybox reboot drops its argument, the ramdisk has no udev, the card takes nothing beyond the declared writes. A start changes what the device runs, so it is said as a step of its own (practice 8), in the order of the steps. The programmer review (lab-tools #799) added: the tool held to its sha256 before the first write, the lease kept until the device was told to leave its image.

Rejected
: [install.slot_start] as a table (walleye's proposal): it has no key of its own - the connection and the lease are already declared - and a table does not say where in the order the start comes. mount = ro and overlay = tmpfs as keys: one way is carried out, a key with one value says nothing. A chroot into the partition: no ssh, so no way for the tool; not needed by walleye. The tool as a separate [tool] table beside the command: file, sha256, to and command are one fact, and the command must run the file sent. Sending the tool through the ramdisk's shell too (nc receiver): left as a gap, not built - it needs a declared receiver and port, raised to orchestration. Ending the lease before the way back, as a RAM plan does: a lapse would restart into the slot written under the tool.

About
: osfact-boot-and-pack

Research
: step-2-slot-start-answers


<a id="2026-12-13-osfact-sends-switch-root-in-the-foreground"></a>
### 2026-12-13-osfact-sends-switch-root-in-the-foreground

Brief
: osfact sends 'switch_root PATH COMMAND' in the foreground with its words kept; a status the shell says ends the run there and the handed-over mark is taken back

Project
: linux-phone-oco/lab-tools

Date
: 2026-12-13

Decision
: The line that hands an image's place to a root is 'switch_root PATH COMMAND', in the foreground, for a root on a partition and a pushed root alike (osfact 0.41.2, lab-tools #807). A status other than 0 that the shell itself says ends the run at that line with the status and what it said; the root's sshd is not waited for; the handed-over mark is taken back, so the way back is the one from before the handover. A line whose answer is lost is still no failure (the sshd answering is the proof), and where the sshd then never answers the error says how the line's answer was lost. The chroot start keeps 'setsid ... > /dev/null 2>&1 &': its command is the root's init and does not end.

Why
: Started in the background the line always ended 0 and its words went to /dev/null: a switch_root that failed at once was known only after [install.root_connection] wait (60 s for walleye), and the way back went to the root's ssh first. On walleye's image in QEMU the foreground line ended 2 with its reason, and the good plan still handed over, 4 of 4 checks.

Rejected
: Keeping the background start and writing its status and words to files in the image, read by a second line: it needs a writable place every image has (a device value osfact does not know), a wait to poll, and two lines where one answers. Taking the mark back only for a status under 128: no image is known whose shell stays alive while a signal ends the line mid-handover; noted in the code as not known yet. Setting the mark only after the line answered: a line that hangs up to its 60 s would leave the lease's writes on a shell that may be gone.

About
: osfact-a-failing-switch-root-says-nothing

Research
: switch-root-on-walleye-s-image-background-and-foreground


<a id="2026-12-14-a-run-s-story-lives-in-docs-stories"></a>
### 2026-12-14-a-run-s-story-lives-in-docs-stories

Brief
: A run's story for a wide audience lives in docs/stories/ (one dated file per run, listed by its index), diagrams as Mermaid blocks drawn on GitHub's view; the Jekyll site shows them as code

Project
: linux-phone-oco/docs

Date
: 2026-12-14

Decision
: Stories of the runs go in docs/docs/stories/DATE-TITLE.md, a folder the Jekyll site serves, listed newest first by docs/stories/index.md and named in MAP.md's flow table. Every claim links by absolute https://github.com URL, so the same file reads as a public gist. Diagrams are Mermaid code blocks (a timeline, a flowchart at most), which GitHub draws in files and gists; the living version named at the top is the file's GitHub view. The site's own layout is not changed: it shows a Mermaid block as code.

Why
: The author, 2026-12-14 (google-walleye-lab turns 2026-12-14-004000 to -010000): a story in .md for a wide audience, 'somewhere like docs/progress_log_stories', also posted as a gist, and native Markdown diagrams. docs/docs is the site's source and already holds hand-written pages beside the rendered ones (picture.md); GitHub renders Mermaid natively, text selectable, light and dark.

Rejected
: A top-level progress_log_stories/: not served by the site and nobody links to it. Adding the story to docs/index.md: that page is written by tad render. SVG files with raw URLs: images to keep in step, text not selectable (the author's question). Adding Mermaid to the site's layout: a third-party script loaded from a CDN on every page, for two diagrams that GitHub already draws - not a small, clean change here.

About
: self-explaining-structure


<a id="2026-12-20-osfact-a-device-s-second-install-its-start-left"></a>
### 2026-12-20-osfact-a-device-s-second-install-its-start-left

Brief
: osfact: a device's second install - its start left to itself - is said on the start step (also_left_to_itself = true), and pack writes both plans

Project
: linux-phone-oco/lab-tools

Date
: 2026-12-20

Decision
: A start step that hands over may say also_left_to_itself = true. osfact pack then writes install-steps-left-to-itself.toml beside install-steps.toml: the same writes, activation and start, the start with hand_over = false, no lease, root connection, partition root or way to the bootloader, after stay. The key is a start's, reaches no plan and is refused beside hand_over = false; hand_over = false beside [install.partition_root] stays refused. --image does not reach the second plan.

Why
: google-walleye-lab research fallback-on-the-pin (#1973): one device.toml could pack only one start, so the slot fall-back's plan needed a second declaration or a program stripping tables. The second install differs from the first in nothing the device must say again - every difference follows from the start handing nothing over - so it is derived, and said where it varies: on the step, in the order of the steps (decision 2026-12-12-a-start-is-a-declared-step-and-the-way-back-reaches-the-bootloader-first). The item's proof asks a device.toml that declares both.

Rejected
: A pack option (--start left-to-itself): what a device can be made to do would then live in each caller's command line, not in device.toml, and a lab's check of its packed plans could not tell from the declaration that the plan is meant. Named installs ([install.NAME] each with its own step list): a second copy of the writes and the activation that can drift; no device needs steps that differ. A table [install.left_to_itself]: it has no key of its own and does not say where in the order it applies.

About
: osfact-boot-and-pack


<a id="2026-12-20-osfact-the-tool-that-reaches-the-bootloader-may"></a>
### 2026-12-20-osfact-the-tool-that-reaches-the-bootloader-may

Brief
: osfact: the tool that reaches the bootloader may declare a receiver (port, receive) and then goes through the started image's own shell, as a push does

Project
: linux-phone-oco/lab-tools

Date
: 2026-12-20

Decision
: [install.way_back.to_bootloader] gains port and receive, both or neither, in the form an [install.root] push declares them. Where the root has not taken over the tool is sent through the image's own shell: receiver started, file sent to its port, sha256 read back and held to the declared one, chmod, the command run, the bootloader waited for, the slot set back. After a handover the root's ssh is tried first and the image's shell second, only where the first ended before the command ran; an error then names both. With a receiver the table needs no [install.partition_root]. Without one the behaviour is as before: the hand step.

Why
: Decision 2026-12-12-a-start-is-a-declared-step-and-the-way-back-reaches-the-bootloader-first left this as a gap needing a declared receiver and port; orchestration ranked the item (osfact-way-back-from-the-image-shell, rank 5). A partition not named or a mount that fails ended in the hand step with a phone on the slot just written. The push's receiver steps already existed (install.rs push) and are lifted into one install::Receiver both use. Proof on the stand-in phone only, from walleye's device.toml fixture through pack: osfact/tests/install_slot_start.rs a_mount_the_image_refuses_ends_in_the_bootloader_by_the_tool_sent_through_the_images_shell, seen failing first.

Rejected
: The tool sent as text over the telnet shell (printf or base64 lines): a second way to put a file on a device beside the push's, slow, and one command at a time with an end mark. A table of its own for the receiver ([install.way_back.receiver]): port and receive are part of the one fact of the tool, as file, sha256, to and command are. A wait key for the send: the tool is small, the fixed 60 s of the ssh way is kept. Sending the tool again after its command ran and the bootloader did not answer: the device may be on its way down.

About
: osfact-boot-and-pack


<a id="2026-12-20-osfact-the-started-image-says-the-slot-it"></a>
### 2026-12-20-osfact-the-started-image-says-the-slot-it

Brief
: osfact: the started image says the slot it started from by a declared line ([install.connection] started_slot), checked before the root is entered

Project
: linux-phone-oco/lab-tools

Date
: 2026-12-20

Decision
: [install.connection] started_slot is one shell line the started image's own shell runs once it answers; it prints the slot the image started from as a suffix (_a or _b), read by the reader Android's suffix has. Another slot than the one written and activated, an answer that names none, or a line that fails ends the run before anything of the root's entry is sent, and the way back is taken. Not declared, nothing is asked and the dry run says the image's slot is not known. The key belongs to a start that hands the device over: refused in a plan without a start, with hand_over = false, and in a RAM plan (pack leaves it out of those).

Why
: Item osfact-image-proves-its-started-slot (seen in lab-tools #799): the bootloader's slot is read before the start, but nothing from the image said which slot booted, so a bootloader that fell back would have the root on the partition written entered under the old slot's image. How an image says its slot is a device's fact, so it is a declared line, not a name in osfact's source. Proof on the stand-in phone only, from walleye's device.toml fixture through pack: osfact/tests/install_slot_start.rs an_image_that_started_the_slot_it_was_on_before_is_not_entered_and_the_way_back_is_taken, seen failing first.

Rejected
: Reading /proc/cmdline for androidboot.slot_suffix inside osfact: a device's name for its fact in the shared tool's source. A key of [install.partition_root]: a plan without a root starts a slot too, and the connection is the image's own shell. Accepting a bare a or b: one reader for one form, Android's. Typing the image's answer in the test: the fixture is the captured /proc/cmdline of google-walleye-lab procedures/steps/fixtures/rootfs-boots-run3-read.txt, a RAM boot whose slot the procedure set itself - what a slot-started image's command line says is not known yet.

About
: osfact-boot-and-pack


<a id="2026-12-20-an-image-declares-its-root-s-sum-images-name"></a>
### 2026-12-20-an-image-declares-its-root-s-sum-images-name

Brief
: An image declares its root's sum: [images.NAME] root_sha256 is the sha256 of the rootfs.img osfact packs, and pack refuses a root that differs

Project
: linux-phone-oco/lab-tools

Date
: 2026-12-20

Decision
: [images.NAME] root_sha256 is the sha256 of OUT/rootfs.img, the raw ext4 image a [[install.step]] write = "rootfs" puts on its partition (not compressed, not Android's sparse format; not root.tar.gz, not the boot image). lpoco-manifest reads it with osfact's one type (Sha256Word, 64 lowercase hex, checked when read); osfact's declaration reads that one key of [images] and leaves the rest to the manifest. osfact pack now --image NAME says the declared sum before it builds and, once the root is built, refuses one whose sum differs: the error names the image and both sums, the root is removed, no plan is written. Not declared, pack says the root's sum is not declared and goes on as before.

Why
: Gap raised by walleye's builder (google-walleye-lab #1938, research step-2-plan-packed): the manifest had no key for a root's sum, so walleye's step 2 root 8b06d486 stood in a lab file (tests/host/proven-images.toml steps_rootfs_sha256), tied to the lab's own word. lpoco-manifest depends on osfact, not the reverse, so the type lives in osfact and the manifest uses it: one declaration, one error text. Walleye's device.toml of 2026-12-20 reads with this build (osfact check --device: ok). Proofs seen failing first: manifest/tests/image_root_sum.rs, osfact/tests/pack_root_sum.rs, every expected sum computed by the test.

Rejected
: A second type for the key in the manifest: two that can drift. osfact reading the whole [images] table strictly: it is the lab's, and the manifest already refuses its unknown keys. Holding the sum of root.tar.gz: the RAM push's file, not what a slot step writes. Keeping a root of another sum in OUT with a warning: an OUT that looks like the image's pack.

About
: osfact-boot-and-pack


<a id="2026-12-22-surya-debian-first-a-clean-replacement"></a>
### 2026-12-22-surya-debian-first-a-clean-replacement

Brief
: surya moves to a bare Debian trixie made by osfact, as its only system: Debian first here, no system beside the old one, no shell, nothing of Nura

Project
: linux-phone-oco/docs

Date
: 2026-12-22

Decision
: surya (POCO X3 NFC) moves to a bare Debian trixie root (systemd), packed by osfact from surya's declaration and base-neutral parts, as its only system. Debian is surya's first base; walleye's order stands (Alpine first until its Debian root reports no worse). It is a clean replacement: no boot menu, no second entry, no system kept beside it. Sxmo, Phosh, Plasma, and every Nura and postmarketOS piece are out from the start; what they gave silently is named and replaced (research surya-on-debian, its tables).
Carried: the kernel changes as topics, first on the same sources (29d92793b, reproduced), then moved to a supported line as a step of its own; the firmware as a local package that is never published; the sound profile, the call uplink, the patched sensor daemon, the way-back settings; Debian's own packages wherever they exist, three of them from testing by name (tqftpserv, iio-sensor-proxy, libssc2).
Boot: an Android boot image as walleye's; U-Boot, systemd-boot and the EFI partition go. osfact's EFI disk-image format is a fallback only.
Order: the way back copied and checked first; the Debian root started in a virtual machine; what only the phone holds read off; the first boot attended and from memory, the small image alone before the root; parts one at a time until run 20261119-174310 is met; then the wipe, on the author's go. While the new system runs from memory the old one is still on the storage only because nothing has been written yet; it is not kept to choose from. If the bootloader refuses a start from memory, the wipe comes first and the reflash is the way back.
Ends 2026-11-19-base-distro (stay on Nura, Mobian the fallback) and, in 2026-11-24-plain-alpine-not-nura, the sentence that surya stays on its Nura image while paused. The lane stays paused until the author resumes it.

Why
: The author, 2026-12-22 (turn 2026-12-22-234219): "no beside the old system, we only convey our work on the sound the proper topic way and so on, and we ditch the rest" and "i think its a natural opportunity to advance debian direction with surya, in proper ways that we have discovered working with walleye, what do you think ?". The comparison he asked for (research surya-on-debian) found nothing real against it: surya's services are systemd units already; Debian packages q6voiced, bootmac and the SIM set-up, which Alpine without Nura does not; the three packages too old in trixie are in testing with dependencies trixie meets; pulpoff's camera and GPS work runs on Debian. The boot needs no new format, so Debian's first root and surya's direct boot can each be shown alone before they meet.

Rejected
: The new system beside the old one (the estimate's step 7): refused by the author; two systems on one phone also keep the old one's pieces alive. Alpine first on surya (the estimate's pick, for one system on both phones): its services would be rewritten for OpenRC and q6voiced, bootmac and the SIM set-up packaged by us, and Debian would stay unproven on both phones. Staying on Nura: the author's word, and its rules forbid giving our work back. Mobian or another phone distribution as the base: it brings shells and settings of its own; its packages in Debian's archive are used directly. Debian testing as the base: a moving base under a phone whose failures must be told apart; three pinned packages cost less. Extracting the firmware on the phone with droid-juicer from the first boot: one more unproven thing at that boot; it is the later source. A new kernel line together with the new system (6.18, 7.2.15): two suspects for every fault, and the recorded run was made with today's sources. Wiping before the baseline is met: gains nothing once the phone starts from memory, and each bad try would cost a reflash.

About
: base-distro

Research
: surya-on-debian

Supersedes
: 2026-11-19-base-distro

Amends
: 2026-11-19-base-distro-any-arm-base

Scope
: surya (surya-lab) and lab-tools' osfact, parts and health suite; walleye's order of distributions is not changed

Tracked by
: surya-moves-to-debian


<a id="2026-12-22-walleye-osfact-pin-held-for-the-redesign"></a>
### 2026-12-22-walleye-osfact-pin-held-for-the-redesign

Brief
: Walleye's osfact pin is held off rhizoid while osfact is redesigned: the edge leaves the graph, kept as a comment, and osfact is listed unpinned until the Top's word

Project
: linux-phone-oco/docs

Date
: 2026-12-22

Decision
: rhizoid.graph.toml loses its osfact [[tool]] edge to google-walleye-lab (kept whole in a comment to restore) and lists osfact in unpinned with the reason; walleye stays on osfact 0.46.0 whatever osfact releases. While the redesign runs, osfact and the crates its design touches (manifest, layer, bringup, attended where the design moves a piece) are claimed for b-ot-rttc; nobody else takes them.

Why
: The Top's word 2026-12-22: walleye resumes on its present pins, and no bump of osfact reaches it from the redesign until the Top says so; the rhizoid-bump timer would move the pin by itself on each osfact release.

Rejected
: Holding osfact's releases instead (release PRs not landed): it holds every lab-tools crate's release with it, and one landed by mistake moves the pin. Pausing rhizoid-bump.timer: it holds every other pin of every lab too, and it is the lab machine's.

About
: base-graph


<a id="2026-12-23-osfact-makes-images-image-install-installs-them"></a>
### 2026-12-23-osfact-makes-images-image-install-installs-them

Brief
: osfact only makes an image's files and lists them in image-set.json; a second tool, image-install, puts them on a device, starts it and owns the way back

Project
: linux-phone-oco/lab-tools

Date
: 2026-12-23

Decision
: 1. osfact makes an image's files from a device, a distribution and parts. It knows no fastboot, adb, ssh, slot or lease, and writes no plan.
2. image-install (the name is a proposal) puts an image on a device, starts it and brings it back. It is a crate and a command of its own in lab-tools. Whatever changes a phone's state owns bringing it back, so writing and starting stay one tool, with each concern a module behind a port.
3. Between them is image-set.json, a versioned file with a schema: each file's name, filename, format, size and sha256, and what device it is for. Its types are a small crate with no behaviour. install.toml, install-steps.toml and [install] keep their form.
4. osfact's stages stay modules of one crate, each usable alone by a command. A stage becomes a crate when a user outside osfact needs it alone: first the boot image, for lpoco-bringup.
5. A test, and then the compiler, holds that the maker names nothing of the installer.
6. walleye stays on osfact 0.46.0. lpoco goes on reading its present device.toml.
The landings and their order are in the page of the research. Amends 2026-11-27-osfact-own-rust-in-lab-tools: its point 1, the one install command and install.toml written by osfact.

Why
: The author, turn 2026-12-22-234715: "first of all osfact concern is to make an image, and another aspect of it/a crate or something writes images on phones/devices". Turn 2026-12-22-235417: "osfact is not a monolyth its just a bundle of interworkable tools, with proper separation of concerns, contracts at seams, formats". Canon: separation-of-concerns, hexagonal, every-layer-is-a-top, ask-the-owner-in-a-declared-shape, enforce-boundaries. One owner of the phone's state: a failed write today restarts the phone and confirms it is back (install.rs slot_way_back), and a cut there would lose it.

Rejected
: A writer and a starter as two tools (the first draft, and the Top's first picture): the way back would have no owner, and rules between write, activation and root entry would become claims in a file that can be old or of another phone. A disk writer leaves as a tool when somebody writes a card.
Only moving the device writer out while osfact still makes the plans: the maker would have to know every way a device can be started.
Every stage of osfact its own crate now: seven releases for one user.
Tools that call each other's libraries: then none can be replaced or used alone.
RAUC, systemd-sysupdate or SWUpdate whole: each brings a writer shown on none of our phones; RAUC's words are taken.

About
: our-tools-refactor-to-the-canon

Research
: osfact-as-tools-that-work-together

Amends
: 2026-11-27-osfact-own-rust-in-lab-tools

Tracked by
: image-install-is-a-tool


<a id="2026-12-23-a-tool-needs-no-bundle"></a>
### 2026-12-23-a-tool-needs-no-bundle

Brief
: In lab-tools a tool does one job, reads and writes declared formats and needs no bundle; a bundle may depend on tools; two tools share a format, never code

Project
: linux-phone-oco/lab-tools

Date
: 2026-12-23

Decision
: For osfact and lab-tools: a tool does one job, reads and writes declared formats, and needs no bundle. A bundle may depend on tools. Two tools share a format, never each other's code. The test is to take the bundle away: every tool in it still builds, runs and passes its tests. A bundle is what puts several tools into someone's hands together and adds no job of its own; a repository is neither.
The page tools-and-bundles.md has the drawing and the cases where the rule bends (a format's own crate, a shared adapter, one file with several owners, a shared version, a front door, a tool that runs another by its command, data that names a tool). One case is against it today: lpoco-lab is built with ideal-agent's shell reader.
Other projects' tools are not bound by this; where the general rule lives is the Top's to say once they are drawn.

Why
: The author, turn 2026-12-22-235739: "how each tool can stay small and independent of a bundle, bundle may depend on a tool but a tool isnt". The steward's picture (lab-tools-as-it-is.md) shows where the code meets it and where it does not. Nobody was found to say it in these words; Martin's package principles and Debian's metapackages are the nearest.

Rejected
: "Names no bundle" as the wording: a tool's name (lpoco-NAME) and a distribution's package list would break it without any need between them.
No shared code at all between tools: two Rust programs would type one format twice (dry).
The rule for every tool of ours now: land, tad, ikb, rhizoid and the rest have other owners and are not drawn yet.

About
: tools-and-bundles-picture

Research
: osfact-as-tools-that-work-together


<a id="2026-12-23-a-tool-may-stand-on-one-beneath"></a>
### 2026-12-23-a-tool-may-stand-on-one-beneath

Brief
: The rule's home is the software canon (a-tool-needs-no-bundle); a tool may stand on a library or tool beneath it, by what that one offers and releases

Project
: linux-phone-oco/lab-tools

Date
: 2026-12-23

Decision
: The rule of 2026-12-23-a-tool-needs-no-bundle is the software canon's principle a-tool-needs-no-bundle; docs applies it to lab-tools and does not restate it. Its words 'two tools share a format, never each other's code' become: a tool may stand on a library or a tool beneath it, through what that one offers and releases; two tools side by side share a format, not each other's insides. The rest of that decision stands, osfact's cut with it.

Why
: Tested on all our tools: nearly all are built with argenv, tad and rhizoid also with schema-from-types, and ikb with tad, and those are right. No canon principle said the rule in other words, and it binds all our code (the Top's pick in the brief).

Rejected
: docs or ideal-agent as the home: they apply it or point at it. Keeping the first words with argenv as an exception: the exception would be nearly every tool. Extending separation-of-concerns: the bundle would be lost in one general line.

About
: tools-and-bundles-picture

Research
: all-tools-as-they-are

Amends
: 2026-12-23-a-tool-needs-no-bundle


<a id="2026-12-23-kept-packages-become-a-repository-when-used"></a>
### 2026-12-23-kept-packages-become-a-repository-when-used

Brief
: A pack keeps signed package files and no index; they become a package repository when used, privately for one pack or served by the conveyor; Debian's snapshot is already that

Project
: linux-phone-oco/lab-tools

Date
: 2026-12-23

Decision
: What a pack keeps is the package files as their archive signed them, with their SHA256SUMS, and no index. An index is made from them when they are used, so there is one way to install: from a package repository.
- In the lab: a private folder. osfact makes a repository of it for the one pack, with a key that ends with the pack.
- Served, when someone else needs it: the same files go through the conveyor's alpine lane, which already keeps every released version of our own packages and signs the index with our key. osfact then reads it as any other [[repository]], with --pins and nothing more.
- Debian: snapshot.debian.org is that archive already, with Debian's own signed indexes for any date. The deb adapter pins a root by the date it was packed at, and keeps no files.
Serving other people's packages waits until someone outside the lab needs them.

Why
: The author, 2026-12-23: "we already have a concept of making a repo like arch-repo, and packaging and serving with such repo, does it makes sense to do something similar for this ?" It does: apk installs well only from a repository. Measured by landing 1a's builder: files named on apk's command line give another root (packages in another order, noarch kept as noarch), a repository made of them gives the same bytes.
An index is derived from the files, so a kept one is a second copy that can drift, and it would need a lasting signing key on the lab machine. Alpine's signature stays inside each package either way.
Serving binaries under the GPL asks us to offer their source for as long as we serve them; use inside the lab does not count as passing on (GNU's GPL FAQ, read through a summary, not word for word).

Rejected
: Serving Alpine's packages from our repository now: a duty to offer sources, for one user, the lab.
Keeping the archive's own signed index with the files: exact for a root packed from now on, but an already proven root's index is gone, so a second way would be needed for it.
A signed index in the lab's folder: a lasting key on the lab machine to look after, for nothing the one-pack key does not do.
Keeping .deb files as well: Debian already keeps every version by date.

About
: osfact-keeps-a-root-s-pinned-apks


<a id="2026-12-23-the-deb-adapter-brings-its-own-debian"></a>
### 2026-12-23-the-deb-adapter-brings-its-own-debian

Brief
: osfact's deb adapter runs a pinned mmdebstrap in a small pinned Debian it unpacks and enters itself: no docker, no root install, the same on CI

Project
: linux-phone-oco/lab-tools

Date
: 2026-12-23

Decision
: The deb adapter builds a root with a small Debian of its own: the official trixie-slim base, pinned by sha256, with mmdebstrap and what it needs added from snapshot.debian.org, each pinned by sha256. osfact unpacks it and runs mmdebstrap in it, in the user namespace it already makes for every root. The host needs user namespaces, and no docker, no root install, no apt.
The root's packages come from snapshot.debian.org at one date, which the root says and a later pack is given. Packages wanted from testing are named: testing is a second source of the same date with everything in it forbidden but those names, so a dependency only testing can meet stops the build.
Chosen from documentation; a trial on the lab machine comes before the code is landed.

Why
: The lab machine cannot build a Debian root: mmdebstrap is not in Arch's repositories, and CI takes it from the runner unpinned. mmdebstrap is a Perl script that needs apt, dpkg, full perl and python3, so it comes with a Debian or not at all; its own source documents --mode=root under unshare --map-auto, which is what osfact does. A pinned folder also pins apt and dpkg, the gap landing 1a's proof showed for apk's tools.

Rejected
: A docker container pinned by digest (the Top's first pick): its default seccomp blocks the mounts mmdebstrap wants, and then some packages' scripts may fail; lifting it needs extra rights; the docker group is as good as root; osfact would stop where there is no docker.
An mmdebstrap package in grenudi/arch-repository: a root install on every machine, Arch only, and neither apt nor the Debian around it pinned.
mmdebstrap alone by checksum: it needs the rest, and ends as this folder.
repro-env: the same idea with a lockfile, but it needs podman; its lockfile is the model.

About
: osfact-keeps-a-root-s-pinned-apks


<a id="2026-12-23-surya-four-packages-from-testing"></a>
### 2026-12-23-surya-four-packages-from-testing

Brief
: Amends surya-debian-first: four packages by name from testing (forky), not three: rmtfs 1.3-1 joins tqftpserv, iio-sensor-proxy and libssc2

Project
: linux-phone-oco/docs

Date
: 2026-12-23

Decision
: In 2026-12-22-surya-debian-first-a-clean-replacement, 'three of them from testing by name' reads: four of them, tqftpserv, rmtfs, iio-sensor-proxy and libssc2, from the suite named forky. The rest of that decision stands.

Why
: The kept image and walleye's modem image both run rmtfs 1.3; trixie's 1.1-4 has run on neither phone, and the plan's word that it fits rested on no run. A modem fault on Debian is then not also a change of version. trixie meets its dependencies: surya-lab's debian/check.sh installs all four in an arm64 root, and osfact's builder had apt resolve them at snapshot 20261218T000000Z, 125 packages, only these four from testing. The suite by its name, because 'testing' becomes the release after forky one day and the four would move with it.

Rejected
: 1.1-4 because it is stable's: nobody has seen it serve this modem. All modem packages from testing: nothing shows qrtr-tools 1.1 to be a problem. Editing the first decision: a decision is amended, not edited.

About
: xiaomi-surya

Research
: surya-on-debian

Amends
: 2026-12-22-surya-debian-first-a-clean-replacement


<a id="2026-12-23-surya-refusal-writes-boot-only"></a>
### 2026-12-23-surya-refusal-writes-boot-only

Brief
: Amends surya-debian-first: if the bootloader refuses a start from memory, only boot is written, on the author's go; the wipe stays last. No separate start of the kept image

Project
: linux-phone-oco/docs

Date
: 2026-12-23

Decision
: In 2026-12-22-surya-debian-first-a-clean-replacement, 'If the bootloader refuses a start from memory, the wipe comes first and the reflash is the way back' no longer holds: the small image is written to boot alone, userdata keeps the old system, and writing U-Boot back to boot brings it back. The reading off is done; the kept U-Boot image is not started from memory on its own. The rest stands. Whole, with how a start comes back: surya-lab's decision 2026-12-23-surya-first-start-comes-back.

Why
: Writing boot can be undone from the kept U-Boot image and answers the same question as the wipe would. The author, 2026-12-23, on the separate start: do we really need it, given walleye's safe restarts (his turn is in surya-lab's base).

Rejected
: The wipe first, as before: it gives up the old system to learn whether Linux starts. Starting the kept image anyway: it equals the stored one, so its yes proves little.

About
: xiaomi-surya

Research
: surya-on-debian

Amends
: 2026-12-22-surya-debian-first-a-clean-replacement


<a id="2026-12-23-a-debian-root-keeps-its-files-too"></a>
### 2026-12-23-a-debian-root-keeps-its-files-too

Brief
: Amends kept-packages-become-a-repository-when-used: a Debian pack keeps its .debs, signed indexes and tool folder too; the date still pins it

Project
: linux-phone-oco/lab-tools

Date
: 2026-12-23

Decision
: In 2026-12-23-kept-packages-become-a-repository-when-used, the point on Debian reads: a pack of a Debian root keeps its files too, as every pack does. Kept are the .deb files, the signed indexes apt resolved them from, and the tool folder with its list; a later pack makes the root again from them with no network. The date still pins the root, and snapshot.debian.org stays the place its files come from when there is no kept folder. The rest of that decision stands.

Why
: The author, 2026-12-23, on Alpine's files that disappear and on saving walleye's: "Yes, save them". A date alone pins a root only while one server of others answers, and that server is known to slow those who ask much. The kept files cost little (109 packages in the shipped set) and were shown to work: made again from them with the server stopped, the root had the same bytes. Debian's signed indexes can be kept as they are, so no key of ours is needed, unlike apk's.

Rejected
: Keeping no files for Debian (the decision as it stood): one server's answer between a proven root and its repeat. Keeping the files without the indexes: then an index of ours would have to be made and signed, as for apk.

About
: osfact-deb-pack-installs-pinned-versions


<a id="2026-12-23-a-part-says-what-stays-off"></a>
### 2026-12-23-a-part-says-what-stays-off

Brief
: A part's services_off keeps a service a package brings off (systemd: masked; OpenRC: in no runlevel); an unwanted file is replaced by a part's own

Project
: linux-phone-oco/lab-tools

Date
: 2026-12-23

Decision
: What a package brings and must not act is said by a part. A service: services_off = ["NAME"], a neutral name; the init's adapter keeps it off when the root is built, after everything that switches services on. On systemd the unit is masked. On OpenRC it is taken out of every runlevel, and a service that needs it still starts it. A name no package brings stops the build, a name that is only another name of a unit is refused, and a service both on and off is refused when composing. osfact verify asks for each one.
A file a package brings needs no new word: a part's [[file]] at the same path takes its place. For a script that run-parts runs, such as /etc/kernel/postinst.d/zz-qcom-bootimg, a file with the default mode 0644 is not run.

Why
: Surya needs qcom-phone-utils for three services, and it brings qbootctl, which marks an A/B slot the phone does not have, and a hook that writes boot images. A part could only add. Shown on captured roots of both inits, where a service that was on was found to be off afterwards; systemctl says "masked". The file's way was in osfact already (a file a package shipped is replaced); run-parts running executables only is run-parts(8).

Rejected
: A "disable" line in the image's preset: it undoes the unit's own links only, so a unit that another one wants would still start, and one without an [Install] section could not be named at all. Leaving the package out: its other three services are wanted. A word of its own for files: [[file]] does it.

About
: osfact-a-part-says-what-stays-off


<a id="2026-12-23-image-set-types-are-a-module-until-image-install"></a>
### 2026-12-23-image-set-types-are-a-module-until-image-install

Brief
: Amends osfact-makes-images: image-set.json's types stay a module of osfact until image-install needs them; a new key is a new version

Project
: linux-phone-oco/lab-tools

Date
: 2026-12-23

Decision
: In 2026-12-23-osfact-makes-images-image-install-installs-them, the types of image-set.json are a module of osfact (image_set) until image-install exists, and become the small crate then, in landing 4. A set lists what its own run made: a whole pack, the root alone or the boot image alone. A reader refuses a key it does not know, so a new key, such as a disk image's sector_size, is a new version of the format. The set names its schema at the release that wrote it.

Why
: A crate has a release, a tag and a changelog of its own, and nobody but osfact uses these types before image-install does (yagni). The module names nothing of osfact but the digest's word, so the cut later is a move.

Rejected
: The crate now: a release of its own with one user. An open format, where a reader passes over a key it does not know: a writer of phones would then skip what it was told.

About
: osfact-writes-its-image-set


<a id="2026-12-23-a-part-says-an-address-the-distribution-who-sets-it"></a>
### 2026-12-23-a-part-says-an-address-the-distribution-who-sets-it

Brief
: A part says an interface's address, the distribution names the program that sets it (ifupdown, networkd), an adapter writes its file; an unread file is refused

Project
: linux-phone-oco/lab-tools

Date
: 2026-12-23

Decision
: A part says an interface's address as a fact: [[network]] interface = "usb0", address = "172.16.43.1/24". The distribution's data names the program that sets it: [distro] network = "ifupdown" (Alpine) or "networkd" (Debian). An adapter in osfact for each (src/netsys.rs) writes that program's file and sees to its service: ifupdown's is one the distribution must run already, networkd is switched on, and the wait-online unit it brings is kept off.
A part that places a file only another distribution's program reads is refused by name. A distribution that names no program is judged on nothing, and refuses a part that says an address. One fixed IPv4 address an interface is all it says so far.

Why
: walleye's lab/usb-access places etc/network/interfaces; in a Debian root nothing reads it and nothing said so (google-walleye-lab research usb0-reader-on-debian), and surya needs the same address. It is how osfact already treats services: the part says what, the distribution how, an adapter writes it. networkd is part of Debian's systemd package (257.13-1~deb13u1), so no package is added, and Alpine's file comes out byte for byte the one its proven root holds. The Top, 2026-12-23: "Go that way."
The wait-online unit: networkd's unit names it in Also=, it waits two minutes for a link that must be online and then fails, and none of these must be.

Rejected
: Both programs' files in the part, side by side: osfact refuses networkd's on Alpine, where nothing reads it, and loosening that check would let unread files through in silence. ifupdown added to Debian's distribution file: one more package, not what a systemd distribution uses. The part naming a package ifupdown: it would add a package to the proven Alpine root, whose list is pinned.

About
: osfact-file-names-its-reader


<a id="2026-12-23-the-distribution-names-who-makes-first-boot-files"></a>
### 2026-12-23-the-distribution-names-who-makes-first-boot-files

Brief
: A Debian root makes its ssh host keys at its first start: the distribution names the service, systemd's adapter has it run where none of the files is there

Project
: linux-phone-oco/lab-tools

Date
: 2026-12-23

Decision
: A distribution names the service that makes the files its roots are packed without: [distro] made_at_first_boot_by = "sshd-keygen", beside made_at_first_boot. systemd's adapter writes a drop-in that takes the unit's own conditions back and has it run at a boot that finds none of those files. OpenRC's scripts ask by themselves and get nothing.

Why
: Seen in the first start of a Debian root (research debian-root-first-start-in-a-virtual-machine): ssh failed for want of a key. The root is packed without keys, the unit waits for a first boot, and the empty machine id we leave is none (machine-id(5)). None of the files, not any of them: a key type someone deletes on purpose stays deleted.

Rejected
: A machine id of "uninitialized", which makes the start a first boot: systemd then applies every preset to every unit, Debian's default being on, and runs its first-boot wizard; decision 2026-12-03-osfact-switches-its-composed-units-on-at-build left that way on purpose. Keys made at the build: the same keys on every phone. A service of our own: Debian has one.

About
: osfact-debian-root-starts-in-a-virtual-machine

Research
: debian-root-first-start-in-a-virtual-machine


<a id="2026-12-23-a-package-file-of-the-lab-is-said-in-device-toml"></a>
### 2026-12-23-a-package-file-of-the-lab-is-said-in-device-toml

Brief
: A package that is only a file in the lab: device.toml gives file and sha256, no source of the root names it, and an image holding one that may not be shared says so

Project
: linux-phone-oco/lab-tools

Date
: 2026-12-23

Decision
: A package that is only a file on the lab machine goes into a root like this:
- A part names the package, as any other. The device's device.toml says which file it is: a folder of the lab (dir, a link kept out of git, as [images] has it), the file's name and its sha256. No path of the machine's home stands in it. Not given on the command line: the pack then says itself what it was made of.
- osfact installs it with the others, keeps it in OUT/kept with them, and names it in no source of the root. No source list of a packed root names 127.0.0.1 or a file: path; a test holds that.
- Whether it may be passed on is said per package. Nothing said means not said, and counts as may not. An image takes "may not" over from any package that has it, in image-set.json and in the root itself, and whatever publishes an image refuses it on that word.
- Where the file is not there, as on CI, the pack is refused naming the package; never a root silently without it. A root for CI is a composition without the part that names it.
- The root says the package's name and version in its packages file like all others, and the sum of a package given as a file.
The names of the keys are the builder's to choose. deb first.

Why
: Surya needs two such packages: firmware-xiaomi-surya, which no licence lets anyone pass on, and hexagonrpcd-sns, free software whose publishing is undecided. The virtual start of 2026-12-23 got them in through a throwaway repository, and the packed root then named an address no phone can reach (research surya-whole-debian-root-starts-in-a-virtual-machine). Settled with surya's lane coordinator the same day: the place in device.toml, the word per package, and the refusal are its conditions.

Rejected
: The files on the command line: the same device.toml would then give two roots. A private repository served in the lab: a server and a key to look after, and its address in every root. The word for a whole lab or image, said by hand: forgotten once, it lets the firmware out. A root made without the package where the file is missing: it looks whole and is not.

About
: osfact-takes-a-package-the-lab-keeps-to-itself

Research
: surya-whole-debian-root-starts-in-a-virtual-machine


<a id="2026-12-23-walleye-lpoco-edges-held-before-landing-4"></a>
### 2026-12-23-walleye-lpoco-edges-held-before-landing-4

Brief
: Walleye's lpoco-bringup and lpoco-lab edges are held with osfact's before osfact's landing 4, so its release flows and reaches walleye only on purpose

Project
: linux-phone-oco/docs

Date
: 2026-12-23

Decision
: rhizoid.graph.toml loses its lpoco-bringup and lpoco-lab [[tool]] edges to google-walleye-lab (each kept whole in a comment to restore) and lists both in unpinned with the reason, until the Top's word; the release after landing 4 (image-install-is-a-tool, where osfact install moves out) then goes out as usual, landed by lpoco-host-releases.timer, and surya takes it on purpose by its own pins.

Why
: The Top's aim is that landing 4 reach walleye only by his word. Holding its release PR cannot hold: lpoco-host-releases.timer lands every declared repository's waiting release PR within five minutes (it landed lab-tools #861 and #864).

Rejected
: Holding the release PR (the host timer lands it anyway); keeping lab-tools out of lpoco-host-releases for the window (holds every other lab-tools release with it, and the timer is the lab machine's).

About
: base-graph


<a id="2026-12-23-image-install-run-reads-each-image-first"></a>
### 2026-12-23-image-install-run-reads-each-image-first

Brief
: image-install run reads each image of a plan and refuses one that is not the file the plan names, before it touches the device

Project
: linux-phone-oco/lab-tools

Date
: 2026-12-23

Decision
: image-install run now, after the dry run's return and before the device is opened, holds every image file of the plan to the sha256 the plan names, as image-install check --plan does.

Why
: osfact's pack wrote the images and their plans in one run, so a plan could not fall behind them by a re-pack. Planning is now a second command, so a re-pack without it leaves a plan naming earlier files; a push and a slot write read their sums back and refuse, but the boot from RAM reads nothing back and would start an image the plan does not name. Found by a fresh review of the landing.

Rejected
: Behaviour exactly as before and a warning in the README: leaves the RAM boot open to a stale plan. osfact removing earlier plans when it packs: the maker would have to know the installer's files, the dependency the cut removes. A set sum recorded in each plan: a new plan format, against 'the plan files are unchanged'.

About
: image-install-is-a-tool


<a id="2026-12-23-with-no-declaration-the-parts-are-not-measured"></a>
### 2026-12-23-with-no-declaration-the-parts-are-not-measured

Brief
: lpoco-health on a machine with no health.env says each part not measured and names that once; with a health.env nothing changes

Project
: linux-phone-oco/lab-tools

Date
: 2026-12-23

Decision
: A condition of the suite, no-declaration (health/suite/conditions/05-declaration.sh), holds when /etc/lpoco-health/health.env is not there. Every check that can fail for a part that is not there, and the two keep-awake checks, asks it first (skip_on, as for no-sim): a skip a part, and the verdict names the condition once. With a health.env every check answers as before.

Why
: Only health.env says what a machine has; with none every part check ran as if it had every part: 19 fails of 36 answers in a virtual machine (research debian-root-first-start-in-a-virtual-machine). The author wants the check in both Debian roots from the start, and a check that cries wolf gets ignored. The suite already had the mechanism (conditions, skip_on), and both package forms ship the conditions folder whole. Keep-awake is asked too: with no declaration nothing says the machine is a phone the lab keeps.

Rejected
: Expecting only what the declaration names present: walleye's health.env names nothing present, so its report would change unasked. Telling a virtual machine or a wrong device apart by its hardware: a guess, and a real phone with a dead part would look like one.

About
: lpoco-health-says-skip-for-hardware-a-machine-has-not


<a id="2026-12-23-systemd-names-the-carrier-unit-a-unit-left-off-stops-the-build"></a>
### 2026-12-23-systemd-names-the-carrier-unit-a-unit-left-off-stops-the-build

Brief
: On systemd a distribution names the unit that carries a service (a timer, socket or path) in [names.services]; a unit read back as not enabled stops the build

Project
: linux-phone-oco/lab-tools

Date
: 2026-12-23

Decision
: A part names a service neutrally, once for every init. Where on systemd a timer, socket or path carries it, the distribution's [names.services] gives that unit (Debian: lpoco-health = lpoco-health.timer) and osfact's systemd adapter keeps a name ending in .timer, .socket or .path as it is and appends .service to any other, in every place that names a unit (preset, mask, drop-in). A name ending in .service is refused at compose. After the build switches units on, what systemctl is-enabled printed is judged by the rule verify --root uses, and the pack stops naming the unit, its state and the way on.

Why
: lpoco-health.service has no [Install]; its timer has. systemctl preset and is-enabled both end 0 over it (static), so a root packed with the health check never run, and only verify --root said so (surya's Debian root, 2026-12-23, systemd 262). The osfact redesign's builder, who owns these files, set the design in four points; CI's real Debian build passed with it.

Rejected
: Reading [Install] from unit files ourselves: compose reads no package's content, and systemd already says the state. Guessing the timer from the root. A key in the part for each init: the part would stop being one declaration for OpenRC and systemd. Saying it at compose, as the item first asked: not possible there.

About
: osfact-systemd-part-names-a-timer


<a id="2026-12-23-the-default-is-the-newest-proven-composition"></a>
### 2026-12-23-the-default-is-the-newest-proven-composition

Brief
: Every phone's default is its newest proven composition: a candidate runs from memory, is judged by health against the last one, and only then is written; shared parts are named, never copied

Project
: linux-phone-oco/docs

Date
: 2026-12-23

Decision
: Direction by the author (his turn of 2026-12-23), continuing 2026-12-01-bringup-on-the-composed-base and 2026-11-29-walleye-kernel-work-in-topics-one-proven-list, now for every phone and up to the phone's own storage:
1. One flow for every phone. The proven composition N is the phone's default: written to its storage, started by itself. A candidate is N plus one change (a topic, a part, a module, a newer package). It is started from memory first; the default stays untouched while it is tried.
2. What makes it N+1 is its health, not that it started: every check of every part in it passes on the phone, held against the baseline of N (lpoco-health with the watch), over a stated time and more than one start. Then it is written as the new default by image-install, read back, started from storage once, and its health read again. A candidate that fails changes nothing: the refusal names the change and the check.
3. The default is the newest PROVEN one, never the last tried.
4. What is shared is declared once and named, not copied: shared parts live in lab-tools (parts/), the phone's own facts in its lab. A lab that leaves a shared part out says why.
5. N-1 stays kept, so that a default can be taken back; how, is each phone's own: walleye has a second slot, surya has one boot partition (its recovery partition is a candidate for the second start, not looked into yet).
6. What belongs to the person or the phone (settings, keys, a SIM's state, calibration) is not in the composed root and lives through a new default.
The first write on each phone, and marking walleye's slot as successful (GPT attribute bits), are asked of the author once each, when all before them is proven. The design with the open points is the item one-flow-to-the-default.

Why
: Looked at on main on 2026-12-23. The flow is decided for walleye since 2026-12-01 and stands at proven-4, but it ends in RAM: slot-a-stays-unmarked put the default off until our root is meant to be it, which the author now says. Surya has none of it: its kernel list is [lists.running], every topic 'trying', the kernel one old state of it; no proven list, no part names a run; it takes health/awake from the shared parts but leaves console/readable out (device.toml: 'no line asks for a console font'), and has its own core, usb-access and health parts beside walleye's of the same names. Today showed that both phones can try without a hand: surya's Debian root and walleye's glass read, both from memory.

Rejected
: The last tried image as the default: a phone that starts by itself into something unproven comes back only by the fall-back, and the reference to compare the next try with is gone. Trying by writing: one bad candidate costs the default; from memory it costs a restart. One image for both phones: kernels, firmware and partitions differ; what is common are the parts and the flow. A copy of walleye's parts in surya's lab: two places to keep equal, which is how the font scale got lost.

About
: bringup

Amends
: 2026-12-01-bringup-on-the-composed-base

Scope
: every phone's lab, lab-tools

Tracked by
: one-flow-to-the-default


<a id="2026-12-23-a-composition-depends-on-no-outer-state"></a>
### 2026-12-23-a-composition-depends-on-no-outer-state

Brief
: A composition depends on no state outside itself: nothing is carried from one default to the next, every start begins from what was built and proven

Project
: linux-phone-oco/docs

Date
: 2026-12-23

Decision
: Takes out point 6 of 2026-12-23-the-default-is-the-newest-proven-composition, which was the coordinator's addition and not the author's. Every start begins from the composition as it was built; what a run writes is gone at the restart, or is no part of what the next start rests on. No user files, settings, state partition or migration are designed for. The phone's own calibration and radio partitions are never written. A run's logs and health reports go to the lab machine. A case where the composition cannot work without a kept state is named as a finding, with its reason, and not designed around.

Why
: The author, 2026-12-23: 'we want the composition to work perfectly, not dependent of some outer states in the system, users files and configs arent no where near to be our concern'. It is also what makes proven mean something: what passed is what starts. Walleye's root on its storage already works so: read-only, under a tmpfs overlay.

Rejected
: Carrying settings, keys and a SIM's state through a new default, as image-based systems for people do: it solves a problem we do not have and makes a start depend on what earlier runs left behind.

About
: bringup

Amends
: 2026-12-23-the-default-is-the-newest-proven-composition

Scope
: every phone's lab, lab-tools

Tracked by
: one-flow-to-the-default


<a id="2026-12-23-one-lab-layout-and-the-flow-to-the-default"></a>
### 2026-12-23-one-lab-layout-and-the-flow-to-the-default

Brief
: A phone's lab holds its facts, N, N-1 and a candidate; tools are named in lab-tools; history goes to research and git; one promote procedure judges by health and writes the default

Project
: linux-phone-oco/docs

Date
: 2026-12-23

Decision
: As research/bringup/2026-12-23/one-flow-and-lab-layout.md sections 5 to 9 say, with section 13 (the Top's reading) holding where they differ. Layout: device.toml the phone's facts plus N, N-1 and the candidate; boot-chain.toml everything never written, by partlabel; kernel/, parts/ (the phone's own only), procedures/, tools/, debian/ (surya), tests/ (no results), research/ (read by no tool) and the base; build/, dt/, rootfs/, provision/, tests/results/ go; shared parts and the flow's tools stay named in lab-tools. Flow: compose N plus one change, start it from memory, judge it by health against N's own baseline (devlab; 3 cold starts, one up 60 minutes with its health read at the end and compared, no new warning, the part's own checks pass), then one write through land and image-install, a start from storage judged again. A start from memory writes nothing. Fall-back, one rule on both phones: the lease petter keeps the watchdog until the root is up, else the bootloader by the word and the lab puts N-1 back; ABL's tries guard only the first starts after a write. Not covered: a hang before the petter runs (the power key). Nothing is carried between defaults; calibration and radio partitions are never written; logs and reports go to the lab machine. Order: pieces 1 to 4 now (walleye's migration; surya's proven/1 base-only; walleye's proven/5 the charger alone; devlab's judge), then the health timer, the promote procedure (after refactor-attended-lib-is-the-whole-runner lands), the first write asked once on each phone, surya's console/readable as its first N+1, shared parts before surya's hardware parts. device-template after Sunday.

Why
: The author's direction (decision 2026-12-23-the-default-is-the-newest-proven-composition) and his correction that the composition keeps no outer state; the Top's reading of the design, 2026-12-23; measured counts in research phone-lab-layout-look-around.

Rejected
: A separate images file (needs a new reader); an archive folder in the tree (history in the working tree); our own try counter or a failed-start count on userdata (kept state; ABL already counts); ABL alone for walleye's later defaults (once marked successful it stops counting, so a bad default would loop); console/readable last on surya (it is the easiest whole-flow candidate); hardware parts before the shared ones (built on copies); proven/5 with charger, modem and glass together (N plus one change).

About
: one-flow-to-the-default

Research
: phone-lab-layout-look-around


<a id="2026-12-23-the-gate-to-the-first-write-is-quality"></a>
### 2026-12-23-the-gate-to-the-first-write-is-quality

Brief
: The first default on each phone is written when its quality gate is met, not when the author is asked; he is told before and after

Project
: linux-phone-oco/docs

Date
: 2026-12-23

Decision
: Takes out the asks to the author in 2026-12-23-the-default-is-the-newest-proven-composition and 2026-12-23-one-lab-layout-and-the-flow-to-the-default: the first write of the default on surya (boot and userdata; the old system goes) and on walleye (our slot, and its mark as successful) need no word of his any more. In its place stands the gate:
(1) the composition is proven by the flow's own rule: healthy with 0 fail, three starts from memory, the hour, health at its end;
(2) the write was shown whole on a virtual machine's disks laid out as the phone's: partitions by label, wrong names and sizes refused, read back;
(3) the start from storage and its fall-back were shown there too: a good root, a failing one, a hanging one;
(4) the way back is there and checked on the day: its files on two devices with equal sums, its dry run listing exactly its writes;
(5) the plan writes nothing but the named partitions: never the boot chain, the partition table's layout, calibration or radio;
(6) the lane's coordinator and the Top Coordinator have each read the evidence, not the report.
Any point not met stops the write. What is lost for good is said to the author beforehand, so that he can speak; no answer is waited for.

Why
: The author, 2026-12-23: 'i already gave a word, why do you make this a gatekeeper when the gate isnt about it me its about quality'. His direction was given on 2026-12-22 (a clean replacement on surya) and 2026-12-23 (the newest proven composition is the default).

Rejected
: Asking him once per phone when all is proven: he adds no knowledge the evidence lacks, and it hands over a judgement that is the agents'. No gate at all: the write on surya cannot be undone for the old system's data.

About
: bringup

Amends
: 2026-12-23-the-default-is-the-newest-proven-composition

Scope
: every phone's lab, lab-tools

Tracked by
: one-flow-to-the-default
