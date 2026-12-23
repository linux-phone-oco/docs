<!-- Generated from data/ by tad. Do not edit by hand. -->

# Research

<a id="qcom-sleep-blockers"></a>
### qcom-sleep-blockers

Project
: linux-phone-oco/docs

Date
: 2026-11-17

Question
: What keeps a Qualcomm SoC out of its lowest state on mainline?

Found
: Any processor or bus vote left up: on a QCS8550 handheld, aosd, cxsd and ddr stayed at 0 until the USB controller's interconnect vote and the PCIe and LPASS (audio) votes were released, then it reached the floor at about 23 mA (2026-10). A DSP that never sleeps holds CX up; on surya the audio DSP has not slept once. FastRPC helpers attached across suspend crash the audio DSP: postmarketOS stops hexagonrpcd's helper before suspend on the Pixel 3a, as we saw on surya (24 of 24 attempts with rootpd attached). Wi-Fi (ath10k) floods the modem's IPC interrupt and blocks or breaks suspend on SDM845; surya is reported to wake at random while asleep, cause unknown.

Sources
: portareos-sleep-votes, pmaports-sargo-hexagonrpcd, pmaports-4783, pmaports-4823

About
: deep-sleep


<a id="qcom-sleep-path"></a>
### qcom-sleep-path

Project
: linux-phone-oco/docs

Date
: 2026-11-17

Question
: How does a Qualcomm phone reach its lowest power state on mainline?

Found
: Through s2idle and CPU idle, not suspend to RAM: the firmware offers no PSCI system suspend, so with userspace frozen the CPUs enter their idle states, the last one down takes the cluster power domain to its deepest state (PSCI OS-initiated mode, hierarchical CPU idle), and as the cluster powers off the application processor's RPMh sleep votes are flushed to the always-on subsystem (rpmh-rsc attached to the cluster domain). The always-on subsystem then lowers CX and DDR when no processor votes for them: CX collapse (cxsd), then AOSS sleep (aosd), the floor. The SoC counts each in its own memory (rpmh-stats, read through qcom_stats), so reaching the floor is measured, not inferred. Without OS-initiated mode the cluster domain would stay always on and the votes would never flush; surya's firmware has it.

Sources
: psci-osi-hierarchy, rpmh-rsc-cluster-pd, qcom-stats-binding, qcom-soc-sleep-states, nura-sdm845-wiki

About
: deep-sleep


<a id="qcom-wake-for-calls"></a>
### qcom-wake-for-calls

Project
: linux-phone-oco/docs

Date
: 2026-11-17

Question
: How does a Qualcomm phone on mainline wake for a call or a message?

Found
: The modem's messages (QMI over QRTR on glink) are handled even in s2idle (IRQF_NO_SUSPEND), but userspace is frozen, so nothing rings. The kernel cannot tell a call from a signal-strength update: there is one switch, the IPCRTR glink device's wakeup (/sys/bus/rpmsg/devices/4080000.remoteproc:glink-edge.IPCRTR.-1.-1/power/wakeup), which wakes for every modem message. postmarketOS (now Nura) pairs it on the OnePlus 6 with ModemManager's quick suspend/resume, which quiets the modem's notifications before suspend and resyncs after; that fixed calls signalled late or lost. It is still not dependable: on OnePlus 6/6T and the Pixel 3a waking for calls is reported not working (with the switch on the phone wakes at once; open since 2026-10), and with it on every modem event wakes the phone. surya's modem sits at the same address (remoteproc 4080000), so the same path applies; a SIM card is needed to prove it.

Sources
: nura-sdm845-wiki, nura-enchilada-wiki, pmaports-4194, pmaports-4989, pmaports-4783

About
: deep-sleep


<a id="sleep-other-ways"></a>
### sleep-other-ways

Project
: linux-phone-oco/docs

Date
: 2026-11-17

Question
: How else have phones got deep sleep that still rings?

Found
: Android's own kernel: Ubuntu Touch runs officially on surya through Halium with the vendor's 4.14 kernel and Android's opportunistic suspend (wakeup sources and autosleep, which mainline also has), claiming a day and more - deep sleep that works, at the price of the vendor's kernel and blobs and nothing upstream. A separate power-management core: Crust on the PinePhone sleeps the whole Allwinner SoC (about 80% less power) and the separate modem wakes it through its RI line; Qualcomm's always-on subsystem runs signed firmware, so nothing like Crust can be written for it, and its modem is inside the SoC. Push through sleep: only partly solved anywhere (PinePhone: WoWLAN pattern matching plus an RTC wake as a safety net). The postmarketOS SM7150 page lists suspend as working with no measurement behind it; we found no published standby current for mainline Qualcomm phones.

Sources
: ut-surya, lwn-autosleep, crust-pinephone, uninsane-push, nura-sm7150-wiki

About
: deep-sleep


<a id="health-landscape"></a>
### health-landscape

Project
: linux-phone-oco/lab-tools

Date
: 2026-11-17

Question
: What already exists for measuring a phone's health on the phone, shipping it there, and letting agents work with it - in postmarketOS and in our own commons?

Found
: postmarketOS (docs.postmarketos.org/pmaports/main/ci/hardware-ci.html): tests ship as small shell files in postmarketos-test-* packages (suspend by an RTC wake alarm; bootrr, which checks per board, keyed by the device tree's compatible, that every expected driver probed) and run in the initramfs CI hook on their hardware CI (CI-tron gateway); surya has no bootrr board file yet. In the commons: the package conveyor (linux-package-distribution-oco/conveyor) already builds static aarch64-musl binaries with signed provenance and plans signed Alpine repositories for postmarketOS (cv-apk) and machines that receive updates, the phone next (cv-machines-refresh); agent access (creation-guidelines/agent-access-oco) plans every tool's structured door offered over MCP, in Rust with rmcp, naming devlab among the first (aa-two-doors). In lab-tools itself: devlab test ran surya's checks from the lab over SSH, health kept a baseline of what ever passed, watch ran health after each boot from the lab - nothing ran on the phone by itself, and the checks were one surya-specific file.

About
: dl-reaches


<a id="bolero-v1-capture-family"></a>
### bolero-v1-capture-family

Project
: linux-phone-oco/docs

Date
: 2026-11-17

Question
: How do SM6150/SM7150 'bolero' boards and their siblings (SM7125 atoll, SM6115 bengal, QCS615 talos) record their microphones on mainline and open stacks, and what does the vendor's own model say?

Found
: Working on mainline, legacy q6afe firmware: SM7150 davinci (sm7150-mainline PR 60, open, -62 dBFS floor) and surya (pulpoff/linux-surya; and linux-phone-oco since 2026-11-17), both through analog mics on the WCD9375 -> TX SoundWire -> TX macro DEC (SWR_MIC) -> TX_CODEC_DMA_TX_3. The SM7150-specific trap: its TX SoundWire controller has one dout port, which shifts both the master port numbers (inputs from port 2) and the controller's DAIs (capture is DAI 1); SM7125, the template, has none, so its <&swr2 0> is right there. Nobody streams the VA port on SM6150/SM7150; both trees declare a VA link and leave out the DCODEC vote this ADSP refuses. The vendor (sm6150 bolero, qcom,va-without-decimation) uses the VA block only for MCLK, the fs counter and DMIC clocks, clocked from the TX macro's MCLK through bolero's mclk mux, and routes every TX and RX path to VA_MCLK; mainline gives the same through the VA macro's fsgen clock on the TX macro. No open implementation of va-without-decimation exists - only a board with real DMICs on this family would need it. SM6115/QRB4210 (Linaro RB2 v3) records DMICs through VA_CODEC_DMA_TX_0 with the DCODEC vote: not a template here. QCS615 upstream (2026-05) is AudioReach with an external DA7212, headset mic only. postmarketOS ships no microphone support for SM7150 (wiki: N, UCM speaker-only).

Sources
: sm7150-mainline-pr60,pulpoff-linux-surya,lineage-sm6150-bolero,sm7125-mainline-ucm-miatoll,qrb4210-rb2-audio-v3,qcs615-talos-evk-audio,pmos-sm7150-wiki

About
: audio-mic


<a id="microphones-are-analog"></a>
### microphones-are-analog

Project
: linux-phone-oco/docs

Date
: 2026-11-17

Question
: Which microphones does surya have, and on which inputs?

Found
: Two built-in analog microphones on the WCD9375: the bottom one on AMIC1 (mic bias 1) into ADC1, the top one on AMIC3 (mic bias 3) into ADC2 with its input mux at INP3; the headset mic is AMIC2 (bias 2) on the same ADC2 at INP2. ADC1 comes back over the TX SoundWire bus on master port 2, ADC2 needs its own master port 3 (qcom,tx-port-mapping <2 3 4 5>): sharing port 2 with ADC1 lost the top mic and turned the bottom one to full-scale noise (pulpoff). No digital mics: pulpoff names LPI gpio7-11 NC, among them gpio8-11, the DMIC clock and data pins (vendor gpio26-29), and records both mics through ADC1/ADC2 on mainline. The TX DMIC1-3 routes read on 2026-11-17 come from sdmmagpie-qrd-overlay.dts, Qualcomm's QRD reference board kept in Xiaomi's tree, which declares the SWR_ADC0/ADC2 routes beside them. Measured on the phone (bring-up, 2026-11-17 04:37 UTC, test/surya-mic with <&swr2 1>): mic-records pass and mic-hears-speaker pass, a 1 kHz tone at -19.4 dBFS against -76.3 dBFS of noise through ADC1. The DMIC experiment (pins at mux 1, VA DMIC clocks on a switch) answered a question surya does not ask and is to be dropped.

Sources
: pulpoff-linux-surya,sm7150-mainline-pr60,xiaomi-sdmmagpie-qrd-overlay

About
: audio-mic


<a id="echo-call-number"></a>
### echo-call-number

Project
: linux-phone-oco/docs

Date
: 2026-11-17

Question
: Which public number can an automated call reach from a German mobile, that plays back what it hears, free or at the national rate?

Found
: Only one German public echo line is attested across sources and years: blueSIP's echo test, +49 89 721010 99701, a Munich landline number (landline rate: inside any German allnet flat, about 9 ct/min on plain prepaid), named in forums in 2005 and 2013, recommended in 2021, and still on Placetel's list (which gives no warranty). It plays back what it hears at once (an echo, not record-then-playback); no length limit is stated. The same provider's +49 89 721010 99702 plays a signal tone: a downlink-only control that needs no working uplink. sipgate's echo (10005) and test (10000) are SIP-internal short codes, not dialable from a mobile, and sipgate serves only business customers since 2025-06. Other European lines (portunity's 0211 237099929 from 2005, sip2sip's +31 20 8005161, a Dutch C*NET echo) are old and unconfirmed, and abroad costs more. No source confirms any line works from a mobile today, so the first supervised call settles it. Fallback that is certain to exist and free on German tariffs: the SIM's own mailbox (record a message, play it back by DTMF; slower and operator-specific).

Sources
: placetel-testrufnummern, ipphone-testrufnummern-2005, ipphone-testanrufe-2013, bitpage-bluesip-2021, prepaid-wiki-sipgate, sip2sip-testing

About
: modem-calls


<a id="echo-call-test-design"></a>
### echo-call-test-design

Project
: linux-phone-oco/docs

Date
: 2026-11-17

Question
: How can the phone itself decide that a call carried sound both ways?

Found
: Acoustically, through the paths a person uses, with the analysis in Rust: during the call the uplink capture that the call needs anyway (1 channel on TX_CODEC_DMA_TX_3, the bottom mic) is written to a file instead of thrown away. The phone plays a pattern of three short tones (e.g. 800, 1300, 1900 Hz, 200 ms each, 300 ms apart - inside the 300-3400 Hz every voice codec keeps) on the loudspeaker at the manifest's quiet level; the bottom mic hears it at once (proves the injection) and sends it up the call; the echo comes back down and plays on the earpiece, and the same mic hears it again 150-1500 ms later (the network's round trip; acoustic reflections are under 20 ms). A Goertzel envelope per frequency finds the pattern twice; the echo counts when the same order of tones recurs at one delay, 15 dB above the noise, and the delay is reported. Before the echo call, a call to the tone line (99702) proves the downlink alone, so a missing echo says uplink (or the line) rather than everything. Cost: one call of at most 25 s (dial, about 8 s to answer, 5 s of pattern, hang up; a hard timeout), at most once a day, a landline-rate number: inside a flat, or under 10 ct per day on prepaid. Skips cleanly, as unknown: no modem, no SIM, not registered, no voice interface, no call path (call-audio-path failing), the daily call already made, or the number unset in the manifest. A pass proves works for modem-calls. If q6voice exposes in-call record/playback ports (downstream's VOICE_RECORD_RX, incall music), a digital loop could replace the acoustic one later; unknown on this driver.

Sources
: pulpoff-linux-surya, placetel-testrufnummern

About
: modem-calls


<a id="health-suite-organisation"></a>
### health-suite-organisation

Project
: linux-phone-oco/docs

Date
: 2026-11-17

Question
: How should the phones' health suites be organised to cover every part and feature, stay quick to change and dependable, and avoid Python?

Found
: What is: devlab-health, a static Rust runner (lab-tools/health), runs shell checks on the phone after every boot in two layers (base, shell): 11 generic in lab-tools and 5 of surya's own in surya-lab; each prints 'pass|fail|skip TEST COMPONENT detail' and docs' tests table says what each pass proves. The weak spot is computation in shell: three of surya's checks carry a Goertzel filter written in awk and a tone made byte by byte with printf, because lab-tools' tested tone crate never reaches the phone. The phone has no Rust toolchain (it has python3, which the lab refuses), so rust-script (stable, 0.36 on the lab) cannot run there and would need a toolchain and network on the phone; Cargo's own single-file scripts (frontmatter, cargo PR 16569) are still nightly-only in Cargo 1.99. KTAP is the kernel's test output (ok/not ok, SKIP, nested suites) - a format our lines map onto if LAVA-style tools are ever wanted. Shape that fits: shell stays for what is a reading (sysfs, a command's output; ten readable lines), and anything with numbers, timing or a state machine (tones, echoes, calls, sleep counters) is a subcommand of one static multi-call Rust binary shipped with devlab-health (e.g. devlab-health tone find, devlab-health call echo), built with its unit tests and recorded fixtures on the lab and cross-built by health/build.sh; rust-script is the lab's prototyping and one-off analysis tool against recordings fetched from the phone, a prototype becoming a subcommand once it is kept. Coverage is read off the data: a query of every device's components with no test that proves works, and a layer per cost - base, shell, then telephony (calls and data, gated by budget and once a day) and witnessed (needs a person).

Sources
: rust-script, cargo-script-goal-2026, ktap-v1

About
: dl-reaches


<a id="mobile-data-check-budget"></a>
### mobile-data-check-budget

Project
: linux-phone-oco/docs

Date
: 2026-11-17

Question
: How can mobile data be checked after every boot within about 3 GB?

Found
: Per run: the modem registered and its bearer connected (mmcli), the bearer's interface found from ModemManager, then over that interface only (curl --interface, so Wi-Fi cannot pass for it): a DNS lookup, five pings to a fixed address (round trip, loss), and a 100 kB HTTPS download timed (speed.cloudflare.com/__down?bytes=100000 or a file the project hosts), about 150 kB with overheads. Boots run up to ~45 a day in bring-up, so about 7 MB on a heavy day; once a week a 5 MB download measures throughput. That is under 0.3 GB a month even on busy months: the 3 GB lasts most of a year at the worst rate and years at an ordinary one. A check also reads the bearer's own byte counters (the interface's /sys/class/net/IFACE/statistics before and after) so each run states what it used, and skips when the month's total passes a budget set in the manifest. Skips without a SIM, as the modem checks already do.

About
: modem-data


<a id="expert-agents-written-not-standing"></a>
### expert-agents-written-not-standing

Project
: linux-phone-oco/docs

Date
: 2026-11-17

Question
: Should linux-phone-oco keep standing expert sessions, one per hard domain (audio, modem, sleep...), with the orchestrator routing questions to them - or keep expertise somewhere else?

Found
: The world has tried it under several names - specialised workers under a supervisor, hierarchical teams, blackboard systems, stateful agents - and converges on one split: the expert is a role and a body of written knowledge; a session is a disposable worker that takes the role up. Gas Town says it outright (an agent is a persistent identity, sessions are cattle; any session can hand off and restart from its hook). Anthropic's long-running harness found compaction alone not enough and had every fresh session get up to speed from a progress file, git and a feature list; its context-engineering guide names notes outside the window as the tool for iterative work with milestones. Claude Code itself moved this way: subagents may keep a per-role MEMORY.md, and agent teams start each teammate from project context and a spawn prompt, never the lead's history, and do not restore teammates on resume. Against expertise held in a long context: models recall worse as input grows (Chroma, context rot; Anthropic's attention budget), repeated summarising erodes detail (ACE: context collapse, brevity bias), and a session of 1000-1800 messages re-reads all of it each turn - after an idle hour without the cache, at full price - so a standing expert answering an occasional question is the costliest and not the most reliable way to answer it. Against a central router: a supervisor that relays every message plays telephone - lower scores and more tokens than agents handing off directly (LangChain); misalignment between agents (lost context, withheld information) is one of the three failure groups in 1600 traces (MAST). What works (Cognition, 2026): one writer per thing, other agents adding intelligence not actions; a consult works best given a fork of the asker's full context. Blackboard systems route by a shared record agents read, not by a relay. For us: most of the audio expertise is already rows in docs (5 research, 2 decisions, 27 backlog items name the microphone); what is not written is the tacit part - dead ends, where the experiment patches are, what hung the phone - and it now lives in hand-over notes outside any repository.

Sources
: anthropic-context-engineering,anthropic-long-running-harness,claude-code-agent-teams,claude-code-subagent-memory,cognition-multi-agents-working,langchain-multi-agent-benchmark,ace-context-collapse,mast-mas-failures,chroma-context-rot,blackboard-llm-mas,letta-sleep-time

About
: expert-primer


<a id="kb-organisation-world"></a>
### kb-organisation-world

Project
: linux-phone-oco/docs

Date
: 2026-11-17

Question
: How do open practice and agent makers organise a knowledge base so that people and agents reach what they need without reading all of it?

Found
: They agree. (1) One small entry that is always read and routes onward, saying what each target is for: llms.txt, the root AGENTS.md (nearest wins), PhotoCraft's Read/Why orientation table, Johnny.Decimal's index, datapackage.json. (2) What is always loaded is kept small: CLAUDE.md under 200 lines, no more than ten per level, llms.txt's skippable Optional. (3) Detail in stages: Skills' name and line, then body, then linked files; Claude Code loads nested CLAUDE.md only when its subtree is touched; context engineering keeps lightweight identifiers - paths, stored queries - and loads content just in time. (4) Small units with stable addresses: evergreen notes whose titles work like APIs, numbered ADRs, Wikidata's Q and P ids. (5) Facts apart from explanation: Diátaxis' reference against explanation, Wikidata statements and infoboxes beside prose. (6) One decision per record, superseded rather than deleted (Nygard, MADR). (7) Every statement is about an item by its id and cites who says so (Wikidata). (8) Views are generated from the source data (PhotoCraft's scorecard, Mintlify's llms.txt). Tensions: hierarchy against association (fixed buckets vs dense links - a small fixed index with free links beneath answers both); one file against many (concatenation does not save context; loading on demand does). No source measured how much any of it speeds an agent - the measure here is docs' own (kb-navigation-measured).

Sources
: diataxis,llms-txt,agents-md,nygard-adr,madr,frictionless-data-package,docs-as-code,evergreen-notes,johnny-decimal,para-forte,wikidata-statements,wikipedia-infobox,anthropic-context-engineering,anthropic-agent-skills,claude-code-memory,photocraft-agents-md,mintlify-llms-txt

About
: idealkb-from-template


<a id="kb-navigation-measured"></a>
### kb-navigation-measured

Project
: linux-phone-oco/docs

Date
: 2026-11-17

Question
: How much must an agent read in docs today to answer a typical question, and what would an entry and a link cut it to?

Found
: Measured on main 2026-11-17 (bytes; about 4 per token). What is known of surya's microphone: there is no checked link from a record to what it is about - research, backlog and session_log have no such field, and decisions' about is free text in four spellings (microphone, features:microphone, linux-phone-oco/docs/features:microphone, a milestone id) and empty on 12 of 38. So an agent reads pages - research, decisions, backlog, support_status, feature_support: 206 KB, about 52k tokens - or greps data/ (79 KB of matched rows, noisy). The answer itself is 18 rows, 9.4 KB, about 2.3k tokens: 22 times less, but only reachable today by knowing the ids. What to do next on the modem: the backlog page is 84 KB (21k tokens); tad q backlog prints 327 KB in its box format (37 KB as csv) for all places; the answer is 2 open items, under 0.2 KB - found today only by matching words in titles. How to record a decision: tad statements answers it with every parameter in 3.5 KB (0.9k tokens), and practice 42 says it at session start - this one is already good. The entries: AGENTS.md (7 KB) is how to edit the data (setup, rules, recipes), not where knowledge is; README names 6 of 29 tables; the rendered index lists tables by count. Every session also reads 21 KB at start (practices and inbox). The rendered pages are 1.46 MB in all, 1 MB of them test_results. So the weight is not the entry files but the lack of a subject link: with an about link checked on every record table and a query about SUBJECT, the first two questions are one call of 2-10 KB.

Sources
: text-as-data-template

About
: kb-about-link


<a id="kb-organisation-commons"></a>
### kb-organisation-commons

Project
: linux-phone-oco/docs

Date
: 2026-11-17

Question
: What in the commons already does part of an ideal knowledge base, and would idealkb be one nature under a second name?

Found
: tad (creation-guidelines/tad-engine) is the engine: tables declared as data after Frictionless Table Schema, checked rows, canonical files, SQL, named queries and records with their header line as their description (tad statements is already an index of every question and record a base keeps). text-as-data-template is the template for a base kept as tad data - the same nature as idealkb - and has drifted: last changed 2026-11-04, still the vendored Python engine on a DuckDB schema that every base left on 2026-11-11 (as the vendored engines had drifted, three of four behind). ideal-project-playbook is how to run a software project - the loop, guards, CI, honesty - whose own docs/ is a tad base; its kit/templates for backlog, development log and idea page are records a base keeps as tables, and its findability test (real questions, the answer within the first three) is the measure a base needs. software-engineering-canon is a base itself (the spike the template came from). ideal-agent (grenudi/ideal-agent, 2026-11-17) is how agents work: practices, skills, hooks, and its own tad base; it keeps only what is general and leaves a project's domain in the project's data. ocoeco's marks (oco.toml exports, holds) and lenses say how a base fits the observatory's picture - its face, not its organisation. linux-phone-oco/docs is one tad base for every linux-phone place (2026-11-17-one-database), with prompts/ (role briefs), research/ (long prose), and rendered docs/ the face reads. Overlap: idealkb would be text-as-data-template under a second name; nothing else holds how knowledge is organised. Gap: no base links a record to what it is about, and no base has an entry that routes questions to queries.

Sources
: text-as-data-template

About
: idealkb-from-template


<a id="pixel-2-linux-survey"></a>
### pixel-2-linux-survey

Project
: linux-phone-oco/docs

Date
: 2026-11-17

Question
: What works on the Google Pixel 2 (walleye) and Pixel 2 XL (taimen) on Linux today, by published sources, and how does their SoC (MSM8998) relate to surya's SM7150?

Found
: A survey from published sources only (nothing touched, nothing measured here; every part of both phones is unknown, the reports sit in support_status notes and wiki_claims). (1) Nura (postmarketOS) wiki: only the Pixel 2 XL has a page (kernel field 5.10-rc2; 'Boots but no display output'; usbnet Y, flashing Y, screen N, battery N; page by Casey/kcxt, edited 2026-09-05, bot edit 2026-09-27); the Pixel 2 has none. (2) pmaports: neither device-google-walleye nor device-google-taimen exists in device/main, community or testing (listed 2026-11-17). (3) Mainline Linux: no Pixel 2 device tree; arm64/qcom has MSM8998 boards (OnePlus 5/5T, Xiaomi Mi 6, Sony yoshino, F(x)tec Pro1, HP Envy x2, Lenovo Miix 630, Asus NovaGo) and msm8998.dtsi was still edited on 2026-09-17. (4) The port lives out of tree: kcxt/linux-wahoo, created 2020-07-20, last pushed 2022-02-27; branch wahoo/5.17 has msm8998-google-taimen.dts, -walleye.dts and wahoo.dtsi, plus panel and DPU/DSC work (unfinished), and a taimen-5.11-submit branch whose mainline submission is not found upstream. (5) Other distributions: Ubuntu Touch has only a 16.04 (Halium, Android kernel) release for walleye, the current release does not support it (taimen page exists, not read); LineageOS 22.2 runs both on Android (kernel 4.4, AOSP branch android-msm-wahoo-4.4-android10-qpr3 shared by both). Not found for either: Mobian, Droidian, Sailfish, a pmOS issue or MR (search only; absence is not a report). SoC and surya: MSM8998 (Snapdragon 835, 2017) vs SM7150 (Snapdragon 732G). Per mainline msm8998.dtsi it has Adreno 540, DPU/MDSS with 10 nm DSI PHY, UFS 2.0, DWC3 USB with QMP PHYs, ADSP/SLPI/modem remoteprocs, Venus and the older RPM (rpm-msm8998, glink-smd-rpm), so what surya's SM7150 shares is the kind of block (UFS, DWC3/QMP USB, DSI/DPU display, remoteproc DSPs, SPMI PMIC) but not the drivers or tables: SM7150 itself is not in mainline Linux (surya runs the sm7150-mainline fork; the nearest mainline Qualcomm sibling is sdm670, the Pixel 3a), and MSM8998 has Adreno 5xx and RPM where SM7150 has Adreno 6xx and RPMh (our reading of the trees, not a source's claim). Sibling evidence for the SoC: the wiki's OnePlus 5 (archived, kernel field 6.0) reports touch, screen, wifi, Bluetooth, 3D, GPS Y and audio, mobile data, calls, SMS, sensors N: a different phone, stale, context only. Distance: surya has 12 of 20 parts working by its own tests; the Pixel 2 XL has 1 community 'works' (flashing), 1 'broken' (screen) and 19 unknown; the Pixel 2 has nothing reported.

Sources
: pixel2xl-pmos-wiki,kcxt-linux-wahoo,mainline-qcom-dts,pmaports-google-devices,ubuntu-touch-walleye,lineageos-wahoo,aosp-wahoo-kernel,pmos-wiki-oneplus5

About
: google-taimen


<a id="google-taimen-how-it-stands"></a>
### google-taimen-how-it-stands

Project
: linux-phone-oco/docs

Date
: 2026-11-17

Question
: How does the Pixel 2 XL (taimen) stand?

Found
: Far from surya. Nothing is measured here. By community report it boots mainline 5.10-rc2 on a basic device tree from an out-of-tree fork (kcxt/linux-wahoo, last push 2022-02-27), USB networking and flashing work, there is no display, the battery does not work. No mainline device tree, no pmaports package, no one has reported touch, audio, modem, wifi or the rest. Worth a lab test one day only as the cheap member of the pair, after surya's list: it is the one with a documented boot.

Sources
: pixel2xl-pmos-wiki,kcxt-linux-wahoo,mainline-qcom-dts,pmaports-google-devices

About
: google-taimen


<a id="google-walleye-how-it-stands"></a>
### google-walleye-how-it-stands

Project
: linux-phone-oco/docs

Date
: 2026-11-17

Question
: How does the Pixel 2 (walleye) stand?

Found
: Nothing reported on mainline: no wiki page, no pmaports package, no mainline device tree. Only the out-of-tree fork kcxt/linux-wahoo has a walleye device tree (wahoo/5.17), and nobody says it boots. Android (LineageOS 22.2) and an old Ubuntu Touch 16.04 port exist. Everything is unknown; test it only after taimen has shown the way, since both share the SoC and the kernel fork.

Sources
: kcxt-linux-wahoo,ubuntu-touch-walleye,lineageos-wahoo,pmaports-google-devices

About
: google-walleye


<a id="kb-navigation-remeasured"></a>
### kb-navigation-remeasured

Project
: linux-phone-oco/docs

Date
: 2026-11-17

Question
: With docs following ideal-knowledge-base 0.1.0, how much must an agent read to answer the three questions of kb-navigation-measured?

Found
: Measured on the branch that follows it, 2026-11-17 (bytes). The entry: AGENTS.md is 2.1 KB (was 7.9 KB) - two lines on what docs is, linux-phone's own questions, and idealkb's generic part; the editing recipes went to CONTRIBUTING.md. What is known of surya's microphone: tad q about --subject audio-mic, one call, 15.9 KB as csv (26 records about it now, against 18 before) - but 91 KB in tad's default box format, which pads every cell: the format is now the weight, not the finding (was 206 KB of pages). What to do next on the modem: tad q next --about modem, one call, 0.2 KB as csv, 1.8 KB as box (was an 84 KB page or 327 KB of tad q backlog). How to record a decision: the entry names tad r decision --project docs and tad statements (4.8 KB with every parameter; was 3.5 KB with fewer statements) - unchanged in kind. So two of the three questions are one call each, as the decision expected; what is left is tad printing compact rows when not at a terminal (idealkb backlog compact-query-output).

Sources
: text-as-data-template

About
: kb-entry


<a id="start-weight-measured"></a>
### start-weight-measured

Project
: linux-phone-oco/docs

Date
: 2026-11-17

Question
: What must a fresh linux-phone session read before its first useful action, per role, and is it within ideal-agent's budget (practice 45-keep-the-start-light: 32 KB a role, 3 KB a front file, 8 KB a brief)?

Found
: Measured 2026-11-17 on docs' main (495bbc6) with ideal-agent 0.2.1's scripts/start-weight, in bytes. Every role reads: the session start 14,353 (the practices without their reasons, and the inbox - 22.5 KB before ideal-agent #13 put the reasons a command away), skill and agent descriptions 4,057, lab-session-start 2,012, AGENTS.md 2,141, ideal-agent-linux-phone-oco/README.md 2,306 - 24,869 in all. Then the brief: bring-up 13,313 (38,182 in all: over the 32 KB budget, and the brief over 8 KB), orchestration 6,248 (31,117), phone-keeper 4,559 (29,428), feature-research 2,417 (27,286). Before #13 the same roles read 35-46 KB. The front files are within 3 KB. Whether summaries are due cannot be read yet: docs pins idealkb 0.1.0, whose about query has no summaries (0.3.0 comes with the weekly pin).

About
: agent-folder


<a id="open-handset-commons-model"></a>
### open-handset-commons-model

Project
: linux-phone-oco/docs

Date
: 2026-11-10

Question
: What must a phone have, structurally, to be a daily driver - judged from everything the open and proprietary platforms already built, learned and failed at?

Found
: Nine structural concepts, from ten projects, two operating systems and one firmware: Two Minds (a small always-on processor beside the main one, proven by Crust), Radio Wall, Notification Sovereignty, Consolidation Path, Platform Compatibility, Security Substrate, Update Covenant, Power Covenant, and the Observatory that maps every project against them. The open ecosystem's hard gaps are standby with push, a hardware security processor and long-term updates; Android and iOS solved them in closed ways. The model, its map and the prior-art files for Android/AOSP, iOS and GrapheneOS are the material; it is the why layer of the grand picture. (Moved into the dated layout on 2026-11-17.)

About
: lp-everything

Material
: research/open-handset-commons/2026-11-10/


<a id="kb-navigation-summarised"></a>
### kb-navigation-summarised

Project
: linux-phone-oco/docs

Date
: 2026-11-17

Question
: With docs at idealkb 0.3.0 and audio-mic summarised, how much must an agent read to know where surya's microphone stands?

Found
: Measured 2026-11-17 (bytes, tad q about --subject audio-mic --format csv): 4.8 KB, against 15.9 KB before the summary with the same 26 rows behind it (9.4 KB at 18 records) - the summary (1.3 KB) first, the status per device, the open work and tests in full, and the 14 condensed research, decision and log records by id on one line; --whole true gives the 15.9 KB. tad q about lists every subject with its weight and says which are due: audio-mic summarised; deep-sleep (15.7 KB), dl-reaches (10.9 KB) and sensors (11.3 KB) due. What grows now with each new record is about 30 bytes of id until the summary is renewed - at 4 KB since, the query says so.

About
: kb-summaries


<a id="2026-11-17-lpoco-health-landscape"></a>
### 2026-11-17-lpoco-health-landscape

Brief
: Phone tests are small executables printing one line per case; nobody compiles on the device; upstream pmOS covers only initramfs tests today, so we keep their shape and own the runner

Project
: linux-phone-oco/lab-tools

Date
: 2026-11-17

Question
: How are tests organised, shipped and provisioned on Linux phones (postmarketOS, bootrr, LAVA, CI-tron, systemd), where do rust-script tests plus a bundle crate fit, and should we build fully on postmarketOS upstream?

Found
: postmarketOS (postmarketos-test subpackages, initramfs hook), bootrr, LAVA and CI-tron share one shape: a test is a small executable, a thin runner prints one pass/fail/skip line per case, the lab collects the lines, device facts live as data. Nobody compiles on the device. rust-script compiles on first run and needs rust+cargo on the phone (Alpine aarch64: 72 MiB download, 206 MiB installed plus gcc/musl-dev/llvm-libs, network for crates): fine on the lab, poor on a phone. A bundle crate that depends on tests (nextest discovery, inventory/linkme) is sound as design but unproven on aarch64 musl; one binary per test found by directory gives the same independence. Provisioning: an apk gives versions, uninstall and signatures at the price of a key and a repository (ours is published); a lab push is fast and leaves no version record. UPSTREAM (checked 2026-11-17; their sites now redirect to nura.eco): MRs on their GitLab with Alpine-style commit rules and approval rules; on-device tests are postmarketos-test-* subpackages run by an initramfs hook that halts the boot; only kernel/initramfs tests work today, boot and system tests (modem, Wi-Fi, audio, sleep - what we need) are not built; their farm is a CI-tron gateway with one OnePlus 6T, joining is token-gated and undocumented; Python is host-side only (pipeline generation, pmbootstrap) and costs nothing on the phone. Whether rhizcuts handle a GitLab subfolder is not known. Weighed: fully upstream (A), our runner with upstreamable shell files in their shape (B), a different shape (C). Chosen B. Not known yet: pmaports licence/CLA, fork-sync cost, bootrr contribution policy, rust-script cache path, inventory/linkme on aarch64 musl, the systemd claims (memory only).

Sources
: pmos-ondevice-ci-mr,pmos-hardware-ci,bootrr,lava-test-definition,ci-tron-components,rust-script-tool,alpine-rust-aarch64,nextest-how-it-works,alpine-abuild

About
: lpoco-health

Material
: research/lpoco-health/2026-11-17/


<a id="google-walleye-vendor-kernel-hardware"></a>
### google-walleye-vendor-kernel-hardware

Brief
: What the vendor's GPL kernel says walleye's hardware is: Samsung S6E3FA5 panel, Synaptics touch, WCD934x + TAS2557, DRV2624, PMI8998 charger and gauge, NQ NFC, WCN3990, sensors behind the SLPI

Project
: linux-phone-oco/docs

Date
: 2026-11-17

Question
: Which chip is each part of the Pixel 2 (walleye) and how is it wired, by Google's GPL wahoo kernel device tree and the mainline port's tree?

Found
: Read from the LineageOS copy of Google's wahoo kernel (4.4, branch lineage-22.2) and kcxt/linux-wahoo wahoo/5.17; observed facts only, nothing copied; table in research/google-walleye/2026-11-17/vendor-kernel-hardware-inventory.md.
Walleye is the HTC-built half of the pair: its files are under dts/htc/ and called "muskie"; one base plus one of two overlays by board revision (xa/xb/xc or xd/xe/a; our MP1 maps to one of them - not known yet). SoC MSM8998 v2.1 with PM8998, PMI8998 and PM8005.
Parts: panel Samsung S6E3FA5 5.0 in 1080x1920 command mode, 4 DSI lanes, reset GPIO94, TE GPIO10, rails PM8998 L14 1.8 V and L22 3.0 V, backlight by DCS (no WLED), always-on modes. Touch Synaptics DSX at I2C 0x20 on the BLSP1 QUP5 bus (GPIO87/88), IRQ GPIO125, reset GPIO89. Audio: WCD934x "Tavil" codec on SLIMbus, TI TAS2557 stereo speaker amp at I2C 0x4d, no jack; NXP TFA98xx amps are in the tree but disabled. Haptics TI DRV2624 (LRA 155 Hz, I2C 0x5a, reset GPIO95). LED: TI LP5562 on early revisions, PMI8998 RGB on later. Charger: PMI8998 SMB2 with Type-C PD, TPS61099 for USB host power, NXP PTN36241G redriver. Fuel gauge: PMI8998 FG gen3 with HTC battery module, 2700 mAh, 4.4 V. NFC: NXP NQ-class at 0x28 plus PN81A secure element on SPI. Fingerprint FPC1020 family (IRQ GPIO86, reset GPIO128). Wi-Fi and Bluetooth: Qualcomm WCN3990 (Bluetooth HCI on BLSP1 UART3). Cameras: two CCI sensors, rear with autofocus, OIS, EEPROM and flash, laser ranger at I2C 0x29; the sensor chips are not named in the tree (public specs: Sony IMX362 rear, IMX179 front). Pixel Visual Core ("Easel") on PCIe 0 with a BCM15602 PMIC and SPI. Storage UFS. Sensors (IMU, magnetometer, barometer, light, Hall) are not in the application processor's tree: the SLPI sensor-hub DSP owns them, firmware proprietary.
For a phone with no display: stock describes a RAM console (ramoops) at 0xa1100000, 2 MiB, plus an alternate at 0xa3800000; the mainline port uses 0xa1810000 instead and boots with console on ttyMSM1 (BLSP2 UART1) and a USB-gadget serial ttyGS0 - which address survives a reset on this phone is not known yet.
The mainline port's walleye file is 13 lines and sets no panel (the shared file's panel is taimen's LG one), and enables UFS, USB peripheral, one DSI, GPU, Wi-Fi, SLPI and ADSP, regulators - nothing for touch, audio, haptics, NFC, gauge, charger, cameras, sensors.
Not known yet: camera and sensor chips on walleye itself, touch controller model, codec exact part, fingerprint wiring, Active Edge sensing, UART test pads, which overlay MP1 uses.

Sources
: lineageos-kernel-google-wahoo,kcxt-wahoo-5-17-dts,ifixit-pixel-2-xl-teardown,aosp-wahoo-kernel

About
: google-walleye

Material
: research/google-walleye/2026-11-17/


<a id="google-walleye-android-reference-public"></a>
### google-walleye-android-reference-public

Brief
: What 'as good as Android' means on the Pixel 2 by public sources: 2700 mAh, stereo speakers no jack, a 10-sensor set, Doze; no public standby current

Project
: linux-phone-oco/docs

Date
: 2026-11-17

Question
: What does Android on the Pixel 2 give, by public specifications, that a Linux phone is measured against (sensors, sleep, audio, battery)?

Found
: Public sources only (table in research/google-walleye/2026-11-17/android-reference-public-specs.md). Android reference: 5.0 in AMOLED 1080x1920, 2700 mAh, two front stereo speakers about 89 dB(A), no 3.5 mm jack (USB-C audio, Bluetooth 5 with aptX HD), 12.2 MP rear with OIS and laser focus, 8 MP front, LTE Cat. 15, NFC, eSIM plus nano-SIM, rear fingerprint, Active Edge squeeze. Sensor set to count: accelerometer, gyro, magnetometer, barometer, proximity, light, Hall, squeeze, step counter and detector, behind a sensor hub. Chips (only from the Pixel 2 XL teardown, so likely not stated for walleye): LSM6DSM IMU, AK09915C magnetometer, BMP280 barometer, AK8789 Hall, TMD4903 light, VL53L0X ranger, TAS2557 amp, DRV2624 haptics; the vendor kernel confirms TAS2557, DRV2624 and a ranger for walleye. Android battery runs (Notebookcheck): idle Wi-Fi off 24 h 17 min, web 9 h 35 min, video 9 h 24 min; field 15 to 17 h unplugged a day. Doze (when unplugged, still, screen off): network suspended, wake locks ignored, alarms and jobs deferred, maintenance windows spread out. Last software Android 11, build RP1A.201005.004.A1, support ended October 2020.
Not known yet: standby current per hour (none published), real sensor list and rates on walleye, charger wattage, speaker level under a test tone. Only Android booted on our phone can give these (backlog google-walleye-lab/android-reference-walleye; needs the author).

Sources
: wikipedia-pixel-2,notebookcheck-pixel-2,ifixit-pixel-2-xl-teardown,lineageos-wiki-data-walleye,pixel-2-final-update,droidlife-pixel-2-battery,android-doze-standby

About
: google-walleye

Material
: research/google-walleye/2026-11-17/


<a id="google-walleye-how-others-booted"></a>
### google-walleye-how-others-booted

Brief
: Only taimen reached a shell on mainline (USB gadget console, black screen, a special dtbo); walleye has a tree nobody reports booting; a USB-C UART cable is tested on walleye

Project
: linux-phone-oco/docs

Date
: 2026-11-17

Question
: How did others boot Linux on the Pixel 2 family (boot image, A/B, fastboot boot, dtbo), what boots, and how did they reach a phone with no display?

Found
: Only the Pixel 2 XL (taimen) is reported to have booted mainline, by kcxt (Caleb Connolly) on an out-of-tree 5.10 to 5.17 fork, 2020 to 2022: black screen, USB networking to a shell, flashing works; a March 2021 mainline submission shows no sign of being merged. Walleye has a 13-line tree in the same fork and no report that it boots; neither phone is in pmaports (Pixel 3, 3 XL, 3a are). Ubuntu Touch (Halium 9, Android 4.4 kernel) has only an abandoned 16.04 port for walleye, with boot loops and no USB networking in the forum threads read.
How the no-display phone was reached: USB peripheral mode only (SuperSpeed dropped), kernel console on a USB serial gadget ttyGS0 plus ttyMSM1 earlycon, clk_ignore_unused; a UART through the USB-C sideband pins ('Android Debug Cable', 115200 baud) which the pmOS wiki lists as tested with walleye - enabled with `fastboot oem uart enable`; pstore only partly worked. What the bootloader wants (XL only, read): a dtbo partition holding an overlay with id 2704 (0xa90) or the bootloader refuses to boot; pmaports' Pixel 3 packages append the dtb to the kernel (4096-byte pages, kernel offset 0x8000, ramdisk 0x1000000), LineageOS uses Image.lz4-dtb with recovery in the boot partition and A/B, 8 MB dtbo. Detail and URLs in research/google-walleye/2026-11-17/how-others-booted-wahoo.md.
Not known yet: whether this phone's bootloader accepts `fastboot boot` of our image; the dtbo id walleye needs (the README is XL only; changing dtbo writes to the phone); whether `fastboot oem uart enable` only sets a RAM flag or writes something (until known, it is a change to the phone); the boot header version; slot handling for a Linux boot; any report for the small Pixel 2 booting mainline.
Ways forward: (1) read walleye's dtbo overlay ids without writing (from Android if it boots, or Google's factory image, a proprietary download - decision needed); (2) try a first `fastboot boot` of a kernel with appended dtb and a USB-gadget serial console once devlab's fastboot mode exists; (3) build the USB-C debug cable and enable the UART only after a decision on the oem command.

Sources
: pixel2xl-pmos-wiki,kcxt-linux-wahoo,kcxt-wahoo-5-17-dts,kcxt-dtbo-wahoo-mainline,lkml-taimen-dts-patch-2021,pmos-wiki-serial-cable,android-debug-cable-howto,pmaports-google-devices,lineageos-walleye-install,ubuntu-touch-walleye,ubports-walleye-forum,halium-usbnet-debug

About
: google-walleye

Material
: research/google-walleye/2026-11-17/


<a id="orchestration-2026-11-17-evening"></a>
### orchestration-2026-11-17-evening

Brief
: Orchestration hand-over, 2026-11-17 evening: try read by initramfs, phone-next, fastboot by serial landed; owed: a role keeper's read-weight, trimming the briefs, kernel-orphan-modules.

Project
: linux-phone-oco/docs

Date
: 2026-11-17

Question
: Where does orchestration's work stand, for a fresh orchestration session to take it up without this session's long context?

Found
: ROLE: orchestrator (ideal-agent card; brief ideal-agent-linux-phone-oco/orchestration.md, which now opens with Role/Name). Owns the conveyor - lab-tools (devlab; lpoco-health's packaging and the Alpine path are the conveyor's, its code is lpoco-health's), device-template, docs' face and its queries - and tends the agents. Notes: side-session-notes/local_325ef65d-55c6-44bd-85b9-53de24869d6e/orchestration-3.md.
LIVE: surya lane - waker scheduled task linux-phone-keeper-waker (hourly) only nudges the surya coordinator (local_0ecf107e), reading tad q phone-next; the coordinator starts keepers, which take tad q phone-next (one row). Walleye lane - walleye coordinator (local_7fb92f70); google-walleye (FA81N1A00790) sits in fastboot; devlab fastboot state|getvar|boot now|reboot now, by serial. devlab-watch@surya-lab runs ~/.local/bin/devlab built from ~/Projects/linux-phone-oco/lab-tools at main (1b35fc6); suite put --runner builds in that tree, so build devlab only from it. lpoco-health 0.1.7 published by the conveyor (lpoco-health-v tags); #78's provides + old-name links ship with the next release.
LANDED THIS TURN OF THE ROLE (2026-11-17): lab-tools 71 (kernel try reads the booted entry off cmdline initrd=initramfs-NAME), 72 (suite put --runner builds the runner), 79 (fastboot by serial; flash only with [fastboot] writes = true; guard refuses raw fastboot but devices/getvar/help); device-template 3; docs 202 (queries/phone-next.sql, 603 B vs 14.9 KB), 224 (decision 2026-11-17-fastboot-by-serial-writes-by-manifest).
OWED: (1) the read-weight of the first keeper the surya coordinator starts with Role: keeper / Name: lines (it was asked to send the session id) -> ideal-agent-roles local_dd7369b2, backlog measure-a-role-start; the 12:33 scheduled keeper read 75,649 tok / 39 KB, not comparable (route, connectors). (2) trim the briefs of what the role cards now say (renew thresholds, the read-only-when shape, recording rules said three times); start-weight after docs 230: phone-keeper 25.6 KB, surya lane 21.1, coordinator 22.4, orchestration 27.5. (3) lab-tools backlog by the weakest link: kernel-orphan-modules next (health-*, hear-* are lpoco-health's).
WAITS ON OTHERS: surya-lab surya-fastboot-serial (phone queue: devlab flash refuses surya until its manifest says [fastboot] serial, likely dc21014b unread, and writes = true); google-walleye-lab [fastboot] serial line (walleye coordinator's). The author's: dispatcher permission mode/model, gather.yml in five repos, archiving linux-phone-oco/lens, cards for charging, GPS, programs on argenv.
DO NOT UNDO: suite put takes the Alpine package and reads the lab at main; gather lands only after 15 quiet minutes; a kept kernel sorts 1-kept-* after tries; remove keeps shared modules; every fastboot call names its serial and nothing is written over fastboot without writes = true; kernel try trusts LoaderEntrySelected, then the running initramfs, then the release name.
SIGNS: land is killed (143) when its wait outlives the caller's timeout - run it in the background; make verify refreshes docs/ and IKB.md, run it twice or render first; a hook from before 0.3.2 re-roles a running session on any quoted Role: line - do not quote Role lines to older sessions.

About
: agent-folder

Supersedes
: orchestration-how-it-stands


<a id="walleye-mainline-prior-art"></a>
### walleye-mainline-prior-art

Brief
: No Google board in mainline v7.3; kcxt's walleye dts is a 13-line stub, porthole's taimen kernel (7.2.2 + 263 patches) is far ahead and carries an untested walleye board file

Project
: linux-phone-oco/docs

Date
: 2026-11-17

Question
: What exists for the Pixel 2 (walleye) on mainline: kcxt/linux-wahoo, the other trees, which nodes work, what is missing?

Found
: Mainline (v7.3, v7.4-rc3 out) has no msm8998-google-* file and nothing was submitted to the lists that a search finds.
kcxt/linux-wahoo (last push 2022-02-27, branch wahoo/5.17 = 5.17 fork of the MSM8998 community tree): msm8998-google-wahoo.dtsi (shared) + taimen.dts (LG SW43402 panel, qcom,msm-id 0x124 0x20001) + walleye.dts, which is 13 lines: model and compatible only, no qcom,msm-id, no panel or battery. The shared dtsi enables: UART (blsp2_uart1 earlycon), Bluetooth, pm8998/pm8005/pmi8998 regulators, qusb2phy + dwc3 as USB 2.0 peripheral only (SuperSpeed does not work), UFS + PHY, Wi-Fi, adsp/slpi/mss remoteprocs with wahoo firmware names, mdss/dsi0/DSC panel, Adreno 540 (GPU voltage raised as a hack), ramoops at 0xa1810000. Its bootargs in the dts is wrong with this bootloader (see walleye-first-boot-recipe). Per the Nura wiki (taimen, kernel 5.10-rc2): boots, USB networking works enough for a shell, needs clk_ignore_unused; display broken, battery broken, everything else untested.
porthole-dev/pmaports taimen-bringup (2026-10): kernel = kernel.org v7.2.2 + 263 numbered patches; taimen is a daily-driver port (display, GPU, touch, haptics, amps, wifi, modem, sensors, camera, suspend). For walleye only patch 0029: a 33-line board dts with a 2700 mAh battery taken from the published spec, "nobody has run this branch on an actual walleye device yet"; "no dedicated display or camera overrides" - walleye's panel and touch are not in it.
pmaports/Nura masters: no walleye or taimen package.
Missing for walleye (all unknown on the phone): display (S6E3FA5 command-mode panel: no mainline driver), touch (Synaptics RMI: driver in mainline, node missing), USB (taimen only), UFS (taimen only), Wi-Fi, modem, sound (amps differ from taimen), haptics (DRV2624, no mainline driver), fuel gauge (out of tree).

Sources
: kcxt-wahoo-5-17,kcxt-linux-wahoo,porthole-pmaports,pixel2xl-pmos-wiki,linux-v7-3-msm8998,pmaports-google-devices

About
: google-walleye

Material
: research/google-walleye/2026-11-17-mainline/


<a id="walleye-first-boot-recipe"></a>
### walleye-first-boot-recipe

Brief
: First boot: v0 boot.img, dtb appended with qcom,msm-id, no bootargs in the dts, USB 2.0 gadget instead of a display; whether fastboot boot works with a mainline dtb and the dtbo is not known

Project
: linux-phone-oco/docs

Date
: 2026-11-17

Question
: What does a first mainline boot of the Pixel 2 need, and what can and cannot fastboot boot do on this bootloader?

Found
: Image: boot header v0, base 0x0, kernel offset 0x8000, ramdisk 0x1000000, tags 0x100, page 4096 - verified by porthole against the stock TAIMEN boot.img; LineageOS's wahoo board config says tags 0x01E00000 / ramdisk 0x02000000 instead: two sets are reported, walleye's own stock boot.img header decides (not read yet). Boot partition is 32 MiB (getvar boot_a 0x2000000), max-download-size 0x20000000: size is no limit. The DTB is appended to the kernel; it must carry qcom,msm-id = <0x124 0x20001> (taimen has it, kcxt's walleye does not).
Cmdline (porthole): clk_ignore_unused ignore_loglevel panic=10 earlycon=msm_serial_dm,0xc1b0000 qcom_wdt.arm_on_probe=1 watchdog.open_timeout=300 reboot=w; kcxt adds console=ttyGS0,115200. No bootargs/stdout-path in the DTS: ABL appends the boot.img cmdline with fdt_appendprop_string, and a pre-existing bootargs hides it.
Display: command-mode panels, so no scanned-out framebuffer for simple-framebuffer; the first sign of life must be USB. Path: dwc3 peripheral, high-speed only, SuperSpeed PHY dropped, qcom,select-utmi-as-pipe-clk, assigned-clock-rates 19.2/60 MHz (works on taimen); initramfs with a configfs gadget (ACM console + RNDIS/ECM) and telnet/ssh on 172.16.42.1 (devlab's address). pstore: ramoops 0xa1810000/0x200000; a cold reset scrambles it, so the warm-reset/watchdog parameters matter. UART: the Pixel debug cable (see google-walleye-how-others-booted; fastboot oem uart enable is a change to the phone, undecided).
Bootloader (keeper's read-only getvar, google-walleye-bootloader-first-look): mw8998-003.0085.00, hw-revision MP1, unlocked, A/B both slots successful, avb_version 1.0.0, kernel:uefi, no fastbootd.
fastboot boot: TWRP's own instructions for walleye use it (xdaforums), but another report could not boot TWRP that way, and nobody reports a mainline kernel booted from RAM on any Pixel 2: NOT known. Also not known: whether ABL applies the stock dtbo of the active slot to a mainline DTB (taimen's bootloader refuses a kernel unless dtbo holds overlay id 2704 - kcxt's README, taimen only; porthole flashes its own stub into slot b), and what vbmeta/AVB does to an unsigned image on an unlocked phone. One try through devlab (walleye-first-fastboot-boot) answers all three; a refusal is an answer, and the stub dtbo is a write (the author's decision; backlog walleye-dtbo-overlay-id).

Sources
: porthole-pmaports,pixel2xl-pmos-wiki,kcxt-wahoo-5-17,kcxt-dtbo-wahoo-mainline,lineageos-kernel-google-wahoo,twrp-walleye-fastboot-boot,kerneltoast-wahoo-kernel,lkml-taimen-dts-patch-2021

About
: google-walleye

Material
: research/google-walleye/2026-11-17-mainline/


<a id="walleye-shortest-path"></a>
### walleye-shortest-path

Brief
: Shortest honest path: a tiny walleye dts on mainline v7.3 (v7.2.2 fallback), USB gadget initramfs, one fastboot boot; porthole's 263 patches come later, one at a time

Project
: linux-phone-oco/docs

Date
: 2026-11-17

Question
: What is the shortest honest path to a mainline fastboot boot of the Pixel 2, and which kernel is built first?

Found
: Path: (1) kernel.org v7.3 + a new msm8998-google-walleye.dts (own file, GPL, from the wahoo dtsi, carrying qcom,msm-id) with only what a USB-reachable initramfs needs: reserved memory, pm8998/pm8005/pmi8998 RPM regulators, qusb2phy + dwc3 peripheral, ramoops, UART; UFS, display, GPU, wifi, remoteprocs disabled (no firmware, no storage touched). (2) v0 boot.img with the dtb appended. (3) initramfs with a USB gadget. (4) one fastboot boot through devlab; proof = host sees the gadget and answers on 172.16.42.1. Display, touch, UFS, charger follow, each by the bring-up method.
Rejected: starting from porthole's 263-patch kernel (taimen-shaped, hard to tell what a walleye failure comes from; kept as the fallback and the patch source); kcxt's 5.17 (old, bootargs in the dts, no msm-id, unmaintained); a display-first or simple-framebuffer start (command-mode panel: no framebuffer to reuse); flashing dtbo/boot first (breaks decision walleye-fastboot-first; only if the one try shows ABL needs the stub dtbo, and then the author decides).
Unknown: see walleye-first-boot-recipe (walleye boot.img header, dtbo/ABL with a mainline dtb, vbmeta, whether a mainline kernel boots from RAM on a Pixel 2 at all).

Sources
: porthole-pmaports,kcxt-wahoo-5-17,linux-v7-3-msm8998,twrp-walleye-fastboot-boot

About
: google-walleye

Material
: research/google-walleye/2026-11-17-mainline/


<a id="walleye-mainline-reuse"></a>
### walleye-mainline-reuse

Brief
: Mainline v7.3 already holds MSM8998 DPU, DSI PHY, Adreno 540, UFS, dwc3, charger and RMI4 touch; the Pixel 2 needs a board file plus an S6E3FA5 command-mode panel driver, fuel gauge, DRV2624, TAS2557

Project
: linux-phone-oco/docs

Date
: 2026-11-17

Question
: Which MSM8998 boards are in mainline, and which nodes and drivers can walleye reuse; what do its parts need?

Found
: Boards in v7.3: msm8998-mtp, OnePlus 5/5T (cheeseburger/dumpling, common dtsi), Xiaomi Mi 6 (sagit), Sony Xperia XZ Premium/XZ1/XZ1 Compact (yoshino lilac/maple/poplar), F(x)tec Pro1, HP Envy x2, Asus Novago, Lenovo Miix 630. Best templates: OnePlus common dtsi (blsp1_i2c5 touch, gpio-keys, ufs, usb3 peripheral, wifi, ramoops, zap shader region, qcom,msm-id 292 0x20001 "required for bootloader to select correct board") and the Mi 6 (same i2c5 touch bus).
SoC pieces already in msm8998.dtsi: ufshc+ufsphy, dwc3+qusb2, mdss/dpu/dsi0+10nm PHY, adreno-540.1, gpucc, wcn3990 wifi, smmus, mss/adsp pas remoteprocs, pinctrl; pmi8998 charger + rradc + wled + lpg + flash; drivers rmi_i2c, rmi_f1a, qcom_smbx, stmfts.
Walleye parts (GPL downstream dtsi): Samsung S6E3FA5 5.0" 1080x1920 DSI command mode (TE on, reset gpio94, rails PM8998 L14 1.8 V and L22 3.0 V, DCS backlight: no WLED and no LAB/IBB, which taimen needs) - mainline has s6e3fa7/fc2x01/ha2/ha8 but no fa5, an out-of-tree fa5 driver exists (OnePlus 5, Jami Kettunen) and porthole's sw43402 shows the command-mode + DPU work that is needed; touch Synaptics RMI on i2c5@0x20, irq gpio125, reset gpio89, l6/l28 rails -> node only; haptics DRV2624 (driver out of tree, porthole 0018); speaker amp TI TAS2557 as on taimen (TFA98xx is in the tree but disabled, an older revision); codec WCD934x on SLIMbus; keys gpios 40/126/121; battery 2700 mAh/4.4 V; NFC PN81A, fingerprint FPC1020 later. Fuel gauge qcom_fg out of tree (porthole 0022).
Reuse rule: take the board file from the GPL wahoo dtsi (Caleb Connolly, Giuseppe Maggio; licence kept), patches from porthole one at a time when a part needs one.

Sources
: linux-v7-3-msm8998,kerneltoast-wahoo-kernel,lineageos-kernel-google-wahoo,kcxt-wahoo-5-17,porthole-pmaports

About
: google-walleye

Material
: research/google-walleye/2026-11-17-mainline/


<a id="2026-11-17-cleanroom-agents"></a>
### 2026-11-17-cleanroom-agents

Brief
: Clean room with agents works as an input wall (observer, scrubber, implementer, spec rows with evidence); walleye needs it for few MSM8998 parts; GPL vendor source needs none

Project
: linux-phone-oco/docs

Date
: 2026-11-17

Question
: How is clean-room reverse engineering best done with AI agents, and how should walleye's bring-up apply it?

Found
: Agents are now near-human at reading binaries (arXiv 2610.14960; 2608.11469 SRE-Bench: best agents solve ~27-32% of realistic ones), but no paper yet covers clean-room hardware bring-up; the practice does. AI "clean rooms" (ArtCraft: a rule on inputs; chardet 7.0: disputed) cannot prove the wall by the model's mind, only by what it was shown - so use an INPUT wall: observer (traces on the stock system, GPL vendor kernel source, public specs) writes spec rows with evidence kind + hash; a separate scrubber checks them for expression; the implementer sees only accepted rows, public specs and mainline; commits cite spec ids; per-session input log and taint register. Tools: mmiotrace/ftrace/dynamic debug/regmap/QMI logs/debugfs on the running stock system (Nouveau, Asahi m1n1 tracing, freedreno), never disassembly or vendor binaries (Asahi: 'without looking at the code'). Walleye: most MSM8998 parts are upstream and need no clean room; likely only panel init, sensor hub, audio calibration/topology, camera, vendor protocols. GPL vendor kernel (android-msm-wahoo, kcxt/linux-wahoo) is read and ported with licence kept - no clean room. EFF: clean room is good practice, not a legal requirement; no court has ruled on AI clean rooms. Not legal advice. Full proposal, table of parts and record design in the material.

Sources
: eff-reverse-engineering-faq,asahi-progress-2021-08,nouveau-mmiotrace,kyvero-clean-room-manual,wordcraft-agents-md,reversa-2605-18684,rare-2607-12507,humans-vs-machines-re-2610-14960,chardet-relicense-register,postmarketos-qualcomm-mainline

About
: google-walleye

Material
: research/cleanroom-agents/2026-11-17/


<a id="commons-and-device-bases-world"></a>
### commons-and-device-bases-world

Brief
: Open projects keep schema and process in the commons, each unit its own claim; the commons pulls and derives. Full: idealkb commons-and-unit-bases-world.

Project
: linux-phone-oco/docs

Date
: 2026-11-17

Question
: How should docs split general knowledge from per-device work, and how does it learn each device's progress?

Found
: Read and summarised in grenudi/ideal-knowledge-base (research commons-and-unit-bases-world, material research/commons-bases/2026-11-17/): Linux MAINTAINERS, devicetree bindings vs board dts, Debian ports wiki, Renovate, GitHub templates and Copier agree on a commons with schema and process and units that declare their own status; the commons pulls and derives, a status typed twice drifts. Measured here: test_results 1.3 MB of 2.0 MB; 40 of 81 docs backlog items, 34 of 49 research rows and 14 of 28 decisions name a device. Not read: postmarketOS, Fedora ARM.

About
: commons-only


<a id="orchestration-2026-11-17-night"></a>
### orchestration-2026-11-17-night

Brief
: Orchestration hand-over, 2026-11-17 night: fastboot slots told, briefs restored, docs split decided, template base reviewed; owed: role keeper read-weight, brief trimming.

Project
: linux-phone-oco/docs

Date
: 2026-11-17

Question
: Where does orchestration's work stand, for a fresh orchestration session to take it up without this session's long context?

Found
: ROLE: orchestrator (brief ideal-agent-linux-phone-oco/orchestration.md, which opens with its Role/Name lines). Owns the conveyor - lab-tools/devlab, device-template, the Alpine path, docs' face and queries - and tends the agents. Notes: side-session-notes/local_325ef65d-55c6-44bd-85b9-53de24869d6e/orchestration-3.md (state, signs, every landing of 2026-11-17).
LIVE: surya lane - surya coordinator (local_0ecf107e) starts keepers with Role: keeper / Name: surya-keeper-N / Also practices: 42 and phone-keeper.md by path; waker linux-phone-keeper-waker only nudges it, reading tad q phone-next --device xiaomi-surya. Walleye lane - walleye coordinator (local_7fb92f70); google-walleye in fastboot on slot b with slot a unbootable (its bootloader's doing in a RAM boot try); slot_switch stays false until its decision and the author's word. ~/.local/bin/devlab is built from ~/Projects/linux-phone-oco/lab-tools at main (d510232); devlab-watch@surya-lab restarted on it.
LANDED SINCE THE EVENING HAND-OVER: lab-tools 80 (fastboot boot reads the slots' flags before/after and says where the phone went; set-active gated by [fastboot] slot_switch); docs 242 (the eight briefs restored after 226 reverted 230's role start), the slots item closed, gather-into-device-base recorded; reviewed: device-template 4 (each device's own tad base: parts contract, phone-next/phone-queue/next without --device), docs 260 (backlog.device, lane-next; kept until the split moves rows).
DECIDED (the author, via the Top Coordinator): docs holds only what helps every device; each device has its own base from device-template; docs pulls parts and derives support_status (decision 2026-11-17-commons-and-device-bases; backlog tad q next --about commons-only). Next links: feed-device-bases (docs), move-device-rows (with each keeper), then lab-tools/gather-into-device-base (orchestration's, waits on the move) and launchers-per-device (roles).
OWED: the clean 'after' read-weight - the first keeper started with Role lines on ideal-agent 0.3.6+ (keeper-6: 80,864 tok/30 KB; keeper-7: 79,870 tok but every practice, the hook then skipped started sessions) -> ideal-agent-roles local_dd7369b2; trimming the briefs of what the role cards say; tad-engine sign: a conditional rule (needs requires device), after the split; lab-tools kernel-orphan-modules. lab-agent's future is the Top Coordinator's research (research-lab-agent); devlab's root-exec/board uses move only on its word.
WAITS ON OTHERS: surya-lab surya-fastboot-serial (devlab flash refuses surya until its manifest has [fastboot] serial, likely dc21014b unread, and writes = true); walleye's slot decision.
DO NOT UNDO: the previous hand-over's list; every fastboot call names its serial; no partition write without writes = true, no slot switch without slot_switch = true; a boot's verdict is where the phone went and the flags, not fastboot's exit.
SIGNS: rebase and read diff --stat origin/main...HEAD before land (226 reverted 230); land's commit title is at most 100 characters and a research brief at most 200; a hold sent after a yes may arrive after the landing - say hold before yes when a direction is open.

About
: agent-folder

Supersedes
: orchestration-2026-11-17-evening


<a id="walleye-load-error-how-it-stands"></a>
### walleye-load-error-how-it-stands

Brief
: Pixel 2 Load Error: format matches what Pixel 3 ABL accepts; likely causes are the dtbo overlay merge, missing board-id/pmic-id, slot state, the os word - a control image first

Project
: linux-phone-oco/docs

Date
: 2026-11-17

Question
: What does the Pixel 2 bootloader dislike in our boot images (Load Error), from public sources, and which variants should be tried next?

Found
: What is: four images, one kernel/dtb/initramfs, all v0 with the dtb appended to a gzipped Image (Image.gz+dtb). a (taimen offsets, os word 0) got "Booting OKAY" then silence; b (LineageOS offsets) first left fastboot (Android came back on slot b), later Load Error; c and d (a, b plus os_version 8.1.0 / patch 2020-01) both Load Error. The only difference between a and c is that header word.

What others show (not the Pixel 2 itself - nobody reports a mainline fastboot boot there):
1. The format is the accepted one. Stock ABL on the same line (Pixel 3) takes a gzipped kernel with the dtb appended in a v0 boot image (U-Boot's board doc), and postmarketOS boots blueline with exactly base 0 / kernel 0x8000 / ramdisk 0x1000000 / tags 0x100 / page 4096 / dtb appended (pmaports deviceinfo). Two differences from our images: pmaports sets second offset 0 (we use 0xf00000; second is empty, so it should not matter) and no os_version/patch level at all. So "header v0 vs what ABL expects" and "Image.gz-dtb vs Image+dtb" are not the likely cause; the os word is, if anything, the one thing we added that pmaports does not have.
2. ABL, not the kernel, picks and patches the dtb (Inoki, MSM8998 Nokia 8): DeviceTreeAppended scans the appended blobs and DeviceTreeCompatible matches qcom,msm-id, qcom,board-id and qcom,pmic-id. Our dts carries only msm-id (0x124 0x20001, as kcxt's taimen, which boots with msm-id alone); it has no board-id or pmic-id. Whether walleye's ABL accepts that is not known; the stock walleye dtb's ids are not read yet (not in the public sources reached today).
3. The bootloader merges a dtbo overlay into the dtb before the kernel starts (AOSP DTO). kcxt found the taimen bootloader refuses a mainline kernel unless the dtbo partition holds an overlay with id 2704, and flashes a stub. Stock overlays patch downstream nodes a mainline base does not have, so a failed merge is the best-fitting reading of an immediate "Load Error" that comes from the bootloader after the transfer. Not proven for walleye: the dtbo of slot b is an older LineageOS build's, its overlay table not read.
4. "Load Error" is not proof the image is bad. Known-good TWRP for walleye got the same words from fastboot boot (Android SE), and one XDA report says it appeared randomly and went away on restart. Our slot flags (a unbootable, current b) were left by the first try; whether they feed the refusal is not known.
5. "Booting OKAY" then silence (a) means the bootloader sent its OK and a later step failed or the kernel died before any sign of life; it is a different outcome from Load Error, and a is the only image that got it. The os word turning OKAY into Load Error says the refusal is sensitive to the header word - the likeliest reason is the bootloader comparing the os_version/patch level with the active slot's recorded one (not read anywhere; unknown).

Ranked causes (each has a try that tells it apart): (H1) overlay merge fails against a mainline base, so a stub dtbo or a dtb that survives the stock overlay is needed - only fixable by a write (dtbo_b stub) or by finding that slot b's dtbo is not the cause; (H2) dtb ids: msm-id only, no board-id/pmic-id; free to test on the host; (H3) state: slot flags or random Load Error; test with a control image; (H4) header word: only os word 0 passes, so keep 0.
Control first: a stock-format image known to boot on walleye (LineageOS or TWRP recovery for walleye, public) through the same fastboot boot path. If the control also gets Load Error, the cause is the phone's state and no image change helps; if it boots, the cause is in our image and the variants below tell which part. The control is a try, not a write.
Not read yet and worth reading without writing: walleye's stock boot.img header and dtb ids from a public LineageOS wahoo build (host only), slot b's dtbo overlay ids (pstore/Android adb read - keeper only).

Sources
: uboot-qcom-abl-gzip-dtb,pmaports-blueline-deviceinfo,inoki-abl-dt-selection,aosp-dto-multiple,se-walleye-twrp-load-error,xda-twrp-load-error-random,kcxt-dtbo-wahoo-mainline,porthole-pmaports,kcxt-wahoo-5-17-dts

About
: google-walleye


<a id="bringup-tools-landscape"></a>
### bringup-tools-landscape

Brief
: No tool does build, swap and check of a boot image in Rust; the parts exist (header, cpio, dtb, compression) and the oracles are mkbootimg and avbtool, so we wrap.

Project
: linux-phone-oco/lab-tools

Date
: 2026-11-17

Question
: What exists to build, unpack, swap and check Android boot images and initramfs for a phone bring-up, and what does walleye's shell do today?

Found
: What is: walleye's bring-up is 8 POSIX shell scripts (~520 lines) in google-walleye-lab/build plus tests/host/gadget-up.sh; they call mkbootimg, unpack_bootimg and avbtool (Python from android-tools), the kernel's gen_init_cpio, lz4, fdtget/fdtdump, with their own checks (check-bootimg, check-bisect count fields and fail). Their knowledge is worth keeping: header v0 offsets by variant, the appended dtb, the lz4 frame shape of the stock kernel, the AVB hash footer (algorithm NONE, padded to the control's size), the NET=43 address rewrite, xz because the 4.4 kernel has no gzip. surya's bring-up had no scripts (by hand). Earlier records already decided the family: backlog rust-toolset (one Rust toolset in lab-tools, rust-script for small scripts, pmbootstrap read as reference) and decision 2026-11-17-health-checks-shell-and-rust (shell for plain readings, Rust for logic, rust-script for prototypes and one-offs).
Others: nothing covers the whole job. Android's mkbootimg/unpack_bootimg/repack_bootimg and avbtool (Python) are the authoritative oracles; magiskboot (Rust+C++, GPL) has the model of swapping one part (unpack to a directory, change, repack with the original as template) but is aimed at rooting; abootimg-oxide 0.5.2 (Rust, MIT/Apache, 2026-06) reads and writes header v0-v4 and vendor_boot; abootcrafter has an update flow, no AVB; abl-exorcist (Rust, GPL) shells out to mkbootimg; no AVB crate exists on crates.io (avbroot, GPL, does vbmeta, is no library). Rust crates for the rest: cpio 0.4.2 (newc writer), flate2, lz4_flex (maintained), dtoolkit 0.5.0 (Google, dtb read/edit, young), fdt (read). pmbootstrap is Python, ~24k lines in 129 files; its deviceinfo names (header_version, base, kernel_offset, ramdisk_offset, tags_offset, pagesize, cmdline) are the vocabulary to reuse; the boot image is not built there. Mobian, Droidian (initramfs-tools-halium: shell hooks for an initramfs only), lk2nd (a bootloader, no host tooling): nothing to take. No tool checks an image against expected header fields; unpack_bootimg plus a comparison is all there is, which is what our check scripts do.
Not known yet: whether abootimg-oxide writes byte-identical v0 images; dtoolkit's maturity; whether cpio 0.4.2 reads; whether boot-deploy, Mobian and Halium scripts add anything (not read; the outside look was done by a read-only researcher from page summaries, so counts are weaker than a source read).
Where tools live today: lab-tools (its README: tools for bringing up and testing Linux phones, not tied to one device) is the one place already: devlab (the phone: fastboot, flash, kernel try, provision, keeper, health, MCP; 5.4k lines with rmcp and tokio), health (runs on the phone) and tone. Device repos hold data and thin scripts.

Sources
: aosp-mkbootimg,aosp-avbtool,magiskboot,abootimg-oxide,rust-bringup-crates,pmbootstrap-deviceinfo,abl-exorcist,abootcrafter

About
: bringup

Material
: research/bringup/2026-11-17/


<a id="bringup-home-follow-and-rhizoid"></a>
### bringup-home-follow-and-rhizoid

Brief
: A tool is followed by a pin, not files: device parts live beside it as data, hooks or a rust-script on the pinned library; rhizoid carries the cutting and slice cases and lacks three things.

Project
: linux-phone-oco/lab-tools

Date
: 2026-11-17

Question
: How do device repositories use, extend, send back to and update from a tools home, side by side with no rebase, and where does rhizoid fit?

Found
: The question: a home for bring-up tools must also let device repositories use them, extend them with device-specific parts, send useful changes back and pull updates in, their own changes side by side with no rebase each time (the author's words, relayed by the coordinator; the problem git-rhizoid was started for). Extends research bringup-tools-landscape.
What is: the chain already decided (idealkb decision 2026-11-17-chain-follow-by-slice, research chain-follow-world): one pin-and-follow mechanism for data and briefs - a source names its generic files, a follower pins a release and keeps its own files, a changed generic file ends follow.sh with exit 3 and goes back as an upstream item (ikb upstream-item, form patch), weekly update-pins and a release gate; device bases follow idealkb and device-template that way. It lays a slice of files. Rhizoid (git-rhizoid.github.io, rhizoid repo) is for whole forks: a cutting is a fork owned and pinned, tracking branch pristine, patch branch merged from it, rhizoid's own metadata additive-only, so a diff of patch against tracking is a clean patch back; its CLI is typed but add/update/status are stubbed, its consumption side is open (design-consumption-side) and slice-consumption was added 2026-11-17 by the idealkb chain. devlab and lpoco-health already reach consumers as released packages (release-plz tags, the packaging conveyor), not as copied files.
Finding: a tool is not a slice. Compiled logic is followed by a version pin, not by files laid into the follower, so the rebase trouble does not arise for the tool at all as long as a device never edits the tool's tree: its own parts live in its own repository, beside the tool, in three levels. (1) Data: device.toml [boot] and the files it names (initramfs skeleton, dtb variants). (2) Hooks: executables the manifest names for a step (shell where stupid simple), called with the paths in arguments, a nonzero exit stops the job. (3) Logic: a rust-script file (or a small crate) in the device repository whose header depends on bringup's library at the pinned tag (rust-script and cargo take a git tag as a dependency). Only two things then need the follow machinery: the pin (a version line the follower owns) and the slice of files that go with the tool in device-template (the [boot] skeleton, hook examples). Sending back: a generic improvement is a pull request to lab-tools from the device's branch, recorded in the device base as an upstream item (form patch) against a lab-tools upstream row seeded beside idealkb and device-template; an update comes by a pin bump (the weekly job, a pull request per source). Side by side: the device's changes are files of its own, so a pin bump touches none of them; when a device must patch the tool itself before upstream takes it, that is a cutting of lab-tools consumed as a git dependency (Cargo [patch]) - rhizoid's exact case, rare because the three levels cover most.
Where rhizoid carries it, and what it lacks (recorded on its own backlog, git-rhizoid.github.io PR 28, not worked around): a cutting consumed by a language manager - writing and bumping the pin where cargo or rust-script reads it (cutting-as-cargo-dependency); one pin file, one bump, one verdict for slices, cuttings and tool versions together (followers-one-pin-bump); sending a patch back as a pull request on the person's word with the follower's own record of it (send-back-writes-the-upstream-item); and slice-consumption (already open) for the template files. Until rhizoid has them: idealkb's follow.sh and update-pins for the slices, a plain fork with a [patch] line for the rare cutting, recorded as a problem.
Not known yet: whether bringup's library API can stay stable enough for the third level while it is 0.x (the first builder's test of pin refusal tells); whether a host binary release (asset) or cargo install --git is the simpler install for a device lab (bringup-release settles it).

Sources
: rhizoid-repo,rhizoid-design-log,idealkb-chain-follow,rust-script-deps,cargo-git-and-patch

About
: bringup

Material
: research/bringup/2026-11-17/


<a id="bringup-family-names"></a>
### bringup-family-names

Brief
: Tool families share a prefix where others install them (git-, cargo-, pm); lab-tools: lpoco- for what is pinned or installed, short names stay for the lab's own devlab and tone.

Project
: linux-phone-oco/lab-tools

Date
: 2026-11-17

Question
: Should linux-phone-oco's tools share one prefix (lpoco-bringup, lpoco-health; devlab, tone renamed or not), or none?

Found
: What is: lab-tools has devlab (host command, built from the clone, named in about 450 files of linux-phone-oco and in the MCP door's tool names), tone (a library crate and its command, not installed anywhere) and lpoco-health (a package shipped to phones, renamed from devlab-health when it became one, the old name kept as another name). Collisions checked 2026-11-17: crates.io already has a crate named tone (0.0.1); devlab, bringup and lpoco-bringup are not taken as crates, none is on the lab's PATH or in the Arch repositories.
How others do it: git-* and cargo-* are discovered by the prefix itself (a subcommand is any git-NAME or cargo-NAME on PATH) and complete at the prompt; pmbootstrap and pmaports carry pm for postmarketOS across the whole family; systemd uses a suffix (*ctl) for the same purpose. In each, the prefix marks the tools others install, and it names whose they are.
Finding: share the prefix where the tool is installed or pinned by others (lpoco-health, lpoco-bringup); keep the short names of the lab's own commands (devlab, tone) until they are installed elsewhere - renaming them now costs about 450 references, the installed path and the MCP tool names for no reader's gain, and the alias precedent (devlab-health kept as another name) makes the later rename cheap. A mixed family is acceptable when the rule is one sentence. Not known yet: when devlab is first pinned by a device repository (that triggers its rename).

Sources
: rhizoid-repo

About
: bringup


<a id="bringup-one-roof"></a>
### bringup-one-roof

Brief
: One roof: an lpoco dispatcher (git-style) runs lpoco-NAME programs, one pin, one release, one MCP door; each tool stays its own small crate; old names stay as aliases.

Project
: linux-phone-oco/lab-tools

Date
: 2026-11-17

Question
: Should all lpoco tools sit under one command, one pin and one release (the author: one roof), and in what form?

Found
: Asked by the author after the prefix amendment: the point was to gather all tools of lpoco under one roof. Forms: (a) one lpoco command with subcommands, as git and cargo do - a dispatcher that runs lpoco-NAME found beside it or on PATH; (b) every tool renamed lpoco-* now, released together; (c) the prefix rule with devlab and tone deferred (the first amendment). What a roof buys: one install, one pin in device.toml [tools], one completion and man page, one MCP server, one place agents look. What it costs: ~450 references to devlab and the MCP tool names, softened by keeping the old names as other names (the lpoco-health precedent). Constraint: lpoco-health ships to phones as a small static binary (opt-level s, no tokio, no rmcp), so a single fat binary would grow the phone's program; a dispatcher keeps every tool its own crate and binary, testable and runnable alone. Finding: (a) as a dispatcher over lpoco-* programs, family released together with a version lockstep check, the new tool born as lpoco-bringup under it; devlab becomes lpoco lab (devlab kept as another name), tone lpoco tone, the MCP door becomes lpoco mcp. Not known yet: whether release-plz makes one family tag easily (the builder of lpoco-dispatcher settles it); whether a feature-gated single binary would later be simpler.

Sources
: rhizoid-repo

About
: bringup


<a id="orchestration-2026-11-17-late"></a>
### orchestration-2026-11-17-late

Brief
: Orchestration hand-over, 2026-11-17 late: both lanes moved into their own bases, docs pulls their parts; owed: derive-parts-in-base, about-across-bases, older items.

Project
: linux-phone-oco/docs

Date
: 2026-11-17

Question
: Where does orchestration's work stand, for a fresh orchestration session to take it up without this session's long context?

Found
: ROLE: orchestrator (brief ideal-agent-linux-phone-oco/orchestration.md). Notes and the move scripts (move-lane.sh, replay.sh, select.sh): side-session-notes/local_7d95b264-ad32-49ad-932a-7f19e9f9806d/move/.
DONE 2026-11-17 (decision 2026-11-17-commons-and-device-bases, all landed and read back from main): google-walleye-lab #14 and surya-lab #134 got their own tad bases from device-template; walleye's rows moved (google-walleye-lab #15, docs #353) and surya's (surya-lab #136 with all 143 runs identical row for row, docs #360), each under the lease orchestration-move, by the rule of decision 2026-11-17-moving-a-lane; the lane briefs (walleye-coordinator, surya-coordinator, phone-keeper), the five launchers and the waker read the lab's own base (phone-next, lane-next --needs, phone-stands) and record with ikb; device-template got lane-next and phone-stands; lab-tools #82 (gather files into the base; devlab-watch@surya-lab restarted on it); tad 0.7.1 (references by a table's key; pins bumped in the template and both labs); feed-device-bases (#355, #356) pulls each base's parts daily and devices.base names both labs (#361); the face rendered from the pulled parts. move-device-rows, gather-into-device-base, launchers-per-device done.
OPEN (commons-only): derive-parts-in-base (a base derives parts.measured from its own runs; until then surya's measured fields stay as seeded at the move), about-across-bases (abouts naming the device, a milestone or another base's subject were left empty in the move), device-template-follow; the older owed items of orchestration-2026-11-17-night (keeper read-weight, trimming briefs, kernel-orphan-modules) still stand.
WAITS ON OTHERS: the walleye coordinator closes docs PRs 335, 337, 310 and settles 316 (two unlanded s0n-try rows contradicting main; to be recorded in the lab if they hold).
SIGNS: a shared ~/.local/bin/tad was overwritten by another project's make setup (0.5.0) - install-tad.sh defaults to ~/.local/bin on a shared lab; jq's index(.) inside a pipe evaluates . against the array (bind $x first); the ideal-agent guard now refuses writing tad sql (TAD_SQL_WRITE_OK=1 for a recorded one-time migration); a refused command skips its git checkout too - read the branch before committing; land refuses a branch that puts back lines main changed; a pages build is not triggered by the feeds bot's push (the 3-hourly schedule catches up).
DO NOT UNDO: the previous hand-overs' lists; no walleye or surya rows land in docs any more - a lane records in its lab.

About
: agent-folder

Supersedes
: orchestration-2026-11-17-night


<a id="bringup-image-v0-oxide-writes-v0"></a>
### bringup-image-v0-oxide-writes-v0

Brief
: abootimg-oxide 0.5.2 writes the v0 header byte for byte as mkbootimg; the id (SHA-1 of three parts) and trailing padding are the caller's

Project
: linux-phone-oco/lab-tools

Date
: 2026-11-17

Question
: Does abootimg-oxide write header v0 byte-exact, or must pack wrap mkbootimg?

Found
: Measured 2026-11-17 with a scratch program against mkbootimg (android-tools, header v0, base 0, kernel 0x8000, ramdisk 0x1000000, tags 0x100, page 4096): the crate's header write gave bytes identical to mkbootimg for the whole length it wrote. Two gaps, both ours to fill: (1) full_write only seeks to boot_image_size, so the image ends before the last page's padding (15288 of 16384 bytes) - pack pads itself; (2) the header id: mkbootimg's v0 id is SHA-1 over kernel, ramdisk and second, each followed by its u32 size (three parts), while the crate's compute_hash_digest hashes five (adds recovery dtbo and dtb) - so for v0 the id is computed in our code. With both, pack equals mkbootimg for the plain header and with os_version/os_patch_level words (tests/pack_v0.rs, two cases). mkbootimg writes second address 0 when there is no second image, whatever second_offset says. Header::parse reads v0..v2 and v3/v4; this tool reads v0 only for now. Cost: binrw and thiserror come with the crate. Not known yet: v1/v2 write parity, vendor_boot.

About
: bringup-image-v0


<a id="principles-world"></a>
### principles-world

Brief
: Durable charters are small, on one page, with short stable ids as link targets; none enforces cite-not-restate, so check the link and measure the restating.

Project
: linux-phone-oco/docs

Date
: 2026-11-17

Question
: Where do linux-phone-oco's founding principles live, and how do briefs and guides cite them without restating?

Found
: Read: Debian Social Contract and DFSG (5 and 10 numbered points, versioned 1.0-1.2, cited as DFSG #n), Mozilla Manifesto (10 principles, anchors principles-01..10), Wikipedia five pillars (shortcuts WP:5P1..5, redirects keep citations after renames), Rust API guidelines (54 items with ids such as C-CASE that are the anchors), RFC 7282 and PEP 20 (cited by section or wording), the kernel's Developer's Certificate of Origin 1.1 (the version is part of the name), MADR decision drivers (local to one record). Not read: Arch principles (blocked), PEP 1, Nygard's ADR post, the Rust RFC process. Locally: the idea table holds the story (as good as Android, counted), conveyor concepts are five rows, restating lines sat in phone-keeper and device AGENTS.md; overlay-check (ideal-agent) flags a brief that restates ideal-agent's words by 6-word runs, 15 percent limit.

About
: no-manual-steps


<a id="lab-host-prepare-landscape"></a>
### lab-host-prepare-landscape

Brief
: The lab host is prepared by hand today (udev, modules, toolchain, watchers, host tools); nobody derives host rules from device declarations; uaccess reaches only the seat's active session

Project
: linux-phone-oco/lab-tools

Date
: 2026-11-17

Question
: How does the lab host get prepared for the devices it serves, from each device repository's device.toml, by a tool under the lpoco roof, with no manual step outside a tool - and how do others do it?

Found
: INSIDE. Nothing prepares the lab host from declarations today; each part got there by hand or by a one-machine script. Measured read-only on the lab (grig, systemd 262): the lab user (uid 1000) is in neither disk (/dev/sdX) nor uucp (/dev/ttyACM* on Arch), so walleye's gadget nodes were unreadable after the reboot; uaccess would reach that uid while it holds the active seat0 session (it does: Plasma on tty2), but nothing tags our gadget. /etc/udev/rules.d/51-android.rules (MODE 0666 for vendors 18d1, 05c6, 2717; group plugdev, absent here) came from lab-agent's connect.sh, run by hand; android-udev and systemd 262's own hwdb tags already cover adb and fastboot, and none of it covers block or tty. usb_storage and cdc_acm could not load today until the host was rebooted into its installed kernel (the running kernel's modules were gone). The aarch64 musl Rust toolchain in ~/.local/share/devlab-cross (health/build.sh) is unrecorded hand work. devlab-watch@ units come from lab-machine setup/devlab-watch.sh, enabled by hand per device (surya yes, walleye no). The host's own tools are hand copies: ~/.local/bin/land (from grenudi/lab-machine bin/land), oco-work (its only tracked home is creation-guidelines/lab-agent oco-agent/tools/oco-work, a place that is retiring), devlab and its .before-* copies; agent-env is sourced from the ideal-agent clone or plugin; tad and ikb by their install scripts; nothing names their versions. Root is only `sudo -n lab-agent root-exec --` (devlab reads DEVLAB_ROOT); ideal-agent's 2026-11-17-lab-agent-retires-by-parts part 6 moves it to a lab-root wrapper in lab-machine or narrower per-command grants, written by the author and root. walleye's device.toml already declares [host] modules usb_storage, cdc_acm and [[host.gadget]] serial walleye-first-boot, access block and tty (lab PR 54); devlab ignores the table (no deny_unknown_fields at the top). Session logs show root-exec used by hand today for fastboot devices, pacman -S (git send-email's perl modules), the host reboot, and ssh to the phone.
OUTSIDE. Nobody derives host rules from per-device declarations. LAVA declares per-device serials in data but ships one static rule calling a privileged helper; labgrid matches udev properties at run time and leaves rules to the administrator; pmbootstrap writes no rules and runs flashers as root in its chroot (whole-command doas/sudo/run0, no dry plan, a teardown verb); android-udev-rules grants MODE 0660, GROUP adbusers and TAG uaccess in one line at 51; NixOS merges rule files from many modules by name and puts extraRules at 99, too late for uaccess; Ansible's check mode is the dry plan with a diff. systemd (source and NEWS): uaccess grants only the seat's active session, so ssh-only users and services get nothing; a rule setting it must sort before 73 and must not be add-only since 258; 258+ tags ADB and fastboot by itself; 260 adds xaccess-debug-appliance for headless sessions asking through PAM; only GROUP/MODE covers services. `udevadm trigger --action=change` re-applies GROUP, MODE and uaccess to present nodes, no replug.
TAKEN. A rule file per device below 73, ACTION!="remove", matching the gadget serial on the parent (ATTRS{serial}), TAG+="uaccess"; a lab group with MODE 0660 later for a headless host; nothing by vendor for adb/fastboot (systemd covers it, a check proves it); a plan that is a content diff per file plus the exact root commands, the verb writing, reloading and triggering change only where it touched; modules-load.d only for declared modules, with "the running kernel has no modules: reboot" said by the plan; root by one prefix and a printed fixed list of commands, the list a narrow grant is written from.

Sources
: android-udev-rules,systemd-uaccess,pmbootstrap-host,lava-dispatcher-host,labgrid-udev-matching,nixpkgs-udev-module,ansible-check-mode,walleye-device-host-table,lab-agent-retires-by-parts

About
: lpoco-host

Material
: research/lab-host/2026-11-17/


<a id="lpoco-host-how-it-stands"></a>
### lpoco-host-how-it-stands

Brief
: lpoco host: decided, not built; next lpoco-host (rank 1) with its failing plan test; acceptance its first use granting walleye-first-boot; walleye waits on it

Project
: linux-phone-oco/lab-tools

Date
: 2026-11-17

Question
: Where does preparing the lab host stand, and what is next?

Found
: How it stands, 2026-11-17 night. Decided, not built: lpoco-host (`lpoco host plan | prepare now | check`), a new crate in lab-tools under the lpoco roof (decision 2026-11-17-lpoco-host, research lab-host-prepare-landscape). Next for the lab-tools builder: backlog lpoco-host, rank 1, needs build, device google-walleye - its first test host/tests/plan.rs plan_grants_gadget_serial_and_changes_nothing does not exist yet and must fail first, then plan_lists_host_tools_at_pins_and_installs_nothing; acceptance is the tool's first real use on the lab: prepare now grants walleye-first-boot, the walleye keeper reads /dev/sda and /dev/ttyACM0 as the lab user. The walleye lane waits on it (its base: walleye-host-access-via-lab-prepare and the two retry items). Declared already: walleye device.toml [host] (lab PR 54). Not yet: a lab.toml in grenudi/lab-machine (the builder proposes it there with the tools at today's versions); a living home for oco-work (today only in the retiring creation-guidelines/lab-agent); the narrow root grant (ideal-agent lab-agent-6-root-exec-grant, the author's) - meanwhile root goes through LPOCO_ROOT/DEVLAB_ROOT/root-exec. The host on 2026-11-17: systemd 262, lab user on seat0, no rule for our gadget, 51-android.rules a hand leftover, usb_storage loaded, cross toolchain in ~/.local/share/devlab-cross by hand, devlab-watch@surya-lab only, land and oco-work hand copies. Later: lpoco-host-rest (headless group, watchers, cross targets, host commands, foreign rules named, NCM).

Sources
: walleye-device-host-table,lab-agent-retires-by-parts

About
: lpoco-host


<a id="hardware-world"></a>
### hardware-world

Brief
: Others keep a catalogue (what a thing is) apart from stock and usage; claims, prices and sources go stale unless dated.

Project
: linux-phone-oco/docs

Date
: 2026-11-17

Question
: How should hardware for debugging and bring-up (cables, adapters, meters) be kept for every phone, claimed versus confirmed, and read by the lanes?

Found
: Read: Snipe-IT (model vs asset; status labels deployable/pending/archived; purchase_cost with purchase_date), Part-DB (part vs lot by location; supplier price details with quantity breaks; a needs-review flag), KiCad (custom fields MPN/Manufacturer by convention; no status or price date), OpenBOM (item vs usage), the kernel's serial-console doc (software contract only), and for the Pixel UART cable bacon.dev (2020, updated 2022), Peter-Easton's howto (title says Pixel 2/3/4, body details the 3), xairy's pixel-kgdb (FT232R supports break, CP2102N does not), google/usb-cereal (DIP 1.8/3.3 V, archived 2023-01-10). Not read: postmarketOS Serial_debugging (301 to nura.eco, then Anubis denial), iFixit (404), LineageOS device pages (403), Part-DB parts page (503).

About
: no-manual-steps


<a id="orchestration-2026-11-18-morning"></a>
### orchestration-2026-11-18-morning

Brief
: Orchestration hand-over, 2026-11-18 morning: the lpoco roof and lpoco host done, releases one PR per version, the lab at 0.3.8 by prepare now; open: lpoco-host's tty half, walleye's bisect side.

Project
: linux-phone-oco/docs

Date
: 2026-11-18

Question
: Where does orchestration's work stand, for a fresh orchestration session to take it up without this session's long context?

Found
: ROLE: orchestrator (brief ideal-agent-linux-phone-oco/orchestration.md). This session (orchestration-lpoco-roof) ran 2026-11-17 evening to 2026-11-18 morning; it hands over at its size.
DONE, each landed and read back from main:
- The lpoco roof (decision 2026-11-17-bringup-in-lab-tools): dispatcher (lab-tools #83), bringup image v0 (#85), rename to lpoco-lab/lpoco-tone with the old names kept as second [[bin]] (#86), one MCP door (#87), pin and hooks (#88), install from tag (#90).
- lpoco host (decision 2026-11-17-lpoco-host, amended: 51-android.rules kept): #91, --help (#93), script tools by rev stamp (#95), reads device.toml from origin/main (#108). lab.toml in grenudi/lab-machine (#36, pins in #37-#43).
- Then: lpoco-lab argenv (#98) and env through the contract (#103); tone argenv (#101); names sweep (lab-tools #99, #100, #104; docs #400; device-template #12; surya-lab #166; google-walleye-lab #100); suspend-irq-quiet check (#106, the surya lane's item); bringup image swap (#110), initramfs (#114), bisect (#123).
- Releases: the family is one version. Changelog-only releases and the release loop are fixed (#112, #116, #119), and one release PR writes every changelog (#121). Proven live: v0.3.8 #122 and v0.4.0 #124, main green, no follow-up.
- The lab: lpoco host prepare now installed the family at 0.3.8, land at 66a3144 and agent-env with rev stamps; devlab-watch@surya-lab was restarted in surya's window; lpoco host check has no FAIL. Rollback copies: ~/.local/bin/devlab-0.1.0, devlab-0.2.1, devlab-0.2.2, land-7e740e2.
- land (lab-machine): refuses to run traced (#35), and every stop says why, with a rebased change branch pushed with a lease (#41).
- docs: lane queries retired (decision 2026-11-17-docs-serves-no-lane); waits naming items became blocked_by; backlog-status and backlog-needs refuse a write that matches no item (sign status-write-matched-no-row); briefs in head form (patrol.md, builder.md, phone-keeper.md with walleye folded in, feature-research.md; #389); surya's watchdog in phone-keeper.md; the patrol's stored prompt rewritten (no ocoeco, read-only, signs to the owning base, reports to the Top Coordinator).
HOW THE LINE RUNS: the coordinator's stored task lab-tools-builder takes the open lab-tools row with needs=build, its blocked_by done, lowest rank then oldest; it builds test-first, lands, records and reports. Rank the rows, run_scheduled_task, read each landing back from main, then land --release in a lab-tools worktree of your own and watch main's CI. A lanes-waker every 30 minutes nudges when the queue has work and nothing runs. A run often ends without a report: read main and the row yourself. The lab host is orchestration's to keep (the coordinator, 2026-11-18): change it only by bumping lab.toml's pins and running lpoco host prepare now (plan first; stop on any root command) in a surya idle window that the surya coordinator names, then restart devlab-watch@surya-lab.
OPEN: lpoco-host waits on its tty half (walleye's pk5l, then the keeper opens /dev/ttyACM0 as the lab user; the block half passed, walleye lab #70). The lab-tools build queue is empty. Walleye's bisect series and retiring build-bisect.sh/check-bisect.sh are the walleye lane's; I offered a 0.4.0 move in a walleye window. The lab is at 0.3.8, release v0.4.0 is out. oco-work has no living repository to pin. The older owed items of orchestration-2026-11-17-late (derive-parts-in-base, about-across-bases, device-template-follow, docs-phone-items-to-lanes) still stand.
SIGNS: a launcher run's status write once never reached main (fixed in the record); a launcher run counted as running while it waited on lanes (tell it to end); cargo warns that devlab and tone main.rs are in two bin targets (gone with the aliases); two sessions answer to "orchestration", so a builder could not message it; the lab host has a stray ~/.local/.crates.toml from cargo --root ~/.local, which is expected.
DO NOT UNDO: release-plz.toml's release_commits and changelog_include (one release PR per version, no loop); the devlab and tone aliases while the lanes' scripts call them; 51-android.rules.

About
: agent-folder

Supersedes
: orchestration-2026-11-17-late


<a id="phone-side-pieces-landscape"></a>
### phone-side-pieces-landscape

Brief
: Phone-side pieces reach phones by five routes, one versioned and none compared: the keep-awake and walleye's gadget init belong under lpoco; drift is seen by package pin and file blob id

Project
: linux-phone-oco/docs

Date
: 2026-11-18

Question
: What phone-side pieces exist across surya-lab and google-walleye-lab, which belong under lpoco's roof, how is an installed copy kept in line with main, and what goes upstream (sxmo, postmarketOS)?

Found
: What is (origin/main of surya-lab, google-walleye-lab, lab-tools, device-template, 2026-11-18; neither phone touched). Phone-side pieces reach a phone by five routes, only one versioned: [[flash.overlay]] into the image at flash, [[provision.install]] over ssh, [health] checks copied by suite put, lpoco lab phone put or by hand, and the lpoco-health apk from the signed lab-tools repository (the only one with a version - and nothing compares that version to a pin). walleye's pieces live in its boot image (fastboot boot, nothing written), so they cannot drift on the phone. Inventory, 20 pieces, in the material: roof-worthy are surya's keep-awake (lab/devlab-usb-awake + unit), its autosleep-off check, the way back (already lpoco-health suspend), walleye's bring-up init (configfs gadget ECM/ACM/mass storage, udhcpd, telnetd) and its FunctionFS ACM console (ffs-acm-rs), and the gadget host checks; per device stay the call uplink, PD mapper softdep, UCM and q6voiced files, tas2562 module, edge repository line, mobile connection, sensors helper, masks, and the phone's own checks. Today's case: surya ran the 11-10 flashed copy (PR 40, lock only while configured) after PR 195 made it held always; a USB blip let sxmo_autosuspend.sh suspend the idle phone; PR 205 put the fix by hand; PR 208 changed it again, and autosleep-off.sh's only drift check is grep bt_unsafe on the installed file.
Others: sxmo blocks suspend by any kernel wake lock (the wakeup_count handshake) and by sxmo_hook_block_suspend.sh (ssh on port 22, calls, hotspot, a nosuspend file; no USB-gadget reason); a failed suspend is retried every 1 s with no backoff - the loop that drops the link; sxmo_suspend.sh stops hexagonrpcd sensorspd for one device by name; sxmo stamps each installed hook with a configversion hash and compares at migrate. postmarketOS: device packages carry device config, not lab tools; pmbootstrap sideload is its route for an unrepositoried package; apk audit sees edits only to packaged files. Mobian: logind inhibitors for the session's life. Kernel: wake_lock NAME [timeout] blocks autosleep and sxmo alike; a dwc3 gadget registers no wakeup source, so a cable alone does not keep a phone awake.
Finding: what makes an installed piece checkable is that it has an identity the host can compare - a package version against a pin, or the git blob id of the file against origin/main's; a stamp written beside a piece says what was written, not what is there. The keep-awake must be held by the phone itself (the link is what fails), so a host-renewed timed lock cannot replace it.

Sources
: sxmo-autosuspend,sxmo-block-suspend-hook,sxmo-configversion,kernel-sysfs-power-wakelock,apk-audit,pmbootstrap-sideload,mobian-tweaks-inhibit,surya-lab-pr-195,surya-lab-pr-205

About
: phone-side-pieces

Material
: research/phone-side-pieces/2026-11-18/


<a id="device-declaration-typed-landscape"></a>
### device-declaration-typed-landscape

Brief
: device.toml has three parsers and no one schema; a schema projected from one set of Rust types gives editor and CI checks at a day's cost; device crates would reverse the-phone-is-data

Project
: linux-phone-oco/docs

Date
: 2026-11-18

Question
: How should a device declare what it needs (its pieces, [host]) so the compiler and rust-analyzer check it: typed Rust per device, TOML with a generated schema, or serde as now?

Found
: The author's question (2026-11-18, via the coordinator): no config files if possible - declarations rust and LSP-workable, relatable by machine, not in someone's head or a drifting manual. What is: device.toml is read by three crates in three shapes - devlab/src/device.rs (no deny_unknown_fields at the top or in flash, overlay, provision, install, connection: a misspelled [[flash.overlays]] is silently ignored, though the template's header says unknown fields are refused), host/src/lib.rs ([device] codename, [host] strictly, [tools] lpoco and [fastboot] serial loosely from a toml::Value) and bringup/src/boot.rs ([boot] only); no one declaration says what the file may hold. argenv (rust-with-argenv) declares an input once in code as the accessor and projects it to a published contract; its README names a hand-written sidecar schema as what drifts. Research bringup-home-follow-and-rhizoid: a tool is followed by a pin, device parts live beside it as data, hooks, or a rust-script on the pinned library; decision 2026-11-17-the-phone-is-data keeps device labs data only.
Options. (A) A typed Rust declaration per device (a crate of consts the tool links, or a rust-script on the pinned lpoco library): rename and go-to-definition across devices, errors at build - but every device change becomes a build of the device's code at the lab, the device crate pins a 0.x library, the lab would run code from each device repository, and the-phone-is-data is reversed. (B) TOML whose schema is projected from one set of Rust types (schemars, draft-07; deny_unknown_fields becomes additionalProperties false, doc comments become hover text), published per lpoco release, named on the file's first line (#:schema, taplo / Even Better TOML: completion, validation, hover), checked in CI of lab-tools (the committed schema equals the types) and of each device repository (its device.toml against the pinned schema) - the argenv way for a file: declared in code, projected, never written twice. No jump from a TOML key to its Rust field (JSON Schema carries no source location); x-taplo links can point at the field's docs. confique adds a template generated from the types (the device-template file cannot drift) but no schema, and would rewrite the types. Kconfig is the same split (typed schema, plain values, a checker); Nix modules check at evaluation. (C) Today: caught at load time, on the lane, after merge - or not at all where no deny_unknown_fields stands.
Finding: B gives the machine-checked part of the author's ask at a day's cost and keeps device repositories data; A gives rename at the price of a build and foreign code per device change. What is a piece (its files, path, version) belongs in Rust in the roof; a device only names roof pieces by token, as argenv's allowed TOKENS.

Sources
: schemars,taplo-schema-directive,kconfig-language,confique,argenv-readme

About
: phone-side-pieces

Material
: research/phone-side-pieces/2026-11-18/


<a id="phone-side-pieces-how-it-stands"></a>
### phone-side-pieces-how-it-stands

Brief
: Phone-side pieces: decided (roof package, drift named by host check, manifest schema from Rust), not built; queue of 11 items unranked, first the failing drift test

Project
: linux-phone-oco/docs

Date
: 2026-11-18

Question
: Where do phone-side pieces stand, and what is next?

Found
: How it stands, 2026-11-18. Decided, not built: decision 2026-11-18-phone-side-pieces-under-the-roof (research phone-side-pieces-landscape) and decision 2026-11-18-device-manifest-schema-from-rust (research device-declaration-typed-landscape, the author's question of declarations a machine relates). Inventory of 20 pieces and the failing test's full text: research/phone-side-pieces/2026-11-18/inventory.md. Queue, unranked, for the author: lab-tools phone-side-pieces (umbrella), phone-pieces-drift-named (its test host/tests/phone_pieces.rs written first - not landed, lab-tools has no ignored-test convention and it cannot compile before the function), health-reports-pieces, lpoco-awake, manifest-one-schema, bringup-generic-init; surya-lab surya-awake-from-package (phone, after lpoco-awake), surya-manifest-schema; google-walleye-lab walleye-manifest-schema, walleye-init-from-roof; device-template template-manifest-schema; upstream items sxmo-autosuspend-backoff, sxmo-suspend-stop-by-profile, qcom-wdt-armed-in-suspend (each waits on the author's word). device-template's own dt-usb-awake is answered by lpoco-awake and left to its owner. Today surya still runs the hand-put copy of PR 205/208; nothing names it stale until phone-pieces-drift-named and health-reports-pieces land. Not known: whether walleye's kernel has CONFIG_PM_WAKELOCKS (the awake piece needs it when walleye runs a rootfs); whether taplo takes schemars' draft-07 output for [[array]] tables unchanged (a ten-minute try in manifest-one-schema).

Sources
: surya-lab-pr-195,surya-lab-pr-205

About
: phone-side-pieces

Material
: research/phone-side-pieces/2026-11-18/


<a id="upstream-forks-landscape"></a>
### upstream-forks-landscape

Brief
: Our forks already exist under linux-phone-oco (sxmo-utils mirror, linux), none under grenudi; rhizoid lacks non-GitHub tracking, topic series, mail send-back, retire, apk pin

Project
: linux-phone-oco/docs

Date
: 2026-11-18

Question
: What forks of the projects we patch exist, what git-rhizoid needs to carry them without rebase pain, how postmarketOS phones would run them, and each list's patch etiquette

Found
: The author's direction (via the coordinator): forks of each project we patch "under grenudi", used instead of upstream, the best fixes worked there per project, and only then mailed upstream as concrete working patches; git-rhizoid weighed again.
What exists. Under the user grenudi: no phone fork at all (gh repo list grenudi: ideal-agent, ideal-knowledge-base, lab-machine and personal repos). Under the org linux-phone-oco (the author's): sxmo-utils, a mirror of git.sr.ht/~mil/sxmo-utils (sourcehut cannot be forked on GitHub; branches master and deviceprofile/xiaomi-surya, the latter upstream since 1fd7822 'accepted, thank you'), sxmo-deviceprofiles (the sxmo place with its records in docs), and linux, a GitHub fork of sm7150-mainline/linux carrying fix/, dt/ and test/ branches (tas2562, WCD, LPI) with the series kept in ~/Projects/linux-phone-oco/upstream-queue. surya-lab carries a lab-only patch file (patches/qcom-wdt-keep-armed-in-suspend.patch) built as an out-of-tree module by sleep/build-wdt.sh. So the forks the direction asks for exist; what is missing is a rule for their branches and a way for the phones to run them.
git-rhizoid. Concepts fit: a cutting is an owned fork; the tracking branch mirrors upstream and is never edited; customisation lives on a branch merged from it (no rebase); metadata additive; patch-vs-tracking is a clean patch back; status reports drift. State: rhizoid CLI typed, add/import/update/status/refresh stubbed, parked 2026-11-11; open items design-consumption-side, cutting-as-cargo-dependency, send-back-writes-the-upstream-item, slice-consumption, rhizcut. What these forks need of it beyond those: (1) a cutting of a non-GitHub upstream (sr.ht, kernel.org): tracking by git fetch + push, not gh merge-upstream; created by gh repo create + push, not gh repo fork; (2) one topic branch per upstream item off tracking, a series of its own - mail lists take a series rebased on current master, so the topic is rebased only before a send (it is ours until sent) while the lab branch that merges topics is never rebased and is what consumers pin; (3) send-back by mail: git format-patch/b4 prep of tracking..topic with cover letter and recipients, never sending, returning the files for an upstream item (the existing send-back item is PR-only); (4) retire a topic when upstream carries it (git cherry / patch-id against tracking) and say so to the follower's record (state landed, carried-in none); (5) consumption by a distro package: write the pin where APKBUILD reads it (source tarball of a lab tag + sha512sums), the cargo item generalised. Until it has them: plain git with the branch rule below, the base's carried query (tad q carried) as the record.
How the phones run a fork. sxmo-utils reaches pmOS from Alpine (community/sxmo-utils 1.18.1-r5, the sr.ht tag tarball; -common depends on the exact version). Routes: an own APKBUILD (pmbootstrap aportgen --fork-alpine) with source at our lab tag, built and signed into our own repository and installed with a repository tag (sxmo-utils@lab): the only route an apk upgrade does not undo; pmbootstrap build --src for quick tries (pkgver _pDATE beats 1.18.1-r5 until Alpine moves); make install into /usr is undone by the next upgrade. The kernels: surya's pmOS kernel is linux-postmarketos-qcom-sm7150 (sm7150-mainline tarball); walleye's msm8998 package is archived and the lab runs kernel.org v7.3 with its own dts; both labs already build and flash their own kernels from branches (surya-lab test kernels from branches), so a fork's test/ branch reaches the phone by the lab's existing kernel route, no pmaports change.
Etiquette. sxmo-devel: git send-email to ~mil/sxmo-devel@lists.sr.ht, rebased on master, format.subjectPrefix 'PATCH sxmo-utils', vN for resends, CI runs make test on each mailed patch; the applying maintainer adds Signed-off-by. Kernel: b4 prep, checkpatch --strict, get_maintainer; the sender's Signed-off-by; an AI agent adds none and the tag is 'Assisted-by: LLM' (Documentation/process/coding-assistants.rst); dt-bindings first in a series.

Sources
: rhizoid-repo,rhizoid-design-log,alpine-sxmo-utils-apkbuild,alpine-tagged-repository,pmaports-linux-qcom-sm7150,sxmo-contribute,kernel-coding-assistants,pmbootstrap-host

About
: upstream-forks

Material
: research/upstream-forks/2026-11-18/


<a id="sxmo-suspend-fixes"></a>
### sxmo-suspend-fixes

Brief
: sxmo: backoff has no prior art; a profile service list was refused in 2024 for the wakeup-count race - stopping before a second count read answers it. Series of 3 written with a spec

Project
: linux-phone-oco/docs

Date
: 2026-11-18

Question
: The best fix for sxmo's 1 s suspend retry and for its device-named service stop around suspend, as upstream would take them

Found
: Upstream now (sxmo-utils master 1fd7822): sxmo_autosuspend.sh reads /sys/power/wakeup_count (blocks until no wakelocks), runs the block-suspend hook (cached 10 s), writes the count, calls sxmo_suspend.sh; on failure it sleeps 1 s and loops - no backoff, while sxmo_hook_block_suspend.sh already backs off its own blockers 1..45 s. sxmo_suspend.sh stops hexagonrpcd-adsp-sensorspd only when SXMO_DEVICE_NAME is google,b4s4-sdm670 (921fa1e, 2024, its message: not fond of device code in core, the generic solution was not recommended); it is never started again. A presuspend hook existed until 89a77e6 (2023, the move to /sys/power/wake_lock).
Prior art. Backoff after failed suspends: nothing on sxmo-devel or in the history (2691b8c, 2023, made the slow checks run rarely for the same reason: they made suspend fail). Services around suspend: proycon's 2024 patch (SXMO_SUSPEND_SERVICES stopped in sxmo_suspend.sh, started after wake) was turned down by Aren Moynihan the same day because the stop runs after the wakeup count is read: any wakelock meanwhile (the LED blink takes one every 2 s) makes the written count stale and the suspend abort, so a slow stop means never suspending; device code in sxmo_suspend.sh is a last resort citing its bug. pmaports fixed the Pixel 3a for elogind with a system-sleep hook (MR 5400) and pmOS's systemd unit conflicts with suspend.target, but Sxmo suspends with rtcwake past both, so neither runs under Sxmo. surya (systemd) has its sensors daemon stopped by suspend.target and started by the lab's devlab-sensors-resume hook; under Sxmo nothing does either.
Ways: (a) a profile list stopped inside sxmo_suspend.sh - turned down 2024; (b) suspend through logind/systemd (rtcwake -m no for the alarm, then systemctl/loginctl suspend) so distro sleep hooks run - generic, but asynchronous (sxmo measures the time slept and runs postwake after rtcwake returns), the same wakeup-count race for the hooks' time, and the lab's systemctl suspend path is the one surya never came back from (try 4); (c) the profile list stopped by sxmo_autosuspend.sh after the blockers and before a SECOND read of the wakeup count, so the stop's time cannot make the count stale, started again after the suspend whether it succeeded or not - answers the 2024 objection exactly, moves the Pixel 3a case into its profile and needs a doas rule per service. Chosen (c). Backoff: double from 1 s per failure in a row to SXMO_SUSPEND_RETRY_MAX (64 s), reset after a success.
Written (fork-sxmo-utils, local clone ~/Projects/linux-phone-oco/sxmo-utils-topics): topic/sxmo-autosuspend-backoff 2bb2500, topic/sxmo-suspend-stop-by-profile 1156bb6 (on the backoff), topic/sxmo-surya-sensors-suspend 6432ef9, lab = 6432ef9; series files in this folder's patches/sxmo-utils. Test: spec/scripts/core/sxmo_autosuspend_spec.sh, 6 examples driving the loop with mocks (waits 1 2 4 .. 64 64; cap; reset after success; stop, second read, write, suspend, start; start after a failed suspend; no services: one read) - all 6 fail on master's script and pass on the series; shellcheck and editorconfig clean (the suite's 27 other failures are the host's, the same without the series).

Sources
: sxmo-autosuspend,sxmo-block-suspend-hook,sxmo-devel-55649-suspend-services,pmaports-sargo-suspend,pmaports-sargo-hexagonrpcd,sxmo-contribute

About
: upstream-forks

Material
: research/upstream-forks/2026-11-18/


<a id="pmic-wdt-way-back"></a>
### pmic-wdt-way-back

Brief
: The APSS watchdog freezes in deepest sleep and upstream refuses a watchdog kept in suspend; the PMIC watchdog with its bark as a wake IRQ answers both. RFC series of 4 written

Project
: linux-phone-oco/docs

Date
: 2026-11-18

Question
: Which watchdog can bring back a phone whose suspend never returns, and in what form upstream (linux-watchdog) would take it

Found
: Question: a way back from a suspend that does not return - the phone resets instead of hanging - that holds on the real suspend path and that upstream would take.
What is. qcom-wdt (the APSS watchdog) stops in its late suspend callback since 2019 (to avoid resets when resume comes late). surya-lab's lab-only module parameter keep_armed_in_suspend skips that stop: it bit in s2idle cycles started by rtcwake -m freeze (proven 3+ times) but not in try 4, a real systemctl suspend, where the phone stayed down an hour with no reset (surya-unreachable-after-try4). The vendor's GPL drivers, read as observed behaviour, say why: the APSS watchdog counter freezes when all cores are suspended / the deepest low-power mode is entered (watchdog_v2.c 'qcom,wakeup-enable' commit; Sony qcom_wdt_core.c). So the APSS watchdog catches a CPU stuck while running, not a system asleep with nothing waking it.
Upstream's stance. The same idea for imx2_wdt (fsl,wdt-continue-in-low-power, Dec 2025 / Jan 2026) was refused: Guenter Roeck - a watchdog reset of a suspended system makes no sense, a system that must not suspend must not suspend; Krzysztof Kozlowski - it is OS policy, not for DT. A module parameter is the same policy in another form. What has precedent: a running watchdog whose early (pretimeout) interrupt is a wake IRQ (stm32_iwdg, ma35d1_wdt: wakeup-source + dev_pm_set_wake_irq).
The better watchdog. The PMIC's own (pm8916_wdt, qcom,pm8916-wdt, child of the PON) counts on the PMIC's sleep clock outside the sleeping SoC, and its bark is a PMIC interrupt, which wakes the system as the power key does. The second-generation PON (pm8998, pm6150 = surya, pm8998 = walleye, compatible qcom,pm8998-pon) keeps the same registers 0x54-0x58 in PON_HLOS and moves POFF_REASON1 to 0xc5 (vendor qpnp-power-on.c); qcom,pon.yaml already allows a watchdog child for every PON. Mainline uses it only on pm8916; no one proposed it for gen2.
Vectors: (A) PMIC watchdog kept running through suspend only when its bark may wake the system (DT wakeup-source = capable; power/wakeup = the user's policy, off by default) and a pretimeout is set: the bark wakes the system, the driver pets it, a system that cannot come back is reset by the bite pretimeout seconds later - a sleeping system that can wake is never reset, which answers Roeck; the policy is in sysfs, which answers Kozlowski. (B) the same on qcom-wdt with its bark as a wake IRQ - useless if the counter freezes. (C) keep the module parameter, lab only - does not cover the real path (try 4). (D) first learn what try 4 was (a sleep with no wake vs a wedged resume) - free at the next attended window, and (A) answers both. Chosen (A), (C) stays for s2idle tries until (A) is proven, (D) folded into the proof (the PMIC bark wakes a sleep with no wake; the bite resets a wedged one).
Written (fork-linux, local worktree ~/Projects/linux-phone-oco/linux-topics, branch topic/pmic-wdt-wake-in-suspend on v7.3): 1 dt-bindings qcom,pm8998-wdt + wakeup-source; 2 pm8916_wdt gen2 POFF reason via match data; 3 keep running through suspend when may wake (wake IRQ, pet in suspend, pet a bark while suspended instead of notifying the pretimeout governor, pet on resume); 4 pm6150/pm8998 dtsi nodes, disabled (bark interrupt <0x0 0x8 6>, the pm8916 index - unverified on gen2). Built with LLVM W=1 clean, checkpatch --strict clean but for the trailer, binding passes dt-doc-validate and yamllint; RFC until the phone proves it. Unknowns, each settled by the proof: can HLOS write PON_HLOS 0x854-0x858 (or is it secure-owned); the gen2 bark bit and interrupt index; POFF_REASON1 bit 2 on gen2; whether the bark wakes from suspend through PDC. Test: tests/pmic-wdt-way-back.sh (check, bite, wake) in this folder, tests pmic-wdt-bites and pmic-wdt-wakes-in-suspend.

Sources
: lkml-qcom-wdt-suspend-2019,lkml-roeck-imx2-continue-2025,lkml-kozlowski-imx2-dt-2026,downstream-watchdog-v2-sm6150,sony-qcom-wdt-core,downstream-qpnp-power-on-sm6150,stm32-ma35d1-wake-watchdogs,kernel-coding-assistants

About
: deep-sleep

Material
: research/upstream-forks/2026-11-18/


<a id="device-template-drift-measured"></a>
### device-template-drift-measured

Brief
: Two labs inherit device-template, carried by hand: the 13 generic files equal, but 8 drifts named and none caught; the template has no release, so nothing follows it

Project
: linux-phone-oco/device-template

Date
: 2026-11-18

Question
: Where does device-template come from, which repositories use it and how, and how is drift between it and each lab prevented? (the author, 2026-11-18)

Found
: Origin: asked for 2026-11-10 (backlog device-template: the conveyor as its own repo, surya the first instance not the mould); made 2026-11-17 from what surya proved (dt-made, a GitHub template repository; decision 2026-11-17-the-phone-is-data: a lab holds data, every tool is lpoco's). Its device-base layer (#4-#15: parts, phone queries, lane-next, phone-stands, blocked_by, hardware, decision fields) grew on 11-17/18.
Use: two children and no others (gh repo list linux-phone-oco, grenudi). surya-lab is older (2026-11-09) and was re-based by hand (dt-surya-from-template, surya-lab #81, #134); google-walleye-lab was made by Use this template (decision walleye-lab-repo: a one-shot squashed copy, no link back). Neither is a fork or subtree. Two slices reach them: idealkb's generic files by update-pins (consumers lists all three; idealkb.toml pins 0.15.0 everywhere) - and the template's own generic list (13 statements), which nothing follows: the template has no release, and every template change was landed again by hand in each lab within minutes (surya-lab #134 #136 #139 #155 #218, walleye #15 #20 #29 #80; walleye #208 still open and stale). devicebase.toml says template = "2026-11-17" in all three - true of no lab.
Drift, measured by blob id (template 78fb062 vs surya-lab 972cebf, google-walleye-lab 87c4f4e): equal - every idealkb file, the 13 template statements, Makefile, install scripts, tad.yml, gather.yml, .gitignore, tables.toml. Named: (1) both labs carry a copy of the template's generic list, 5 entries behind; (2) records/hardware.sql, records/hardware-status.sql, queries/hardware.sql have two sources - born in the template, taken into idealkb 0.15.0, still listed by the template - so the 0.15.0 bump opened 'this base changed a generic file' PRs in all three (#21, #241, #233), each closed by hand; 0.14.0 did the same for the own records/backlog.sql (#16, #220, #212); (3) surya-lab's check.yml lacks the template's xargs -r, walleye extends the same file with a rust job; (4) surya-lab lacks tests/health/README.md; (5) AGENTS.md outside idealkb's part is per lab, unclassified; (6) device.toml shape: surya lacks [fastboot], the labs use keys the template does not show ([[flash.overlay]], [[hazard]], [hear], [[provision.install]], [host]) - the schema decision's; (7) the date pin; (8) walleye #208.
How drift is prevented today: it is not. No CI in a lab compares it to the template; idealkb's exit 3 sees only idealkb's files and fires false alarms when a file moves between sources. The template does not say which of its files are followed and which are made once. Failing test: template-drift.sh in the material (exit 1 today, 21 FAIL lines on the template, 2 per lab).

Sources
: rhizoid-repo,idealkb-chain-follow

About
: device-template

Material
: research/device-template/2026-11-18/


<a id="device-template-follow-world"></a>
### device-template-follow-world

Brief
: Others carry a template forward by a pin and a failing check (cruft, copier), or not at all (GitHub templates, Yeoman); logic belongs in a pinned input (Nix), only files in the child

Project
: linux-phone-oco/device-template

Date
: 2026-11-18

Question
: How do others carry a template's later changes into its children and catch drift, and where do git-rhizoid and the manifest schema fit?

Found
: cruft pins the template commit in .cruft.json; cruft check exits 1 when the child is behind, cruft diff --exit-code when it changed a template file; a weekly action opens the update as a PR. copier keeps _commit in an answers file, updates three-way (re-render the old version, diff, apply the new), marks conflicts inline or .rej, separates files made once (_skip_if_exists) and excluded ones, and check-update exits 2 when behind - behind and edited are two checks. GitHub template repositories copy once with no link and no update; actions-template-sync merges the template with -X theirs onto a branch (it would overwrite a lab's data; no failing check). Yeoman re-runs with an interactive conflicter, no pin. Nix: flake init -t copies once and never overwrites; logic consumed as a flake input is pinned in flake.lock and cannot drift (update-flake-lock opens the bump). projen names the files it synthesizes and fails the build when one is edited by hand. Renovate bumps a pin in any file but lays no files.
Inside the commons: idealkb's follow.sh/update-pins already is cruft's pair for a slice - a pin, the generic list, own files, exit 3 when the base changed a generic file, an hourly job landing through each base's CI (decision 2026-11-17-chain-follow-by-slice, which chose it for the template too; idealkb item follow-source-from-pin makes it source-agnostic). git-rhizoid is for whole forks (cuttings); its slice-consumption, followers-one-pin-bump and send-back-writes-the-upstream-item are open, CLI stubbed - the later home of the slice job, not today's. Decision 2026-11-18-device-manifest-schema-from-rust takes device.toml's shape out of the template's hands: the schema is projected from lpoco's types per release and each device.toml names its pin, so the example in the template stops being a manual (template-manifest-schema).
Take: a release pin per source, the template naming which files it owns and which are made once (projen, copier's _skip_if_exists), two checks - behind and edited - failing in CI (cruft), the bump as a bot PR (update-pins). Set aside: template engines and three-way merges (labs are data; Python is refused here), -X theirs syncs, interactive conflicters, a third follow mechanism.

Sources
: cruft,copier-updating,github-template-repos,actions-template-sync,yeoman-file-system,nix-flake-init,update-flake-lock,projen,renovate-regex-manager,rhizoid-repo,rhizoid-design-log

About
: device-template

Material
: research/device-template/2026-11-18/


<a id="device-template-how-it-stands"></a>
### device-template-how-it-stands

Brief
: device-template's children follow it by hand and drift unseen; decided: followed by release like idealkb, template-drift failing in CI; 6 items queued, first the classification

Project
: linux-phone-oco/device-template

Date
: 2026-11-18

Question
: Where does device-template's inheritance stand, and what is next?

Found
: How it stands, 2026-11-18. device-template (a GitHub template, made 2026-11-17 from what surya proved) has two children: surya-lab (re-based by hand) and google-walleye-lab (Use this template). idealkb's slice reaches all three by update-pins; the template's own slice reaches the labs only by hand - its 13 statements are equal today because each change was landed three times, and 8 drifts are named that nothing catches (research device-template-drift-measured: stale list copies, three files with two sources and false-alarm bump PRs each idealkb release, surya's check.yml and tests/health/README.md, a date for a pin, walleye's stale PR 208, the manifest's shape).
Decided (2026-11-18-device-template-follows-by-release, research device-template-follow-world): the template is followed like idealkb - every file named generic or made-once, a release pinned in devicebase.toml, laid by the same hourly update-pins once idealkb's follow-source-from-pin lands, and template-drift failing CI on drift. Queue, unranked: device-template template-classifies-its-files, template-releases, template-drift-in-ci, template-followed-by-update-pins; surya-lab surya-follows-template; google-walleye-lab walleye-follows-template. The failing test: research/device-template/2026-11-18/template-drift.sh (exit 1 today). device.toml's shape is template-manifest-schema's. The umbrella is docs item device-template-follow (orchestration's), which this carries out.

Sources
: rhizoid-repo,idealkb-chain-follow

About
: device-template


<a id="bringup-steps-landscape"></a>
### bringup-steps-landscape

Brief
: No one keeps bring-up steps as data with edges and proofs; walleye's real chain is 26 steps (17 done with proofs), surya's another road; docs' parts join carries step status as is

Project
: linux-phone-oco/docs

Date
: 2026-11-18

Question
: How should linux-phone keep every small step of bringing Linux up on a machine - what it needs, what it enables, its proof - generic for any machine, with each device base recording where it stands, so a guidebook, helpers and later a step runner can be made from it; and how do others do it?

Found
: What is: the step-level truth of a bring-up lives only in each lab's backlog, session logs and research, folded on the face into "boots" or "kernel". Walleye's chain, rebuilt from google-walleye-lab: 26 steps from the bootloader read to the health suite, 17 done (each with a host check and a record: y1 alive by gpio-reserved-ranges and no earlycon, y2's gadget, banner2, z6's shell, z7's dmesg-clean and PMIC), 2 partial (stock measure, crash window: pstore yes, UART no), 1 failing (charger: c2 defers on tps61099), 6 open (UART, watchdog, UFS, USB network, rootfs, suite). Surya's chain (27 steps from surya-lab and docs) took another road: a distribution that already booted through U-Boot, systemd-boot and EFI, so its image, dtbo and stock-kernel steps are not-needed and PMIC and charger are not known. lab-tools has helpers for the image (lpoco bringup image pack/check/swap/bisect, initramfs build), fastboot, flash, provision, suite and suspend; none for UART, devicetree, banner, shell, PMIC, charger. The health suite's checks prove only the steps after a rootfs. docs already has the join this needs: components in docs, parts claimed in each device base (contract parts = 1), pulled by feed-device-parts into support_status, unclaimed = not known yet (decision 2026-11-17-commons-and-device-bases).
Others: nobody keeps bring-up steps as data with edges and a proof per step. Order is prose (Nura's porting and mainlining guides, UBports, Sailfish HADK, Qualcomm cover letters: boot to shell first); per-device status is a person's tick (Nura's Infobox Cargo table, Asahi's feature pages); proofs are flat lists (bootrr, dropped for unstable names and per-board lists; Collabora's DT probe kselftest; LAVA boot stages and test-case ids); dependencies are data only where machines run them (BitBake typed edges and input-keyed stamps, KernelCI, openQA fatal/ignore_failure, beads and Taskwarrior's computed READY). Nura's categories are levels as sets of checks.
Tried: the three tables, two records and the chain query in a scratch clone of docs: tad check passes, the edge record refuses a cycle, the generic chain orders 26 steps in 13 depths, walleye's claims give the queue walleye's keeper already has as ready (charger, watchdog, UFS, USB network), and the failing test passes with them and fails when one is removed.

Sources
: nura-porting-guide,nura-infobox-device,nura-device-categorization,nura-hardware-ci,nura-mainlining-guide,asahi-feature-support,bootrr,collabora-dt-probe-kselftest,yocto-bsp-guide,yocto-compatible,bitbake-task-deps,lava-boot-action,lava-test-definition,kernelci-pipeline-config,openqa-docs,beads-issue-graph,github-issue-dependencies,taskwarrior-virtual-tags,ubports-porting,sailfish-hadk-subsystems

About
: bringup-steps

Material
: research/bringup-steps/2026-11-18/


<a id="bringup-steps-how-it-stands"></a>
### bringup-steps-how-it-stands

Brief
: Bring-up steps: decided (generic in docs, claimed per device base, pulled like parts), not built; 10 items unranked, first the schema the owner lands; the failing test is in the material

Project
: linux-phone-oco/docs

Date
: 2026-11-18

Question
: Where do bring-up steps as data stand, and what comes first?

Found
: How it stands, 2026-11-18. Decided, not built: decision 2026-11-18-bringup-steps-generic-in-docs-status-in-each-base (research bringup-steps-landscape). Drafted and tried in a scratch clone, in research/bringup-steps/2026-11-18/: the three tables (schema.toml), the records bringup-step and bringup-edge, the query bringup-chain, a seed of 26 steps and 37 edges, walleye's 26 claims (17 done, 2 partial, 1 failing, 6 open), and the failing test bringup-chain-walleye.sh (fails on main: no query). Queue, unranked, for the author: docs bringup-steps-schema (the owner's to land), bringup-steps-seed, feed-device-steps, bringup-guidebook, milestones-step-terms; device-template steps-contract (after template-releases); google-walleye-lab walleye-steps-claimed and surya-lab surya-steps-claimed (after their template follow); lab-tools bringup-steps-helpers, then the research bringup-step-runner. Umbrella: bringup-steps. Open for the author: the stage list and the size of a step (26 for walleye's road so far); whether milestones should be rewritten as step sets; whether a claim should ever lapse by age (decided no: proven_on instead).

Sources
: bitbake-task-deps,lava-test-definition,nura-infobox-device

About
: bringup-steps


<a id="base-graph-measured"></a>
### base-graph-measured

Brief
: The graph measured: 12 edges, 3 moved by a job, 6 by hand, 5 behind today; own files are a one-way exit and nothing carries a change up; the parts contract has two homes

Project
: linux-phone-oco/docs

Date
: 2026-11-18

Question
: What is the real dependency graph of idealkb, docs, device-template, the device bases, lab-tools and the forks: who pulls what, which way, by which tool, and how does drift show (the author, 2026-11-18)?

Found
: Measured at origin/main of each (idealkb v0.16.0, docs 608b61f, device-template d6eae9e, surya-lab 42da677, google-walleye-lab f0e0fc2, lab-machine fb75285), read only.
Files go down: idealkb's slice reaches docs, ideal-agent, device-template and both labs by follow.sh/update-pins (hourly, every pin 0.16.0, current; since 0.16.0 a source names its pin and marker, ./sources lists device-template, skipped until it releases; check-one-owner stops two owners). device-template's 10 statements and the 4 device tables (devices, parts, test_runs, test_results - outside any marker) reach the labs by hand; the pin is a date. tad reaches every base by a weekly job whose consumers list lacks the three device bases; docs' CI runs tad 0.6.0, the rest 0.7.1. lab.toml pins lpoco 0.15.0 by hand; 0.17.0 was tagged the same day. sxmo-utils master on grenudi is 4 commits behind sr.ht, nothing fetches it; grenudi/linux is a GitHub fork, current.
Rows go up: docs pulls each lab's parts.json at main by DuckDB (contract parts = 1); component ids agree today by hand (none unknown) and nothing carries docs' catalogue or step ids down.
Changes go up: nowhere by a tool. A followed file edited below ends follow.sh with 3 and a PR in the follower for a person; nothing reaches the source. own is a one-way exit: docs keeps 7 own files, 6 statements differ from idealkb's (decision.sql lacks --supersedes/--amends/--scope/--tracked-by since 0.14.0, so docs cannot record a superseding decision through its record; 0 decisions carry either), docs' tables.toml has no idealkb part, each device base's own tables.toml lacks 101 lines of idealkb 0.16.0's part; no upstream item names any of it (docs: 0 items to idealkb or the template; labs: 0).
The parts contract has two homes: declared by device-template, read by docs; bring-up steps will repeat it (catalogue in docs, claim table in the template). Every contract change is two PRs in two repositories and two release trains.
In all: 12 edges, 3 moved by a job (idealkb slice, tad, docs feeds), 6 by hand, 5 behind today. Failing test graph-drift.sh in the material: exit 1, 36 FAIL, 9 ok.

Sources
: idealkb-chain-follow,rhizoid-repo,rhizoid-design-log

About
: base-graph

Material
: research/base-graph/2026-11-18/


<a id="base-graph-world"></a>
### base-graph-world

Brief
: Only copybara (JVM) carries root-level files down and changes up; layered projects share four rules: one owner per file, named overrides with a status, fatal pins, a scheduled integrator report

Project
: linux-phone-oco/docs

Date
: 2026-11-18

Question
: What exists in the world for a chain of repositories that share files and must let changes travel both ways - subtree, submodules, josh, copybara, gbp-pq/quilt, stgit, topgit, Nix inputs, Yocto layers, Android repo, Gentoo/Arch overlays, copier/cruft, the kernel's maintainer trees - and what does each cost here (Python refused, Rust with argenv the house way)?

Found
: Down and up, root-level files: subtree and subrepo carry a whole directory both ways (split/push) but need a prefix, and tad reads its statements at the root; submodules pin a repository at a path, no files at the root. Android repo copies files outside any project's history (Python). Nix inputs live in the store and cannot be patched in place (nix#3920); update-flake-lock bumps only. copier/cruft: pin + "behind" and "edited" checks, down only, Python. Renovate, multi-gitter, turbolift, microplane: a pin bump or a script per repo with a PR, down only. copybara alone does both: a follower's PR becomes a change request on the source, GitOrigin-RevId records the import, check_last_rev_state fails when the destination changed, merge_import keeps a destination's own lines - at the cost of a JVM 21 and Starlark per workflow. josh (Rust) selects single files at the root (::f, ::dest=src) and pushes back through a view, but its truth is one monorepo and a follower cannot keep its own variant; push back from separate repositories is unknown. No Rust or shell tool does root-level slices both ways: idealkb's follow.sh is the house's answer and the gap is real.
Layering: Yocto (oe-core, distro, BSP): one owner per recipe, overrides as named .bbappend files, a dangling append an error, LAYERSERIES_COMPAT fatal, Upstream-Status required on every patch and an error by default, yocto-check-layer forbids a BSP changing others' signatures - the middle layer owns the contract the lowest is checked against. Gentoo: masters non-transitive (each overlay names every ancestor, as each base here pins each source), MasterPackageClobbered an error (check-one-owner). DEP-3: Forwarded/Applied-Upstream on each patch, yet 9.4% forwarded in trixie - a status that only warns moves nothing. Kernel: upstream first, a copy says "commit X upstream", linux-next merges every tree on a schedule and mails each conflict to its owners; ACK tags every carried commit UPSTREAM/BACKPORT/FROMGIT/FROMLIST/ANDROID. stgit (Rust 2.7.0) rebases a topic and empties what upstream took; topgit merges along .topdeps, dormant; git cherry finds a landed patch by patch-id with nothing installed. b4, gbp, copier, repo are Python.
Take: a file has one owner, at the layer that owns its meaning (the contract's reader); an override is named and carries an upstream status, and a missing one fails; upstream first - a change is made at the owner and comes down by the pin; a follower's edit becomes a change request on the source (copybara); a scheduled integrator report names each drift to its owner (linux-next); landed patches retire by patch-id. Set aside every tool as a runtime: the house mechanism already lays slices, the gaps are the rules.

Sources
: git-subtree-doc,gitsubmodules,josh-filters,josh-repo,copybara-reference,android-repo-manifest,nix-flake-patch-issue,cruft,copier-updating,dep3,yocto-layers,yocto-patch-status,gentoo-layout-conf,kernel-process,ack-readme,stgit-releases,git-cherry

About
: base-graph

Material
: research/base-graph/2026-11-18/


<a id="base-graph-how-it-stands"></a>
### base-graph-how-it-stands

Brief
: How the repository graph stands: decided 2026-11-18-device-layer-from-docs, nothing of it built; graph-drift.sh 36 FAIL; first step idealkb's from-prefix, then the layer moves into docs

Project
: linux-phone-oco/docs

Date
: 2026-11-18

Question
: Hand-over: where does the repository graph stand, what is decided, what is the next step and what proves it?

Found
: Decided (2026-11-18-device-layer-from-docs, superseding 2026-11-18-device-template-follows-by-release): idealkb -> docs -> every device base; docs gives the device layer from device-layer/ (statements, the device tables' marked part, the skeleton), the template is a follower that keeps its made-once seed files; own needs an upstream item or a reason; a base's edit of a followed file goes up as a PR on the source; graph-drift.sh daily reports every edge; forks tracked by a daily fetch-and-test-merge job; git-rhizoid built after, by conformance (status, follow, send-back, cuttings).
Stands: nothing built. graph-drift.sh (research/base-graph/2026-11-18/) exits 1 with 36 FAIL: docs own-behind x6 and own-part, each device base's own-part and own backlog.sql, layer-pin/owner/follow in the template and both labs, lpoco pin, tad pins and consumers, sxmo tracking.
Next, in order: idealkb's from-prefix and skip-unchanged (upstream items, idealkb's owner) -> device-layer-in-docs (docs' owner) -> template-follows-docs, surya-follows-template, walleye-follows-template; in parallel docs-own-statements-up, docs-tables-idealkb-part, graph-drift-daily, tad-pins-every-base, lpoco-pin-follows, fork-tracking-job. Done when graph-drift.sh exits 0 (backlog base-graph). Waits on the author: the device layer moving into docs, and git-rhizoid unparked with this scope.

Sources
: idealkb-chain-follow,rhizoid-repo

About
: base-graph

Material
: research/base-graph/2026-11-18/


<a id="pmic-wdt-reset-type"></a>
### pmic-wdt-reset-type

Brief
: The PMIC wdt probe wrote the S2 reset type while S2 may run, with no disable, wait or read-back; the likely cause of walleye's power-off bite. Fixed as patch 5/5 (f5bb57d27).

Project
: linux-phone-oco/docs

Date
: 2026-11-18

Question
: Why did the pm8916_wdt bite power off a PM8998 (walleye) instead of hard-resetting it, and how should a driver set the S2 reset type on gen2 PON?

Found
: Same register (+0x56/+0x57) and the same type encoding on both generations; no SEC_ACCESS needed. Every Qualcomm S2 path disables S2, waits about 10 sleep-clock cycles, writes the type, then re-enables; the probe did not, and the msm8998 firmware arms the PMIC watchdog, so the firmware's type (maybe SHUTDOWN) could stay. Other candidates: the boot chain powering off on a PMIC_WD power-on, or the platform wanting DVDD_HARD_RESET 0x08. Unread on the phone: the firmware's S2_CTL value.

About
: upstream-forks

Material
: research/upstream-forks/2026-11-18/


<a id="bringup-steps-coverage-map"></a>
### bringup-steps-coverage-map

Brief
: The first steps research covered how Linux comes up and how others keep steps; it missed what makes a phone, Android's own list, Qualcomm's stacks and our labs past rootfs

Project
: linux-phone-oco/docs

Date
: 2026-11-18

Question
: What did research bringup-steps-landscape cover, what knowledge did it leave out, and where is the world's own knowledge thin for modern phones (Qualcomm SoCs, remoteprocs, firmware, modem stacks, the camera ISP)?

Found
: Covered: the road from bootloader to health suite (walleye's 26 steps, surya's other road) and how others keep steps and proofs (pmOS guides and Infobox, bootrr, Collabora's DT kselftest, LAVA, KernelCI, BitBake, openQA, beads, Taskwarrior, Yocto, UBports porting and Sailfish subsystems as prose order). The stages fit any machine; the lab stage was seeded empty (the author's '7 stages of 26 steps').
Not looked at: everything after the rootfs that makes a phone - coprocessors, display and GPU, sound, modem, calls and call audio, local radios, sensors and GNSS, camera, sleep and battery, shell, updates and endurance; UBports' progress stages (the only stage order kept as data); Sailfish's checklist and CSD; PinePhone, megi, Mobian, Librem 5 status; Android's CDD, CTS/VTS and HAL list and Halium's map of what Linux must replace; Weiss's 'missing 20%' (bring-up proves function, not reliability); and our own surya records past the rootfs (about 50 steps met: audio, calls, microphones, sensors, suspend).
The world's gaps (no public prior art, or one report): an open IMS across carriers; q6voice upstream and call audio on AudioReach SoCs; the hardware ISP and 3A tuning; waking for a call but not for chatter; s2idle figures per SoC with a modem, the SoC floor on an SM7150/845-class phone; whole-stack recovery after a coprocessor crash; the SSC registry contract; assisted GPS; eSIM; NFC; charging while off; hardware-backed keys; a thermal policy; a conformance suite for Linux phones; reliability as a per-device field. Each now sits as a step whose guide says 'World gap', so it shows not known yet instead of being forgotten.

Sources
: ubports-device-data,sailfish-hadk-checklist,sailfish-csd,pine64-ppp-software-state,megi-pinephone-status,mobian-devices,nura-devices-table,weiss-fosdem-2025-missing-20,fosdem-2026-foss-on-mobile,lwn-weiss-2026,android-cdd,android-cts,android-vts,aosp-compat-matrix,halium-scope,voltd-81,openimsd-nlnet,ixit-sdm845-upstreaming-0,camss-stats-uapi-rfc,pmi8998-fg-rfc,pmaports-charging-sdl-1064,linmob-weekly-34-2026

About
: bringup-steps

Material
: research/bringup-steps/2026-11-18-phone-stages/


<a id="bringup-steps-phone-stages"></a>
### bringup-steps-phone-stages

Brief
: A phone after Linux runs is 11 more stages and ~74 steps; groups of groups are goal steps (as systemd targets), not nested stages; prior art lives in sources' takes and research

Project
: linux-phone-oco/docs

Date
: 2026-11-18

Question
: Which stages and small steps complete a daily-usable phone after Linux runs, how do others group them, does the steps structure need nesting (groups of groups), and where should prior art live so it is inherited?

Found
: Stages after lab, met in this order on surya and named by UBports, pmOS, Sailfish, megi, PINE64, the CDD and the HAL list: coprocessors (firmware reachable, pd-mapper before the DSPs, remoteprocs running, FastRPC helpers stable), display and input, sound (codec, card, amplifiers, UCM, heard, captured, earpiece, jack), modem (file services, seen, SIM, registered, SMS, data, MMS), calls (call audio path, echo call, emergency list, dark at the ear, VoLTE), local radios, sensors and location, camera (bus, sensor id, raw frame, viewable stream, photo, video, focus), sleep (way back, timed cycle, quiet wakes, radios and sensors across, no stall, the shell's suspend, SoC floor, wake for calls, standby current, a day), shell, updates and endurance (applies, rolls back, kernel upgrade keeps steps, coprocessor crash survived, days without reboot, repeated cycles - Weiss's reliability). Power gains the gauge, off stays off, charging while off, thermal. Proofs: surya's suite has a test for about 35 of them; the rest are named to write. Apps and services stay features.
Structure: UBports' stages are gates over feature ticks; CTS's unit is module/case per build; systemd targets, BitBake do_build and phony targets group by dependencies alone. A goal step (needs only) gives groups of groups in the existing edges: linux-runs, daily-usable-phone (77 steps), complete-phone (every phone step). Nested stages, a layer column, or weights would add a second tree the edges already carry.
Prior art: docs keeps it in three places that exist - sources (one per document, with takes: 307 rows), research (per question, citing sources), landscape (per project, but no record, so agents cannot add to it); tad q find reads sources' takes. Missing: a query that gives a subject's prior art. Tried: seeded through the records, tad check passes; daily-phone.sh fails for every device today (no claims) and, in a scratch copy, passed with every step claimed and failed with one open.

Sources
: ubports-device-data,sailfish-hadk-checklist,android-cdd,android-cts,android-vts,aosp-compat-matrix,halium-scope,android-emergency-call,systemd-target,weiss-fosdem-2025-missing-20,nura-devices-table,nura-infobox-device,mm-qcom-soc-plugin,inkernel-pd-mapper,gnss-share,iio-sensor-proxy-libssc,libcamera-softisp-fosdem-2026,lmdpdg,msm-firmware-loader-emmc,pmos-firmware-docs,nura-volte-frida,bitbake-task-deps,taskwarrior-virtual-tags

About
: bringup-steps

Material
: research/bringup-steps/2026-11-18-phone-stages/


<a id="oneoffs-and-workarounds-measured"></a>
### oneoffs-and-workarounds-measured

Brief
: 97 tracked one-offs, 735 scratch; none shared by two devices; 2 live workarounds, 0 marked where they stand; the reader counts records and calls a backlog item not known

Project
: linux-phone-oco/docs

Date
: 2026-11-18

Question
: Would one tracked place for makeshift scripts and workaround rules help - each with purpose, state, item and way out - and in which language?

Found
: Measured at origin/main, 2026-11-18 (material: measure.txt). Tracked one-offs: 97 scripts outside lab-tools and docs bin/ - surya-lab 29 (sleep 4, lab 2, dt 4 of which 3 Python from 11-09, adsp 1, ui 1, research 4, tests/health 11, bin 2), google-walleye-lab 54 (tests/host 52, bin 2), docs research/ 14 - plus walleye build/ 65 try recipes; lab-tools' health suite is product, not one-offs. Of the 97: 38 changed more than once, 24 called by a Makefile, CI or another script, 66 named by a base row, 0 carry an item in their header. Keepers' scratch: 735 loose .sh/.rs in 60 session scratchpads (77 .rs, a handful rust-script); the most-copied names are drafts that later landed as research material (suspend-cycle.sh x12). Shared across repos: only install-tad.sh/install-ikb.sh (followed from idealkb) and 4 deep-sleep research copies (surya-lab = docs, moved with the lane's rows); no lab script is shared by two devices.
Fates. Still used: walleye tests/host/mainline-shell-read.sh (8 commits, 4 callers), surya sleep/standby-run.sh (7). Stale: surya dt/*.py (11-09, no caller, Python the guard refuses), walleye build/build-c3.sh (fw_devlink=permissive, ended by c4). Became a patch: the keep-armed qcom_wdt module (sleep/build-wdt.sh) -> the PMIC watchdog series in grenudi/linux topic/pmic-wdt-wake-in-suspend; the autosuspend loop -> sxmo-autosuspend-backoff carried in fork-sxmo-utils. Absorbed: way-back.sh cycle -> lpoco-health suspend (health/src/suspend.rs), in part - 'way-back.sh check' stays its guard.
Workarounds, scripts and rules: 2 live (surya's lane rule 'after any PMIC bite boot a kernel carrying pm8916_wdt', item kept-kernel-with-pmic-wdt, a backlog item; lab-tools' keep-awake standing in for sxmo-autosuspend-backoff) and 0 markers where they stand: every WORKAROUND( in the labs and docs is in a record's note (data/, rendered docs/) or AGENTS.md's example. The rule lives as 'LANE RULE' in backlog notes and in heads, not in a brief or the lane's AGENTS.md. ideal-agent's scripts/workarounds over each lab lists those records as sites, the example 'item-id' as due, a marker naming a backlog item as 'not known', and gives a state but no way out.
World: kernel scripts/ - an owner per script or a fallback, removal when the last caller goes; git contrib/ - graduate or be removed, yet swept in 2025; Homebrew - the header is the help, taps graduate into core; Scripts to Rule Them All - CI runs what people run; SRE - a script run by hand is still toil. What keeps a helper alive is an owner, a caller and an exit condition, never the folder.
Language: 227 of 230 tracked scripts are shell; rust-script 0.33 s first run without deps, 3 ms cached, last release 0.36.0 (2025-08); cargo -Zscript not stable (cargo 1.99.1 refuses it).
One scripts repo with a rhizcut per base (the author's addition): nothing device-specific is shared to carry; rhizoid v0.1.0 has status only (follow by conformance next, cuttings later); idealkb follow.sh (#! from = DIR/) and send-up.sh carry files today, but the docs -> base device layer they would ride is not built (graph-drift 36 FAIL).

Sources
: linux-maintainers-scripts,lkml-remove-export-report,git-contrib-readme,git-contrib-sweep-2025,postgres-contrib,homebrew-external-commands,homebrew-4-5-0,scripts-to-rule-them-all,sre-eliminating-toil,cargo-script-tracking,rust-script-tool,ideal-agent-workarounds,rhizoid-repo,idealkb-chain-follow

About
: workarounds

Material
: research/workarounds/2026-11-18/


<a id="workarounds-how-it-stands"></a>
### workarounds-how-it-stands

Brief
: Decided: no scripts place; workarounds marked where they stand and read by one reader. Stands: 2 live, 0 marked, the reader 7 FAIL; first step the reader in ideal-agent

Project
: linux-phone-oco/docs

Date
: 2026-11-18

Question
: How do the project's workarounds - scripts and lane rules - stand, and what is next?

Found
: Decided 2026-11-18-workarounds-read-as-one (research oneoffs-and-workarounds-measured): no scripts folder, repo (rhizcut included) or table; one-offs keep their homes and records; a workaround, script line or lane rule, is marked WORKAROUND(ITEM) where it stands, ITEM an upstream or backlog item, and ideal-agent's scripts/workarounds reads its site, item, state and way out. Stands: 2 live workarounds (surya's PMIC-bite rule, kept-kernel-with-pmic-wdt; lab-tools' keep-awake, sxmo-autosuspend-backoff), 0 marked at a site; research/workarounds/2026-11-18/workarounds-read.sh exits 1 with 7 FAIL. Next: workarounds-reader-items-and-sites (upstream item to ideal-agent, its owner builds), workarounds-marked-where-they-stand (surya lane and lab-tools, text only), then patrol-reads-workarounds. Done when workarounds-read.sh exits 0 (backlog workarounds). Reconsider a common scripts home when a second device needs the same lab script - lab-tools first.

Sources
: ideal-agent-workarounds

About
: workarounds


<a id="upstream-readiness-inventory"></a>
### upstream-readiness-inventory

Brief
: Nothing we carry is sendable today: no commit has the author's SoB; tas2562 slot length, sxmo suspend series and PMIC-wdt gen2 are nearest; surya dts waits on sm7150.dtsi

Project
: linux-phone-oco/docs

Date
: 2026-11-18

Question
: Of everything we carry against upstreams, what is single-concern, proven and clean enough to send, what is close, what is local only, what is already upstream?

Found
: 13 close (b) items, 0 ready (a): every kernel commit lacks a human Signed-off-by. Nearest: tas2562 RX slot length (v7.3 run + SoB), sxmo suspend series (surya attended proofs), PMIC wdt gen2 (clk warning cleared; binding split, pm6150 compatible+fallback). Walleye dts can go on mainline msm8998.dtsi after trimming lab overlay hacks and dtbs_check; surya dts waits on sm7150.dtsi (not in v7.3/next). tas2562 volume mostly already in v7.3. dtschema not installed: dt_binding_check/dtbs_check unmeasured. next drops Assisted-by (1e035297ffda); Nura pmaports forbids generative AI.

About
: upstreams-lane

Material
: research/upstream-forks/2026-11-19/


<a id="dt-checks-in-a-container"></a>
### dt-checks-in-a-container

Brief
: dtschema runs in an alpine:edge Docker container (2026.09; 3.24's 2025.12 crashes on v7.3): wdt binding and pm8998/pm6150 dtbs clean, ~2 min/run, no Python on host

Project
: linux-phone-oco/docs

Date
: 2026-11-19

Question
: Can dt_binding_check and dtbs_check run without installing Python on the lab host, and at what cost?

Found
: Docker 29.9 is on the host. alpine:edge py3-dt-schema 2026.09 works with v7.3; alpine:3.24 2025.12 crashes. The pm8916-wdt binding and the pm8998 (cheeseburger) and pm6150 (joyeuse) dtbs with the series pass with 0 warnings. A bogus property is flagged. About 2 min a run with apk each time; a baked, digest-pinned image cuts that.

About
: upstreams-lane

Material
: research/upstream-forks/2026-11-19/


<a id="walleye-dts-dt-checks"></a>
### walleye-dts-dt-checks

Brief
: Walleye dts trimmed for upstream passes dtbs_check (0 own warnings) and the qcom.yaml binding; strict style: 76, mostly comment length and property order

Project
: linux-phone-oco/docs

Date
: 2026-11-19

Question
: Does the walleye board dts, trimmed of lab hacks, pass the kernel's dt schema and style checks on v7.3?

Found
: As the lab builds it: 5 faults (board compatible undocumented, qup@ rename x2, tps61099 stub, plus 2 msm8998.dtsi DSI warnings not ours); it doesn't build on plain v7.3 without the wdt series. Trimmed candidate (no stubs/pcie0/wdt/charger/touch, compatible google,walleye + qcom,msm8998, binding enum entry): dt_binding_check clean, CHECK_DTBS W=1 0 own warnings, dt-check-style relaxed clean, strict 76 (36 line-length, 32 property-order, 5 child order, 3 unused labels). Draft diff in material.

About
: upstreams-lane

Material
: research/upstream-forks/2026-11-19/


<a id="nura-relation-how-it-stands"></a>
### nura-relation-how-it-stands

Brief
: Nura (postmarketOS until 2026-09-27) is surya's whole OS and our tools' boot names; we redistribute none of it; its AI ban closes every agent-made give-back - only the author's own

Project
: linux-phone-oco/docs

Date
: 2026-11-19

Question
: What do we use from Nura (formerly postmarketOS), what do we depend on, what do we owe it, how can we give back under its no-AI policy, and where does the relation belong in our records?

Found
: Rename: postmarketOS became Nura on 2026-09-27 (nura-rename-post; endoflife-postmarketos); PMCR 0006 keeps pmaports, bpo and pmbootstrap named as they are and plans postmarketos-* package renames with provides; postmarketos.org redirects to nura.eco, GitLab is gitlab.nura.eco/nura.
Use, measured on origin/main 2026-11-19 (material table): surya runs Nura v26.06 (Alpine 3.24) whole - the prebuilt image 20261030-1151-nura-v26.06-sxmo-de-sway-qcom-sm7150.img, the generic port device-qcom-sm7150 r11 (systemd-boot, soc-qcom, hexagonrpcd, qbootctl, UCM, firmware), linux-postmarketos-qcom-sm7150 7.1_rc3 (sm7150-mainline's tag), the UI meta-packages (ui/switch.sh), the debug shell and 172.16.42.1; U-Boot comes from sm7150-mainline, installed by Nura's wiki steps. lab-tools hard-codes boot-deploy's names (pmos.conf, pmos_boot_uuid, /pmOS_init.log, the title postmarketOS its test entries sort before), the gadget 18d1:d001 and deviceinfo's words; its apk repository targets v26.06. walleye runs no Nura yet (kernel.org v7.3, own initramfs); it reads porthole-dev's pmaports fork for the msm8998 series; Nura has no walleye package or wiki page. sxmo comes through Nura's UI package and Alpine's sxmo-utils; sxmo is its own project.
Depend: if Nura changed or left - the image cannot be fetched again (only a copy in ~/Projects/surya-audio, a tree queued for cleanup; nothing names its hash); a rename of the boot entry or title breaks lpoco lab kernel; v26.06 pins the apk repo and the provision list (Alpine edge only for tqftpserv). We vendor nothing of Nura's and pin only the release.
Owe: we redistribute nothing of Nura's (no pmaports file, image or firmware leaves the lab machine). We redistribute sxmo-utils (AGPL-3.0-only) built from Alpine's APKBUILD: the index names licence and URL, the source tag is public, but the Pages page gives no origin, licence or source directions (AGPL 6(d)). No README of ours credits Nura (0 in docs and surya-lab); no repository has a LICENSE file.
Give back: Nura forbids contributions fully or in part made by generative AI, since 2026-02-18 (adopted; proposed 2026-02-16) (nura-ai-policy), names no kinds, and its CoC and wiki rules reach issues, comments and wiki text. So no agent drafts anything headed to Nura - not a patch, test, report or wiki line - and the landscape aims "our tests contributed to their CI" are closed. What stays open: the author himself (Testing Team on surya, his own reports and wiki edits), and our work reaching Nura through upstreams whose rules allow it (kernel.org with Assisted-by; the stances of sm7150-mainline and sxmo not checked).
Others: Mobian and PureOS appear in Debian's census; Mobian, Ubuntu and Nura itself say their parent in one line where a reader meets them. Nura keeps no census. Ours: one landscape row and one upstream row, a line in the READMEs.

Sources
: nura-rename-post,nura-pmcr-0003-name-change,nura-pmcr-0006-name-change,endoflife-postmarketos,nura-ai-policy,nura-code-of-conduct,nura-wiki-rules,nura-contribute,nura-testing-team,nura-home,pmaports-device-qcom-sm7150,pmaports-linux-qcom-sm7150,nura-sm7150-wiki,porthole-pmaports,debian-census-mobian,debian-census-purism,debian-derivatives,ubuntu-debian-governance,agpl-3,sxmo-utils-repo,lab-tools-apk-pages

About
: nura-relation

Material
: research/nura-relation/2026-11-19/


<a id="giving-back-by-distro"></a>
### giving-back-by-distro

Brief
: SourceHut's ToS forbids LLM-written content (since 2026-09-10): sxmo's list is closed to our patches; Debian/Mobian, Fedora, nixpkgs and the kernel allow human-signed AI-assisted work

Project
: linux-phone-oco/docs

Date
: 2026-11-19

Question
: For each candidate base distro, where does device work go, who reviews it, and does its AI policy let the author send AI-assisted work under his own sign-off?

Found
: Allow: Debian (GR 2026-08; Mobian merged SM7150 images 2025-12), Fedora (2025-10, FPCA), nixpkgs (2026-05, Assisted-by; no LLM text in PR/commit bodies since 2026-11-15), kernel. Forbid: Nura, DanctNix (2026-07), Gentoo (2024-04), anything on SourceHut (ToS since 2026-09-10, verified on man.sr.ht/terms.md), so sxmo's list. Unclear: Alpine (council #697), openSUSE, Arch/ALARM, Manjaro ARM, UBports, Droidian.

About
: upstreams-lane

Material
: research/upstream-forks/2026-11-19/


<a id="base-distro-candidates"></a>
### base-distro-candidates

Brief
: No base but Nura carries SM7150 (Mobian: staging only, no image); none carries MSM8998; no Arch-based distro has a Qualcomm phone - elsewhere we would carry the whole phone OS

Project
: linux-phone-oco/docs

Date
: 2026-11-19

Question
: Which distribution should our phones build on, so that we never maintain our own OS: Nura, Arch-based (DanctNix, Manjaro ARM, ALARM), Mobian, Fedora, openSUSE, Mobile NixOS, Ubuntu Touch/Droidian - device support, how devices are added, AI policy, sxmo/Phosh/Plasma packaging, health, cost to us?

Found
: Only Nura carries surya today; nothing carries walleye. Per candidate (surya SM7150 / walleye MSM8998 / health / AI rule / what we would carry):
- Nura (stay): generic community port device-qcom-sm7150 by the sm7150-mainline people (4), kernel 7.1_rc3 / none, msm8998 archived / 30 Assembly members, ASBL, release every 6 months + edge / forbids generative AI, merged 2026-02-18 (nura-ai-policy) / today's thin layer: lab apk repo (lab tools, sxmo-utils@lab), test kernels.
- Mobian: linux-image-6.18-sm7150 6.18.51 and sm7150-support in staging only, recipe lists surya, no image published (release or weekly), kernel branch idle since 2026-09-13 (mobian-repo-dists, mobian-images-qcom, mobian-qcom-linux) / none / 2-3 core, weekly images / Debian GR 2026-002 allows / reinstall, kernel back to 6.18, sxmo is 1.12 in Debian so ours, a deb lane the conveyor lacks (lpd-conveyor).
- Arch Linux ARM: none; stock linux-aarch64 7.3.5 has MSM_GCC_8998 and SM_GCC_7150 unset (alarm-linux-aarch64-config) / none / rolling, current, 2 committers / no written rule / the whole device layer: kernel, device, firmware, boot, the Qualcomm daemons (qrtr, rmtfs, tqftpserv, hexagonrpcd, qbootctl: AUR only, measured), sxmo (AUR, stale).
- DanctNix: Pine64 only, one maintainer, forbids LLM-written work. Manjaro ARM: no ARM maintainer, not a base. No Arch-based project carries any Qualcomm mainline phone.
- Fedora/Pocketblue: a dormant sm7150 COPR (6.18, 2026-02), no device / none / Pocketblue 2 people, Mobility SIG a rallying point / allows with disclosure. openSUSE Mobile: one volunteer, neither SoC.
- Mobile NixOS: neither (walleye dropped 2023), one maintainer, no releases; mobile-nixos forbids LLM-written work, nixpkgs allows with Assisted-by; sxmo not in nixpkgs.
- Ubuntu Touch, Droidian (Halium): Android vendor kernels (surya 4.14.221), against mainline-first; rejected on the author's word.
A thin layer on a general base is documented everywhere (pacman/apt/COPR/OBS/flake; pmbootstrap custom mirrors); its thickness is the question: thin on Nura, the whole phone OS on ALARM/Fedora/Tumbleweed/NixOS, middling on Mobian for surya and whole for walleye. Giving back: as giving-back-by-distro; the kernel is open with any base, sxmo is closed by SourceHut with any base, so a move opens only the distribution's own packaging. Material: the table and every URL read.

Sources
: nura-ai-policy,pmaports-device-qcom-sm7150,pmaports-linux-qcom-sm7150,nura-road-to-main,nura-v26-06-release,nura-team,pmbootstrap-mirrors,alpine-council-697,mobian-qcom-linux,mobian-recipes-sm7150,mobian-repo-dists,mobian-images-qcom,mobian-contribute,debian-gr-2026-002,debian-sxmo-utils,alarm-generic,alarm-linux-aarch64-config,alarm-pkgbuilds,aur-qcom-userspace,danctnix-contributing,manjaro-arm-fate,omarchy-mobile,fedora-ai-policy,pocketblue,opensuse-mobile,mobile-nixos-devices,mobile-nixos-contributing,ut-surya,ubuntu-touch-walleye,droidian-surya,lpd-conveyor

About
: base-distro

Material
: research/base-distro/2026-11-19/


<a id="test-layer-sxmo-cost-measured"></a>
### test-layer-sxmo-cost-measured

Brief
: sxmo's cost measured: ~70 PRs (25 on its behaviour, ~43 on our response), ~13 h surya unreachable, 3 author hands, ~17 lane-hours over ~27 h; 'almost 2 days' is a day and a night

Project
: linux-phone-oco/docs

Date
: 2026-11-19

Question
: Is the author right that sxmo cost almost 2 days of hurdles in hardware testing, and how much was sxmo's own behaviour versus ours?

Found
: Measured from surya-lab, docs and lab-tools on origin/main (commit times, session-log ids, research and backlog), 2026-11-19. Episodes (first sign -> fix): (1) 11-10 USB flapping, sxmo's idle suspend retried ~12 s on USB -> devlab-usb-awake same evening (#40); (2) 11-10 sound lost to sxmo's loopback card (#30); (3) 11-17 22:45Z r4 wedge: after a Bluetooth SSR, sxmo kept calling rtcwake -m mem -s 99999999 -> forced reboot 23:56, ~1.2 h; (4) 11-18 00:10 nested sxmo rtcwake after a systemctl suspend -> author's power cycle, back 08:21, ~8.2 h; (5) 08:20-11:17 suspend loop fed by our lock dropping with USB -> lock always held (#195), proven 12:23, ~3 h off USB; (6) screen blanking/lock flicker (swayidle 3 s, key-driven state), the author's question, closed 12:39; (7) try 4: sxmo's 99999999 alarm replaced the try's 15 s one -> power hold 12:16, cause 13:46, ~0.5 h down; (8) wake-lock fight devlab-usb-awake vs lpoco-awake 13:22-21:38, host-check-stale-pieces still open; (9) fork + 3-patch series + lab apk 13:51-18:52; (10) config migration after the apk 19:14-21:43, user configs declared 01:38. Counts: surya-lab 47 PRs (25 on sxmo's behaviour, 20 our response, 2 its profile; 42 of 151 commits on 11-18 = 28%), docs 16, lab-tools 7: ~70 PRs; ~24 backlog items; ~13 h surya unreachable; the author's hands 3 times (3 of 4 interventions on 11-17/18); ~27 h wall clock (11-17 22:45 -> 11-19 01:38) in four lanes at once, ~17 lane-hours, plus ~1 h on 11-10. Verdict: a day and a night, not two days; the direction holds. sxmo's own: 1 s retry with no backoff, the 3-year rtcwake default, swayidle 3 s and key-driven lock/screen state, its own wake locks, the loopback default output, configversion prompts. Ours: a keep-awake that dropped with USB, tries that dropped the lock, a watchdog not armed through s2idle, and the response chosen - fork, series, apk, package swap, migration (~43 of 70 PRs). Bluetooth SSR, RootPD crash and irq 157 are kernel bugs sxmo's suspends found, not sxmo's. Episode table and PR lists in the material.

Sources
: sxmo-autosuspend,sxmo-autosuspend-service

About
: test-layer

Material
: research/test-layer/2026-11-19/


<a id="test-layer-landscape"></a>
### test-layer-landscape

Brief
: A no-shell layer exists already: the same Nura image at multi-user.target starts no tinydm and no sxmo; ui=console has no surya image; walleye runs a bare init; Nura CI and others test with no shell

Project
: linux-phone-oco/docs

Date
: 2026-11-19

Question
: How do others test phone hardware without a shell, what does Nura offer for a console layer, and what does walleye use?

Found
: Nura ui=console (postmarketos-ui-console): base-ui + NetworkManager, no compositor, no idle daemon, systemd by default; ui=none installs no UI package; both have sshd from postmarketos-base. No console image for qcom-sm7150 on images.nura.eco (only gnome-mobile, phosh, plasma-mobile, sxmo-de-sway, 2026-11-19): one would be built with pmbootstrap. On Nura systemd, logind has HandlePowerKey=ignore and IdleAction=ignore (systemd default): a tty system neither suspends nor powers off by itself. Nura's UIs start through tinydm as display-manager.service (conflicts with getty@tty1, falls back to it); sxmo's autosuspend, swayidle and input handling are services of that session. So the same image booted to multi-user.target runs getty, sshd and the system services, and no shell: the cheapest split, no new image. walleye runs no distribution and no init system: busybox /init, USB gadget, telnetd and a ttyGS0 shell; nothing suspends or reads keys (bare-init form, for boot/console/kernel stages). Nura's hardware CI boots kernel+initramfs on a OnePlus 6T and matches serial strings; Braam's rig did the same; no one found tests hardware under a phone shell. The UX layer brings its own idle policy to hold off in the lab: Phosh (gsd sleep-inactive-*), Plasma Mobile (PowerDevil, hard to disable: KDE 497893), sxmo (autosuspend). Unverified: a second root by pmos.root_uuid per boot entry (no one documents it on a phone); in-place UI swap has no official doc.

Sources
: pmaports-ui-console,pmaports-tinydm-systemd,pmaports-base-systemd-logind,nura-images-sm7150,nura-explicit-service-managers,nura-hw-ci-mvp,brixit-phone-testing-4,systemd-logind-conf,phosh-686-sleep-inactive,kde-497893-plasma-suspend,walleye-bare-init,sxmo-autosuspend-service

About
: test-layer

Material
: research/test-layer/2026-11-19/


<a id="test-layer-how-it-stands"></a>
### test-layer-how-it-stands

Brief
: Test layer: recommended, waits on the author - same Nura image at multi-user.target for hardware tests, shell later, sxmo fork and apk retired; first step a read-only look and one boot entry

Project
: linux-phone-oco/docs

Date
: 2026-11-19

Question
: How does the hardware-test layer stand, what is next, and what must not be redone?

Found
: Where it stands (2026-11-19): recommended, waiting on the author's word (decision 2026-11-19-hardware-test-layer, research test-layer-sxmo-cost-measured and test-layer-landscape, material research/test-layer/2026-11-19/). Hardware tests in a layer with no phone shell; on surya the same Nura v26.06 image from a second boot entry at multi-user.target (no tinydm, so no sxmo); the shell (sxmo, Phosh, Plasma Mobile) a later layer in the bring-up steps' shell stage; the sxmo fork, its series and the sxmo-utils@lab apk retired; lpoco-awake kept as lab policy.
Items, unranked: test-layer (parent); health-test-layer-quiet (lab-tools, the failing check first); surya-test-layer-entry (read-only look, then one entry; waits on the author) -> surya-test-layer-default -> surya-sxmo-from-nura -> sxmo-apk-retired -> sxmo-fork-retired -> awake-not-a-workaround; suspend-cycle-stops-services (sensors across suspend in our tool); steps-shell-stage-split (docs steps); walleye-rootfs-test-layer-first. Test: test-layer-quiet.
Measured, not to redo: ~70 PRs, ~13 h surya unreachable, 3 author hands, ~17 lane-hours over ~27 h (a day and a night, not two days); most of it our response to sxmo, not sxmo itself.
Unknowns, cheap to settle on the phone, read only: what graphical.target alone pulls in on surya; which suite checks need the user session (pipewire).
Never: change what surya boots without the author's word; send the sxmo series from an agent (SourceHut's terms); treat a check under a shell as a hardware result when the test layer can run it.

Sources
: pmaports-tinydm-systemd,walleye-bare-init,pmaports-ui-console

About
: test-layer

Material
: research/test-layer/2026-11-19/


<a id="base-distro-device-layer"></a>
### base-distro-device-layer

Brief
: Any general aarch64 distro will do: a phone needs a device layer, not an OS; on Nura ~0 of it is ours for surya, on Debian ~8 small packages, Fedora ~9, ALARM ~13; walleye's is ours anywhere

Project
: linux-phone-oco/docs

Date
: 2026-11-19

Question
: Why a mobile distribution at all: what does a phone need beyond a general aarch64 distribution, which of it is device layer we carry anyway and which is OS burden, how big is that layer on ALARM, Debian, Fedora against Nura, and what only a mobile distribution gives?

Found
: The author is right: a phone needs no special OS, only a device layer, and that layer is carried by someone on any base. Measured 2026-11-19 (pmaports main; Repology).
What a phone needs beyond a general aarch64 systemd distribution, each marked:
- Kernel + dtb per SoC/device - DEVICE LAYER. Nura carries surya's (linux-postmarketos-qcom-sm7150, sm7150-mainline tags); Mobian has 6.18 in staging; elsewhere ours. walleye's is ours on every base, Nura included.
- Boot glue - DEVICE LAYER. surya: U-Boot from sm7150-mainline flashed once, then systemd-boot EFI, which kernel-install updates on any systemd base - near generic. walleye: Android boot.img v0 with appended dtb; a kernel upgrade must rewrite the boot partition: Nura's boot-deploy does it, on a general base a kernel-install plugin of ours.
- Firmware - DEVICE LAYER: firmware-xiaomi-surya and the ath10k board files (sm7150-mainline); the generic part (adreno, qca) is in linux-firmware on every base.
- Qualcomm userspace - BASE where packaged: qrtr, rmtfs, tqftpserv, qbootctl in Debian 13, Fedora 45, Alpine 3.24; AUR-only on Arch. pd-mapper is in the kernel now (no base packages it). hexagonrpcd: Alpine only (AUR) - device layer elsewhere.
- UCM and udev/UPower/wireplumber config - DEVICE LAYER: surya's UCM is sm7150-mainline's fork (alsa-ucm-conf-qcom-sm7150); the config is soc-qcom's few files.
- ModemManager, feedbackd, callaudiod, iio-sensor-proxy - BASE: in Debian 13, Arch, Fedora 45 and Alpine 3.24 alike.
- Phone glue only Nura has: bootmac, swclock-offset, msm-firmware-loader, msm-modem-uim-selection, the call-audio idle workaround, make-dynpart-mappings, unl0kr; q6voiced Alpine only, 81voltd Debian and Alpine. Small scripts - DEVICE LAYER on a general base. This, plus someone keeping the device packages, is all only a mobile distribution gives.
- Initramfs - DEVICE LAYER at most: dracut, mkinitcpio, initramfs-tools or mkosi-initrd boot a UFS root; Nura's adds a USB-gadget debug shell, unl0kr unlock and first-boot resize (systemd-repart/growfs elsewhere). walleye already has its own (lpoco-bringup).
- Image builder - DEVICE LAYER config, a general tool: pmbootstrap for Nura; mkosi covers Debian, Arch and Fedora (not Alpine).
OS burden proper - what a distribution's maintainers carry and we carry on none of these bases: the toolchain and bootstrap; thousands of general packages with their security fixes; releases, upgrade paths, end of life; archive-wide build, mirrors and signing; installer and base images; archive QA and users' reports. We take a piece of it only by forking the base's tree, patching a general package we must rebase (sxmo-utils@lab was one; decision 2026-11-19-hardware-test-layer retires it), or holding a base past its end of life.
Size of our device layer for surya: Nura ~0 packages (it carries ~13: device, kernel, firmware x2, UCM, soc-qcom with modem and qbootctl, hexagonrpcd, msm-modem, q6voiced, bootmac, swclock-offset, ramdisk/boot-deploy); Debian ~8 (kernel, firmware, UCM, config, hexagonrpcd, q6voiced, bootmac, swclock-offset) plus a deb lane; Fedora ~9 (also 81voltd) plus an rpm lane; Arch Linux ARM ~13 (also qrtr, rmtfs, tqftpserv, qbootctl), the pacman lane exists. walleye: the kernel, dtb, firmware, UCM, boot.img glue and initramfs are ours on every base; Nura saves it the Qualcomm daemons, glue scripts and boot.img rewrite.
With sxmo dropped for a bare tty test layer, the hardware layer needs only kernel, firmware, the Qualcomm daemons, ModemManager, ALSA and lpoco - in every general base - and the last tie to Alpine (sxmo's upstream tracks Alpine; Debian has 1.12) goes.

Sources
: pmaports-device-qcom-sm7150,pmaports-soc-qcom,pmaports-firmware-qcom-sm7150,pmaports-alsa-ucm-sm7150,pmaports-linux-qcom-sm7150,repology-phone-packages,aur-qcom-userspace,alarm-linux-aarch64-config,mkosi-distributions,mobian-repo-dists,lpd-conveyor

About
: base-distro


<a id="base-distro-how-it-stands"></a>
### base-distro-how-it-stands

Brief
: Base distro: recommended to stay on Nura with a thin device layer of our own (apk repo, conveyor); walleye starts there; Mobian is the fallback on named triggers; waits on the author

Project
: linux-phone-oco/docs

Date
: 2026-11-19

Question
: How does the choice of our phones' base distribution stand, what is next, and what must not be redone?

Found
: Where it stands (2026-11-19): recommended, waiting on the author's word - stay on Nura, a thin device layer in our own apk repository through the conveyor, walleye on the same base, Mobian the fallback (decision 2026-11-19-base-distro, research base-distro-candidates).
Items: walleye-rootfs-on-our-layer (google-walleye-lab, build), mobian-sm7150-offphone (build, phone untouched), base-distro-triggers (research), device-facts-as-data (device-template); the parent base-distro.
Dead ends, not to redo: Arch-based bases carry no Qualcomm phone and ALARM's kernel drives neither SoC; Manjaro ARM has no ARM maintainer; DanctNix is Pine64-only and bars LLM work; Fedora/Pocketblue, openSUSE and Mobile NixOS carry neither device; the Halium route (Ubuntu Touch, Droidian) is closed on the author's word and by mainline-first.
Measured, re-check before relying on it: Mobian's sm7150 kernel 6.18.51 in staging only, no image (repo.mobian.org, images.mobian.org, 2026-11-19); Nura's qcom-sm7150 in community at 7.1_rc3; Alpine council #697 open.
Never: reinstall surya on another base without the author's word and a witnessed flash; send anything to Nura made by an agent; fork pmaports for a device when our own repository on Nura's binaries does.
Giving back with the pick: kernel open (author's sign-off), Alpine aports open while #697 is, Nura by the author's own hand only, sxmo closed by SourceHut.
Amended the same day on the author's question (decision 2026-11-19-base-distro-any-arm-base, research base-distro-device-layer): any general aarch64 systemd base will do; a phone needs a device layer, not an OS, and we keep ours base-neutral and take no OS burden. surya stays on Nura because Nura carries its layer (~0 ours, against ~8 Debian, ~9 Fedora, ~13 ALARM); walleye's layer is ours on every base, so its base is a close call for the author (Nura by default, Debian if its layer should be giveable). Fallback: any general base, Debian first. Not to redo: the per-item list of what is device layer and what is OS burden, and the package counts (Repology, pmaports main, 2026-11-19).

Sources
: mobian-repo-dists,mobian-images-qcom,alpine-council-697,pmaports-linux-qcom-sm7150,nura-ai-policy,lpd-conveyor,repology-phone-packages

About
: base-distro


<a id="device-layer-agnostic-prior-art"></a>
### device-layer-agnostic-prior-art

Brief
: Asahi ships one device family to 5 distros by one upstream Makefile of install targets and thin hand recipes per distro; nfpm packs apk/deb/rpm/pkg from one YAML; kernel-install covers EFI boot glue

Project
: linux-phone-oco/docs

Date
: 2026-11-19

Question
: How do others keep one device family's layer (kernel, dtb, firmware, UCM, config, boot glue) for several distributions at once - Asahi, Pocketblue, Mobian/Debian, pmaports, mkosi, kernel-install, nfpm/fpm/OBS - and what does it teach us?

Found
: Read at source 2026-11-19 (material research/base-distro/2026-11-19-agnostic-layer/).
Asahi Linux, the strongest prior art (one device family on Fedora, Arch, Gentoo, Debian, NixOS): nothing is generated across formats. Each piece has one upstream repository with a plain Makefile of small install targets and per-distribution bundles (asahi-scripts: install, install-dracut, install-mkinitcpio, install-udev-hwdb, install-fedora, install-arch); each distribution keeps a thin hand-written recipe calling one target (Fedora %make_install install-fedora; asahi-alarm make install-arch from a fork 4 commits ahead; Gentoo's ebuild the pieces one by one; Debian patched in install-debian, never merged; NixOS skips it). The one cross-format check is Packit: every upstream commit builds the Fedora spec in COPR; asahi-alarm follows Fedora's versions. One boot script (update-m1n1), a different trigger per base: kernel-install plus rpm triggers, dpkg triggers and postinst.d, a libalpm hook, extraFiles. Firmware is never packaged: extracted from macOS at install. A written policy: Fedora flagship; an alternative is listed only if its own maintainers back it, it ships all 8 named packages, takes new versions within 2 weeks, installs the normal way and supports its users; disendorsement otherwise. What hurt: a 1000+ patch kernel fork rebased weekly by one person (now shifting to upstream-first), a stale installer, Debian still without kernel and Mesa.
Pocketblue (Fedora Atomic phones): bootc, a device directory with a build script, all RPMs in one repo built into per-SoC COPRs, the kernel swapped by a same-named package. Mobian: debos, per-SoC TOML (sm7150.toml lists surya, boot.img offsets), sm7150-support -> kernel + qcom-support-common; gives back through DebianOnMobile (qcom-phone-utils, droid-juicer, pd-mapper, mkbootimg in Debian; kernels stay Mobian's). qcom-phone-utils' zz-qcom-bootimg rewrites the flashed boot.img with the dtb appended - walleye's boot glue, already in Debian. pmaports: device/firmware/linux/ucm/soc packages; deviceinfo is the nearest one-description of a phone (pmbootstrap, mkinitfs, boot-deploy, deviceinfo-converter already emits Lomiri's format); nobody uses it on another base.
mkosi: one config tree with Distribution matches; supports Fedora, Debian, Arch, openSUSE and Nura (edge only; source mkosi-distributions' not-Alpine is out of date); systemd builds itself for six bases under mkosi, each from a native recipe. kernel-install: /usr/lib/kernel/devicetree names the dtb under /usr/lib/modules/VER/dtb/ (kernel-install(8), systemd 262) - surya's EFI boot glue as one data file on Fedora, Debian with systemd-boot, Arch; Alpine runs kernel-hooks.d instead, Nura mkinitfs and boot-deploy. nfpm v2.49.0 packs prebuilt files into apk, archlinux, deb, ipk, rpm from one YAML with per-format overrides and signing; compiles nothing; repository indexes and apk-tools v3 not known yet. fpm: deb, rpm, pacman, apk module. OBS: one native recipe per family, APKBUILD since 2024-11.
Vectors: (1) declared once in Rust, packed per format by nfpm - chosen; (2) Asahi's Makefile with hand recipes per device per format; (3) native recipes generated and built per base (mkosi/OBS); (4) image-only overlays; (5) each distribution's own tree.

Sources
: asahi-scripts-makefile,asahi-distro-policy,asahi-boot-process,fedora-asahi-how-its-made,fedora-asahi-scripts-rpm,asahi-alarm-pkgbuilds,debian-asahi-scripts,gentoo-asahi-overlay,nixos-apple-silicon,asahi-packit,debian-bananas,pocketblue,mobian-recipes-qcom,mobian-qcom-support,qcom-phone-utils-bootimg,boot-deploy,mkosi-distributions,mkosi-nura,systemd-mkosi-build,kernel-install-man,debian-zz-systemd-boot,alpine-systemd-boot,nfpm-config,fpm-readme,obs-build

About
: agnostic-layer

Material
: research/base-distro/2026-11-19-agnostic-layer/


<a id="agnostic-layer-how-it-stands"></a>
### agnostic-layer-how-it-stands

Brief
: Distro-agnostic device layer: recommended (declared once in device.toml [layer], packed per format by nfpm, apk then deb, upstream first), waits the author; 14 items; the failing test fails

Project
: linux-phone-oco/docs

Date
: 2026-11-19

Question
: Where does the distro-agnostic device layer stand, and what is the path for whoever takes it?

Found
: How it stands, 2026-11-19 (run agnostic-layer-research.r1). Recommended, waiting on the author's word: decision 2026-11-19-device-layer-declared-once - each phone's device layer declared once in device.toml [layer] (lpoco-manifest types and schema), packed per format by lpoco layer pack through nfpm, apk first and deb second, rpm and archlinux when asked; the base stays postponed and becomes a choice of repository once the deb installs and boots. Prior art: research device-layer-agnostic-prior-art (Asahi: one upstream Makefile of install targets, thin hand recipes per distribution, Packit building the flagship's spec, upstream-first as the cure for its fork).
Cost per format (estimates): generated for every device - file lists, dependency names via a token map, systemd presets, initramfs drop-ins for four tools, deviceinfo, kernel-install's devicetree file. Hand-kept once per base: kernel scriptlet, a boot trigger where the base has none, the map's column, the conveyor lane. Types 3-4 agent-hours, packer 8-12, apk via nfpm 2-3, deb lane 6-10, rpm lane 6-10, archlinux 3-5, walleye's boot.img trigger 4-6; a new device's [layer] 2-4, then every format free.
Upstream-first map (material README): kernel and dts to Linux (allowed); each base's kernel config to its kernel team (Debian, Fedora allow; ALARM, Alpine unclear); redistributable firmware to linux-firmware; OEM-signed firmware extracted from the phone by droid-juicer or msm-firmware-loader, never packaged; UCM to alsa-ucm-conf; hwdb to systemd; haptics to feedbackd-device-themes; walleye's boot glue to qcom-phone-utils (Debian allows); Nura only by the author's hand. The policies of alsa-ucm-conf, linux-firmware, systemd, U-Boot, freedesktop and ALARM are not known yet (item upstream-policies-measured).
Not known yet: whether nfpm's apk installs under Alpine 3.24's apk-tools and whether nfpm writes repository indexes (layer-apk-via-nfpm settles both); whether Nura's systemd edition runs kernel-install.
The failing test: research/base-distro/2026-11-19-agnostic-layer/test-layer-apk-and-deb.sh - surya's layer packs into an apk and a deb with the same files, holding its UCM and /usr/lib/kernel/devicetree; it fails today on the missing [layer] and lpoco layer (run 2026-11-19: 2 FAIL lines). Items, unranked: layer-table-in-manifest, lpoco-layer-pack, layer-test-in-lab-tools, surya-layer-declared, walleye-layer-declared, layer-apk-via-nfpm, conveyor-deb-lane, conveyor-rpm-lane, layer-archlinux-on-pacman-lane, bootimg-trigger-per-base, layer-export-makefile, firmware-extract-declared, upstream-policies-measured, bringup-step-layer-packaged. First step once the author says yes: layer-table-in-manifest with lpoco-layer-pack for apk and deb only, proven by the test.

Sources
: asahi-scripts-makefile,asahi-distro-policy,nfpm-config,kernel-install-man,qcom-phone-utils-bootimg

About
: agnostic-layer

Material
: research/base-distro/2026-11-19-agnostic-layer/


<a id="2026-11-19-attended-procedure-prior-art"></a>
### 2026-11-19-attended-procedure-prior-art

Brief
: No Rust crate is a named-steps runner with dry-run, prompt and log; the pieces exist (rust-script, xshell, just), the runner is about 150 lines

Project
: linux-phone-oco/lab-tools

Date
: 2026-11-19

Question
: What do others use for a scripted attended procedure: named steps, each stopping the run, a prompt-and-wait point, a dry run, a log?

Found
: rust-script: one-file Rust scripts with a cargo block of dependencies, no steps, dry-run or log (lab-tools already uses it for bringup/examples/step.rs). xshell: cmd! runs commands safely, no dry-run or prompt (its own example passes --dry-run through by hand). just: recipes stop on a failing command and read as a list of steps; no Rust library, no per-step log. bats: TAP test framework for bash, built for tests. dialoguer: prompts, behaviour without a terminal not documented. cargo-xtask: a convention, not a library. LAVA test definitions and pmbootstrap ci: from memory only, not verified (docs hosts failed): unattended step lists, no human pause. So nothing to adopt whole: borrow rust-script for the entry file, just's reading shape, one log line per step; write the runner.

Sources
: https://github.com/fornwall/rust-script,https://github.com/matklad/xshell,https://github.com/casey/just,https://github.com/bats-core/bats-core,https://docs.rs/dialoguer/latest/dialoguer/

About
: lpoco-attended


<a id="procedures-one-shape"></a>
### procedures-one-shape

Brief
: Many small procedures over one framework: each its own short file in one folder, a shared step library, one helper module per repo, a runner that scaffolds and runs them by name

Project
: linux-phone-oco/lab-tools

Date
: 2026-11-19

Question
: The author, 2026-11-19: do we have that scafolding as a shared base for procedures so that future procedures doesnt have to reinvent scafolding and duplicate the code base ? or what makes sense here and who can lookaround and check how to best organize this ?

Found
: What is: surya-lab #394 made a crate for its one procedure (lab/attended: Cargo.toml + lock, main.rs, session.rs, checks.rs, tests/dry_run.rs); google-walleye-lab #448 made a rust-script entry (tests/attended/touch-try.rs) over one lab crate (tools/walleye-tries). Others: just and pytest keep many small named units in one place run by name, with one shared helper module per folder (conftest); Ansible and LAVA keep the procedure as a thin chain over reused roles/device-type plumbing with device values as data; cargo xtask folds procedures into one binary (each a match arm, not a file); rust-script runs a single .rs file with its manifest inside. The common shape: one folder of one-file procedures, one helper module per repo, a runner that scaffolds, lists, runs and dry-runs them by name. walleye's shape is that minus the runner and the folder name.

Sources
: cargo-xtask,just-recipes,rust-script,lava-test-definitions,pytest-conftest,ansible-roles

About
: bringup-steps


<a id="chip-layer-open-homes"></a>
### chip-layer-open-homes

Brief
: No open base is keyed by part number for any product: mainline (compatible) is the shared home, the rest key by SoC, board or device; docs fills only the gap, linking up

Project
: linux-phone-oco/docs

Date
: 2026-11-19

Question
: Is there already an open, shared base for per-chip knowledge (any product: phones, boards, laptops, cars, MCUs) that we can add to, how does one add to each, and what does none of them hold?

Found
: No open base is keyed by part number for any product. Knowledge of a chip lives in several homes, each keyed by something else. (1) Mainline Linux is the real shared result and is product-agnostic. Its key is the devicetree compatible: the driver, the YAML binding (checked by dt_binding_check) and MAINTAINERS. U-Boot reuses the same bindings, and Zephyr reuses the convention. A chip's series goes by mail: the dt-bindings patch first, then the driver, then each board's dts apart through the SoC tree. A person signs off; the kernel accepts AI-assisted work that a human signs. (2) linux-firmware takes a blob only with its maker's licence, so board tunings such as TAS2557's stay on the product. (3) Some homes key by SoC or board. linux-msm/mainline-status (per Qualcomm SoC and PMIC block; pm8998 haptics and watchdog N/A) takes pull requests. KernelCI and LAVA key by board and SoC. Asahi, linux-sunxi and Armbian key by family. The panel generator and linux-panel-drivers key by panel. (4) Some homes key by device. The postmarketOS wiki (now Nura) is author-only: Nura forbids AI-made contributions. LineageOS blob lists are a cheap fingerprint of the chips fitted, not proof. hw-probe keys by PCI/USB ids. (5) LKDDb indexes compatible to driver per kernel release. It is generated, takes no contributions, and cannot hold a chip with no driver. (6) None holds these things: how far a chip's driver got across homes (mainline, in review, fork, downstream, none), chips with no driver, the boards carrying a part across products, firmware provenance, quirks for a second board, or the procedure and proofs that brought it up. That is the gap a thin part-number row fills, linking up and never copying. Two corrections came out of this reading. TAS2557 is in review upstream (Boiano v3, 2026-07-17, binding and driver, reviewed by Mark Brown 07-19), which walleye's port from porthole did not know. Neither porthole's TAS2557 nor its DRV2624 patch has a binding, which is the first patch either series needs. DRV2624 has no driver upstream anywhere. A second product carries it (shift-otter).

Sources
: kernel-dt-binding-patches,linux-firmware-repo,linux-msm-mainline-status,lkddb,panel-driver-generator,linux-panel-drivers,hw-probe,asahi-docs,zephyr-haptics-drivers,kernelci-hardware-registry,armbian-build,lineage-surya-tree,pmos-msm8998,tas2557-v3-boiano,tas2557-v3-review,shift-otter-dts,google-msm-4-14-drv2624,porthole-pmaports

About
: chip-layer

Material
: research/chip-layer/2026-11-19/


<a id="chip-layer-how-it-stands"></a>
### chip-layer-how-it-stands

Brief
: Chip layer: upstream first, one series per chip; docs' chips table landed with ti-tas2557 and ti-drv2624; the generic chip check and series check are next

Project
: linux-phone-oco/docs

Date
: 2026-11-19

Question
: How does the chip layer stand: where any-product knowledge of a part lives, what is done, what is next?

Found
: Decided (2026-11-19-chip-knowledge-upstream-first-docs-indexes-by-part, on research chip-layer-open-homes):
- What any product with the same part can reuse goes upstream first. The driver and binding go to mainline, one series per chip: binding, then driver, then dts. Each sits on a fork-linux topic branch and is sent in the author's name. Status of Qualcomm blocks goes to linux-msm/mainline-status, panels to the panel generator, firmware to linux-firmware only with its maker's licence.
- docs keeps a thin row per part number (ikb chip, tad q chips), about the part rather than a product. It holds only what no open base holds and links up to the rest.
- A chip's procedure chains library steps (docs #638, ideal-agent #109).

Done:
- The chips table is declared with its record, query and test in make verify (chips-table).
- Two rows are filled from google-walleye-lab and porthole: ti-tas2557 (in-review) and ti-drv2624 (fork).
- A chip is a subject. tad q about --subject ti-tas2557 is its one page, and tad q chips --board google-walleye lists a board's parts.

Open:
- lpoco-chip-check: the generic presence check, which replaces walleye's amp-present.sh.
- lpoco-chip-series-check: it fails today on porthole's DRV2624, which has no binding.
- chip-series-in-fork-linux: DRV2624 needs a new binding with porthole's driver; TAS2557 takes Boiano's v3.
- chip-boards-claimed-by-bases.

For walleye: its TAS2557 port from porthole duplicates a driver already in review upstream. A v3-first item is on its backlog (walleye-tas2557-upstream-v3-first).

Not known yet:
- TAS2557's identifying register.
- Whether the DRV2624's address is fixed.
- Whether surya carries a DRV2624.
- hw-probe's coverage of DT parts.
- linux-msm/mainline-status's stance on AI-assisted pull requests.

Sources
: tas2557-v3-boiano,porthole-pmaports,linux-msm-mainline-status,kernel-dt-binding-patches

About
: chip-layer


<a id="attended-device-values"></a>
### attended-device-values

Brief
: Per-device values live in the device's own file, the procedure names the device, steps name keys; LAVA, Ansible and labgrid all fail early on a missing key and never guess the target

Project
: linux-phone-oco/lab-tools

Date
: 2026-11-19

Question
: The author, 2026-11-19: how per device values that are needed for those procedures are stored, where, and how they are supplied to run a procedure ?

Found
: What is (lab-tools main): procedure(name, device) uses device only as a log label; library steps take plain values (check_probe(driver), wait_for_usb(id, tries, every), wait_for_phone(tries, every)); so lanes hard-code them (surya-lab session.rs: const PMICWDT_KERNEL = "calls4+", WAY_BACK, STANDBY); devlab finds device.toml in the current folder or above, so which phone it reaches depends on where it runs. Others: a LAVA job names the device and its commands read the device dictionary; Ansible roles name variables that host_vars supply, the playbook names its hosts, --check reports undefined ones; labgrid takes one environment file on the command line and its drivers read resources from it. Common: values in the target's own file, the procedure names the target, steps name keys, a missing key fails before anything is touched.

Sources
: lava-device-dictionary,ansible-host-vars,labgrid-environment

About
: bringup-steps


<a id="procedures-reflect-and-lift"></a>
### procedures-reflect-and-lift

Brief
: Lifting shared steps needs a finder and a round: a clone report over every device repo's steps next to the library, read on a schedule, lifting at two identical copies or three that differ

Project
: linux-phone-oco/lab-tools

Date
: 2026-11-19

Question
: The author, 2026-11-19: are the mechanism for making procedures is now well organized and ergonomic ? so that per device work can make their own procedures on shared scafolding, as easy makeshift works, and then reflect on them combine, reshape and ship upstream usable for all phones versions ? or how do we have it currently setup ?

Found
: What is: the runner and 7 library steps (lpoco-attended v0.29.3); the rules docs #638 (small device-agnostic steps), #646 (procedures/NAME.rs, one steps crate), #651 (values from the named device.toml), ideal-agent #109 (when to lift). Missing: the easy start (attended-scaffold, attended-device-values, both queued first) and the loop: 'a step moves to the library when a second device needs it' relies on someone noticing; nothing finds the same step in two repos and no round reads it. Others: the rule of three (lift copies that differ at the third); PMD CPD-style clone detection by token runs, reported as pairs with places; Linaro test-definitions and KernelCI as upstream homes where board-agnostic tests live and are run by others' labs.

Sources
: rule-of-three,pmd-cpd,linaro-test-definitions,kernelci-tests,lava-test-definitions,kernelci-pipeline-config

About
: bringup-steps


<a id="attended-physical-steps"></a>
### attended-physical-steps

Brief
: Name the physical act, not the person: steps say press, plug, touch, look, listen; a backend per bench does it - a person today, relays, servos, a camera or a microphone when declared

Project
: linux-phone-oco/lab-tools

Date
: 2026-11-19

Question
: The author, 2026-11-19: can we replace "asking you" with physical attendence needed or something ? in future we will automate this by having servos that will press buttons and usb relay switches , camera, microphone in one stand, so this needs you would make no sense and could be further detailed per option if one has hardware. again for consideration

Found
: What is: lpoco-attended has ask_author(what to do / what to check) - it names who, not what. Others: labgrid tests call protocols (power, digital output) that drivers bound to a place's declared resources carry out, with a manual driver that asks a person; pdudaemon names relays and ports once in its config; openQA checks a screen by tag against needles; Tapster-style robots tap and swipe screen points through a per-device calibration. Common: the act is named, the doer is chosen by what the bench declares, a person is one backend among others.

Sources
: labgrid-drivers-strategies,pdudaemon,openqa-needles,tapster-robot,labgrid-environment,openqa-docs

About
: bringup-steps


<a id="host-conveyor"></a>
### host-conveyor

Brief
: The host side has half a conveyor: releases are compiled per tool by hand after a hand pin bump; others attach checked binaries and let the host follow releases on a timer

Project
: linux-phone-oco/lab-tools

Date
: 2026-11-19

Question
: The author, 2026-11-19: dont we have that established in conveyers for ease and egonomisy of both edit, compile run, ship, download, run and so on ? or how do we have it ? is it just me or it looks like a busy handwork that orchestrator or such are now bound to shove dust from one place to another ?

Found
: What is: the phone side has a conveyor (packages.yml: release, signed apk repo, apk upgrade). The host side ends at release-plz's tag: someone bumps lab.toml's pin by hand and runs lpoco host prepare now, which cargo-installs eight tools for minutes; so the host sat at 0.24.0 while lab-tools reached 0.32.x, and surya's attended run broke with the author at the phones (docs #666). Others: dist (cargo-dist) builds binaries in release CI with checksums; cargo-binstall fetches them, compiling only as a fallback; unattended-upgrades follows releases on a timer in an allowed window with a log; Renovate's regex manager moves pins in config files by itself.

Sources
: cargo-dist,cargo-binstall,systemd-unattended-upgrades,renovate-regex-manager

About
: bringup-steps


<a id="stale-clones-where-roles-read"></a>
### stale-clones-where-roles-read

Brief
: Roles act on stale shared clones because the start's from-main brief is cut to a preview (203 of 333 starts) and the disk copy is read; a timer alone would miss 2 of 3 lane clones

Project
: linux-phone-oco/docs

Date
: 2026-11-19

Question
: Where do roles read repository state, how did stale shared clones bite (surya builder 41 behind, walleye keeper 64 behind), and how do others keep many workers off a stale view?

Found
: Six times in three days a role acted on the old state of a shared clone or branch (material research/agent-folder/2026-11-19/). Today: surya-builder starts read builder.md from the docs clone 41 behind and missed their own row (docs 643); a walleye keeper ran its picking query in google-walleye-lab 64 behind and redid the finished TAS2557 item. Measured since 2026-11-18 12:00: the role hook already fetches the brief from origin/main (ideal-agent 0.3.28), but in 203 of 333 starts its output is over the app's hook-output cap and only a 2 KB preview arrives, so 200 of 333 starts read the brief again from the stale disk copy; 5 of 253 lane sessions ran their first picking query in a shared clone (phone-keeper.md lists the start commands before its worktree recipe). surya-coordinator.md starts in the shared surya-lab clone; coordinator.md says "at origin/main" with no command. Already right: builder, research, patrol, wakers (fresh worktree), lpoco host (reads origin/main), land's stale-tree guard (write side), the guard refusing writes in a shared clone. Every lane clone's origin/main is fresh locally (each worktree add fetches through it), so HEAD..origin/main without network names every incident. The built host-clones-fresh timer would have caught docs but not walleye (on branch build/tad-0.7.1) nor surya-lab (detached). The world: CI and agent tooling give each job a fresh tree at a SHA; GitOps reads the ref, not a tree; fail-closed version checks (If-Match, resourceVersion, force-with-lease) enforce it; nobody fast-forwards a tree in use except git-sync's one-writer symlink shape. One checkout many agents read is the anti-pattern; the fix is reading main, enforced, with a refresher only as a convenience.

Sources
: actions-checkout,gitlab-git-strategy,claude-code-worktrees,git-show-rev-path,git-maintenance-prefetch,flux-gitrepository,argocd-webhook,opengitops-principles,kubernetes-git-sync,rfc9110-if-match,claude-code-hooks-output

About
: agent-folder

Material
: research/agent-folder/2026-11-19/


<a id="stale-clones-how-it-stands"></a>
### stale-clones-how-it-stands

Brief
: Stale shared clones: decided (read origin/main; brief whole at start; guard refuses stale reads), nothing built; first briefs-start-in-a-worktree, then two ideal-agent items

Project
: linux-phone-oco/docs

Date
: 2026-11-19

Question
: Where does the stale-shared-clone work stand, and what is next?

Found
: Hand-over, 2026-11-19 21:00 CET. Decided (2026-11-19-roles-read-origin-main-not-shared-clones, on research stale-clones-where-roles-read): roles act on origin/main, never a shared clone's tree. Nothing of it built yet. Queue, in order: (1) docs briefs-start-in-a-worktree - orchestration, minutes; (2) ideal-agent role-start-brief-whole and guard-refuses-stale-clone-reads - upstream items for ideal-agent-builder, the real fix; (3) docs shared-clones-back-on-main - once, orchestration; (4) lab-tools host-clones-fresh - built on branch builder-host-clones-fresh, review and land as a convenience; (5) docs patrol-counts-shared-clone-reads - the measure that says the fix holds; later ideal-agent stale-worktrees-pruned. Baseline to beat: 5 of 253 picking queries and 200 of 333 brief reads went to a shared clone (2026-11-18 12:00 to 11-19 20:30). Until (2) lands, a start that reads a brief or runs tad in ~/Projects/linux-phone-oco/{docs,surya-lab,google-walleye-lab} may get old state.

Sources
: claude-code-hooks-output

About
: agent-folder


<a id="procedures-chaining"></a>
### procedures-chaining

Brief
: Others chain steps two ways: a named group used as one line inside one run (keywords, composite actions, include_tasks), and a whole job called from another; groups carry their own clean-up

Project
: linux-phone-oco/lab-tools

Date
: 2026-11-19

Question
: The author, 2026-11-19: is our procedures now easily ergonomically chainable ? or how does that work ?

Found
: What is (lab-tools main, lpoco-attended): steps chain inside one procedure as Step values; a library of small steps (dmesg_clean, check_probe, wait_for_phone, read_dmesg, wait_for_usb/gadget, boot_once, back_to_known_good, the physical acts); device steps in procedures/steps; --part picks a checklist inside one file; dev()/proc() give values; lpoco attended lift finds copies. Missing: no named group of steps used as one line, and no procedure running another's checklist; walleye's display, UFS and PMIC procedures each repeat the gate, boot, shell and way-back steps. Others: Robot Framework keywords and Ansible include_tasks/roles name a list of steps and use it as one line, nesting freely; GitHub composite actions reuse steps inside one job (one runner, one log) while reusable workflows call a whole job (its own runner and log); pytest yield fixtures and Ansible block/always pair a setup with a clean-up that runs even after a failure, in reverse order; LAVA test definitions are chained in one job's test action, sharing the boot and the device.

Sources
: ansible-include-tasks,robot-keywords,gha-composite-reusable,pytest-fixtures-yield,lava-test-definitions

About
: bringup-steps


<a id="dagre-lays-out-the-bring-up-graph-in-0-13-s-at"></a>
### dagre-lays-out-the-bring-up-graph-in-0-13-s-at

Brief
: dagre lays out the bring-up graph in 0.13 s at 138 nodes, 1.7 s at 456, 9.5 s at 944 and 17-26 s at all 1458 of a 1500-step fixture

Project
: linux-phone-oco/docs

Date
: 2026-11-19

Question
: How fast is dagre (cytoscape-dagre, rankDir LR) on a 1500-step bring-up graph, fully expanded and as a folded view, in the browser?

Found
: Measured 2026-11-19 in the built-in browser (Chromium) on bin/graph-fixture.sh 1500 (1503 steps, 4560 edges; the goal daily-usable-phone needs 1458 of them), layout time only, the elements built in 1-130 ms. Folded view (goal plus one node per stage group): 15 nodes, 14 edges, 14-23 ms. One rank opened (depth 1): 138 nodes, 171 edges, 121-135 ms. Two ranks: 456 nodes, 783 edges, 1.7 s. Three ranks: 944 nodes, 2295 edges, 9.5 s. Fully expanded: 1458 nodes, 4411 edges, 26.2 s with the network-simplex ranker and 16.8 s with longest-path, so the ranker is not the main cost (crossing reduction and positioning are). The real catalogue today (116 steps, the goal needing 91): fully expanded 91 nodes, 182 edges, 181 ms. So dagre serves every folded or partly opened view and the whole of today's catalogue; full expansion at 1500 is over 10 times the 2 s bar. The page keeps dagre and refuses a change that would draw more than 500 nodes and groups (about 2 s) with a message saying to open a stage group, search or turn on open only. Where a full view at 1000+ steps is wanted, ELK layered (elkjs, run in a web worker so the page stays alive) or a dagre run in a web worker would take over; neither is built. Stage groups are summary nodes (one per stage under a step, click to open), not compound parents: cytoscape-dagre does not lay out compound nodes, so a compound would be drawn over the layout and not shape it. The fixture is denser than the real rows (3 edges a step against 2.2), so the numbers are on the cautious side.

About
: bringup-steps


<a id="interactive-islands-in-static-generators"></a>
### interactive-islands-in-static-generators

Brief
: Static generators emit readable markup with a data-* container and a plain script tag for a file beside the page; the script upgrades it, a hidden island waits

Project
: linux-phone-oco/docs

Date
: 2026-11-19

Question
: How do static site generators embed an interactive page (island) in an otherwise static, readable-without-JavaScript page?

Found
: Hugo, Astro and mdBook agree on one shape: the generator writes ordinary markup, a container carrying its data in data-* attributes, and a plain script tag for a file copied next to the page - the page is static and readable, the script only upgrades it. Hugo shortcodes are templates taking named arguments and reading resources bundled with the page; mdBook lists additional-js files in its configuration and copies them (preprocessors rewrite chapter text to plain markup first); Astro makes a page static HTML and hydrates only a marked component, and client:visible holds an island until it is in view (client:only, which shows only a fallback, is the one kind that gives up readability). Zola's shortcode page could not be read (404), so it is not counted.
Taken: the container holds a readable fallback (a noscript note), the first tab - the table - stays the default and reads without JavaScript; data in data-* attributes; one script tag for a file copied next to the page, libraries as pinned addresses named in the lens; a script whose container is hidden (another tab shows) waits until it has a size, as Astro's client:visible waits for view (the use of this for tabs is our inference, no source states it). Set aside: framework hydration, server islands, mdBook's JSON preprocessor protocol, content-hashed file names (the engine's pages are rebuilt whole on every deploy).

Sources
: hugo-shortcodes,hugo-shortcode-templates,astro-islands,astro-client-directives,astro-client-side-scripts,mdbook-renderers,mdbook-preprocessors

About
: bringup-steps


<a id="how-outgoing-series-got-two-homes"></a>
### how-outgoing-series-got-two-homes

Brief
: Series landed in research/ because the first one did (#469) and nothing refused it: the skill and the record name upstream/ via --file auto, but AGENTS.md, the decision and the lane brief never do

Project
: linux-phone-oco/docs

Date
: 2026-11-20

Question
: Why did prepared upstream series sit in research/upstream-forks/ and a lab base, not docs upstream/DESTINATION/ITEM/?

Found
: What the sources say about where a prepared series goes:
- The skill record-the-work says "a patch or long message in its --file auto folder". The record upstream-item says "--file auto makes upstream/UPSTREAM/ID/". So the rule existed, but only as the default of an option.
- The record accepts any path in --file. Nothing refuses a path outside upstream/, and make verify doesn't check it.
- Decision 2026-11-18-upstream-forks names forks, topic branches and the author mailing, but no folder.
- The upstreams lane's brief (a message from orchestration) names no folder.
- AGENTS.md, read at every start, says "record with ikb upstream-item --from-work ID" and never names upstream/ or --file auto. Neither do the role briefs in ideal-agent-linux-phone-oco/.
- So upstream/ appears nowhere a session reads at start. It appears only in a skill's sentence and in the record's help.

When research/upstream-forks/ started holding series (git log, docs):
- #469 (2026-11-18, branch research/upstream-forks): the session that wrote decision 2026-11-18-upstream-forks put the three fixes as patch series in research/upstream-forks/2026-11-18/patches/{linux,sxmo-utils}/, beside the research, and pointed the items' file at them.
- #573 (2026-11-19, upstreams-coordinator) added walleye-dts-candidate.diff. That one was dt-check material, rightly research.
- #604 (2026-11-19, upstreams-coordinator) prepared pmic-wdt-gen2-v1 in research/upstream-forks/2026-11-19/ and passed --file with that path, following #469's precedent instead of --file auto.
- The walleye lane kept its board dts series in its own lab base, under research/walleye-first-fastboot-boot/2026-11-19-upstream-dts/. Nothing pointed it to docs.
- Meanwhile upstream/ had existed since #221 (2026-11-17): seeded from the old queue, with eight items.

Root: one precedent, followed because nothing at start named the place and nothing refused the wrong one. The move (docs #726) fixes the files. The source is fixed by naming upstream/ where sessions read at start, and by a refusal in the record. Both are the owner's (orchestration's) files: AGENTS.md is idealkb-kept, and records/ is the owner's. So they are asked for in backlog upstream-item-file-under-upstream.

About
: upstream-forks


<a id="structure-review-look-around"></a>
### structure-review-look-around

Brief
: Kernel integration is a written list of topic branches merged onto a fresh tag by a tool (linux-next, qcom-next); one series = one branch (b4); a repo is explained by a one-screen map

Project
: linux-phone-oco/docs

Date
: 2026-11-23

Question
: How do the kernel, phone ports, Linaro/Qualcomm, KernelCI and documentation practice organise trees, branches, tests and the notes that explain them?

Found
: linux-next merges every tree named in a plain list (Next/Trees, name url#branch) onto a fresh base each day and never edits the result; qcom-next does the same from qcom-next.conf (a baseline line, then name url branch) with Linaro automerge and a shared rr-cache. Maintainers base series on well-known tags, treat a moved series as new code, and give a shared prerequisite its own topic branch. b4 keeps one series per branch with its cover letter as an empty commit and versions under one change-id, and can enrol an existing branch. Phone ports (msm8916-mainline, sm7150-mainline, msm8998-mainline) flatten per-release branches, which loses the series - the mess to avoid; pmaports pins an immutable tag. TopGit/StGit add tools and metadata; quilt/gbp-pq move patches out of git. KernelCI keeps trees, devices, jobs and results in separate homes; Linaro test-definitions one folder per test. ARCHITECTURE.md, FHS and kramdown-rfc agree on a short note: a few key lines, one purpose per top folder, what must never be there. Material: look-around.md.

Sources
: linux-next-trees,kernel-rebasing-and-merging,b4-prep,qcom-next-kernel-config,linaro-automerge,msm8916-mainline-linux,kernelci-pipeline-config,matklad-architecture-md,fhs-3,kramdown-rfc-skel,git-rerere

About
: self-explaining-structure

Material
: research/self-explaining-structure/2026-11-23/


<a id="structure-review-what-is"></a>
### structure-review-what-is

Brief
: linux-phone-oco's structure on 2026-11-23: 68 branches on GitHub (the clones showed 2,138 unpruned), 5 of ~55 top folders with a README, kernel patches in five forms

Project
: linux-phone-oco/docs

Date
: 2026-11-23

Question
: Where do things live today across linux-phone-oco's repositories, the lab machine and the kernel trees, and how do the roles' flows actually read and write them?

Found
: Read from origin/main of every repository and from six roles' own reflections (material: README.md and reflection-*.md). Branches: GitHub held 68 (docs 17, google-walleye-lab 30, surya-lab 11, lab-tools 4, device-template 6); the 2,138 first counted were the clones' remote-tracking names, never pruned - land had already deleted them on GitHub (corrected the same day). Of ~55 top-level folders in docs, google-walleye-lab, surya-lab and lab-tools, 5 had a README; google-walleye-lab's README was still device-template's. ~/Projects/linux-phone-oco/ mixed clones, worktrees (wt-*), run logs and upstream-queue/ (every file byte-equal to one in docs upstream/). Worktrees had two homes. Kernel patches live in five forms: branches on grenudi/linux with mixed prefixes, branches only in a local clone, .patch files in lab repos (google-walleye-lab kernel/, surya-lab patches/), .dts copied in by a build script (google-walleye-lab dt/), and copies in docs upstream/. No list says which patches a test kernel holds: it is in one build script per try (google-walleye-lab build/) or a hand cherry-pick (surya test/surya-calls). Build areas outside git: walleye-build 84 GB, surya-audio 51 GB. Every PR commits rendered pages, so landings minutes apart conflict (walleye replayed six times on 2026-11-22). A go and a wait are free text an item update overwrites. Root cause named by four roles: a thing's place is chosen by whoever creates it, and nothing ties it to a session or ends it.

About
: self-explaining-structure

Material
: research/self-explaining-structure/2026-11-23/


<a id="image-recipes-how-it-stands"></a>
### image-recipes-how-it-stands

Brief
: Images can be named by sha256 and made by recipe: Nix fixed-output paths are ensure; z21 rebuilt byte for byte by swap; hand-built kernels are not reproducible as recorded

Project
: linux-phone-oco/lab-tools

Date
: 2026-11-23

Question
: An image is a pure function of its inputs; a procedure names a recipe and ensure RECIPE takes it from a cache keyed by hash or builds it, on any machine: what is the best existing way? (backlog image-recipes-with-a-cache)

Found
: How it stands (2026-11-23). Images are declared by sha256 in device.toml [images.NAME] and booted by path from ~/Projects/walleye-build on one host; ~85 build/*.sh make them, mostly as an earlier image with parts swapped (a DAG rooted in a few hand-built kernels). lpoco-bringup already holds the deterministic steps in Rust (pack, swap, bisect series, initramfs build), but swap's AVB footer calls Python avbtool.
Measured: (1) lpoco bringup image swap z20 --dtb z21.dtb gives bdc0a891..., equal to [images.z21] sha256 - a recipe-shaped rebuild of an existing image, byte for byte. (2) Nix on the host stores an image as a fixed-output path computed from its sha256 and name; an unsigned file:// cache restores it for the normal user in 0.3 s, and a derivation whose outputHash is that sha256 then resolves without running its builder: Nix's fixed-output semantics are ensure. (3) An untrusted user cannot add a substituter (trusted-substituters empty): sharing goes by nix copy --from, or one nix.conf line for lab-machine's keeper. (4) The hand-built z20/z21 kernel cannot be rebuilt byte for byte from what was recorded: with timestamp, user, host, config and clang 23.1.5 set it still differed, by DTC_FLAGS=-@ in build-kernel.sh's environment, the built-in cpio's build moment and the build counter - all named knobs, none recorded.
Outside: Mobile NixOS dropped walleye (2023-09-14), has no surya, no AVB; pmbootstrap, Yocto/BitBake, mkosi, BuildStream are Python; Buildroot has no output cache; Bazel/Buck2 REAPI has the right model but brings a build system and Kleaf's Python. The thin Rust store would reinvent Nix's store and still need Nix to pin the toolchain.
Way: TOML recipes beside the image rows, lpoco bringup ensure over Nix's store, sandbox, file:// cache and pinned nixpkgs (decision 2026-11-23-image-recipes-on-nix-fixed-output-paths). Never again: a kernel built with an unpinned compiler, an unset KBUILD_BUILD_TIMESTAMP or a dirty tree for an image that is declared. Material: research/self-explaining-structure/2026-11-23/image-recipes-with-a-cache.md.

Sources
: mobile-nixos-drop-vendor-devices,mobile-nixos-bootimg-nix,nix-local-binary-cache-store,nix-conf-file,nix-experimental-features,nixpkgs-kernel-build-nix,nix-builtins-fetchgit,harmonia,nixpkgs-android-tools,avbroot,pmos-boot-deploy,yocto-sstate-mirrors,yocto-hash-equivalence,buildroot-manual,mkosi-readme,bazel-remote-caching,kleaf-hermeticity,buildstream-caches,kernel-reproducible-builds

About
: self-explaining-structure

Material
: research/self-explaining-structure/2026-11-23/


<a id="plain-alpine-carries-a-phone-layer"></a>
### plain-alpine-carries-a-phone-layer

Brief
: Plain Alpine 3.24 carries the Qualcomm phone userspace (qrtr, rmtfs, tqftpserv, hexagonrpcd, qbootctl, mkbootimg); we carry only a boot.img trigger and a firmware rule

Project
: linux-phone-oco/docs

Date
: 2026-11-24

Question
: Can a phone layer run on plain Alpine with no Nura (postmarketOS) pieces, and what must we carry ourselves?

Found
: Asked apk in alpine:3.24 and alpine:edge on the lab (2026-11-24). In Alpine: qrtr 1.2, rmtfs 1.3, tqftpserv 1.1.1 (edge 1.3), hexagonrpcd 0.4.0, qbootctl 0.2.2 (community); mkinitfs 3.14.1, linux-firmware-qcom, alsa-ucm-conf (main); android-tools-mkbootimg (community; 35.0.2 in 3.24). Not in Alpine: pd-mapper (userspace) - the kernel has its own since 6.12 (CONFIG_QCOM_PD_MAPPER), so it is a kernel config line; msm-firmware-loader, droid-juicer, boot-deploy, postmarketos-mkinitfs (pmaports only). We carry: (1) the boot.img rewrite as an apk trigger running the same /usr/libexec/NAME-bootimg the deb/rpm/arch hooks run (mkbootimg from android-tools-mkbootimg); (2) our own firmware rule: vendor blobs from the phone's partitions made visible to the kernel loader (what msm-firmware-loader does), a small OpenRC service of the layer; (3) CONFIG_QCOM_PD_MAPPER=y in our kernel builds. Nothing found that needs Nura to boot.

Sources
: https://lwn.net/Articles/973399/,https://www.kernelconfig.io/CONFIG_QCOM_PD_MAPPER,https://pkgs.alpinelinux.org/packages

About
: base-distro


<a id="part-real-crate-walleye-reboot-builds"></a>
### part-real-crate-walleye-reboot-builds

Brief
: walleye-reboot (crates.io deps, lto, panic=abort, strip) builds static aarch64 in Nix to 8f141f1b, --rebuild equal; it differs from the script's fd73925b

Project
: linux-phone-oco/lab-tools

Date
: 2026-11-27

Question
: Does [part_builds.NAME] hold for walleye's real tools/walleye-reboot (argenv-resolve and libc from crates.io, lto, panic=abort, strip), and does --rebuild prove it?

Found
: Measured 2026-11-27 on the lab, lpoco 0.53.7, crate at google-walleye-lab commit 58672498 (crate tools/walleye-reboot). With a declared zero-ish sha, Nix built it (crate tests, vendored crates from Cargo.lock, std from source, 32 s) and printed the hash: 8f141f1b2973fd8fa1eaa433f55c26ca60538395c12407cb39c24c721ecf17f8. With that declared, ensure served it from the store and ensure --rebuild said 'rebuilt from its recipe, equal to its declared sha256' (nix-build --check). file: ELF aarch64, statically linked, stripped, 1059104 bytes. The old script build-reboot-bin.sh (cross gcc from the host, not Nix's) made fd73925b, 994064 bytes: the two toolchains give different bytes, so walleye adopting the part changes the sha of [images.walleye-reboot] once (and of every image that packs it). Not measured: walleye-nfc-up (same shape, expected alike); two machines (one lab machine only).

About
: part-ramdisk-packs-parts


<a id="roof-newc-writer-equals-gen-init-cpio-on-walleye-spec"></a>
### roof-newc-writer-equals-gen-init-cpio-on-walleye-spec

Brief
: lpoco bringup initramfs build makes walleye's real phone ramdisk spec the same cpio as gen_init_cpio -t 0 (sha256 2cbcd7bf...)

Project
: linux-phone-oco/lab-tools

Date
: 2026-11-27

Question
: Can the roof's own newc writer replace gen_init_cpio for walleye's real ramdisk, so no gen_init_cpio needs pinning apart from a kernel tree?

Found
: Measured 2026-11-27 on walleye-build/initramfs-phone-43.spec (real busybox-arm64, walleye-nfc-up, roof43 init): gen_init_cpio -t 0 (from out-ufsm/b/usr/gen_init_cpio) and lpoco bringup initramfs build --codec gzip give the same uncompressed cpio, sha256 2cbcd7bfe61d23ed0ebab4b41887660da386eb8998d3bc0fc4edae06513e2622. The gzip files differ (f4b6c1d7 vs 350ec2c8): gzip -9n and the writer's deflate are different encoders, so the image sha changes once on adoption. The byte-for-byte test (bringup/tests/initramfs.rs, since lab-tools#114) already proves this on fixtures; it says 'not measured: no gen_init_cpio' where the oracle is absent. gen_init_cpio is therefore an oracle, not a build input.

About
: part-gen-init-cpio-pin


<a id="osfact-image-builders-landscape"></a>
### osfact-image-builders-landscape

Brief
: No image builder is free of both distro and device: each is bound to its distros (mkosi, debos, KIWI, mkimage, OpenWrt) or builds its own OS (Buildroot, Yocto); neutral: each format's installer

Project
: linux-phone-oco/lab-tools

Date
: 2026-11-27

Question
: How do others build a device's installable image from a base distro and a device's parts, and is one of them a factory independent of both the distro and the device, in a language we may depend on?

Found
: Read 2026-11-27 (mkosi's man page and distribution/ folder, debos' actions folder, distrobuilder's source reference read live; the rest from their docs).
mkosi (systemd, Python): Distribution= fedora, debian, kali, ubuntu, arch, opensuse, mageia, centos, rhel, alma, rocky, openmandriva, azure, buildstream, custom - and nura.py (apk, edge only), no plain Alpine; runs unprivileged in user namespaces; systemd-centric (repart, ukify, kernel-install); no Android boot image, no AVB. The best multi-distro engine, but Python (practice 21: our work never depends on it) and its device side would still be ours.
debos (Go): YAML recipes in fakemachine (a VM); apt/debootstrap/mmdebstrap and pacman/pacstrap actions - Debian and Arch only. Mobian's recipes (a per-SoC TOML, boot.img offsets) and Droidian's rootfs-builder are debos: one recipe tree per distro, devices inside it.
distrobuilder (Go, LXC/Incus): ~20 downloaders (alpinelinux-http, debootstrap, fedora-http, archlinux-http, rootfs-http...) - the widest distro reach - but for containers and VM disks, as root, with no device boot format.
KIWI (Python, openSUSE): XML descriptions over zypper/dnf/apt/pacman; rpm-first; Python.
Buildroot (make/Kconfig) and Yocto (BitBake, Python): build the whole OS from source - a distro of our own, the OS burden decision 2026-11-19-base-distro-any-arm-base refuses.
OpenWrt ImageBuilder: the right shape - a device profile x a package list from prebuilt packages -> a flashable image per device, no compiling - but OpenWrt only.
NixOS make-disk-image and Mobile NixOS: NixOS only (Mobile NixOS dropped walleye in 2023).
alpine mkimage.sh: shell, Alpine only; its root step (apk --root --initdb) is the one walleye-rootfs already runs rootless.
pmbootstrap (landscape only): deviceinfo + a device package is a device declaration, pmbootstrap flasher is an install command per boot format - Python, Alpine/Nura only.
What every one shares: the root tree is made by the format's own installer run into a directory (apk --root, debootstrap/mmdebstrap, pacstrap/pacman --root, dnf --installroot, zypper --root); the disk by a neutral tool (mke2fs -d, systemd-repart, genimage); the device side (kernel, boot format, flashing) is per tool and per distro. So the neutral cut is: format adapters for the root, device adapters for boot and install, data for the rest. mmdebstrap (Perl, Debian's own) makes a Debian root rootless and reproducible; apk.static does it for Alpine; dnf5 (C++) for rpm; pacman for Arch.

Sources
: mkosi-distributions,mkosi-nura,debos-actions,distrobuilder-sources,kiwi-docs,buildroot-manual,yocto-bsp-guide,openwrt-imagebuilder,nixos-make-disk-image,alpine-mkimage,mobian-recipes-qcom,mobian-recipes-sm7150,droidian-rootfs-builder,pmbootstrap-repo,mmdebstrap,systemd-repart,mobile-nixos-bootimg-nix

About
: image-factory-any-distro-any-phone


<a id="osfact-what-we-have"></a>
### osfact-what-we-have

Brief
: Half of osfact exists, bound to lpoco and walleye: [layer]/[boot] declared, layer packed in 4 formats, rootless Alpine root in walleye-rootfs, boot.img+AVB in bringup; no profile, no [install]

Project
: linux-phone-oco/lab-tools

Date
: 2026-11-27

Question
: What does linux-phone-oco already have of a factory from device declaration, distro and proven parts to an installable image with its install command?

Found
: Read at lab-tools 712bf95 and google-walleye-lab 6ab243c5 (2026-11-27).
What osfact needs is already half built, in pieces bound to lpoco and to walleye:
- The device's declaration: device.toml [layer] (name, needs, token map per format, kernel tree/tag/config/dtbs, boot method efi-kernel-install | android-bootimg, firmware method, initramfs modules, files) and [boot] (Android header values, partition_size, AVB footer), typed in lpoco-manifest (decision 2026-11-19-device-layer-declared-once). No install steps are declared: walleye's install is two attended procedures (install-rootfs: dd from Android to system_{other}; install-boot: fastboot to boot_{other}, set_active, the way back).
- The parts as packages: lpoco-layer packs the layer for apk, deb, rpm and archlinux through nfpm (NAME-config, NAME-boot, the kernel package, a boot.img trigger per format, a firmware service on plain Alpine - decision 2026-11-24-plain-alpine-not-nura), and layer export writes Asahi's tree-and-Makefile contract. Formats are a closed enum in code; the distro is not named anywhere - only the format. That is already the right cut.
- The root: google-walleye-lab tools/walleye-rootfs (Rust) makes walleye's plain Alpine root rootless - apk.static --usermode --no-scripts into a directory, the skipped scripts' work written by hand (OpenRC links, inittab, gadget unit), mke2fs -d under fakeroot, fixed time and UUID, built twice and compared - but its package set, distro and device are constants of one walleye tool.
- The boot artifact: lpoco-bringup writes Android boot images (v0 byte for byte against mkbootimg), swaps parts, builds initramfs and the AVB footer in Rust (no avbtool).
- Content-named images: lpoco bringup image ensure takes an [images.NAME] by sha256 from Nix's store or a file:// cache, else builds its recipe as a fixed-output derivation; [part_builds] make static binaries from a crate at a commit; kernel assemble merges a topic list into an int/ tag the images name (decision 2026-11-23-image-recipes-on-nix-fixed-output-paths).
Gaps: no distro profile (the package set and repositories live in walleye-rootfs' constants and pins), no Debian root path, no [install] declaration, no single command from declaration to installable image; and every piece depends on lpoco-manifest, so none can leave lab-tools today.

About
: image-factory-any-distro-any-phone


<a id="osfact-how-it-stands"></a>
### osfact-how-it-stands

Brief
: osfact decided (2026-11-27-osfact-own-rust-in-lab-tools), homed in lab-tools/osfact: boundary test green, walleye two-distro test failing (lab-tools#473); next osfact-device-declaration

Project
: linux-phone-oco/lab-tools

Date
: 2026-11-28

Question
: How does the os-factory (osfact) stand, and what does a builder or keeper take up next?

Found
: Decision 2026-11-27-osfact-own-rust-in-lab-tools (a recommendation for the author's word): our own Rust in lab-tools, one crate osfact, composing each package format's own installer rootless (apk.static, mmdebstrap) with device adapters for the boot format and install, distro profiles as data. Rests on osfact-image-builders-landscape (no upstream builder is free of both distro and device; mkosi and KIWI are Python) and osfact-what-we-have (half exists in lpoco-manifest, lpoco-layer, lpoco-bringup and walleye-rootfs). Landed in lab-tools#473 and read back from main 08384e6: osfact/ with its own version 0.0.0 (release = false), tag prefix osfact-v*, docs/README.md (shape, boundary, the way out to grenudi/os-factory), tests/boundary.rs passing in CI (fails when an lpoco crate enters, checked), tests/walleye_two_distros.rs failing for Alpine and Debian (run with --ignored: no bin target osfact). Builder queue (lab-tools, needs build): osfact-device-declaration, then osfact-distro-profile and osfact-boot-and-pack, then osfact-root-apk and osfact-root-deb, then osfact-walleye-two-distros (the test passes), then osfact-ensure-fixed-output. osfact-extract-to-own-repo waits on its condition. The phone step (an osfact image installed on walleye and booting) is in walleye's keeper queue, after the build. Not known yet: whether the CI runner can carry apk.static and mmdebstrap (else the two-distro test stays a lab-host test); whether mmdebstrap's unshare mode runs on the lab host's kernel settings.

About
: image-factory-any-distro-any-phone


<a id="flow-gaps-from-a-working-piece-to-the-phone"></a>
### flow-gaps-from-a-working-piece-to-the-phone

Brief
: In 24 h the lanes stood idle 515 of 1460 min (35%); 55% of the long gaps waited on the hourly waker (three hand-offs, one stuck check land could not re-run); 32% of PRs are release chains

Project
: linux-phone-oco/docs

Date
: 2026-11-28

Question
: Where is time lost between a piece working and it being in the image on the phone, and how is each cause fixed at its root? (the author, 2026-11-28)

Found
: Measured over 2026-11-27 19:24 to 2026-11-28 19:44 from the launchers' and the lanes waker's run history and the PRs of google-walleye-lab, lab-tools and docs (material: research/agent-folder/2026-11-28/flow-gaps.md).
(1) Idle: launchers worked 945 min, nothing of the lanes worked 515 min (35%) in 52 gaps; 22 gaps of 5+ min hold 454 min.
(2) The hourly waker is on the critical path: 252 of those 454 min (55%) ended only when the waker ran - three hand-offs (42, 38, 50 min) where the coordinator read a launcher's report back and then waited for the launcher's turn to end before archiving it and starting the next, with nothing telling it when that turn ended; and the 122-min stall of google-walleye-lab#1416.
(3) #1416: the check run completed success at 12:26 but one job kept status in_progress, so the PR stayed pending. land (lab-machine bin/land, since 2026-11-24) re-runs a stuck check by cancelling the run first; GitHub refuses to cancel a completed run, so land most likely stopped "not merged" and the lane stood until the waker (land's own output for #1416 not read).
(4) Coordinator turn-arounds between sessions: ~200 min over 18 gaps (median ~10 min); how they split (reading, recording, starting) is not known yet.
(5) Release chains: 79 of 250 PRs (32%) are release or dependency-bump PRs, 5 bumps closed superseded; each bump still costs a session's turn to land.
(6) Empty starts: 4 launcher sessions under 2 min; one builder built an item dropped while it worked (16 min).
PR open-to-merge is not the problem: median 4 min, p90 6 min.
Others: lean flow says waiting and hand-offs are the first waste and the next piece is pulled when the last is done, not on a timer; GitHub's merge queue and bot PRs land on an event with no one polling; a completed run is re-run directly, without a cancel.

Sources
: launcher-run-history-2026-11-28,github-rerun-workflows,github-merge-queue,poppendieck-lean-software-development

About
: agent-folder

Material
: research/agent-folder/2026-11-28/


<a id="test-image-stack-whole-our-harness-vs-standard"></a>
### test-image-stack-whole-our-harness-vs-standard

Brief
: Today's walleye stops are our harness, not the phone: a bring-up ramdisk kept as PID 1 with its own deadman, a chroot root and hand-run udev - pieces a booted root with OpenRC and ssh already has

Project
: linux-phone-oco/docs

Date
: 2026-11-28

Question
: The author, 2026-11-28: 'maybe that problem should not exist at all ... maybe we reimplement a wheel'. How does a walleye run reach and drive the phone, which pieces have a well-known equivalent, and which stops would not exist in the standard setup?

Found
: Our stack (read from main): fastboot boot from RAM of an osfact-packed boot.img; a bespoke busybox init per image stays PID 1 for the whole run - banner, ACM command loop, ECM + udhcpd + telnetd at 172.16.43.1, and a watchdog petter that reboots the phone at ~180 s (other inits: 600 s hold, a hold file); the root pushed into a tmpfs and entered by chroot with named binds; ModemManager's udev started by hand in the chroot with uevents replayed; walleye-nfc-up for nfc0; lpoco-attended procedures judging over telnet. The world: Nura/pmOS's initramfs is the same gadget, network and telnet (172.16.42.1) but only as a debug hook - its normal path mounts the root and switch_roots, and the root's OpenRC brings udev, dbus, ModemManager and sshd over the gadget's network (configfs survives switch_root); LAVA keeps every timeout on the host and boots fastboot devices with the test shell inside the booted OS; Alpine has neard. Judged: (1) the check-13 shell loss - ours: walleye research walleye-osfact-check-13-is-the-harness-own-deadman (the judge waits 170 s for a done line the image never says, the init's own 180 s deadman reboots the phone); it cannot exist where no image reboots itself and the run's bounds are the lab's. (2) the dmesg stall of run 1/2 - the same event, ours. (3) the modem chroot binds and udevd-by-hand - ours, from entering a root instead of booting it; OpenRC's udev, udev-trigger and dbus services do it. The device's own stops (SMMU identity fix, NFC clock, IPA firmware) are not touched by this. Pieces kept: fastboot from RAM, osfact pack, procedures and the way back, the bring-up ramdisk for a part's first light. Table per piece in the material.

Sources
: nura-initramfs-debug-shell,alpine-neard-package,lava-fastboot-boot-method

About
: test-layer

Material
: research/test-layer/2026-11-28-stack-whole/


<a id="walleye-kernel-work-what-is-2026-11-29"></a>
### walleye-kernel-work-what-is-2026-11-29

Brief
: walleye's kernel work 2026-11-29: 12 topics, but the board dts in 6 lab variants, config in 10 lab fragments, 7 lists all 'trying', no list with every proven part

Project
: linux-phone-oco/docs

Date
: 2026-11-29

Question
: Where does walleye's kernel work live today, how is it assembled and tested, and what is one kernel of it?

Found
: Read 2026-11-29 from main (linux-phone-oco/linux origin, google-walleye-lab origin/main 37b13ac0, docs 5bda356). 12 topic branches on v7.3 for walleye (pmic-wdt-wake-in-suspend, pmic-wdt-s2-type, ufs-match-android, walleye-fuel-gauge-rfc, iommu-arm-smmu-qcom-msm8998-mdss-identity, walleye-mdss-reset, walleye-panel-s6e3fa5, walleye-drv2624, walleye-audio-adsp-q6, walleye-tas2557-v3; pmic-wdt-next-prep on next-20261118); 4 of them without TAG(item) subjects yet. No topic holds msm8998-google-walleye.dts (only archive/walleye-dts-polish): the lab's dt/ keeps six board variants and four overlays, each image picking its own; the NFC node, the modem's remoteproc and the panel node live only there. Config: ten per-part fragments in build/ and 17 build scripts. kernel/topics.toml: 7 lists with int/walleye/LIST/v7.3/1 tags, every entry state "trying" - none known-good naming a run although display (SMMU on), NFC, touch, modem and UFS are proven; no list holds every proven part (display-smmu-id takes the watchdog from an archive ref, the modem list has no display). One image per part; osfact's display+NFC image is the first with two parts, NFC as an overlay. rhizoid assemble stops at a textual conflict; nothing re-runs it, builds or boots when a topic moves. 14 carried upstream items, none sent. The 2026-11-23 decision already moved the board .dts to topics; it was not done.

About
: self-explaining-structure

Material
: research/self-explaining-structure/2026-11-29/


<a id="kernel-world-organises-one-tested-kernel"></a>
### kernel-world-organises-one-tested-kernel

Brief
: Kernel world: series by message-id on lore; board dts and defconfig as patches in the tree; linux-next/qcom-next integrate all daily or per topic change; KernelCI boots every tip

Project
: linux-phone-oco/docs

Date
: 2026-11-29

Question
: How does the kernel world discover features, assemble them into one kernel, test it and keep features from conflicting - and where are our gaps and overlaps?

Found
: Discovering: every patch is mail archived on lore.kernel.org; a feature is a series (cover, version, base-commit, change-id) found and applied by its message-id (b4 am/shazam with trailers), tracked by patchwork, built by 0-day and KernelCI off the list. Assembling per maintainer: the qcom tree takes board dts (arm64-for-X.Y) and 'arm64: defconfig: Enable X' (=m) as patches next to the driver going through its subsystem - board and config live in the tree, never in a side repository. Assembling all: linux-next merges every tree of Next/Trees onto Linus' tip each working day, builds it, mails conflicts to both maintainers (rerere), drops a breaking tree for the day; a shared prerequisite is an immutable topic branch. qcom-next does it for one vendor from tech topic branches, and a premerge job on each topic PR refuses a topic that no longer merges or builds with the others. Testing: KernelCI builds and boots every tree tip on lab boards (LAVA), bisects and reports per tree, commit and board; dtbs_check validates boards. Phone trees (msm8998-mainline, sdm845-mainline) keep one branch per release with every phone's board dts; pmOS builds one kernel and one config per SoC family (linux-postmarketos-qcom-msm8998) and each device takes its dtb - one kernel, but series flattened and homes lost. Gaps of ours against it: board and config outside the tree; no integration of all proven parts; known-good never written; no build or boot follows a topic change; no premerge; carried others' series not fetched by message-id. Fits: topic per series, assembly re-made from a list, rerere, the send path. Overlap: per-part kernels, configs and images doing what one kernel with every part's check would.

Sources
: lore-kernel-org,b4-shazam,qcom-arm64-tree,linux-next-daily,qcom-kernel-topics-premerge,kernelci-org,intel-lkp-0day,sdm845-mainline-linux,pmaports-linux-qcom-msm8998,linux-next-trees,qcom-next-kernel-config,b4-prep

About
: self-explaining-structure

Material
: research/self-explaining-structure/2026-11-29/


<a id="lore-relevant-work-2026-11-29"></a>
### lore-relevant-work-2026-11-29

Brief
: lore 2026-11-29: try Baryshkov's msm8998 clocks and interconnect and TAS2557 v4 on walleye; adopt the DSI graph endpoint; nobody posts s6e3fa5, drv2624, IPA v3.1

Project
: linux-phone-oco/docs

Date
: 2026-11-29

Question
: What work on lore.kernel.org touches our subjects (msm8998, Pixel 2, s6e3fa5, PMI8998 FG, nxp-nci, IPA, arm-smmu mdss, our topics' files), who does it, and which series should we try instead of writing our own?

Found
: # lore.kernel.org: others' work relevant to us (2026-11-29)

This is a read-only search of lore.kernel.org/all for the subjects in lore-research-relevant-work: who works on each, where their series stands, and which ones a lane should try on a phone (`b4 shazam MESSAGE-ID` in the author's clone, or `git am` of the lore mbox) before writing its own. Queries were made through lore's Atom search (`?q=…&x=A`), and threads were read through `MESSAGE-ID/t.atom`. Nothing was sent, and no account was used.

**How to read the states.** "Reviewed" and "replies" are counts read off the thread on 2026-11-29. No thread was read whole. A claim about a thread's content is quoted from its cover letter or from one reply.

## Try on a phone: these touch what we are bringing up now

| Subject | Series (message-id) | Who | Where it stands | Why for us |
|---|---|---|---|---|
| MSM8998 clocks | `20261019-msm8998-fix-clocks-v1-1-370949e4d8a0@oss.qualcomm.com` (10 patches, MSM8998/8996 Pro/SDM660 clocks) | Dmitry Baryshkov | v1, 28 messages, Konrad Dybcio reviewing each patch on 2026-10-20 | The cover letter says MSM8998 resets shortly after unused clocks are turned off when booted without `clk_ignore_unused`, and again while the modem starts. Walleye boots on msm8998 v7.3: if our cmdline carries `clk_ignore_unused`, this is the upstream fix for why. **Try** on walleye (patches 01–03 are msm8998's). |
| MSM8998 interconnect | `20261019-msm8998-icc-v1-0-c2da3934b6c8@oss.qualcomm.com` (8 patches: binding, provider, dtsi nodes, consumer paths) | Dmitry Baryshkov | v1, 18 messages; Konrad replied; an AI review bot flagged sdhc2 | The cover letter: with no consumer voting, "masters such as MDSS or UFS run o[n boot rates]". This bears directly on walleye's UFS gear and OPP work (ufs-match-android, the UFS OPP table) and the display. **Try** on walleye before the UFS OPP dtsi is written. |
| Pixel 2 panel graph | `20261114-display-msm-of-graph-v4-0-b8de044c6c1b@oss.qualcomm.com` | Krzysztof Kozlowski | v4, Reviewed-by Baryshkov | The bindings will require a DSI→panel OF graph endpoint. walleye-board-dts and walleye-panel-s6e3fa5 must describe the panel with a graph endpoint, or dtbs_check fails once it lands. **Adopt**: change our dts, no try needed. |
| TAS2557 (walleye amp) | `20261120004414.1686884-1-morf3089@gmail.com` (v4, 2 patches) | Gianluca Boiano | v4, 2026-11-20; David Heidelberg replied | Walleye's amplifiers. We already carry Boiano's v3 as decided (chip-series-in-fork-linux). **Rebase onto v4** and give a Tested-by if it plays. |
| q6afe clock vote | `20261016063536.598610-1-val@packett.cool` (RESEND v2) | Val Packett | resend 2026-10-16, after v2 in May | A response-type mismatch in the q6afe clock vote that walleye-audio-adsp-q6 runs through. **Try** with the ADSP series. |
| MSM8998 UFS, Hynix quirks | `20261004-b4-ufs-sony-v1-0-54e71c95ba62@protonmail.com` (u-boot, 8 patches) | Petr Hodina | u-boot v1, 27 messages, Neil Armstrong and David Heidelberg reviewing | Sony Yoshino (MSM8998) with the same Hynix needs as our ufs-hynix-quirks topic: extended HS sync length, NO_PURGE, restricted TX lanes. It is u-boot, not Linux, so there is nothing to apply. Its quirk table and the reviewers' replies are evidence for our decision 2026-11-19-walleye-ufs-no-sync-length-quirk. **Read it** before ufs-hynix-quirks is dropped or sent; Petr is the person to compare notes with. |

## Watch: relevant, nothing to try yet

| Subject | Thread | Who | Note |
|---|---|---|---|
| PMI8998 fuel gauge | `20251124-pmi8998_fuel_gauge-v1-0-dd3791f61478@ixit.cz` (RFC 8 patches) | David Heidelberg for Joel Selvaraj and others | 34 messages, last reply 2025-11-27 (Konrad), Baryshkov and Rob Herring review. **No v2 in a year.** Our walleye-fuel-gauge-rfc carries patches 1–3. A Tested-by from walleye is worth more if a v2 comes, so watch for it. |
| Qualcomm QGauge | `20261112…` 0/5 (Val Packett, 2026-11-12) | Val Packett | A newer-generation fuel gauge (qcom_qg), not PMI8998. Not ours; it shows who is active on power-supply for Qualcomm. |
| pm8916_wdt | `20260914085451.891675-7-triet.hoang.dev@gmail.com` (v2 6/8) | Triet Hoang | DEFINE_SIMPLE_DEV_PM_OPS conversion of pm8916_wdt.c, the file our pmic-wdt-gen2 and pmic-wdt-wake-in-suspend series change. If it lands first, our suspend patch rebases onto `pm_ptr()` ops. **Re-check our series' base** when the hold lifts. |
| MSM8998 PCIe root port | `20260611-wake-v2-20-2744251b1181@oss.qualcomm.com` | Krishna Chaitanya Chundru | Moves the PCIe PHY and GPIOs in msm8998.dtsi. Our dts patches that touch msm8998.dtsi rebase over it. |
| Pixel 2 XL board | `20210305213235.398252-1-caleb@connolly.tech` | Caleb Connolly | The only Pixel 2 board dts ever posted (taimen, 2021). It was not merged. Prior art for walleye-board-dts: cite it, and ask Caleb (now Casey Connolly) to review ours. |
| MSM8998 NFC | `20220225215642.3916-1-jami.kettunen@somainline.org` | Jami Kettunen | nxp-nci on msm8998 OnePlus 5/5T (2022). The pattern for walleye's NFC node. The nxp-nci driver had a CVE fix in 2026 ("allow GPIOs to sleep"), already in mainline. |
| Yoshino dts fixes | `20260610-topic-june26_dts_fixes-v1-1-…` | Konrad Dybcio | Konrad maintains msm8998 boards. He is the likely reviewer of walleye-board-dts. |

## Not found

- **s6e3fa5:** no thread. Nobody has posted this panel; our driver would be the first.
- **drv2624:** no driver thread. It is only named in a SHIFTphone 8 dts (Caleb Connolly, 2024). Ours would be the first driver.
- **msm8998 IPA (v3.1):** nothing. Recent IPA work is sc8180x (v4.1, Robert Ijtsma, 2026-11-26) and a netdev cleanup (Willem de Bruijn, 2026-11-29). IPA v3.1 is not in mainline, and nobody is posting it.
- **arm-smmu msm8998-mdss identity:** no thread since Marc Gonzalez's LPASS context-bank work (2024-08). There is no upstream answer for the MDSS SMMU identity.
- **Google walleye/taimen/wahoo:** nothing since 2021 apart from the above.

## Who to know

- Dmitry Baryshkov: msm8998 clocks and interconnect, a reviewer everywhere.
- Konrad Dybcio: Qualcomm dts maintainer side.
- Krzysztof Kozlowski: bindings.
- David Heidelberg: fuel gauge, TAS2557 replies, Xiaomi boards.
- Petr Hodina: MSM8998 UFS in u-boot.
- Gianluca Boiano: TAS2557.
- Val Packett: q6afe, QGauge.
- Caleb/Casey Connolly: Pixel 2 XL, msm8998 OnePlus.

Sources
: https://lore.kernel.org/all/20261019-msm8998-fix-clocks-v1-1-370949e4d8a0@oss.qualcomm.com/,https://lore.kernel.org/all/20261019-msm8998-icc-v1-0-c2da3934b6c8@oss.qualcomm.com/,https://lore.kernel.org/all/20261114-display-msm-of-graph-v4-0-b8de044c6c1b@oss.qualcomm.com/,https://lore.kernel.org/all/20261120004414.1686884-1-morf3089@gmail.com/,https://lore.kernel.org/all/20261004-b4-ufs-sony-v1-0-54e71c95ba62@protonmail.com/

About
: upstream-forks

Material
: research/upstream-forks/2026-11-29/


<a id="lore-tracking-design-2026-11-29"></a>
### lore-tracking-design-2026-11-29

Brief
: Daily read-only lore tracking: watch list plus sent and carried threads, records --about each subject, a ready gate until a look is recorded, report to the Top Coordinator

Project
: linux-phone-oco/docs

Date
: 2026-11-29

Question
: How should lore be tracked regularly, read-only and without a mail account, so that no agent has to remember to check it?

Found
: # Regular lore tracking: the design (2026-11-29)

This is daily, read-only tracking of lore.kernel.org for what touches our work. It needs no mail account. It writes each relevant thread as a record about the subject it touches, so every agent sees it where it already looks at a task's start, and a rule keeps a kernel item from starting until someone has looked. It answers the author's two turns of 2026-11-29 (in lore-research-relevant-work and lore-tracking-design).

## What is watched

1. **Our searches.** There is one line per subject in `upstream/lore-watch.toml`, a docs file kept by the upstreams lane:
   - `about`: the subject or backlog item it touches, e.g. `walleye-ufs-match-android-z`;
   - `query`: a lore search string, e.g. `s:msm8998 s:interconnect`, `dfn:drivers/watchdog/pm8916_wdt.c`, `tas2557`;
   - `lane`: the lane that owns the subject.

   `dfn:PATH` (a diff touching that file) is how "anything touching our topics' files" is watched: each topic's changed files become `dfn:` lines when the topic is made. The first set comes from lore-relevant-work.md.
2. **Our sent series.** Each upstream item that is sent carries its cover letter's message-id (`--forwarded <msgid>`). Its thread `https://lore.kernel.org/all/MSGID/t.atom` is read every day until the item is landed, rejected or withdrawn.
3. **Others' series we carry or tried.** Each item that carries an RFC or another person's series (walleye-fuel-gauge-rfc, TAS2557, the clock and interconnect series once tried) has the thread's message-id in `--bug`, and its thread is followed the same way.

The reads are `https://lore.kernel.org/all/?q=QUERY+d:LAST..&x=A`, the Atom feed. There is no lei and no local index, so nothing needs Python (lei is Perl, but it needs a local public-inbox store that we would have to keep). `d:LAST..` limits each search to what is new since the last run.

## What it writes

There are three kinds, all through ikb and landed with `land`:
- **A new thread on a watched subject.** A record `--about <subject>`: the thread title, author, date, message-id link, and one line on why it matched. It goes into the base that owns the subject (docs, google-walleye-lab, surya-lab). It shows in `tad q about --subject S` and `tad q next --about S` at every task start.
- **A reply on our own or a carried series.** `ikb upstream-state` on the item: `--reviewed-by` for acks and reviews, `--state changes-requested` or `accepted` or `landed`, and the note quoting the reply in one line.
- **A series worth trying.** A backlog item in the owning lane's base: `try-lore-<short>`, `--about <subject>`, note `b4 shazam <msgid>` or `git am` of its mbox. It is proposed, not run: the lane decides.

A message-id already recorded is never written again; the record's id is made from it.

## The record kind

Today the nearest record is `ikb research` (one row per thread is heavy) or a backlog note. It needs a small new table, **upstream-thread**: msgid (key), list, title, author, date, about, kind (new, reply, applied), link, looked (adopt, try, not-relevant, or none) and why. That is a schema change, so it goes to orchestration (tables.toml and records/). Until it exists, the tracking writes `ikb research --about S --brief "lore: TITLE" --sources <msgid link>`.

## The ready rule (the gate)

A kernel or bring-up item whose subject has an upstream-thread newer than the item's last recorded look is not ready (`tad q ready` shows "an upstream thread waits for a look"). It becomes ready when the lane records a look on that thread, with the why:
- adopt (change ours);
- try (a try item is made);
- not relevant.

This is the repeated-stop gate's shape: the agent does not have to remember, because the picking query refuses until the look is there.

## Who owns what

| Piece | Owner |
|---|---|
| `upstream/lore-watch.toml`, the follow list of sent and carried series, the daily run and its report | upstreams lane (this lane) |
| the upstream-thread table and record; the ready query's new clause in `queries/` | orchestration (docs schema and queries) |
| the ready rule in the role briefs and `ideal-agent` practice; bring-up-a-part's "others' work" step naming these records as its first read | ideal-agent |
| looks on their subjects' threads; the try items | each lane (walleye, surya) |
| the reader as a tool: `lpoco upstream watch` in lab-tools (Rust: reads lore-watch.toml and the items, fetches the Atom feeds, prints new entries as JSON for ikb), so no agent parses Atom in shell | lab-tools builder |

Until the lab-tools reader exists, the scheduled run is an agent that fetches the feeds with its own web tools and records through ikb. No shell parsing goes into our tooling.

## How often, and the report

The run is daily, at 06:00 lab time, while the lanes are quiet. For a sent series under review, the same run is enough: lists answer in days, not hours.

The report goes to the Top Coordinator, one message per run:
- the number of new threads per lane, each with its subject and title;
- replies on our items, with any state change;
- the tries proposed;
- anything that needs the author: a reply asking him something, or a series of ours that changes are requested on.

A quiet day is one line ("lore: nothing new"). The report never says something was tested or adopted. Only the lanes' looks say that.

## The author's question

When the author sends a series it appears on lore under its message-id, usually within minutes. Recording that message-id on the item (`ikb upstream-state --state sent --forwarded MSGID`) is the one manual step, and it can be read off the sent cover letter. From then on the daily run follows every reply.

About
: upstream-forks

Material
: research/upstream-forks/2026-11-29/


<a id="osfact-design-review"></a>
### osfact-design-review

Brief
: osfact's engine meets the aim, its description not yet: no part as a unit, the distro profile carries device and lab, OpenRC paths and Alpine names; fix: part files

Project
: linux-phone-oco/lab-tools

Date
: 2026-11-30

Question
: Is osfact one neutral description of a device from which anyone builds their own distribution, compared with NixOS, Yocto, postmarketOS, mkosi, debos, mmdebstrap and OpenWrt's Image Builder - and what should change?

Found
: Explainer for the author: https://github.com/linux-phone-oco/docs/blob/main/research/agnostic-layer/2026-11-30/osfact-explained.md (material research/agnostic-layer/2026-11-30/). Read lab-tools main c77a6b7 (osfact 0.7.2, ~4300 lines Rust) and google-walleye-lab main, 2026-11-30.
Verdict: the engine meets the aim, the description does not yet. Engine: no distro named in code (format adapters: apk only; boot adapters: android-bootimg), rootless, reproducible (built twice), typed data with generated schemas and osfact check, an install plan with a confirmed way back - the same cut the best builders make (the format's installer for the root, device adapters for boot and install, data for the rest), and simpler than all but OpenWrt's Image Builder (one binary, no Python, no VM, no root, compose never compile).
Where it falls short of "one neutral description of a device from which anyone builds their own distribution": (1) no part exists as a unit - walleye's modem is spread over a kernel topic, lab ramdisk scripts, the distro profile (rmtfs, qrtr, tqftpserv, modemmanager), [layer.firmware] (unread by osfact) and lab health checks; (2) the distro profile mixes the distro, the device's parts and the lab's test access (usb0 172.16.43.1, dnsmasq, sshd) - walleye owns "its own" alpine profile, the N devices x M distros drift decision 2026-11-19-device-layer-declared-once rejected; (3) services enabled as OpenRC runlevel paths and packages by Alpine names, so a part cannot go to Debian/systemd unchanged; (4) [layer] not read, the kernel a loose file not a package; (5) one format built, walleye_two_distros still ignored.
Reinvents: the glue stage re-does install scripts by hand (the world runs them under qemu-user: mmdebstrap, debos, pmbootstrap); -openrc subpackages listed though abuild's install_if pulls them; hand ramdisks per part combination (display, nfc, display-nfc) where distros generate one from a module list.
The world: NixOS (a part = a merged module; NixOS only), Yocto (machine / distro / image apart; kernel feature .scc = patches + config; builds its own OS), postmarketOS (device-*, msm-modem packages; apk-bound), mkosi (layered drop-ins; Python, no Alpine, no Android boot), debos (recipes per distro, devices inside: the one-off pattern), mmdebstrap (the deb adapter's tool), OpenWrt Image Builder (device profile + packages, compose only; OpenWrt only). Every one has the unit osfact lacks.
Change: a part file (kernel topics, early modules, firmware, neutral package names, services by name, files, health checks, proving run, needs), an image file = device + distro + parts, merged NixOS-style (lists add, a value set two ways refused naming both parts); the profile only the distro with a name map; an init adapter; the lab's access as its own part.

Sources
: nixos-writing-modules,nixos-hardware,yocto-features,yocto-kernel-metadata,pmos-deviceinfo,pmaports-modem,apkbuild-5-install-if,mkosi-distributions,debos-actions,mmdebstrap,openwrt-imagebuilder,pmbootstrap-repo

About
: agnostic-layer

Material
: research/agnostic-layer/2026-11-30/


<a id="osfact-install-scripts-under-qemu"></a>
### osfact-install-scripts-under-qemu

Brief
: Install scripts run rootless for a foreign root: apk as root of a user namespace with its own binfmt_misc (Linux 6.7) and static qemu-aarch64 made messagebus, /sbin/init, shadow

Project
: linux-phone-oco/lab-tools

Date
: 2026-11-30

Question
: How should osfact get what packages' install scripts make (users, groups, owners, links) in a root built rootless for another machine kind - run them under qemu-user, declare their effects as data, or a mix - and what does each cost?

Found
: Builders that serve any package set run the real scripts in the target's userland (apk via alpine-make-rootfs/pmbootstrap as root, mmdebstrap's unshare mode, mkosi, debos in a VM); all but debos need qemu-user registered in the host's binfmt_misc, which needs root. Declared ways (systemd-sysusers, rpm >= 4.19, NixOS, Yocto's useradd.bbclass) reach only users and groups and need every package to declare them - Fedora reverted hard user dependencies because many packages still use scripts. Since Linux 6.7 binfmt_misc mounts per user namespace, so an ordinary user registers qemu-user for its own namespace only.
Measured on the lab host (Linux 7.3.4) 2026-11-30: inside `unshare --map-auto --map-root-user --mount`, binfmt_misc mounted and took an F-flag aarch64 entry pointing at Alpine's qemu-aarch64 11.0.3-r0 (static-pie, one package, pinned sha256 64715ab0...); apk.static 3.0.9 as namespace root, without --usermode and --no-scripts, installed alpine-base dbus openssh dnsmasq for aarch64 and ran every script and trigger. The root had messagebus, dnsmasq, klogd, group shadow (42) owning /etc/shadow, /sbin/init -> /bin/busybox, the dbus launch helper 4750 root:messagebus - what walleye's root lacks (google-walleye-lab #1534). Two builds differed only in /etc/machine-id (random, from dbus's post-install) and var/log/apk.log; /etc/shadow's last-change day is the build's day (busybox adduser ignores SOURCE_DATE_EPOCH). So a reproducible script-run root needs: per-machine files emptied, shadow days fixed to the build epoch, the tools' `-` backups dropped, and owners taken from the namespace (tar inside it), since script-set owners are in no package database. Not known yet: GitHub's Ubuntu 24.04 runners restrict unprivileged user namespaces (AppArmor).

Sources
: linux-binfmt-misc-sandboxed-mounts,mmdebstrap-manual,yocto-postinst-ontarget,rpm-sysusers,fedora-rpm-sysusers-change,alpine-make-rootfs

About
: agnostic-layer

Material
: research/agnostic-layer/2026-11-30/


<a id="osfact-part-unit-design"></a>
### osfact-part-unit-design

Brief
: What a thing is stays data any tool reads; logic is a program that emits that data. osfact's parts, distributions and devices stay TOML; a Rust program waits for a computed value

Project
: linux-phone-oco/lab-tools

Date
: 2026-11-30

Question
: Before any code of the part (backlog osfact-part-unit-design-note): the domain words; what makes a distribution; how parts fit what exists; worked examples; and the author's points 6-8 - TOML or a Rust program as the declaration's source, a known shape, distribution x device without copying.

Found
: The note is lab-tools osfact/docs/design.md. (1) Words: device, part (unproven without a proving run), distribution (key distro; profile retired - five meanings elsewhere), variant (only adds or leaves out parts), image (DISTRIBUTION@DEVICE, no file declares it), package and service by neutral name, firmware, file, health check, needs, core part; "part" has six other uses in our places - kept or not is the author's choice (§9). (2) A distribution holds format, names (one rule for an unmapped name: its own name, checked against the index), init and base services by runlevel, layout, release, mirror, keys, per-machine files, its own parts and variants; the init adapter adds -openrc subpackages and links. (3) Each fact one home: dtb and [boot] stay in device.toml; the device names one kernel list of kernel/topics.toml and a part's topics are members of it; fragments ordered by needs then name; [layer.firmware] moves into parts; the lab's usb0 access, provision packages and rootfs/ move into parts/lab. (4) walleye modem = modemmanager + needs qcom/modem-userland (qrtr, rmtfs, tqftpserv); pd-mapper is its own part, not walleye's (QCOM_PD_MAPPER in v7.3); NFC = neard + nfc-device check, stops on Alpine (no neard) and resolves on Debian (qrtr-tools, ModemManager.service). (5) PEP 518/621, Cargo+build.rs/xtask, Zig build.zig+build.zig.zon: what a thing is is data, logic is code; CDK/cdk8s/argenv: code works when it emits the data that others read. TOML chosen for leaf values (porters need no Rust, readers run nothing, outside parts run no code); the Rust program is the named way for computed values, price Serialize + a public API, first candidate the lab's usb0 address typed three times. (6) osfact init writes a tree found by place (parts/NAME.toml, variants/), osfact check holds the shape; the program's shape check waits for its first user. (7) Yocto DISTRO x MACHINE, pmOS device x UI, mkosi profiles: data covers distribution x device and variants; composing rules: lists add, a value set in one place only, needs cycles and bad withouts refused, orders derived. Reviewed by the canon's programmer (15 findings) and steward (9), all applied.

Sources
: pep-518,pep-621,cargo-target-auto-discovery,cargo-build-scripts,cargo-xtask,zig-build-system,aws-cdk,cdk8s,argenv-readme,nixos-modules,yocto-variables,mkosi-man,toml-includes,rails-generators,nextjs-routing,bevy-plugin,dylint,debian-qcom-modem-packages

About
: agnostic-layer


<a id="osfact-check-form-is-said-look-around"></a>
### osfact-check-form-is-said-look-around

Brief
: A declared command has two forms in every tool we know: words without a shell, or one shell line run by sh -c

Project
: linux-phone-oco/lab-tools

Date
: 2026-12-01

Question
: How do systemd ExecStart, Docker CMD and our own way_back command say the form of a command?

Found
: systemd ExecStart: words, no shell (&& is an argument; sh -c by hand). Docker CMD/RUN: exec form (JSON list, no shell) and shell form (one line, run by /bin/sh -c). Ours: way_back command and root_command are one shell line; receive/command are words. A check that joins tests (a && b) is a shell line.

About
: osfact-root-to-ram


<a id="bringup-on-the-composed-base-how-it-stands"></a>
### bringup-on-the-composed-base-how-it-stands

Brief
: Every piece of the composed base exists (proven list + propose, osfact parts with proving runs, lpoco-health, lpoco-lab watch, lpoco-attended); never joined on walleye

Project
: linux-phone-oco/docs

Date
: 2026-12-01

Question
: The author 2026-12-01: each walleye bring-up adds one part to the last proven composition (kernel and osfact root), with an on-phone check suite silent when well that tells the lab of a change, and attended steps on the phone's own screen. What did we already do toward it, how does our organizing take it, and how do others do it?

Found
: Inside first (material research/bringup/2026-12-01/README.md, a table per earlier step). (1) Kernel: docs 2026-11-29-walleye-kernel-work-in-topics-one-proven-list and lab-tools kernel-proven-list-gate (done) give one proven list re-built and boot-tested with every proven part's checks; stalled: walleye has no [lists.proven], item walleye-proven-list was rank 14 behind all of parts-into-topics, and each part's topic was proven on a list of its own. (2) Root: osfact parts (2026-11-30-osfact-parts-are-declared-units-profile-is-the-distro, -declarations-stay-data-distribution-x-device, osfact-part-unit done) declare health ids and the proving run; walleye 2026-11-28-walleye-osfact-skeleton-proven-parts-grow-it said one image grows; it grew for display+NFC, then parts went back to images of their own; nothing checks or runs a part's health ids (osfact-part-checks-against-bases open). (3) Suite and silence: lpoco-health (2026-11-17-lpoco-health) and lpoco-lab watch (docs health: baseline = every check ever passed, silent when well, a line on a change) are built and used on surya, inert on walleye because device.toml declares login none and lpoco-health is not in its root. (4) Battery checks and pre-boot gates guard the phone, not the parts. (5) Attended procedures (2026-11-19-procedures-chain-small-device-agnostic-steps, ask by ntfy 2026-11-28) reach the author's own phone, never the screen under test; the one-command rule stands. (6) Keeper, lease, lanes, slot: work, indifferent to composition. The cost shown: touchscreen works on z21 (walleye research walleye-z21-touch-events-pass, 3593 events) yet run 19's touch topic image gave zero events (no RMI4_F12, walleye-touch-run-19-no-f12) - a regression nothing saw. Organizing: it plugs into the proven list, osfact parts, lpoco-health, the watch and the keeper's queue; clashes: login none, the proven list's blocker, a root that does not say its composition, a watch that only writes a journal line, asks sent off the phone, no systemd timer under OpenRC. Outside: postmarketOS, KernelCI/LAVA, Mobian, Droidian and Android VTS/CTS all test a part on the integrated whole against the last good result; LAVA's interactive action is a console dialogue; nobody open guides a person on the device's screen (Android's closed test menus do).

Sources
: lava-interactive-tests,pmos-device-categorization,kernelci-regzbot,pmos-hardware-ci,android-vts,bootrr,lava-test-definitions

About
: bringup

Material
: research/bringup/2026-12-01/


<a id="console-readable-inside"></a>
### console-readable-inside

Brief
: walleye's panel driver already reports 62x110 mm to DRM (443 dpi); the console shows 8x16 (0.9 mm rows); osfact's device data says nothing of the display

Project
: linux-phone-oco/docs

Date
: 2026-12-01

Question
: What device data do we already carry that could choose the console's scale, and what does the console do today?

Found
: Our S6E3FA5 panel driver (topic/walleye-panel-s6e3fa5) sets width_mm 62, height_mm 110 at 1080x1920 and copies them into the connector's display_info; drm_fb_helper passes them on to fbdev var.width/height, and DRM GETCONNECTOR gives them as mmWidth/mmHeight (modetest -c). 1920/110 = 17.45 px/mm, 443 dpi. The author saw 135x120 cells on the glass: the kernel's 8x16 font, a row 0.92 mm. Walleye's lab part console-font (kbd, font-terminus) sets ter-v32n (16x32), a row 1.83 mm; run 21 never read whether setfont applied. osfact's declaration, distributions and parts carry no display data (identity, layer, boot, install; parts: kernel config, packages, files, services); a commons part rides every device's composed root. fbcon picks its font by pixels only (get_default_font), built-in fonts end at TER16x32, and fbcon takes fonts up to 64x128 since 2024.

Sources
: walleye-panel-driver-size,drm-fb-helper-physical-size,linux-get-default-font,fbcon-font-64x128

About
: console-readable-on-any-device

Material
: research/console-readable-on-any-device/2026-12-01/


<a id="console-readable-landscape"></a>
### console-readable-landscape

Brief
: Only graphical stacks scale from physical size (phoc ceil(dpi/180), LVGL/buffybox); kmscon (Fedora 45's console) and fbcon size by pixels; no distribution picks a tty font by DPI

Project
: linux-phone-oco/docs

Date
: 2026-12-01

Question
: Where does the ecosystem already choose a console or UI scale from the device's own data, and what can we take?

Found
: phoc (Phosh; Mobian, pmOS) computes the output scale from the panel's physical size: ceil(dpi/180), never below 1, capped so the logical screen stays >= 360x540 - walleye gets 3. LVGL's DRM and fbdev drivers set DPI from the connector's mm, so buffybox (unl0kr, buffyboard) sizes its UI from it; buffyboard leaves the tty font to fbcon. kmscon 10.1.2, Fedora 45's console since October 2026, sizes its font by pixels only (min(2*width/120, height/40), at least 16 px: 18 px = 1.0 mm on walleye) and removed its dpi option; it is in Alpine testing only (10.0.0). pmOS deviceinfo has pixels only; systemd-vconsole-setup, console-setup and Arch name a font by hand; drm_log has an integer scale by hand. Take: phoc's rule, kbd's setfont -d (doubles a font: ter-v24n gives 24x48), font-terminus (12-32 px), libdrm-tests' modetest (reads mm) - all in Alpine main. Later: the same rule proposed to kmscon's auto size.

Sources
: phoc-compute-scale,kmscon-terminal-auto-font-size,kmscon-releases,fedora-45-kmscon,lvgl-drm-dpi,buffybox-dpi,pmos-deviceinfo-screen,kbd-setfont-double,alpine-kmscon-testing

About
: console-readable-on-any-device

Material
: research/console-readable-on-any-device/2026-12-01/


<a id="console-readable-on-any-device-how-it-stands"></a>
### console-readable-on-any-device-how-it-stands

Brief
: Decided, not built: a boot step scales the console from the panel's DRM size by phoc's rule (walleye 24x48, 2.7 mm rows); check console-readable fails today; next lab-tools console-scale-step

Project
: linux-phone-oco/docs

Date
: 2026-12-01

Question
: How does a readable console on any device stand, and what comes next?

Found
: Decision 2026-12-01-console-scale-from-the-panels-own-size-at-boot: the scale is chosen on the device at boot from the panel's physical size as DRM reports it, by phoc's rule, set with kbd's setfont and Terminus; a commons osfact part console/readable carries it to any distribution. Research console-readable-inside and console-readable-landscape hold the evidence. The failing test is lab-tools' health check console-readable (a row of tty1 >= 2.2 mm from modetest's mm and tty1's rows): walleye today reads 0.9 mm (8x16) or 1.8 mm (16x32, if the lab font applied). Next: lab-tools console-scale-step (build), then osfact-part-console-readable (build), then walleye composes it (google-walleye-lab walleye-console-readable-composed); first, walleye reads the check on today's root (walleye-console-readable-read-today), which also says whether run 21's setfont applied. Later, with the author's word: kmscon-auto-size-from-physical-size.

Sources
: phoc-compute-scale,walleye-panel-driver-size,kbd-setfont-double,kmscon-terminal-auto-font-size

About
: console-readable-on-any-device

Material
: research/console-readable-on-any-device/2026-12-01/


<a id="lore-2026-12-02-tas2557-v4-applied"></a>
### lore-2026-12-02-tas2557-v4-applied

Brief
: lore: TAS2557 v4 (Boiano, 2 patches) applied to broonie/sound for-7.5 by Mark Brown on 2026-12-01

Project
: linux-phone-oco/docs

Date
: 2026-12-02

Question
: What is new on lore for the TAS2557 series we carry (watch 2026-12-02)?

Found
: Mark Brown replied on 2026-12-01 12:05 UTC to [PATCH v4 0/2] ASoC: codecs: add TAS2557 (message-id 20261120004414.1686884-1-morf3089@gmail.com): both patches applied to broonie/sound.git for-7.5 (binding 1e611c5e2343, driver 0d15b67a1652). Our fork-linux ti-tas2557 topic carries v3, so a lane look is due (adopt: rebase onto the applied v4 commits, or drop the carry once in linux-next). Link https://lore.kernel.org/all/20261120004414.1686884-1-morf3089@gmail.com/ . Read through the firecrawl scraper (plain curl gets 403). Not tested or adopted.

About
: chip-series-in-fork-linux


<a id="lore-2026-12-02-author-tested-by-clk-icc"></a>
### lore-2026-12-02-author-tested-by-clk-icc

Brief
: lore: the author's Tested-by (Pixel 2) posted 2026-11-30 on the msm8998 clk, icc-rpm and interconnect series; no reply by others yet

Project
: linux-phone-oco/docs

Date
: 2026-12-02

Question
: What is new on lore for the msm8998 clocks and interconnect series we tried (watch 2026-12-02)?

Found
: On 2026-11-30 17:09 UTC the author (Vladimir Kanishchev) replied with Tested-by (Pixel 2 walleye, v7.3, from RAM) on three threads: [PATCH 00/10] clk: qcom: several fixes for stability on MSM8996/98 (booted without clk_ignore_unused, up past 110 s, no control run), [PATCH 0/6] Assorted fixes for icc-rpm, [PATCH 0/8] interconnect: qcom: implement support for MSM8998 (providers probed, MDSS and USB paths resolved; ufs, gpu, sdhc not measured). Replies by others to these three: none seen in the feed as of 2026-12-02 05:07 UTC. Not an upstream item of ours yet; the lane may make one to follow the replies. Read through the firecrawl scraper (plain curl gets 403).

About
: google-walleye


<a id="awake-service-under-openrc"></a>
### awake-service-under-openrc

Brief
: OpenRC services: default start/stop under supervise-daemon; rc-service -e and status ask without systemd; Alpine ships scripts in -openrc subpackages

Project
: linux-phone-oco/lab-tools

Date
: 2026-12-02

Question
: How is a keep-awake service done properly under OpenRC, and how does a check ask the init system?

Found
: openrc-run(8) and OpenRC's service-script-guide: set command, command_args, pidfile and keep the default start/stop; supervisor=supervise-daemon respawns a foreground daemon (respawn_delay, respawn_max=0 unlimited) and needs the default start/stop. stop_post runs after stop (the place for the wake_unlock, as ExecStopPost). rc-service -e NAME tests existence; rc-service NAME status prints 'status: started|stopped|crashed' and exits 0 only when started. Alpine moves /etc/init.d into the -openrc subpackage (abuild default_openrc). Not found: a postmarketOS package holding wake_lock under OpenRC; the lock is written by lpoco-health awake itself, so the service only supervises it.

About
: lpoco-awake-openrc


<a id="debian-as-walleye-base-measured"></a>
### debian-as-walleye-base-measured

Brief
: Debian for walleye is packaging, not osfact: its root builds; left are our 3 services and the device layer as .deb and 2 OpenRC-shaped parts; no part needs glibc; systemd saves our OpenRC forms

Project
: linux-phone-oco/docs

Date
: 2026-12-02

Question
: Should Debian (systemd, glibc) be walleye's second supported base beside Alpine, or its first, and what do the trade-offs mean on our phones? Is it little work because osfact works, and was the Debian direction planned in osfact?

Found
: Both expectations hold, qualified. osfact's Debian root works (lab-tools #703-#713: mmdebstrap, rootless, same bytes twice on CI) and Debian was planned there (osfact/tests/walleye_two_distros.rs names Alpine and Debian). What is left is ours to package, not osfact's engine: (1) walleye's kernel and device layer as .deb (lpoco layer pack makes debs; never run for walleye); (2) lpoco-health, lpoco-console-scale and neard as .deb (only APKBUILDs; neard is in neither Debian trixie nor Alpine) and a systemd unit for console-scale; (3) parts/lab/usb-access writes etc/conf.d/dnsmasq and etc/network/interfaces, which a Debian base without ifupdown cannot read; (4) osfact check says ok for walleye on both distributions (measured) and sees none of this. About 10-14 agent-hours of building, then one keeper run. No apt repository is needed for a lab image: osfact takes .deb parts from --built; the conveyor's deb lane matters only for apt upgrades on a phone. systemd vs OpenRC: Debian's packages ship units for ModemManager, rmtfs, tqftpserv, qrtr-ns, dnsmasq, sshd-keygen (measured); our own lpoco-health and lpoco-awake are systemd-first, and in the week to 2026-12-02 four items wrote OpenRC forms of them (plus the dbus machine-id failure). glibc vs musl: nothing walleye runs needs glibc (mainline Qualcomm userspace builds on musl; vendor userspace is bionic; our ramdisk tools are static). Debian's kernel does not drive MSM8998: walleye's kernel, boot.img and ramdisk are ours on every base; firmware-qcom-soc covers linux-firmware's qcom files, the phone's blobs come from its partitions on both. Size (amd64 proxy, walleye's set): Debian 220 MB/167 packages, Alpine 54 MB/99; both fit system_a. Boot time on walleye: not known yet for either root. Others: Mobian supports Qualcomm phones with Debian's own packages and only its kernels (not MSM8998); postmarketOS moved its GNOME and Plasma images to systemd; giving back is allowed on Debian, unclear on Alpine (giving-back-by-distro).

Sources
: src-mobian-blog-2025-early-news,src-pmos-adopts-systemd,src-mobian-porting,src-debian-trixie-packages

About
: base-distro

Material
: research/base-distro/2026-12-02/


<a id="typed-system-relations-osfact-is-the-model"></a>
### typed-system-relations-osfact-is-the-model

Brief
: No one holds init, package-format and file relations as data across distributions for an unbooted root; osfact already holds most of it, and lacks what an init reads and a root's verifier

Project
: linux-phone-oco/docs

Date
: 2026-12-02

Question
: Are the relations between systems (which paths an init reads, which package reads a file, where a format keeps its database, what a service switched on looks like per distribution) specified anywhere as one intelligible piece of data, and should we type them in Rust instead of re-deriving them from strings in host scripts?

Found
: Inside: osfact types parts, distributions, neutral names, the init adapter (how it switches a service on), package-format mechanisms, the device and install plan, and composition. It does not hold which paths each init reads, a file's reader, a format's installed-package database, or a verifier of a built root; google-walleye-lab tests/host/osfact-debian-profile.sh re-derives these with grep and sed, and finds the Debian gap (etc/conf.d/dnsmasq) that osfact check says ok to. On main: walleye 222 .sh (209 with loops, functions, sed, awk or jq), 170 host tests of which 45 touch osfact's model and 15 parse parts' TOML by grep/sed; ~125 are kernel/device-tree host tests, another question. Outside (read from sources): NixOS modules and Guix service extensions type these relations only inside their own OS; osbuild types build steps by JSON Schema; mkosi in Python code, systemd-only; goss and testinfra check expected state on a running system with an init guessed at run time; rosdep and Repology map names only; systemctl --root answers is-enabled on a root offline; debian-packaging (Rust) reads dpkg data. Nothing holds them as data across Alpine/OpenRC and Debian/systemd for an unbooted root; the facts are each specified in their man pages. Vectors weighed: a new general model (beside osfact), an outside tool (another OS or a running system), a shell library (string guessing in one file), and growing osfact where the relation lives with tests asking it (chosen). Material: inventory, measure, table, shell refactor order.

Sources
: guix-service-composition,nixos-writing-modules,osbuild-systemd-stage,mkosi-distributions,goss-system-backends,testinfra-modules,rosdep-yaml-format,repology-phone-packages,systemctl-root,debian-packaging-rs,osinfo-db,openrc-run-man,systemd-unit-search-path

About
: typed-system-relations

Material
: research/typed-system-relations/2026-12-02/


<a id="attended-ask-races-the-image-s-own-reboot"></a>
### attended-ask-races-the-image-s-own-reboot

Brief
: The 180 s that cut run 30's ask is the image's init (90 pets, reboot -f), not devlab's watch; walleye's inits already hold it while /tmp/hold exists; lpoco-attended judged no ask against the window

Project
: linux-phone-oco/lab-tools

Date
: 2026-12-02

Question
: Where does the 180 s live that cut walleye's run 30 while the author's ok was awaited, and what already exists to keep an ask from racing it?

Found
: Two 180 s exist. devlab/src/fastboot.rs boot() watches for up to 180 s where the phone goes after fastboot boot and ends when it is seen: it restarts nothing. The restart is the image's own init: walleye's inits pet the SoC watchdog 90 times 2 s and then reboot -f, and device.toml declares it per image ([images.NAME] self_reboot_window = 180; lab-tools #537, #541). lpoco-attended sums the bounds of the steps after a boot against that window and refuses a run that passes it, but an ask of a person has no bound, counted as 0 s, so run 30's ask (ok 166 s after it) was never judged. A hold exists already: the same inits keep on while /tmp/hold exists (init-late, init-display, init-wdt1/2), and walleye's PMIC procedure sends touch /tmp/hold by hand before a prompt (procedures/steps/src/pmic.rs, s2_type_is_seven). Released after the beats ran out the init reboots at once, so a hold lasts to the run's way back. The window itself is fixed in the image at build: the host cannot lengthen it.

Sources
: walleye-init-late-petter,devlab-fastboot-boot-watch

About
: attended-ask-outlasts-boot-fallback


<a id="lore-2026-12-03-q6afe-clk-vote-cve"></a>
### lore-2026-12-03-q6afe-clk-vote-cve

Brief
: lore: q6afe clk-vote fix (Packett) is CVE-2026-142824, fixed in stable 7.3.4 and 7.4-rc1 (commit 4322459cc7a1)

Project
: linux-phone-oco/docs

Date
: 2026-12-03

Question
: What is new on lore for the q6afe clock vote fix our ADSP audio topic walleye-audio-adsp-q6 runs through (watch 2026-12-03)?

Found
: Greg Kroah-Hartman posted CVE-2026-142824 on 2026-12-03 03:25 UTC: ASoC: qcom: qdsp6: q6afe: fix clk vote response type mismatch (the response is one u32 client_handle, not opcode+status; the old read was out-of-bounds; reports of 'AFE failed to vote (3)' and 'Failed to prepare clk core: -110'). Fixed in 7.3.4 (4322459cc7a1e27abca472064ea44b8beaa04eef) and 7.4-rc1. Walleye is on v7.3, so a lane look is due on walleye-audio-adsp-q6: take it by moving to 7.3.4 or by the commit. Read through firecrawl (plain curl is 403). Not tested.

Sources
: https://lore.kernel.org/all/?q=s:q6afe+d:20261202..&x=A

About
: google-walleye


<a id="lore-2026-12-03-ufs-qcom-opp-level-gear"></a>
### lore-2026-12-03-ufs-qcom-opp-level-gear

Brief
: lore: ufs-qcom v2 (Goriparthi, 3 patches) sets the HS gear per OPP frequency from opp-level in the OPP table

Project
: linux-phone-oco/docs

Date
: 2026-12-03

Question
: What is new on lore touching drivers/ufs/host/ufs-qcom.c, which our UFS topics (walleye-ufs, ufs-match-android) change (watch 2026-12-03)?

Found
: Giri Prasad Goriparthi (Qualcomm) posted [PATCH v2 1/3] scsi: ufs: ufs-qcom: Add specified gear support for multi gear scaling on 2026-12-02 08:15 UTC: ufs_qcom_freq_to_gear_speed reads the gear from dev_pm_opp_get_level (opp-level in the DT OPP table) and falls back to the frequency-to-gear table when unset. It bears on the UFS OPP table and gear of walleye-ufs and ufs-match-android: a DT-side way to say which gear each frequency means. Only patch 1 was read. A lane look is due (adopt or not relevant). Read through firecrawl. Not tested.

Sources
: https://lore.kernel.org/all/?q=dfn:drivers/ufs/host/ufs-qcom.c+d:20261202..&x=A

About
: google-walleye


<a id="lore-2026-12-03-pmi8998-vbus-binding-reviewed"></a>
### lore-2026-12-03-pmi8998-vbus-binding-reviewed

Brief
: lore: pmi8998/pm660 usb-vbus-regulator binding v3 (Heidelberg, 12 patches) got Rob Herring's Reviewed-by on patch 1

Project
: linux-phone-oco/docs

Date
: 2026-12-03

Question
: What is new on lore on PMI8998 (watch 2026-12-03)?

Found
: Rob Herring reviewed [PATCH v3 01/12] regulator: dt-bindings: qcom,usb-vbus-regulator: Add pmi8998 and pm660 (David Heidelberg, v3 posted 2026-11-21) on 2026-12-02 14:54 UTC. It is a PMI8998 series from the author of the fuel-gauge RFC we carry (walleye-fuel-gauge-rfc); only patch 1 was read. No try proposed.

Sources
: https://lore.kernel.org/all/?q=s:pmi8998+d:20261202..&x=A

About
: google-walleye


<a id="kmscon-who-knows-the-panel-size"></a>
### kmscon-who-knows-the-panel-size

Brief
: The kernel owns the panel's size and passes it on unjudged; no layer between it and the text has a size-to-font rule, so kmscon's own font choice is the place

Project
: linux-phone-oco/docs

Date
: 2026-12-03

Question
: Which layer owns the fact of a panel's physical size, and which owns the choice of a readable console font?

Found
: Kernel (drm_edid.c, drm_connector.h): width_mm = width_cm * 10, no check; a fixed panel's driver sets it. fbcon: get_default_font(xres, yres), pixels only. drm_log: scale parameter, default 1, by hand. systemd 262: FONT_SCALE, by hand. libdisplay-info can tell EDID size from aspect ratio; the kernel does not. kmscon replaces fbcon and has had automatic size by default since #531. No shared library holds a scale rule (libdisplay-info parses EDID, sets no policy). So: fact in the kernel, decision in the program that draws the text. See DESIGN.md.

Sources
: kernel-drm-edid-size,kernel-get-default-font,drm-log-scale-param,vconsole-font-scale,libdisplay-info-screen-size,kmscon-650

About
: kmscon-auto-size-from-physical-size


<a id="scale-rules-of-the-compositors"></a>
### scale-rules-of-the-compositors

Brief
: phoc, mutter and KWin share one filter (zero, six aspect sizes, KWin under 3 mm) and none uses built-in as a trust test; KWin uses it for viewing distance

Project
: linux-phone-oco/docs

Date
: 2026-12-03

Question
: How do phoc, mutter and KWin choose a scale from the physical size, and is built-in the test?

Found
: phoc: ceil(dpi/180), cap 360x540, six aspect sizes, no built-in test. mutter: target 135 dpi (110 over 20 in), same six sizes and zero give 1; built-in only for name, lid, orientation. KWin: under 3 mm invalid; built-in picks the target density by device class (laptop 125, tablet 130, phone 135 from hostnamed Chassis; external 96; TV over 500 mm high 30.5). Read from each project's source on 2026-12-03. Three copies of one filter.

Sources
: phoc-compute-scale,mutter-calculate-scale,kwin-choose-scale

About
: kmscon-auto-size-from-physical-size


<a id="reported-panel-sizes-lie"></a>
### reported-panel-sizes-lie

Brief
: Reported sizes lie on external screens too (KDE bug 490777: 0.2 mm, not zero), so the real test is plausibility plus a cap, not the connector type

Project
: linux-phone-oco/docs

Date
: 2026-12-03

Question
: Is a reported size only untrustworthy off the built-in panel, and what bounds the harm?

Found
: KDE bug 490777 (2024): an external HDMI screen reported about 0.2 mm; both toolkits computed a huge dpi; KWin fixed it by rejecting sizes under 3 mm. #30 (2012) in kmscon had the same worry. A lower bound capped to keep 360x540 logical pixels limits the harm: on 1920x1080 the worst case is scale 3, 48 px. On a real dense external screen (15.6 in 4K, about 282 dpi) the rule gives 2, which built-in-only would refuse. Built-in is a cheap proxy that the size came from the panel's driver; it is the maintainer's wording, so it stays the default, and he is asked.

Sources
: kwin-bug-490777,kmscon-650,phoc-compute-scale

About
: kmscon-auto-size-from-physical-size


<a id="apk-installs-pinned-versions-as-the-unpinned-install-does"></a>
### apk-installs-pinned-versions-as-the-unpinned-install-does

Brief
: apk installs a root's pinned versions byte-equal to the unpinned install: empty database, world written, pins on a holder package that sorts last, holder removed

Project
: linux-phone-oco/lab-tools

Date
: 2026-12-03

Question
: How does osfact make apk install exactly the versions an earlier root held, leaving the same bytes, when the index holds newer releases?

Found
: Measured 2026-12-03 on the lab host with apk-tools-static 3.0.9-r0 (the sha256 the Alpine distribution file pins), each install as the root of a user namespace, Alpine v3.24 main+community as "the release's index" and edge/main added as "the index gained newer releases".
1. Unpinned, the newer index moves 29 of 38 versions (musl 1.2.6-r3 -> r7, busybox 1.37.0-r32 -> 1.38.0-r9): a root's bytes hold only while no package it carries is released again (measure-2.out).
2. Our own apk repository's index holds one version of lpoco-health (0.59.33-r0 on that day; `apk policy`): 0.59.28, which proven/2 carries, is gone from it. A pin to it cannot be installed from there (the last command of measure-1.sh; its output was read in the session, not kept).
3. Way A - `add --initdb --virtual .osfact-pins NAME=VERSION...`, `add BASE`, `del .osfact-pins`: right versions, right world, but with scripts run usr/libexec/dbus-daemon-launch-helper is root:root instead of root:messagebus: the holder's name sorts first in the world, so the install is ordered by the pins' names and the file is unpacked before dbus's script makes the group (measure-3.out, tree b; the first real osfact pack with this way differed in the same file). Without scripts the trees were equal - that instrument could not see it.
4. Way B - `add BASE NAME=VERSION...` in one command, then `add BASE`, then `del` of the others: the `del` moves most packages to the newer index (busybox, musl, openssh among them) (measure-3.out, tree c). Rejected.
5. Way C - the world file written before `add --initdb --virtual`: `--initdb` does not keep it; the `del` then empties the root (measure-4.out).
6. Way D, taken - `add --initdb` with no package (apk makes the empty database and a 1-byte world); etc/apk/world written, the base set one name a line; `add --virtual zz-osfact-pins NAME=VERSION...`; `del zz-osfact-pins`: install order the unpinned install's, and the tree the same - contents, owners, modes, links, the world apk wrote - against the newer index, scripts run (measure-6.out). With the holder named .osfact-pins the order differs again around dbus (measure-5.out): the holder must sort after every base package.
7. The later apk commands leave lib/apk/db/lock, which the one-command install does not; two unpinned installs differ only in var/log/apk.log and etc/machine-id (measure-4.out, a against a2).
8. A pin no index holds stops apk: "breaks: ...[musl=0.0.1-r0]" (measure-2.out, d).
9. The real proof: osfact's ignored test pack_pins_versions (walleye's declaration, aarch64 under the emulator, our repository's packages): the pinned pack's rootfs.img, root.tar.gz and packages have the first pack's sha256; a moved musl pin stops the pack naming musl.
Not known yet: the same on a deb distribution (an archive keeps one version; the way there is the archive as it was, a snapshot); whether a later apk-tools orders an install the same way - the tool is pinned by sha256, and the ignored test is what to run when that pin moves.

About
: osfact-boot-and-pack

Material
: research/osfact-boot-and-pack/2026-12-03/


<a id="debian-first-boot-preset-switches-on-more-than-ours"></a>
### debian-first-boot-preset-switches-on-more-than-ours

Brief
: On Debian 13 a first-boot preset switches on 18 units Debian leaves off (networkd, ssh.socket, pcrlock); our preset applied to our units alone at build changes nothing else

Project
: linux-phone-oco/lab-tools

Date
: 2026-12-03

Question
: How should a systemd root osfact builds get its composed services switched on: a first boot (machine id absent or uninitialized), preset-all at build, or the preset applied to the composed units alone?

Found
: What is: osfact leaves a Debian root's etc/machine-id empty (distributions/debian/distribution.toml per_machine, form empty), which machine-id(5) rule 4 says is not a first boot - no preset is applied at boot, and etc/systemd/system-preset/50-osfact.preset switches nothing on by itself. Debian's packages enable their units in their own postinst (rmtfs, tqftpserv and ModemManager were all enabled after apt install), so the gap bites only a unit whose package does not.

What others do: systemd's "Building Images Safely" and mkosi reset the machine id (removed or "uninitialized") so the boot is a first boot and presets everything; Debian itself applies no preset at boot and ships only upstream's 90-systemd.preset, with no "disable *".

Measured 2026-12-03 in a debian:trixie container (systemd 257.13-1~deb13u1) with the seven packages of osfact's walleye-debian composition: `systemctl preset-all --preset-mode=enable-only` - what a first boot applies, as far as read; PID 1's own mode in Debian's build was not read - switched on 18 units Debian had left off: systemd-networkd.service and .socket, systemd-networkd-wait-online, systemd-network-generator, ssh.socket (beside the enabled ssh.service), systemd-confext, systemd-sysext (.service, .socket), systemd-journald-audit.socket, systemd-pcrextend.socket, seven systemd-pcrlock-* services, run-lock.mount, reboot.target (ctrl-alt-del). A full preset-all changed nothing more. networkd beside ifupdown (walleye's lab/usb-access writes etc/network/interfaces) and a wait-online with nothing configured are the ones that would hurt.

Taken: the image's preset applied at build to the units it names and no other, by the init's own tool on the tree (`systemctl --root TREE preset --preset-mode=enable-only UNIT...`); on the captured Debian root only the link taken away came back and etc/systemd/system was otherwise as the packages left it. Set aside: a first boot, and preset-all at build - both replace the distribution's choices with upstream's preset.

Not known yet: the step on a Debian root osfact itself built with a composition (this host has no mmdebstrap; CI's real deb build is of the distribution alone, which has no preset file), and the phone's boot.

Sources
: machine-id-5-first-boot-semantics,systemd-building-images-safely

About
: typed-system-relations

Material
: research/typed-system-relations/2026-12-03/


<a id="openrc-oneshot-reads-crashed-under-start-stop-daemon"></a>
### openrc-oneshot-reads-crashed-under-start-stop-daemon

Brief
: OpenRC marks a service crashed when a daemon start-stop-daemon started is gone; a oneshot backgrounds its work in its own start() and writes its own stop()

Project
: linux-phone-oco/lab-tools

Date
: 2026-12-03

Question
: Why does rc-status read lpoco-health as crashed after its one report, and how is a delayed oneshot written under OpenRC?

Found
: start-stop-daemon(8), OpenRC 0.63.2 (Alpine 3.24 openrc-doc): "If start-stop-daemon is used in an OpenRC service, then OpenRC can in turn check to see if the daemon is still running. If not, then the service is marked as crashed." It records what it started under /run/openrc/daemons/SERVICE (seen: 001 left there by the old lpoco-health script; rc-service status and rc-status read crashed one second after the run ended). A service whose start() runs or backgrounds its work itself records no daemon and stays started until stopped: the shape of a oneshot. The default stop() acts only on the command, procname or pidfile variables; with none set it does nothing. In a test container the first process must reap (docker run --init), or the ended run stays a zombie that OpenRC counts as running. Measured in alpine:3.24 containers on 2026-12-03 and by the programmer's review (also with --privileged, where OpenRC puts the child in the service's cgroup and it keeps running after start returns).

About
: lpoco-health-service-reads-crashed-in-rc-status


<a id="phone-screen-capture-over-usb"></a>
### phone-screen-capture-over-usb

Brief
: The phone's screen can be captured over USB: /dev/fb0 over ssh for the console now; kmsgrab or grim once a graphical session runs; a capture never proves the panel lights

Project
: linux-phone-oco/docs

Date
: 2026-12-03

Question
: Can we capture the phone's screen contents over USB at our current stage, and how best?

Found
: Three levels, simplest first. (1) The framebuffer: the msm DRM driver's fbdev emulation gives /dev/fb0 (the tty1 console draws there); over the USB network, ssh phone cat /dev/fb0, its format from /sys/class/graphics/fb0 (virtual_size, stride, bits_per_pixel), converted to PNG on the host - about 8 MB a 1080x1920 frame raw, far less compressed (a console is mostly black). Works for the boot console, kmscon and test screenshots; once a graphical session takes the display (DRM master), fb0 no longer shows what is scanned out. (2) DRM: ffmpeg -f kmsgrab (root) reads the plane being scanned out whoever drew it; on Qualcomm a compositor's buffers are usually UBWC-compressed, which kmsgrab hands back undecoded - not known yet on walleye. (3) The compositor: wlroots screencopy (grim, wf-recorder) once Phosh or Sway runs - what Android's screenrecord and scrcpy are to Android. Streaming: encode on the phone and send over usb0 (ffmpeg | ssh, or RTP to ffplay); software encoding at reduced resolution suits the SD835; venus hardware encoding on msm8998 in mainline is not known yet; a UVC gadget function would make the phone a webcam to the host. LIMIT: a capture shows what was drawn, not that the panel lights it - a panel, backlight or DSI fault still captures perfectly - so eyes or a camera stay the proof for the glass. Not yet checked on walleye: that /dev/fb0 exists on proven/3 (the console on tty1 suggests fbdev emulation is on).

Sources
: openqa-docs

About
: lpoco-lab-screen-snapshot


<a id="phone-screen-capture-over-usb-with-video"></a>
### phone-screen-capture-over-usb-with-video

Brief
: Phone screen over USB: fb0 snapshot now, video as repeated fb0 frames encoded on the host (about 3-4 raw frames/s over USB 2, more compressed); a capture never proves the panel lights

Project
: linux-phone-oco/docs

Date
: 2026-12-03

Question
: Can we capture the phone's screen contents over USB at our current stage, how best, and what does recording video from the framebuffer cost?

Found
: Three levels, simplest first. (1) The framebuffer: the msm DRM driver's fbdev emulation gives /dev/fb0 (the tty1 console draws there); over the USB network, ssh phone cat /dev/fb0, its format from /sys/class/graphics/fb0 (virtual_size, stride, bits_per_pixel), converted to PNG on the host - about 8 MB a 1080x1920 frame raw, far less compressed (a console is mostly black). Works for the boot console, kmscon and test screenshots; once a graphical session takes the display (DRM master), fb0 no longer shows what is scanned out. (2) DRM: ffmpeg -f kmsgrab (root) reads the plane being scanned out whoever drew it; on Qualcomm a compositor's buffers are usually UBWC-compressed, which kmsgrab hands back undecoded - not known yet on walleye. (3) The compositor: wlroots screencopy (grim, wf-recorder) once Phosh or Sway runs - what Android's screenrecord and scrcpy are to Android. Streaming: encode on the phone and send over usb0 (ffmpeg | ssh, or RTP to ffplay); software encoding at reduced resolution suits the SD835; venus hardware encoding on msm8998 in mainline is not known yet; a UVC gadget function would make the phone a webcam to the host. LIMIT: a capture shows what was drawn, not that the panel lights it - a panel, backlight or DSI fault still captures perfectly - so eyes or a camera stay the proof for the glass. Not yet checked on walleye: that /dev/fb0 exists on proven/3 (the console on tty1 suggests fbdev emulation is on).
VIDEO FROM THE FRAMEBUFFER, its cost (2026-12-03, the author's addition): the snapshot's reader repeated - read /dev/fb0 at an interval for a duration, the host encodes the frames to a video (ffmpeg is on the lab host, /usr/bin/ffmpeg; a pinned encoder for CI is not settled) and saves it beside the run's results. A raw 1080x1920x32 frame is about 8.3 MB; USB 2.0 high-speed gives about 30-35 MB/s in practice, so raw frames reach about 3-4 per second; compressed on the phone (a console is mostly black) far more, at phone CPU cost - the rate actually reached on walleye is not known yet. What it adds beyond the snapshot: the frame loop and its timing (a frame's moment, frames dropped when the link is slower than the interval), a stop (duration, or the run's end), the encoder on the host and its test, and its own proof on the phone (a recording of a boot or a console change). Not large, but a second piece with its own measure and proof: as a second row right behind the snapshot it keeps the snapshot small and lands it first, and the video reuses the snapshot's reader and format.

Sources
: openqa-docs

About
: lpoco-lab-screen-snapshot

Supersedes
: phone-screen-capture-over-usb


<a id="osfact-lease-kept-beside-the-steps"></a>
### osfact-lease-kept-beside-the-steps

Brief
: A lease can only be kept beside the steps: an osfact step holds the run's one connection up to 60 s, and the reader (walleye's petter) never weighs again a deadline written too far ahead

Project
: linux-phone-oco/lab-tools

Date
: 2026-12-04

Question
: How can osfact's install plan keep walleye's boot lease ahead while its steps run, and what must it refuse?

Found
: What is: osfact's run (lab-tools osfact/src/install.rs) asks the device one thing at a time over one connection - the ramdisk's telnet shell, then ssh once a switch-root's root has taken over; a push waits its declared wait, an enter's check try up to 60 s (root_shell(c, 60)), and walleye's check_wait is 300 s. The reader (google-walleye-lab tools/walleye-petter at 6383b42d, decision 2026-12-04-walleye-the-lease-is-an-uptime-deadline-read-by-a-petter-that-enters-the-root): one line, a deadline in whole seconds of the phone's uptime; its usage gives the write (mkdir -p FOLDER && echo $(( $(cut -d. -f1 /proc/uptime) + N )) > FILE, N short of --lease-ahead); a deadline further ahead than --lease-ahead is refused and never weighed again; nothing holds past --hard-limit; it reads the same path in the ramdisk and in the root it entered, and holds that mount. lpoco-attended's self_reboot_hold is one send. osfact reads device.toml's [install] tables only; [images.NAME] (self_reboot_window) is lpoco-manifest's.
So: renewals between the run's own operations would leave gaps of a minute; the write must go over a connection of its own. The deadline is computed on the device, so neither the host's clock nor the link's delay is in it. During a switch-root's handover neither shell answers (sshd answers about 41 s after boot on walleye): the deadline before it must reach across, or the handover lie inside the image's window (180 s), which osfact does not know.
Not known yet: any of it on the phone - the keeper's run of walleye-ram-boot-held-by-a-host-lease reads it.

About
: osfact-install-plan-renews-a-lease


<a id="lore-2026-12-04-ufs-qcom-phy-link-active"></a>
### lore-2026-12-04-ufs-qcom-phy-link-active

Brief
: lore: ufs-qcom fix (Zapolskiy) keeps the PHY powered while the UFS link is active (rpm/spm_lvl 0 and 2); ICE runtime-PM v3 (Singh)

Project
: linux-phone-oco/docs

Date
: 2026-12-04

Question
: What is new on lore touching drivers/ufs/host/ufs-qcom.c since 2026-12-03 (watch 2026-12-04)?

Found
: Vladimir Zapolskiy (Linaro) posted [PATCH] scsi: ufs: qcom: Keep the PHY powered while the link is active on 2026-12-03 10:43 UTC: since 77d2fa54a945 ufs_qcom_setup_clocks powers the PHY off whenever host clocks go off, which loses the link when the PM levels keep it active (rpm_lvl/spm_lvl 0 and 2); on SM8650 requests stall 8-11 s after runtime suspend. The fix powers the PHY off/on only when the link is not active. It bears on walleye-ufs PM levels and suspend. Also Kuldeep Singh (Qualcomm) [PATCH v3 5/6] ice: Link storage consumers for runtime PM, 2026-12-03 12:23 UTC: drops qcom_ice_resume/suspend from ufs-qcom and sdhci-msm; rebase only. No replies seen. Nothing new on msm8998 subjects, pm8916_wdt, pmi8998, tas2557 or sm7150 since 2026-12-03 (the q6afe CVE mail was already recorded). A lane look is due on Zapolskiy: adopt, try or not relevant. Read through firecrawl, since lore answers plain curl with 403.

Sources
: https://lore.kernel.org/all/?q=dfn:drivers/ufs/host/ufs-qcom.c+d:20261203..&x=A

About
: google-walleye


<a id="lore-2026-12-09-pmi8998-fuel-gauge-v1"></a>
### lore-2026-12-09-pmi8998-fuel-gauge-v1

Brief
: lore: PMI8998/PM660 Gen3 fuel gauge v1 (Heidelberg, 10 patches, not RFC) posted; PMI8998 haptics v9 reviewed

Project
: linux-phone-oco/docs

Date
: 2026-12-09

Question
: What is new on lore touching our watched subjects since 2026-12-04 (watch 2026-12-09)?

Found
: David Heidelberg posted [PATCH 00/10] Add Qualcomm Gen3 (PMI8998/PM660) SPMI PMIC fuel gauge support on 2026-12-09 01:15 UTC (msgid 20261209-qcom-ported-fuel-gauge-v1-0-44e9c345ec53@ixit.cz): a mainline port of qpnp-fg-gen3 as qcom_fg_gen3, with binding, pmi8998/pm660 nodes, board enablement for beryllium, axolotl, judyln, sdm845-google (blueline/crosshatch 2nd gauge) and sdm670-google; it is the non-RFC successor of the 2025-11-24 RFC our walleye-fuel-gauge-rfc item carries. Walleye (msm8998) is not among the boards enabled, so a walleye node would be ours to add. Only a sashiko-bot review so far. A lane look is due: try (b4 shazam on the walleye fuel-gauge topic), adopt or not relevant. Also: Heidelberg PMI8998/PM660 haptics v9 (Kozlowski replied on bindings 2026-12-07, Derkach on the driver) - not walleye's DRV2624 haptics, noted only; Andersson applied a subset of the PMI8998 VBUS v3 series on 2026-12-07. No new replies on Baryshkov's msm8998 clocks or interconnect threads since the author's Tested-by of 2026-11-30; nothing new on tas2557, s6e3fa5, pm8916_wdt or ufs-qcom since 2026-12-04 except Grigore's generic UFS unipro v12 (not ours). sm7150 hits were generic SM7250 and IPA mails. Read through firecrawl since lore answers plain curl with 403. Sent and carried series have no lore message-ids recorded on their upstream items, so only the listed ones were followed.

Sources
: https://lore.kernel.org/all/20261209-qcom-ported-fuel-gauge-v1-0-44e9c345ec53@ixit.cz/

About
: google-walleye


<a id="system-health-and-osquery-2026-12-12"></a>
### system-health-and-osquery-2026-12-12

Brief
: Phones' health is well measured (lpoco-health, watch, keeper reports); the lab machine's is not. osquery fits the lab machine, not the phones: no musl build, and lpoco-health already reads them

Project
: linux-phone-oco/docs

Date
: 2026-12-12

Question
: How does linux-phone-oco know the health of the lab machine, the test phones and the runs on them, and which part should osquery (with osctrl, installed here) carry, building on one-research's decision 2026-12-07-osquery-is-the-first-reader?

Found
: WHAT WE HAVE. Phones: lpoco-health (lab-tools health/), a static musl Rust runner with shell checks in postmarketOS's test shape, run by a timer 120 s after every boot, one report /var/lib/lpoco-health/RUN.jsonl in the device base's test_results shape, switches with reasons, gaps kept apart from ill health; docs holds 58 tests rows and items health, health-on-phone, health-after-change (every change ends with the health report), health-watch-notifies-a-change (lpoco-lab watch publishes a regression or well-again), health-coverage-query. Reached by lpoco lab test|health|watch and lpoco mcp's health_* and kernel_try tools; kernel tries are one-shot by boot counting and fall back by themselves. Lab machine: lpoco host check (declared device nodes open, tools at their pins, the share), lpoco host follow (refuses while a keeper lease is held), user timers lpoco-host-clones/follow/releases, rhizoid-bump, idealkb/tad update-pins, plasma-health (heals plasmashell); patrol rounds (session logs, last 2026-11-19) and drift rounds (2026-12-03, 2026-12-04) are agent rounds whose findings land as session-log rows. NOT MEASURED (not known yet, practice 12): what is left running on the lab machine (practice 48) - measured 2026-12-12 with osqueryi as the lab user: 24 listening sockets of uid 1000, 17 transient run-* system units, 10 docker containers (the tad-viewer trial, which has its own stop timer), 140 agent worktrees; no tool counts these, patrol reports load nobody owns by hand (decision 2026-11-23-a-try-ends-by-itself); whether secrets stay mode 600 and ~/.claude settings and hooks stay as landed; disk and RAM-disk use over time; whether the lab user's own timers succeed. OSQUERY ON THE LAB MACHINE: osquery 5.23.1 (Arch), enrolled in osctrl as node grig; osqueryd's cgroup used 34.6 MB (peak 78 MB) and 4.0 s CPU over 7 h on 2026-12-12; osqueryi answers listening_ports in 0.36 s; listening_ports, processes, mounts, docker_containers, file and hash answer as the lab user (suid_bin and some mounts need root). It CANNOT see the lab user's systemd --user manager: systemd_units listed 459 system units and none of the user timers (lpoco-host-*, plasma-health) nor systemd-run --user tries. osctrl 0.7.1: on-demand queries through osctrl-cli --db reach a node only after about 2 minutes (jmpsec/osctrl#1304); scheduled queries are differential and land in osctrl's result logs; its alert rules match result_log, status_log and node_inactive; it refuses file_paths, events, yara and views in an environment's config (PR 1296 review), so file_events FIM is out and integrity is a scheduled file/hash snapshot; osctrl-mcp exists (tools run_query, get_query_results, search_nodes, list_osquery_tables, write tools) but osctrl-arch packages only tls, api, cli and the UI, and every API call needs a JWT from an admin login. OSQUERY ON THE PHONES: no Alpine package (edge, any repo); the only Alpine report upstream is a build failure (issue 4694, closed); Arch builds x86_64 only against about 45 system libraries (aws-sdk-cpp, rocksdb, boost, thrift); upstream's aarch64 builds are glibc; whether they run on postmarketOS through gcompat, and a phone node's RAM, CPU and battery cost, are not known yet; a node needs the network and a TLS enrollment to osctrl at boot, which early boot and a kernel try do not have. HOW OTHERS DO IT: LAVA gives a device a health (Good, Bad, Looping ...) and schedules health checks first, test jobs only on Idle devices in good health; its health checks began as boot tests. Fleet expresses host health as policies, osquery queries answered yes or no per host; osctrl's posture does the same with scheduled checks. Our lpoco-health with the keeper's report after each change is already the LAVA shape for phones; the lab machine has no such check, and an empty-or-not osquery select is the Fleet-policy shape for it. PRIVACY AND LIMITS: results are stored where they land (the useful-queries test stored 50 lines of shell history in osctrl's database); hashing a secret file would send a guessable hash of a low-entropy secret, so secrets get mode, owner and mtime only; osqueryd runs as root with an exposed TLS client and its own extensions socket; it sees no kernel internals during a boot try and nothing before it starts.

Sources
: lava-state-machine,lava-users-health-check-boot-tests,fleet-policies-yes-no,osctrl-posture-readme,osctrl-pr-1296-review,osquery-issue-4694-alpine,arch-osquery-pkgbuild,alpine-pkgs-osquery

About
: lab-host-health


<a id="packaging-the-distribution-way-2026-12-12"></a>
### packaging-the-distribution-way-2026-12-12

Brief
: Each family sets a package up with declarative files its manager applies; we fight that where devlab and lpoco host write files and enable services as root over ssh. osquery needs no package of ours

Project
: linux-phone-oco/docs

Date
: 2026-12-12

Question
: Should osquery be packaged for each distribution osfact knows, and does our own software set itself up the way each distribution does it, or by scripts and hand steps (the author's turn of 2026-12-12, after osctrl-arch showed Arch needs no setup scripts)?

Found
: THE FAMILIES osfact KNOWS (lab-tools osfact/distributions): alpine 3.24 (apk, OpenRC), archlinux rolling, debian trixie and fedora 45 (systemd). EACH ONE'S OWN WAY, WRITTEN ONCE. Arch: the package ships units in /usr/lib/systemd/system, users in sysusers.d, directories and modes in tmpfiles.d, config in /etc listed in backup= (kept as .pacnew on upgrade); pacman hooks apply them (20-systemd-sysusers, 21-systemd-tmpfiles, daemon-reload, 35-systemd-udev-reload); Arch uses no presets and does not enable services on install - the admin does; one-time setup is a conditional unit the admin starts (osctrl-arch's osctrl.target); a .install script is for messages and rare cases. Debian: debhelper generates the maintainer-script snippets - dh_installsystemd installs units and enables and starts them (--no-enable, --no-start), dh_installsysusers and dh_installtmpfiles apply sysusers.d and tmpfiles.d, files under /etc are conffiles; the package's own postinst stays minimal (osfact knows first_install = old-version-empty, Policy 6.5). Alpine and postmarketOS: abuild APKBUILD; an -openrc subpackage (default_openrc, install_if openrc) carries the init script so it comes only where OpenRC runs; users and groups by pre-install (addgroup -S, adduser -S), there being no sysusers on OpenRC; Alpine leaves enabling to the admin, while postmarketOS enables its base and UI services in the -openrc subpackage's post-install (postmarketos-base-openrc.post-install: rc-update add ...), and moved rc-update out of plain install scripts because they fail on a systemd install (pmaports#3045). Fedora: systemd presets through the %systemd_post scriptlets, sysusers in rpm. WHERE WE FIGHT IT TODAY (lab-tools at origin/main 7b414813). (1) lpoco lab suite put now (devlab/src/suite.rs): adds the apk key by a heredoc and the repository by echo, apk add lpoco-health, then lays the phone's own checks and /etc/lpoco-health/health.env over it from a tarball extracted as root, and runs systemctl daemon-reload and systemctl enable lpoco-health.timer; the code itself removes units in /etc/systemd/system because hand-put files hid the package's own. The package (packaging/alpine/APKBUILD, packaging/deb/lpoco-health.nfpm.yaml) ships only files: no enabling in an -openrc post-install, no conffile for health.env, no tmpfiles for /var/lib/lpoco-health. (2) lpoco lab provision now (devlab/src/provision.rs): apk add of a package list over ssh after flashing, Alpine only, beside osfact, which already composes the root's packages. (3) lpoco host prepare now: writes /etc/udev/rules.d/70-lpoco-CODENAME.rules, /etc/modules-load.d/lpoco.conf, a polkit rule and /etc/sudoers.d/lab-agent as root on the Arch lab machine; nothing owns those files and nothing removes them with the tools; Arch would take them as a package's files under /usr/lib (udev rules, modules-load.d, polkit rules.d) applied by its hooks. (4) lpoco layer (layer/src/lib.rs): nfpm packages whose post-install runs systemctl preset on systemd roots and rc-update add on OpenRC (the firmware service); osfact's composition already wires each service at image time (initsys::Wired: a link or a preset line), and on Arch a package enabling a service is against the family's way. KEPT ON PURPOSE: lpoco host follow installs the family's tools at lab.toml's pins from release assets with their hashes, only when no keeper lease is held - pacman -Syu knows no lease. osctrl-arch is the example that went right (sysusers.d, tmpfiles.d, backup=, units, osctrl.target of conditional units, no install script). OSQUERY PER FAMILY: Arch extra 5.23.1-2, x86_64 only, flagged out of date since 2026-10-21 (pacman_packages needs 5.24); upstream 5.24.1 ships .deb amd64/arm64, .rpm x86_64/aarch64 and tarballs, all glibc; Debian's archive has none; Arch Linux ARM has none for aarch64; Alpine has none, and the only Alpine report upstream is a build failure; Arch builds against about 45 system libraries. NOT KNOWN YET: whether upstream's aarch64 build runs on postmarketOS through gcompat; how postmarketOS's systemd edition enables a package's services (presets or post-install).

Sources
: arch-wiki-systemd-presets,apkbuild-5,pmaports-3045-openrc-subpackages,dh-installsystemd-trixie,osquery-release-5-24-1,arch-osquery-package,arch-osquery-pkgbuild,alpine-pkgs-osquery,osquery-issue-4694-alpine

About
: packages-set-up-the-distribution-way


<a id="switch-root-on-walleye-s-image-background-and-foreground"></a>
### switch-root-on-walleye-s-image-background-and-foreground

Brief
: walleye's image answers switch_root itself: in the foreground a root with no init ends 2 with its reason, in the background the same line ends 0 and says nothing

Project
: linux-phone-oco/lab-tools

Date
: 2026-12-13

Question
: How does switch_root on walleye's image fail at once, with what status and words, and does a line in the foreground still hand over?

Found
: No phone touched: google-walleye-lab's tools/walleye-enter-qemu (at 9eb1508f) on the lab host, 2026-12-13, boot.img 9cc8c10a with rootfs.img 8b06d486 as system_b, QEMU 11.1.2. In this image switch_root is the lab's own program (build/initramfs-osfact-display/walleye-switch-root): the telnet shell is not PID 1, so it checks the root and the command and asks PID 1 to hand over, or ends 2 with its reason. Three runs: (1) osfact 0.41.1's line 'setsid switch_root /mm /sbin/no-init > /dev/null 2>&1 &' (the packed plan with command = /sbin/no-init) ended 0 and said nothing, and the root's init never came; (2) 'switch_root /mm /sbin/no-init' in the foreground ended 2 with 'walleye-switch-root: /mm/sbin/no-init is not an executable of the root (/mm/sbin/no-init)'; (3) 'switch_root /mm /sbin/init' in the foreground, the plan as packed, ended 0 with 'walleye-switch-root: asked PID 1 to hand over to /mm /sbin/init', the console showed OpenRC 0.63.2 starting and the tool's 4 checks passed. The three telnet texts are kept in lab-tools, osfact/tests/fixtures/switch-root (SOURCES.md there), not in a research folder of docs. Not known yet: what busybox's own switch_root says in a shell that is not PID 1 on another image; what the phone itself says (a keeper's run). Seen in passing: walleye-enter-qemu judges 8 lines' statuses and not the hand-over line's, so run (2) said 'every line ends 0'.

About
: osfact-a-failing-switch-root-says-nothing


<a id="lore-2026-12-14-daily"></a>
### lore-2026-12-14-daily

Brief
: lore 12-09..12-14: wcd937x reset-GPIO cansleep fix (SM7150 WCD9375); IPA v2.x v3 (not 3.1); pd-mapper SM7125 v4; nothing on our items

Project
: linux-phone-oco/docs

Date
: 2026-12-14

Question
: What new on lore.kernel.org since 2026-12-09 touches our watch subjects?

Found
: Read through firecrawl (plain curl is 403). New: (1) Parsa Jafarihi 2026-12-13 [PATCH] ASoC: codecs: wcd937x: use gpiod_set_value_cansleep for the reset GPIO, reproduced on SM7150 WCD9375 (Redmi Note 10 Pro): the codec driver of our surya-wcd9375-wireup; a Tested-by from surya may be worth it. (2) Nickolay IPA v2.x (MSM8953/8996/SDM630) v3 2026-12-13: not IPA v3.1, msm8998 still has nobody. (3) Erikas pd-mapper SM7125 v4 2026-12-11: sibling of SM7150, bears on pd-mapper-order-finding. (4) DSI controller runtime reparenting v13 (Yong Zhang, 2026-12-14) touches drm/msm dsi: watch for walleye display. Fuel gauge v1 and PMI8998 haptics v9 unchanged since the 12-09 record. No reply on any series of ours (none sent). No try proposed. Seen only, nothing tested.

About
: audio-mic


<a id="lore-2026-12-17-daily"></a>
### lore-2026-12-17-daily

Brief
: lore 12-14..12-17: msm8998 interconnect v2 (6 patches); Gen3 fuel gauge 10 patches with pmi8998 node; wcd937x fixes; nothing on our sent items

Project
: linux-phone-oco/docs

Date
: 2026-12-17

Question
: What new on lore.kernel.org touches our watched subjects since 2026-12-14?

Found
: New: (1) MSM8998 interconnect v2 (NoC binding, provider, dts nodes, consumer paths; walleye: UFS/MDSS bandwidth), Sashiko bot review 2026-12-17 flags missing interconnects on BLSP QUP DMA, Venus bw tables, CPU-DDR voter: a try candidate for walleye, lane walleye. (2) Qualcomm Gen3 fuel gauge, 10 patches incl. pmi8998 fuel gauge dts node (successor of the RFC our walleye-fuel-gauge-rfc carries), Konrad Dybcio replied 12-15, David Heidelberg 12-16: lane walleye to look. (3) PMI8998 haptics v9 10 patches (Heidelberg, 12-16): pmi8998 haptics, not drv2624. (4) wcd937x: reset-GPIO cansleep fix applied by Mark Brown 12-15 and in ASoC v7.5 pull 12-16; per-channel SoundWire port switch fix v2 (Timo Koenneke, 12-16, Sashiko flagged a Medium); surya's WCD9375 lane to look. No reply on any item of ours; none of our series is sent. Read through the firecrawl scraper (plain curl gets 403). GitHub outside own orgs: nothing updated since 12-14 (kmscon#650 last 12-03).

About
: audio-mic


<a id="lore-2026-12-19-daily"></a>
### lore-2026-12-19-daily

Brief
: lore 12-17..12-19: msm8998 icc v2 carries our Tested-by (4 of 6 patches); CPR3/CPRh v16 70 patches; nothing on our sent items

Project
: linux-phone-oco/docs

Date
: 2026-12-19

Question
: What new on lore.kernel.org touches our watched subjects since 2026-12-17, and is our Tested-by carried?

Found
: Read through firecrawl (plain curl gets 403). (1) Our own tag: MSM8998 interconnect v2 (Baryshkov, 2026-12-17, 6 patches) carries the author's Tested-by (Pixel 2 walleye) on 1/6 binding, 4/6 provider, 5/6 dts nodes, 6/6 dts paths (read in the replies' quotes; 2/6 and 3/6 not seen). Krzysztof Kozlowski replied on 1/6: drop the tag, not applicable to a binding. Konrad Dybcio replied on 4/6 (LLM grumpiness on regmap_config.max_register) and 6/6; Sashiko bot reviewed 1,4,5,6. Good news, no action; walleye lane to look (try, as proposed 12-17). (2) New: Baryshkov Qualcomm CPR3/CPR4/CPRh v16, 70 patches (MSM8996, MSM8998, SDM630/660), 2026-12-18, incl. msm8998 CPRh, SAWs, cpufreq_hw, GFX CPR dts; Sashiko review flags High issues on patches 3, 5, 14: walleye lane to look (CPU/GPU voltage scaling; large, not a try yet). (3) SM7250 dispcc v3 (Ishu Brar), sibling of sm7150-dispcc; Sashiko flags 6 issues. (4) pd-mapper: Nord CDSP domains, Camano, Seca are other SoCs, but the instance-id debate bears on pd-mapper-order-finding. (5) wcd937x per-channel SoundWire port fix v2 (Timo Koenneke): unchanged since 12-17. (6) drm/msm/mdss reset all block resets v8 (Qianhui Xu, 12-18): bears on walleye-mdss-reset, walleye lane to look. (7) Gen3 fuel gauge and PMI8998 haptics v9: only Heidelberg replies 12-16. No reply on any item of ours; none sent. No try proposed. GitHub: gh with the env GH_TOKEN fails 401, the keyring login works; nothing updated outside his orgs since 12-14 (kmscon#650 last 12-03; osctrl and lem are arch-packaging-watch's). Seen only, nothing tested.

About
: audio-mic


<a id="remark-lab-tools-host-main-is-an-amalgam"></a>
### remark-lab-tools-host-main-is-an-amalgam

Brief
: host/src/main.rs (2924 lines) is five layers in one file: plan/prepare/check, a GitHub+curl client, the whole follow machine (~900 lines), timer units

Project
: linux-phone-oco/lab-tools

Date
: 2026-12-20

Question
: Where is lab-tools out of alignment with the software canon (every-layer-is-a-top first), and what refactor answers it?

Found
: where: host/src/main.rs 553-1290 plan/prepare/check/revoke, 1363-1713 http+gh client, 1714-2630 follow state machine (journal, leases, step-back, land_pin), 2631-2910 timer units; one test in the file; follow() 1728-1890 decides, does and judges inline. principle: every-layer-is-a-top, screaming-architecture, top-layers-decide-which-not-how, story-grammar. refactor: main.rs keeps the dispatcher; one module per verb named for it (plan, prepare, check, follow grows follow.rs, release_fetch, timers), each one run(&State, now) on top; code moved unchanged with its tests. pin first: tests/plan.rs, follow.rs, follow_tools.rs, clones.rs, releases.rs, release_*.rs, tool_timers.rs (run the binary) plus a golden of plan stdout. public surface: no. size: L.

About
: our-tools-refactor-to-the-canon


<a id="remark-lab-tools-osfact-install-is-a-cycle"></a>
### remark-lab-tools-osfact-install-is-a-cycle

Brief
: osfact/src/install.rs (1514 lines) holds types, parse, a 13-method Device trait, the runner and renderers, and is a cycle with slot, slot_start, lease, log, device

Project
: linux-phone-oco/lab-tools

Date
: 2026-12-20

Question
: Where is lab-tools out of alignment with the software canon (every-layer-is-a-top first), and what refactor answers it?

Found
: where: install.rs 25-358 declaration types, 359-690 parse, 806-850 Device trait (8 of 13 methods defaulted to 'runs no host commands'), 860-1270 runner, 1270-1500 line renderers; install uses slot/slot_start/rootfs while slot/slot_start use install, and lease/log/device import install::{Device, Shell, WayBack, path}: a layer below reaches up. principle: every-layer-is-a-top, stratified-design, interface segregation (solid). refactor: install/ folder: plan (types, read), device (trait, Live), run, slot, lease, types on top and run below; split Device into base / host-command / root-connection traits so defaults stop faking support. pin first: tests/install_*.rs (dry_run, run, live, slot_steps, slot_start, binds, lease) and a golden of osfact install --dry-run for walleye. public surface: module paths (osfact::install::* used in 41 places) - keep re-exports one release. size: L.

About
: our-tools-refactor-to-the-canon


<a id="remark-lab-tools-devlab-command-tree-typed-three-times"></a>
### remark-lab-tools-devlab-command-tree-typed-three-times

Brief
: every lpoco-lab command is declared three times (argenv tree in cli.rs, Cmd enums in main.rs, a 280-line parse match ending in unreachable!)

Project
: linux-phone-oco/lab-tools

Date
: 2026-12-20

Question
: Where is lab-tools out of alignment with the software canon (every-layer-is-a-top first), and what refactor answers it?

Found
: where: devlab/src/cli.rs 14-120 tokens, 486-727 TREE of Nodes; devlab/src/main.rs 47-182 Cmd enums, 193-474 parse() whose last arm is unreachable!(cli::TREE has .. but parse() does not): a missed arm is a runtime crash, not a compile error; positional now has three keys (NOW, ACTION_NOW, KERNEL_NOW). principle: dry, illegal-states-unrepresentable, declared-invocation-surface, every-layer-is-a-top. refactor: one table row per command = tokens, args, flags and its Cmd constructor, so a missing mapping fails to compile; one now key with per-command help. pin first: tests/help.rs, one_program.rs, manifest_check.rs, exit-2 usage output for each error branch. public surface: no if words and --help stay byte-identical. size: L. May be a gap in argenv (a subcommand tree mapped to an enum) - ask argenv's owner before building around it.

About
: our-tools-refactor-to-the-canon


<a id="remark-lab-tools-attended-lib-is-the-whole-runner"></a>
### remark-lab-tools-attended-lib-is-the-whole-runner

Brief
: attended/src/lib.rs (1544 lines) is CLI parse, a process-global runner, way-back scheduler, reboot-window policy and devlab client in one

Project
: linux-phone-oco/lab-tools

Date
: 2026-12-20

Question
: Where is lab-tools out of alignment with the software canon (every-layer-is-a-top first), and what refactor answers it?

Found
: where: attended/src/lib.rs 114-200 Step, 203-266 Config/State, 386-495 procedure() (argenv parse, manifest find, log open, signal handler, Config in ~110 lines), 499-666 run_step (167 lines: --from, --until, dry-run, export, hold, panic catch), 670-721 deadlines, 725-831 reboot window, 834-1043 groups and way-backs, 1046-1139 entry verbs, 1193-1390 Phone and call_devlab. principle: every-layer-is-a-top, stratified-design, top-layers-decide-which-not-how. refactor: sibling modules named for purpose: run, way_back, window, bounds, phone, entry; prelude and pub use kept so nothing outside moves. pin first: tests/attended.rs, ask_in_window.rs, groups.rs and exit codes 0/1/2/3, plus a stdout and log-line golden of one run. public surface: no. size: L.

About
: our-tools-refactor-to-the-canon


<a id="remark-lab-tools-host-lib-is-a-catch-all"></a>
### remark-lab-tools-host-lib-is-a-catch-all

Brief
: host/src/lib.rs (1918 lines, 68 pub items) holds eight unrelated jobs: declaration, udev, link managers, file diff, tool plan, gadget logs, watchers, timers

Project
: linux-phone-oco/lab-tools

Date
: 2026-12-20

Question
: Where is lab-tools out of alignment with the software canon (every-layer-is-a-top first), and what refactor answers it?

Found
: where: host/src/lib.rs 36-480 Lab/Device/ToolPin/validate_lab, 510-625 udev text and NetworkManager/networkd, 637-780 FileChange and diff, 818-1145 ToolPlan/Step/family_plan, 1486-1740 gadget log parse, 1599-1690 watcher units, 1742-1838 release-asset steps and timer validation, primary_group (/etc/group); seven cfg(test) modules interleaved with code. principle: every-layer-is-a-top, screaming-architecture, stratified-design. refactor: purpose-named modules re-exported from lib.rs (declaration, udev, links, files, tools, watchers, gadgets), each test module at the end of its file, no pub path renamed. pin first: cargo test -p lpoco-host and callers compiling (devlab/src/health.rs, tests/plan.rs, release_asset.rs, phone_pieces.rs). public surface: no (re-exports). size: M.

About
: our-tools-refactor-to-the-canon


<a id="remark-lab-tools-devlab-main-holds-the-how"></a>
### remark-lab-tools-devlab-main-holds-the-how

Brief
: lpoco-lab's main.rs is 300 lines of how (lock policy, seven now-gates, the try-kernel flow), and mcp.rs types the same holds and flows again

Project
: linux-phone-oco/lab-tools

Date
: 2026-12-20

Question
: Where is lab-tools out of alignment with the software canon (every-layer-is-a-top first), and what refactor answers it?

Found
: where: devlab/src/main.rs 475-768: which-commands-hold-the-lock 513-530, if now != now bail seven times (559, 565, 614, 627, 669, 675, 681), after_change then exit(1) three times, try-a-kernel 706-723; devlab/src/mcp.rs 140-315 repeats holds (145, 164, 269, 286, 309) and try_and_report+after_change (297-300): two top doors compose how. principle: top-layers-decide-which-not-how, every-layer-is-a-top, dry. refactor: an operations module (try_kernel, reboot, set_suite) that takes the hold and runs the follow-up; CLI and MCP only choose which; confirm_now(now, usage). pin first: golden stdout of kernel try and phone reboot against tests/transport.rs's fake, exit codes, a held lock makes the second wait. public surface: no. size: M.

About
: our-tools-refactor-to-the-canon


<a id="remark-lab-tools-osfact-flat-pub-modules"></a>
### remark-lab-tools-osfact-flat-pub-modules

Brief
: osfact's lib.rs is 39 flat pub mods with overlapping names (compose/composition/declaration, init/initsys, tree/root_tree); 11 are used outside

Project
: linux-phone-oco/lab-tools

Date
: 2026-12-20

Question
: Where is lab-tools out of alignment with the software canon (every-layer-is-a-top first), and what refactor answers it?

Found
: where: osfact/src/lib.rs; lib doc says 'built so far: verify, pack, boot, install, rootfs' and omits compose, slot, nfpm, schema; only declaration, boot, distro, nfpm, previous_form, layer, initsys, part, mechanism, lease, android_bootimg are reached from other crates. principle: every-layer-is-a-top, screaming-architecture, kiss. refactor: folders that name the layer - declaration/ (declaration, layer, previous_form, part, tree), image/ (compose, composition, pack, nfpm, ramdisk, verify), root/ (rootfs, pkgformat, apk, deb, namespace, root_tree, after_scripts, root_links), boot/ (boot, android_bootimg, avb, fdt), install/; the rest pub(crate); lib doc from the real list. pin first: cargo test -p osfact, cargo doc of paths used by bringup, devlab, layer, manifest. public surface: yes, module paths for other crates - re-exports for one release. size: L. Depends on remark-lab-tools-osfact-install-is-a-cycle.

About
: our-tools-refactor-to-the-canon


<a id="remark-lab-tools-manifest-lib-tables-and-a-renderer"></a>
### remark-lab-tools-manifest-lib-tables-and-a-renderer

Brief
: lpoco-manifest's lib.rs holds fifteen tables in one file, half split out and half not, and renders the phone's health.env shell lines from a types crate

Project
: linux-phone-oco/lab-tools

Date
: 2026-12-20

Question
: Where is lab-tools out of alignment with the software canon (every-layer-is-a-top first), and what refactor answers it?

Found
: where: manifest/src/lib.rs 239-350 Kernels, 442-548 Flash/Provision/Install, 556-623 Health, 701-776 Connection, 778-863 Hear, 870-916 UserConfig; images.rs, kernel_build.rs, static_build.rs already split; Health::env 627-663 and Hear::env 841-847 write KEY='v' lines. principle: every-layer-is-a-top, stratified-design, functional-core-imperative-shell, screaming-architecture. refactor: one module per table named for it (kernels, connection, health, hear, flash, user_config), re-exported from lib.rs; env rendering moves to its one consumer (see remark-lab-tools-manifest-health-env-three-owners). pin first: device.schema.json (a test holds schema to types) and manifest/tests/*. public surface: no (re-exports; schema unchanged). size: M.

About
: our-tools-refactor-to-the-canon


<a id="remark-lab-tools-devlab-lower-layers-reach-up-to-cli-env"></a>
### remark-lab-tools-devlab-lower-layers-reach-up-to-cli-env

Brief
: devlab's device, guard, hear, phone and watch reach up to crate::cli::env(), a OnceLock that differs under cfg(test); HOME unset falls back to '.'

Project
: linux-phone-oco/lab-tools

Date
: 2026-12-20

Question
: Where is lab-tools out of alignment with the software canon (every-layer-is-a-top first), and what refactor answers it?

Found
: where: device.rs 263-273, guard.rs 41, hear.rs 34-37, phone.rs 608, watch.rs 62 call crate::cli::env(); cli.rs 464-484 OnceLock seeded from the live environment in test builds; device::home() falls back to '.'; guard.rs retypes .local/state/devlab that device.rs owns. principle: every-layer-is-a-top (nothing reaching past it), dry, fail-fast. refactor: resolve EnvIn once in main into a Lab { home, state_root, mic, notify, phone_pass } passed down; state_root() the only owner of the state path; unset HOME a named error. pin first: tests/env_read_once.rs. public surface: no. size: M.

About
: our-tools-refactor-to-the-canon


<a id="remark-lab-tools-host-one-fact-typed-many-times"></a>
### remark-lab-tools-host-one-fact-typed-many-times

Brief
: lpoco-host types its own places in 15+ format! strings; durable follow state sits in ~/.cache; FAMILY retyped in a test; the lpoco-lab watcher unit runs devlab

Project
: linux-phone-oco/lab-tools

Date
: 2026-12-20

Question
: Where is lab-tools out of alignment with the software canon (every-layer-is-a-top first), and what refactor answers it?

Found
: where: host/src/main.rs 346, 414, 1563, 1652, 1842, 2072, 2084, 2119, 2174, 2214, 2346, 2386, 2511, 2591, 2831; lib.rs 947, 1056; lock.rs 12: three roots ~/.cache/lpoco-host (holds ok, tried, journal), ~/.local/state/lpoco-host, ~/.local/share/lpoco-host; ~/.local/bin/lpoco-host typed 5+ times; repo URL typed as FAMILY_URL and as an api.github.com literal (main.rs 120); ~/Projects/linux-phone-oco in DEFAULT_DEVICES and watch_instances; FAMILY retyped in tests/release_asset.rs:11 (the test checks its own copy); watcher unit runs devlab while WATCH_TOOL says lpoco-lab. principle: dry, derive-dont-verify, names-are-the-persons-words, every-limit-has-an-owner. refactor: a Places value built once from home (cache, state, share, installed_binary); durable state under state/ with a one-release read of the old place; releases_url derived from FAMILY_URL; the test reads FAMILY from the library. pin first: tests asserting paths in plan and follow output, prepare reading the old journal. public surface: partly (file locations on installed hosts). size: M.

About
: our-tools-refactor-to-the-canon


<a id="remark-lab-tools-attended-steps-hold-the-boot-policy"></a>
### remark-lab-tools-attended-steps-hold-the-boot-policy

Brief
: attended/src/steps.rs promises small device-agnostic steps but holds ~450 lines of how a phone boots (gates, sha256 loop, bootloader helper push), devlab's job

Project
: linux-phone-oco/lab-tools

Date
: 2026-12-20

Question
: Where is lab-tools out of alignment with the software canon (every-layer-is-a-top first), and what refactor answers it?

Found
: where: attended/src/steps.rs 245-696 (boot_once, FromMemory, ToBootloader, into_fastboot, run_gates, check_checksum, back_to_known_good) against the generic steps 16-206; attended reaches into m.kernels, m.images, m.boot to rebuild it; doc list (1-5) names half the surface; trouble_lines and runs_kernel pub but used only here. principle: every-layer-is-a-top, top-layers-decide-which-not-how, screaming-architecture. refactor: the step says devlab kernel boot-from-memory NAME; gates, checksum, helper and into-fastboot move to a devlab command or a bringup verb; until then steps/boot.rs and pub(crate). pin first: tests/attended.rs dry-run output for a fastboot device, a check_checksum test. public surface: yes (steps' pub fns; boot_once stays); walleye's procedures call these steps. size: L.

About
: our-tools-refactor-to-the-canon


<a id="remark-lab-tools-manifest-newtypes"></a>
### remark-lab-tools-manifest-newtypes

Brief
: sha256, usb id and kernel name rules are checked after parse in lpoco-manifest and retyped in attended, host, devlab; values travel as plain String

Project
: linux-phone-oco/lab-tools

Date
: 2026-12-20

Question
: Where is lab-tools out of alignment with the software canon (every-layer-is-a-top first), and what refactor answers it?

Found
: where: manifest images.rs 90-92 is_sha256, kernel_build.rs 52-55 and static_build.rs 44-48 hex (and two word() differing by '/'), lib.rs 118-134 usb id, 274-278 is_kernel_name; retyped in attended install.rs 76-83, steps.rs 207-215 and 515-540, host lib.rs 1391 and main.rs 1513, devlab kernel.rs 62-68 (valid_name, two extra refusals). principle: parse-dont-validate, newtypes, illegal-states-unrepresentable. refactor: Sha256, UsbId, KernelName with Deserialize that refuses at parse and JsonSchema with the pattern; downstream checks dropped. pin first: refusal messages and schema output (adding a pattern changes the schema - owner's call). public surface: yes - field types of a crate the device repos pin: a major bump through rhizoid. size: L.

About
: our-tools-refactor-to-the-canon


<a id="remark-lab-tools-osfact-main-holds-the-check-verb"></a>
### remark-lab-tools-osfact-main-holds-the-check-verb

Brief
: osfact's main.rs holds ~160 lines of check policy not asked of the library, reads the serial env var by a name from data outside argenv, types the command list three times

Project
: linux-phone-oco/lab-tools

Date
: 2026-12-20

Question
: Where is lab-tools out of alignment with the software canon (every-layer-is-a-top first), and what refactor answers it?

Found
: where: osfact/src/main.rs 135-300 (check, parts_tree, not_in_index, distribution_named - which swallows a read error with .ok()?), 334-356 install() reads std::env::var(&i.serial_env); the command list typed in help, the needs-a-command error (omits tree) and cli.rs. principle: top-layers-decide-which-not-how, declared-invocation-surface, parse-dont-validate. refactor: relations::check_files(CheckRequest), main builds the request and prints; the serial an argenv input; both lists from Command::TOKENS. pin first: tests/declaration_check.rs, relations.rs, install_run.rs and golden osfact check outputs (good and refused). public surface: no. size: M. osfact is claimed by orchestration's builder now (osfact-packs-a-start-left-to-itself).

About
: our-tools-refactor-to-the-canon


<a id="remark-lab-tools-layer-lib-mixes-packaging-check-export"></a>
### remark-lab-tools-layer-lib-mixes-packaging-check-export

Brief
: lpoco-layer's lib.rs is nfpm package composition, layer validation (also in osfact::layer), stale-file listing and a Makefile generator in one file

Project
: linux-phone-oco/lab-tools

Date
: 2026-12-20

Question
: Where is lab-tools out of alignment with the software canon (every-layer-is-a-top first), and what refactor answers it?

Found
: where: layer/src/lib.rs 126-253 packages (droid-juicer literal 170, preset path and systemctl preset script 205-214, unit suffix list 197), 279-365 check/check_table (duplicates osfact/src/layer.rs 262-299), 369-393 stale, 427-502 export_tree, 509-546 add_boot_trigger. principle: every-layer-is-a-top, stratified-design, functional-core-imperative-shell, dry. refactor: modules packages, check, export, stale, pure where they can be; file writes stay in main; the validations osfact holds go to osfact. pin first: tests/pack.rs, export.rs, packages_in_containers.rs golden per format. public surface: no. size: M.

About
: our-tools-refactor-to-the-canon


<a id="remark-lab-tools-manifest-health-env-three-owners"></a>
### remark-lab-tools-manifest-health-env-three-owners

Brief
: the phone's health.env has three producers in two crates (Health::env, Hear::env, devlab pieces_env); its names and the 250 default are retyped in shell checks

Project
: linux-phone-oco/lab-tools

Date
: 2026-12-20

Question
: Where is lab-tools out of alignment with the software canon (every-layer-is-a-top first), and what refactor answers it?

Found
: where: manifest lib.rs 627-663, 841-847; devlab/src/device.rs 112-145 pieces_env, joined at devlab/src/suite.rs 331-338; SUSPEND_IRQ_MAX, DATA_BUDGET_MB, ... typed in health/suite/checks/*.sh and health/tests/*.rs; 250 in lib.rs 645 and 10-mobile-data.sh. principle: dry, derive-dont-verify. refactor: one HealthEnv value from Manifest + the check list, render() once in suite.rs; the names one const list a test holds against the suite scripts. pin first: golden health.env for surya and walleye. public surface: yes (Health::env, Hear::env pub; manifest pinned by device repos). size: M.

About
: our-tools-refactor-to-the-canon


<a id="remark-lab-tools-devlab-kernel-entries-as-shell-strings"></a>
### remark-lab-tools-devlab-kernel-entries-as-shell-strings

Brief
: devlab/src/kernel.rs models systemd-boot entries (names, sort keys, release mark, bless) only in four format! shell scripts using sed/grep/ls on the phone

Project
: linux-phone-oco/lab-tools

Date
: 2026-12-20

Question
: Where is lab-tools out of alignment with the software canon (every-layer-is-a-top first), and what refactor answers it?

Found
: where: devlab/src/kernel.rs 17-70 initramfs hook, 105-109 entry, 136-259 install, 388-488 keep/unkeep/remove/try_once scripts; valid_name 62-68 duplicates is_kernel_name; tempdir devlab-kernel-PID removed only on install's result path, with_cmdline (351) makes one and never removes it. principle: every-layer-is-a-top, functional-core-imperative-shell, practice 21, every-limit-has-an-owner. refactor: a Rust Entry (parse/render .conf, sort keys as constants), phone-side scripts write only what Rust computed; temp dirs owned by a guard; valid_name through KernelName. pin first: existing tests 770-950 and an entry() golden. public surface: no (the entry format on the phone stays). size: L.

About
: our-tools-refactor-to-the-canon


<a id="remark-lab-tools-devlab-phone-three-transports"></a>
### remark-lab-tools-devlab-phone-three-transports

Brief
: devlab/src/phone.rs is 'reaching the phone over SSH' but holds ssh, a hand telnet client with IAC parsing and adb; ssh's how/prefix leak to every caller

Project
: linux-phone-oco/lab-tools

Date
: 2026-12-20

Question
: Where is lab-tools out of alignment with the software canon (every-layer-is-a-top first), and what refactor answers it?

Found
: where: devlab/src/phone.rs 24-95 ssh, 366-495 telnet, 514-560 adb, 569-623 password/key; Phone::run(script, how, prefix) 184. principle: every-layer-is-a-top, screaming-architecture, stratified-design. refactor: transport/ with ssh.rs, telnet.rs, adb.rs behind one Reach::run(script, as_root); Phone keeps the hazard check and the root choice. pin first: tests/transport.rs and the in-file unit tests. public surface: no. size: M.

About
: our-tools-refactor-to-the-canon


<a id="remark-lab-tools-attended-log-format-typed-twice"></a>
### remark-lab-tools-attended-log-format-typed-twice

Brief
: lpoco-attended's log line grammar is written by format! in lib.rs and re-parsed by rsplit_once in export.rs; one end can drift silently

Project
: linux-phone-oco/lab-tools

Date
: 2026-12-20

Question
: Where is lab-tools out of alignment with the software canon (every-layer-is-a-top first), and what refactor answers it?

Found
: where: attended/src/lib.rs 321-329 note, 597-610 dry line, 1280-1284 script line; parsed by bin/lpoco-attended/export.rs 25-66, 69-90 (a path with ': ' handled by a comment-level workaround, 33). principle: dry, derive-dont-verify, parse-dont-validate, text-is-a-rendering. refactor: a LogLine enum with Display and FromStr in a log module used by both ends. pin first: a golden log from tests/export.rs, round-trips for a path with ': ' and a script with backslashes and newlines. public surface: yes (the log file format device repos may keep). size: M.

About
: our-tools-refactor-to-the-canon


<a id="remark-lab-tools-osfact-pack-two-plan-routes"></a>
### remark-lab-tools-osfact-pack-two-plan-routes

Brief
: osfact pack builds install.toml and install-steps.toml by two mirrored builder pairs, and prints from library code by two say copies

Project
: linux-phone-oco/lab-tools

Date
: 2026-12-20

Question
: Where is lab-tools out of alignment with the software canon (every-layer-is-a-top first), and what refactor answers it?

Found
: where: osfact/src/pack.rs 255-560 plan_text/plan_text_for_image against steps_plan_text/steps_plan_text_for_image; install's read side splits the same way (step vs slot_step); say at pack.rs:595 and rootfs.rs:712 println! while install::run takes a say callback. principle: practice 32 (one route), functional-core-imperative-shell, dry. refactor: plan-building a pure function returning a Plan serialized once; one Say sink passed in. pin first: tests/pack_walleye.rs, install_slot_steps.rs, golden of both plan texts. public surface: no for formats. size: M. osfact claimed now.

About
: our-tools-refactor-to-the-canon


<a id="remark-lab-tools-host-release-client-has-no-home"></a>
### remark-lab-tools-host-release-client-has-no-home

Brief
: lpoco-host's GitHub/curl client lives in the CLI file; run_curl writes the bearer header twice; asset temp files are removed by let _ = and leak on a kill

Project
: linux-phone-oco/lab-tools

Date
: 2026-12-20

Question
: Where is lab-tools out of alignment with the software canon (every-layer-is-a-top first), and what refactor answers it?

Found
: where: host/src/main.rs 1363-1713 (fetch, fetch_with, gh_token, wait_or_kill, run_curl, hex_sha256, named_hash, install_release*), newest_release/newest_by_git 2213-2280; .cache/lpoco-host/asset-PID and unit-*-PID. principle: every-layer-is-a-top, functional-core-imperative-shell, fail-fast, every-limit-has-an-owner. refactor: release.rs with newest release / fetch asset / install archive; its work folder from Places with one Drop owner; the duplicate header write removed. pin first: tests/release_archive.rs, release_asset.rs, release_tool.rs, releases.rs and a test that curl's stdin config holds one header. public surface: no. size: M.

About
: our-tools-refactor-to-the-canon


<a id="remark-lab-tools-devlab-device-mirrors-manifest"></a>
### remark-lab-tools-devlab-device-mirrors-manifest

Brief
: devlab's Device copies thirteen Manifest fields one by one, re-checks ssh addresses the manifest could own, and writes inside a load step

Project
: linux-phone-oco/lab-tools

Date
: 2026-12-20

Question
: Where is lab-tools out of alignment with the software canon (every-layer-is-a-top first), and what refactor answers it?

Found
: where: devlab/src/device.rs 13-37, 147-177 Device::parse (153-161 address check), 237-249 remember_addresses called from main's load (509-510), Device::check parses twice (215, 221). principle: dry, functional-core-imperative-shell. refactor: Device holds a Manifest and its path with accessors; the address rule moves to Connection::validate; remember_addresses called by the command that needs it. pin first: tests/manifest_check.rs and device tests 290-480. public surface: no for devlab; an additive refusal in manifest. size: M.

About
: our-tools-refactor-to-the-canon


<a id="remark-lab-tools-manifest-no-read-owner"></a>
### remark-lab-tools-manifest-no-read-owner

Brief
: lpoco-manifest offers parse(&str) only, so ten callers retype read_to_string, error wrapping and find-device.toml-upward, each with its own wording

Project
: linux-phone-oco/lab-tools

Date
: 2026-12-20

Question
: Where is lab-tools out of alignment with the software canon (every-layer-is-a-top first), and what refactor answers it?

Found
: where: devlab/src/device.rs 148, 221; bringup/src/main.rs 512; bringup/src/kernel.rs 275; host/src/lib.rs 415; layer/src/main.rs 57, 142; attended/src/device.rs 22; attended/src/bin/lpoco-attended/repo.rs 35; manifest lib.rs 956-968 has only boot_of and read_boot. principle: dry, every-layer-is-a-top. refactor: Manifest::read(path) and Manifest::find(start), additive; callers adopt it one by one. pin first: each caller's current error strings. public surface: yes, additive. size: S. A cheap first refactor.

About
: our-tools-refactor-to-the-canon


<a id="remark-lab-tools-host-swallowed-errors"></a>
### remark-lab-tools-host-swallowed-errors

Brief
: lpoco-host swallows 31 let _ =, 31 .ok(), 13 unwrap_or_default in main.rs; some hide decisions that feed the success stamp (revoke, keep_success)

Project
: linux-phone-oco/lab-tools

Date
: 2026-12-20

Question
: Where is lab-tools out of alignment with the software canon (every-layer-is-a-top first), and what refactor answers it?

Found
: where: host/src/main.rs, follow.rs (8, 8, 4): record_proved_share_files, keep_success, restart_watchers swallow write failures; read_file and fs::read_to_string(&dst).ok() turn unreadable into Seen::Absent; unwrap_or_default on a failed sudo -n -l makes revoke read 'not listed'. principle: fail-fast, illegal-states-unrepresentable, practice 12 (not measured is not missing). refactor: sort each into cleanup (annotated), unmeasured (NotMeasured) or must-fail, revoke and keep_success first. pin first: a test per case with a read-only folder in the stub-PATH harness. public surface: no. size: M.

About
: our-tools-refactor-to-the-canon


<a id="remark-lab-tools-osfact-helpers-in-the-wrong-layer"></a>
### remark-lab-tools-osfact-helpers-in-the-wrong-layer

Brief
: osfact's install, slot and slot_start reach into rootfs for sha256, and lease/device/slot_start into install for path(): helpers with no layer of their own

Project
: linux-phone-oco/lab-tools

Date
: 2026-12-20

Question
: Where is lab-tools out of alignment with the software canon (every-layer-is-a-top first), and what refactor answers it?

Found
: where: rootfs::sha256 (rootfs.rs:720) called from install.rs:1226, slot.rs:963, slot_start.rs:357; second digest in slot.rs:1067, hex in android_bootimg.rs:224; install::path pub(crate) called from lease.rs, device.rs, slot_start.rs. principle: every-layer-is-a-top, dry, demeter. refactor: a digest module and a words module (path, word, command_line, shell_line) below install, rootfs and slot. pin first: install_run.rs, install_live.rs, file_paths.rs. public surface: no. size: S.

About
: our-tools-refactor-to-the-canon


<a id="remark-lab-tools-host-timer-units-three-copies"></a>
### remark-lab-tools-host-timer-units-three-copies

Brief
: lpoco-host's timer_text and service_text exist in three near-identical copies (follow, clones, releases); clones and releases reach into follow for helpers

Project
: linux-phone-oco/lab-tools

Date
: 2026-12-20

Question
: Where is lab-tools out of alignment with the software canon (every-layer-is-a-top first), and what refactor answers it?

Found
: where: host/src/follow.rs 210-222, clones.rs 26-36, releases.rs 13-24, main.rs 2631-2700 and tool_timer_units 2799; valid() duplicated in clones and releases; crate::follow::unit_quoted and valid_every used by siblings. principle: dry (third use), every-layer-is-a-top. refactor: one timer::Unit { name, description, boot, every, timeout, exec } with text(); unit_quoted, valid_every and window parsing move to timer.rs. pin first: byte-for-byte golden unit texts for the three units. public surface: no. size: S. host is not named as claimed; a candidate first refactor.

About
: our-tools-refactor-to-the-canon


<a id="remark-lab-tools-osfact-step-rendered-twice"></a>
### remark-lab-tools-osfact-step-rendered-twice

Brief
: osfact renders each device step's shell twice, once for the plan listing and once in the runner, so they can drift; shell logic built as Rust strings

Project
: linux-phone-oco/lab-tools

Date
: 2026-12-20

Question
: Where is lab-tools out of alignment with the software canon (every-layer-is-a-top first), and what refactor answers it?

Found
: where: slot.rs 490-514 write_script/read_back_script; install::switch_root_line, Started::said, EnterLines (1271-1400); slot_start.rs; slot::said and install::commands vs Run::step and Started::run. principle: practice 21, derive-dont-verify, test-at-the-seams. refactor: each step a value that renders its device lines once, consumed by both listing and runner. pin first: golden dry-run listings for slot and enter, sh -n on every generated line. public surface: no (dry-run text identical). size: M.

About
: our-tools-refactor-to-the-canon


<a id="remark-lab-tools-host-share-helper-is-shell-logic"></a>
### remark-lab-tools-host-share-helper-is-shell-logic

Brief
: lpoco-host installs a ~50-line branching root shell helper (nft, ufw, sysctl) from a Rust string; no test runs it

Project
: linux-phone-oco/lab-tools

Date
: 2026-12-20

Question
: Where is lab-tools out of alignment with the software canon (every-layer-is-a-top first), and what refactor answers it?

Found
: where: host/src/share.rs 58-110 helper_text, installed as /usr/local/libexec/lpoco-share; only unit and polkit text are asserted. principle: practice 21, test-at-the-seams. refactor: short term a test running it under sh -n and a stub PATH (as osfact's slot.rs tests do); then a lpoco-host share start|stop subcommand in Rust called by the unit. pin first: the nft/ufw call sequence with stubs. public surface: yes (installed unit text and helper path). size: M.

About
: our-tools-refactor-to-the-canon


<a id="remark-lab-tools-devlab-suite-list-and-retired-alias"></a>
### remark-lab-tools-devlab-suite-list-and-retired-alias

Brief
: devlab/src/suite.rs retypes the health/suite tree as 40+ include_str! rows, keeps the retired devlab-health alias alive on every put, and leaks its stage dir on error

Project
: linux-phone-oco/lab-tools

Date
: 2026-12-20

Question
: Where is lab-tools out of alignment with the software canon (every-layer-is-a-top first), and what refactor answers it?

Found
: where: devlab/src/suite.rs 13-163 FILES, 193-232 REPOSITORY/KEY/MIGRATION/ALIAS, 294-380 put (stage and tarball removed only on success 355-357); a test every_suite_file_is_built_in (625) guards the drift; repo URL and aarch64-unknown-linux-musl typed here. principle: derive-dont-verify, every-limit-has-an-owner, ratchet. refactor: derive the list at build time from health/suite; drop MIGRATION/ALIAS once no phone carries the old name (ask the lanes); a drop guard on the stage dir. pin first: the packed tar listing for one device and from_the_package() output. public surface: yes (what lands on the phone). size: M.

About
: our-tools-refactor-to-the-canon


<a id="remark-lab-tools-osfact-processes-and-scratch-without-owner"></a>
### remark-lab-tools-osfact-processes-and-scratch-without-owner

Brief
: osfact cleans spawned fastboot/ssh children and temp files by hand with let _ = on each path; an interrupted build leaves root.tar.gz.N

Project
: linux-phone-oco/lab-tools

Date
: 2026-12-20

Question
: Where is lab-tools out of alignment with the software canon (every-layer-is-a-top first), and what refactor answers it?

Found
: where: osfact/src/device.rs 46-114, 429-453 (seven let _ = around kill/wait); pack.rs 180-205, root_tree.rs 102-106 (ignores a failing chmod before remove_dir_all), slot_start.rs 441-474, rootfs.rs 755. principle: every-limit-has-an-owner, fail-fast. refactor: Drop guards TempPath and ChildGuard (kill and wait); surface the chmod failure. pin first: install_live.rs, root_links.rs, a test that a refused step leaves no files in out. public surface: no. size: S.

About
: our-tools-refactor-to-the-canon


<a id="remark-lab-tools-attended-home-silently-empty"></a>
### remark-lab-tools-attended-home-silently-empty

Brief
: lpoco-attended reads HOME raw twice with unwrap_or_default, so its prompt and notify folders silently become relative paths; tool names typed as defaults

Project
: linux-phone-oco/lab-tools

Date
: 2026-12-20

Question
: Where is lab-tools out of alignment with the software canon (every-layer-is-a-top first), and what refactor answers it?

Found
: where: attended/src/lib.rs 440-453; bin/lpoco-attended/main.rs 17-54 (devlab, lpoco-bringup, rust-script, /sys/bus/usb/devices typed). principle: declared-invocation-surface, fail-fast. refactor: HOME declared in cli::Contract as devlab does; a named error when unset and no dir given. pin first: a test with HOME unset expecting exit 2 and the message. public surface: no. size: S.

About
: our-tools-refactor-to-the-canon


<a id="remark-lab-tools-attended-bin-main-mixes-verbs-and-limits"></a>
### remark-lab-tools-attended-bin-main-mixes-verbs-and-limits

Brief
: lpoco-attended's bin main.rs mixes verb dispatch with temp-dir creation, hard-coded 30 s and 900 s limits and host_ready; device.toml walk-up exists three times

Project
: linux-phone-oco/lab-tools

Date
: 2026-12-20

Question
: Where is lab-tools out of alignment with the software canon (every-layer-is-a-top first), and what refactor answers it?

Found
: where: attended/src/bin/lpoco-attended/main.rs 107-318 (178-190 temp dir, 210 and 318 limits, 226-257 host_ready asks devlab keeper status), repo.rs, template.rs 4 (repo URL, tag from CARGO_PKG_VERSION); the walk-up in device.rs, repo.rs and devlab::Device::locate. principle: every-layer-is-a-top, dry. refactor: verbs/ module, one function per verb; main the match only; the finder from Manifest::find (remark-lab-tools-manifest-no-read-owner). pin first: tests/scaffold.rs and check --host output. public surface: no. size: M.

About
: our-tools-refactor-to-the-canon


<a id="remark-lab-tools-layer-main-retypes-the-preamble"></a>
### remark-lab-tools-layer-main-retypes-the-preamble

Brief
: lpoco-layer's pack and export verbs repeat the same 20-line preamble with the same defaults (device.toml, --out, version 0.1.0) typed twice

Project
: linux-phone-oco/lab-tools

Date
: 2026-12-20

Question
: Where is lab-tools out of alignment with the software canon (every-layer-is-a-top first), and what refactor answers it?

Found
: where: layer/src/main.rs 34-127 pack (94 lines), 131-187 export. principle: dry, story-grammar, top-layers-decide-which-not-how. refactor: a Job { manifest, dir, out, version, layer } built once by a function both verbs call; pack reads check, assemble, clean, write, spawn. pin first: tests/pack_run.rs, reproducible.rs. public surface: no. size: S.

About
: our-tools-refactor-to-the-canon


<a id="remark-lab-tools-layer-format-tokens-by-order"></a>
### remark-lab-tools-layer-format-tokens-by-order

Brief
: lpoco-layer's Format::token() is TOKENS[self as usize], hanging on enum order matching PACKAGE_FORMATS; the four words and Makefile targets are retyped

Project
: linux-phone-oco/lab-tools

Date
: 2026-12-20

Question
: Where is lab-tools out of alignment with the software canon (every-layer-is-a-top first), and what refactor answers it?

Found
: where: layer/src/lib.rs 47-62; manifest/src/lib.rs 971 PACKAGE_FORMATS; export_tree 456 types install-debian|fedora|arch|alpine while export_targets() asks the distribution file; stale types config, boot, firmware. principle: derive-dont-verify, illegal-states-unrepresentable. refactor: tokens by match or derive; Makefile targets and stale suffixes from export_targets() and the packages. pin first: tests/help.rs and a golden Makefile. public surface: no. size: S.

About
: our-tools-refactor-to-the-canon


<a id="remark-lab-tools-host-revoke-retired-route"></a>
### remark-lab-tools-host-revoke-retired-route

Brief
: lpoco-host revoke still exists to delete the retired sudoers grant and greps sudo -n -l for NOPASSWD: /usr/bin/lab-agent, a retired name typed in code

Project
: linux-phone-oco/lab-tools

Date
: 2026-12-20

Question
: Where is lab-tools out of alignment with the software canon (every-layer-is-a-top first), and what refactor answers it?

Found
: where: host/src/main.rs 993-1030 revoke, Command::Revoke, the /etc/sudoers.d/lab-agent literal. principle: yagni, ratchet, practice 32. refactor: ask whether any host still holds the grant; if none, remove the verb, its test and help, and record the removal. public surface: yes (a CLI verb removed). size: S.

About
: our-tools-refactor-to-the-canon


<a id="remark-lab-tools-manifest-osfact-reexport-two-routes"></a>
### remark-lab-tools-manifest-osfact-reexport-two-routes

Brief
: lpoco_manifest::Layer and osfact::layer::Layer are one type by two routes; layer depends on both crates

Project
: linux-phone-oco/lab-tools

Date
: 2026-12-20

Question
: Where is lab-tools out of alignment with the software canon (every-layer-is-a-top first), and what refactor answers it?

Found
: where: manifest/src/lib.rs 15-24 re-exports osfact::boot::* and osfact::layer::*; layer/src/lib.rs 14-17 re-exports osfact::nfpm::*; a 2026-11-27 decision comment explains it, so this is surface size, not a defect. principle: practice 32 (two names for one thing), kiss. refactor: dependents import from one crate only; document the re-export as manifest's only route. public surface: yes (paths, kept by re-export). size: S.

About
: our-tools-refactor-to-the-canon


<a id="remark-lab-tools-layer-stale-doc-and-pub-surface"></a>
### remark-lab-tools-layer-stale-doc-and-pub-surface

Brief
: lpoco-layer's module doc says the kernel package is not here yet while main builds linux-NAME; post_install, stale, join_scripts are pub but used only by main

Project
: linux-phone-oco/lab-tools

Date
: 2026-12-20

Question
: Where is lab-tools out of alignment with the software canon (every-layer-is-a-top first), and what refactor answers it?

Found
: where: layer/src/lib.rs 1-5 against 381 and main.rs 75-79. principle: prose-names-code-claims, kiss. refactor: fix the doc; narrow the surface to used items. public surface: yes if another repo links lpoco-layer. size: S.

About
: our-tools-refactor-to-the-canon


<a id="remark-lab-tools-osfact-readme-stale"></a>
### remark-lab-tools-osfact-readme-stale

Brief
: osfact's README describes a crate of a few modules: its src/ row is one 3000-character cell and its tests/ row lists three of about sixty tests

Project
: linux-phone-oco/lab-tools

Date
: 2026-12-20

Question
: Where is lab-tools out of alignment with the software canon (every-layer-is-a-top first), and what refactor answers it?

Found
: where: osfact/README.md, lib.rs doc. principle: screaming-architecture, derive-dont-verify, generated-outline. refactor: after the folder split, one README line per folder, the module list derived (a test holds README names to lib.rs). public surface: no. size: S.

About
: our-tools-refactor-to-the-canon


<a id="remark-lab-tools-host-process-calls-spread"></a>
### remark-lab-tools-host-process-calls-spread

Brief
: lpoco-host has three git wrappers and 24 Proc::new with no process seam; land_pin builds its own worktree with its own git closure

Project
: linux-phone-oco/lab-tools

Date
: 2026-12-20

Question
: Where is lab-tools out of alignment with the software canon (every-layer-is-a-top first), and what refactor answers it?

Found
: where: host/src/main.rs (24 Proc::new), clones.rs git(), releases.rs (land), land_pin 2556-2630. principle: functional-core-imperative-shell, test-at-the-seams. refactor: one run::Tool (program, args, timeout, captured output) used by all; land_pin to pin.rs beside follow.rs. pin first: the follow tests covering the landing path. public surface: no. size: M.

About
: our-tools-refactor-to-the-canon


<a id="remark-lab-tools-manifest-retired-rename-guards"></a>
### remark-lab-tools-manifest-retired-rename-guards

Brief
: lpoco-manifest still parses every file for the retired words part_builds and boot.hooks.parts before each read, to refuse them

Project
: linux-phone-oco/lab-tools

Date
: 2026-12-20

Question
: Where is lab-tools out of alignment with the software canon (every-layer-is-a-top first), and what refactor answers it?

Found
: where: manifest/src/lib.rs 938-954 refuse_renamed_words (item part-word-renames). principle: ratchet, kiss. refactor: delete once no pinned device repo uses the old words, recording which were checked. public surface: yes (the refusal message goes). size: S.

About
: our-tools-refactor-to-the-canon


<a id="remark-lab-tools-ntfy-copy-is-decided"></a>
### remark-lab-tools-ntfy-copy-is-decided

Brief
: answered: attended's and devlab's ntfy clients are one code twice, but decision 2026-12-02-devlab-keeps-its-publish-only-notify-copy keeps the copy; no refactor

Project
: linux-phone-oco/lab-tools

Date
: 2026-12-20

Question
: Where is lab-tools out of alignment with the software canon (every-layer-is-a-top first), and what refactor answers it?

Found
: where: attended/src/notify.rs 1-189 against devlab/src/notify.rs 1-228; ~/.config/lpoco-attended/notify typed in both. The decision rejected a shared crate (release coupling of attended into the family). Left by that decision: a test that both write the same notify line, if they ever disagree in format. Reopen only if a third user appears. principle: dry, weighed against the decision.

About
: our-tools-refactor-to-the-canon


<a id="remark-lab-tools-health-main-is-not-a-top"></a>
### remark-lab-tools-health-main-is-not-a-top

Brief
: lpoco-health's main is 190 lines: dispatch, inline switch edits, the run, report and symlink, logger; LIB, OUT, ENV are absolute consts so the run cannot be driven on a made-up root

Project
: linux-phone-oco/lab-tools

Date
: 2026-12-20

Question
: Where is lab-tools out of alignment with the software canon (every-layer-is-a-top first), and what refactor answers it?

Found
: where: health/src/main.rs 464-656 (switches 492-531, logger 651), report types and verdict 47-98 and 270-326, civil/stamps 118-139, evidence and pruning, LIB/OUT/ENV 36-38, sh() 141, keep_evidence 331. principle: every-layer-is-a-top, story-grammar, top-layers-decide-which-not-how, functional-core-imperative-shell. refactor: main a dispatch on Command; run.rs (conditions, checks, report, verdict, evidence), report.rs (types and time), switch verbs beside switches.rs. pin first: the root injectable as suspend.rs does (LPOCO_HEALTH_ROOT), then one captured run over a two-check fixture (report JSONL, verdict line, exit code, evidence files). public surface: no. size: M.

About
: our-tools-refactor-to-the-canon


<a id="remark-lab-tools-health-tone-second-front-door"></a>
### remark-lab-tools-health-tone-second-front-door

Brief
: lpoco-health tone make|find hand-parses flags before argenv and differs from lpoco-tone's declared make|find (flags, exit codes, JSON); each renders a Finding its own way

Project
: linux-phone-oco/lab-tools

Date
: 2026-12-20

Question
: Where is lab-tools out of alignment with the software canon (every-layer-is-a-top first), and what refactor answers it?

Found
: where: health/src/tone.rs 1-229 (31-73 hand parse, r() 75), main.rs 467-469; tone/src/main.rs 105, cli.rs; health has --raw, --from, --to and exit 2 on an unreadable file, tone neither and exit 1; health's JSON adds samples. principle: declared-invocation-surface, dry, practice 32, every-layer-is-a-top. refactor: raw and window options and one Finding JSON rendering into the tone lib; the surface declared once; health forwards to tone's contract. pin first: tone.rs tests, stdout and exit codes of make --raw and find on a fixture WAV and a raw file. public surface: yes (the phone checks call it). size: M.

About
: our-tools-refactor-to-the-canon


<a id="remark-lab-tools-health-data-and-help-outside-contract"></a>
### remark-lab-tools-health-data-and-help-outside-contract

Brief
: lpoco-health data plan|spent bypasses argenv with a hand flag loop; --help hard-codes a command list missing five verbs; data.rs reaches up into main's private civil()

Project
: linux-phone-oco/lab-tools

Date
: 2026-12-20

Question
: Where is lab-tools out of alignment with the software canon (every-layer-is-a-top first), and what refactor answers it?

Found
: where: health/src/data.rs 80-141, 36; main.rs 470-477 (475 omits list, conditions, on, off, after-boot); cli.rs 1-4. principle: declared-invocation-surface, every-layer-is-a-top, derive-dont-verify. refactor: data verbs and flags declared in cli.rs; help from Command::TOKENS; time functions in their own module. pin first: data.rs ledger tests and a golden --help. public surface: yes. size: S.

About
: our-tools-refactor-to-the-canon


<a id="remark-lab-tools-health-env-read-three-ways"></a>
### remark-lab-tools-health-env-read-three-ways

Brief
: the phone's health.env is parsed by three Rust readers in lpoco-health (main, suspend, awake) and sourced by shell; read_env does not undo the quote escape the others do

Project
: linux-phone-oco/lab-tools

Date
: 2026-12-20

Question
: Where is lab-tools out of alignment with the software canon (every-layer-is-a-top first), and what refactor answers it?

Found
: where: health/src/main.rs 101-115 read_env (trim_matches), 573-577, 629-633; suspend.rs 53-89 unquote/declared; awake.rs 28-45 unquote/named_gates (identical unquote); suite/lib.sh 9. principle: dry, parse-dont-validate. refactor: one env module returning a typed HealthEnv parsed once at the edge; pairs with remark-lab-tools-manifest-health-env-three-owners on the writing side. pin first: a quote table test including the escaped quote, the suspend and awake tests, a read_env case with an embedded quote. public surface: no. size: S.

About
: our-tools-refactor-to-the-canon


<a id="remark-lab-tools-health-check-named-two-ways"></a>
### remark-lab-tools-health-check-named-two-ways

Brief
: lpoco-health reports a hung check by its file stem (40-sound) while list, on, off and known_tests use sound; off 40-sound is refused and off sound misses the finding

Project
: linux-phone-oco/lab-tools

Date
: 2026-12-20

Question
: Where is lab-tools out of alignment with the software canon (every-layer-is-a-top first), and what refactor answers it?

Found
: where: health/src/main.rs 600-605 against check_name 376-385; the unit test at 684 pins the numbered form. principle: practice 32 (two names for one thing), names-are-the-persons-words. refactor: check_name in the run loop; the one test expectation changed deliberately after pinning the current report. public surface: yes (test names in the report). size: S. A bug as well as a name: a behaviour change, to be decided with its owner.

About
: our-tools-refactor-to-the-canon


<a id="remark-lab-tools-health-suspend-and-json-in-shell"></a>
### remark-lab-tools-health-suspend-and-json-in-shell

Brief
: the 92-suspend-irq check runs its own suspend cycle in shell beside lpoco-health suspend cycle in Rust; lib.sh reads JSON with sed and re-reads the switches file with awk

Project
: linux-phone-oco/lab-tools

Date
: 2026-12-20

Question
: Where is lab-tools out of alignment with the software canon (every-layer-is-a-top first), and what refactor answers it?

Found
: where: health/suite/checks/base/92-suspend-irq.sh 1-70 (RTC alarm, echo freeze, awk over /proc/interrupts), 90-sleep.sh 13-14, suite/lib.sh 40-42 json_field, 57-64 switched_off, telephony/10-mobile-data.sh; no phone-side shell-logic marker. principle: practice 21, practice 26, practice 32. refactor: a gap to raise: the Rust cycle's cycle.json carries the interrupt delta, checks get verbs (lpoco-health data|switches ...) instead of sed and awk, 92 only reads the report. pin first: tests/suspend_irq_quiet.rs, suspend_cycle.rs. public surface: yes (cycle.json). size: L.

About
: our-tools-refactor-to-the-canon


<a id="remark-lab-tools-health-report-row-untyped"></a>
### remark-lab-tools-health-report-row-untyped

Brief
: lpoco-health's report row is a mutated serde_json::Value with a string outcome and no schema; devlab and bringup read it back by indexing or as a third csv shape

Project
: linux-phone-oco/lab-tools

Date
: 2026-12-20

Question
: Where is lab-tools out of alignment with the software canon (every-layer-is-a-top first), and what refactor answers it?

Found
: where: health/src/main.rs 47-53, 59, 271-287, 317-326; devlab/src/health.rs 19-26; devlab/src/suite.rs 155; bringup/src/propose.rs 40 (csv check,result,run,tag). principle: parse-dont-validate, illegal-states-unrepresentable, schema-from-the-types, ask-the-owner-in-a-declared-shape. refactor: Outcome enum and Row struct deriving Serialize and JsonSchema where the lab crates can read it; the schema committed and named on the file's first line. pin first: a golden latest.jsonl and the readers' tests. public surface: yes (a file format). size: M.

About
: our-tools-refactor-to-the-canon


<a id="remark-lab-tools-bringup-five-jobs-one-crate"></a>
### remark-lab-tools-bringup-five-jobs-one-crate

Brief
: lpoco-bringup is 'boot images made, read and checked' but its 14 flat modules hold five jobs (image, initramfs, kernel topics, Nix supply, aids) under one flat Verb enum checked by hand

Project
: linux-phone-oco/lab-tools

Date
: 2026-12-20

Question
: Where is lab-tools out of alignment with the software canon (every-layer-is-a-top first), and what refactor answers it?

Found
: where: bringup/src/lib.rs 1-25; cli.rs; main.rs 51-110 (run cross-checks verb against command in six if blocks, usage strings retyped). Jobs: image, boot, swap, bisect, pin, hooks; init (init.sh, files/), initramfs; kernel, propose (rhizoid, git, tad); ensure (Nix); dt_check (docker), reference (adb). principle: every-layer-is-a-top, screaming-architecture, declared-invocation-surface. refactor: per-job directories each with its doc and surface (image/, initramfs/, kernel/, ensure/, checks/); then argenv subcommands: per command so the hand checks go; a crate split later. pin first: tests/help.rs, golden stderr for each wrong verb/command pair, the 18 test files. public surface: yes (CLI error texts, lib modules). size: L.

About
: our-tools-refactor-to-the-canon


<a id="remark-lab-tools-bringup-main-is-the-program"></a>
### remark-lab-tools-bringup-main-is-the-program

Brief
: lpoco-bringup's run() is 240 lines holding a partition-size refusal image::pack lacks, the check tally, hook inputs and a git show; verbs do file I/O inline

Project
: linux-phone-oco/lab-tools

Date
: 2026-12-20

Question
: Where is lab-tools out of alignment with the software canon (every-layer-is-a-top first), and what refactor answers it?

Found
: where: bringup/src/main.rs 51-289 (151-158 size refusal not in image::pack, which examples/step.rs calls; 275-285 tally), 291-313, 551-602 (566 git show). principle: story-grammar, functional-core-imperative-shell, top-layers-decide-which-not-how. refactor: one function per verb in the module owning the job, returning an outcome; main prints and exits; the size rule into the lib. pin first: each verb's stdout, exit code and output bytes on the existing fixtures. public surface: no. size: M.

About
: our-tools-refactor-to-the-canon


<a id="remark-lab-tools-bringup-ensure-three-jobs"></a>
### remark-lab-tools-bringup-ensure-three-jobs

Brief
: bringup's ensure.rs (~780 lines) is policy, change detection, Nix/process mechanism and kernel/static specialisations in one; it include_str!s a file outside its crate

Project
: linux-phone-oco/lab-tools

Date
: 2026-12-20

Question
: Where is lab-tools out of alignment with the software canon (every-layer-is-a-top first), and what refactor answers it?

Found
: where: bringup/src/ensure.rs 299-430 plan/held/ensure, 108-280 Proving/changed_since, 500-655 nix_build/run/add/publish/url/scratch/valid, 657-785 kernel and static; line 17 NIXPKGS_PIN = include_str!(../../nixpkgs.nix); 16 KERNEL_REPO URL typed. principle: every-layer-is-a-top, stratified-design, top-layers-decide-which-not-how. refactor: ensure/{mod, nix, rebuild, kernel, static}, policy in nix verbs. pin first: tests/ensure.rs, ensure_kernel.rs, ensure_static.rs, rebuild_changed_since.rs, a dry-run capture of plan. public surface: no. size: M.

About
: our-tools-refactor-to-the-canon


<a id="remark-lab-tools-bringup-scratch-and-run-copied"></a>
### remark-lab-tools-bringup-scratch-and-run-copied

Brief
: lpoco-bringup has four scratch-dir makers (swap's is pid-named under /tmp after remove_dir_all, the hole ensure's comment names) and five process runners with their own errors

Project
: linux-phone-oco/lab-tools

Date
: 2026-12-20

Question
: Where is lab-tools out of alignment with the software canon (every-layer-is-a-top first), and what refactor answers it?

Found
: where: ensure.rs 612-648 (0700, time-based, explained); swap.rs 21-27; main.rs 297; propose.rs 272; runners in ensure run, kernel.rs 77-90, bisect.rs 92, dt_check.rs 158, reference.rs 164. principle: dry, every-limit-has-an-owner, fail-fast. refactor: one workdir (0700, removed on drop) and one process::run. pin first: a test that swap and bisect scratch dirs are 0700 and unique; the swap, bisect, propose tests. public surface: no. size: S.

About
: our-tools-refactor-to-the-canon


<a id="remark-lab-tools-bringup-pub-surface-wider-than-use"></a>
### remark-lab-tools-bringup-pub-surface-wider-than-use

Brief
: lpoco-bringup's lib doc names five items but all 14 modules are pub mod; nothing outside the crate but its bin and examples/step.rs imports lpoco_bringup

Project
: linux-phone-oco/lab-tools

Date
: 2026-12-20

Question
: Where is lab-tools out of alignment with the software canon (every-layer-is-a-top first), and what refactor answers it?

Found
: where: bringup/src/lib.rs 1-25; examples/step.rs. principle: every-layer-is-a-top, yagni. refactor: the bin's run into the lib as the one entry, other modules pub(crate). pin first: tests/rust_script_step.rs and the example compiling. public surface: yes (only if device repos' rust-script steps use more than image::pack - check them first). size: M.

About
: our-tools-refactor-to-the-canon


<a id="remark-lab-tools-bringup-shell-and-gadget-facts"></a>
### remark-lab-tools-bringup-shell-and-gadget-facts

Brief
: bringup's init.sh, reference.sh and selftest.sh carry logic without a phone-side marker; gadget g1 and /dev/ffs are typed in init.sh, init.rs and ffs-acm; the address is a text rewrite

Project
: linux-phone-oco/lab-tools

Date
: 2026-12-20

Question
: Where is lab-tools out of alignment with the software canon (every-layer-is-a-top first), and what refactor answers it?

Found
: where: bringup/src/init.sh (77 lines), reference.sh (30), files/selftest.sh (38, a test in shell), @CONSOLECHECK@ in init.rs, init.rs 65, 172.16.42. rewrite in initramfs.rs 159-175. principle: practice 21, dry. refactor: mark init.sh and reference.sh phone-side; the selftest's decisions into a Rust test; address and gadget name from the Boot values, not replace. pin first: tests/init.rs, initramfs.rs, shellcheck.rs. public surface: no. size: M.

About
: our-tools-refactor-to-the-canon


<a id="remark-lab-tools-lpoco-tests-guard-the-repository"></a>
### remark-lab-tools-lpoco-tests-guard-the-repository

Brief
: the lpoco dispatcher crate's tests are mostly repository policy guards (release-plz.toml, Makefile, CI script, README, conveyor), so the front door holds the repo's checks

Project
: linux-phone-oco/lab-tools

Date
: 2026-12-20

Question
: Where is lab-tools out of alignment with the software canon (every-layer-is-a-top first), and what refactor answers it?

Found
: where: lpoco/tests/release_family.rs (722 lines), changelog_check.rs, ci_cross.rs, packages_follow_release.rs, install_from_tag.rs, marks_names.rs, readme_names.rs; only dispatch.rs, help.rs, mcp.rs test the dispatcher. principle: every-layer-is-a-top, screaming-architecture. refactor: move them unchanged to a repo-level home (a test-only crate). pin first: cargo test --workspace lists the same tests. public surface: no. size: S.

About
: our-tools-refactor-to-the-canon


<a id="remark-lab-tools-lpoco-main-two-jobs"></a>
### remark-lab-tools-lpoco-main-two-jobs

Brief
: lpoco's main.rs is dispatch mechanism and built-ins in one; program() and the about text retype each command beside Command, TOKENS and from_raw; mcp hard-codes 'lab'

Project
: linux-phone-oco/lab-tools

Date
: 2026-12-20

Question
: Where is lab-tools out of alignment with the software canon (every-layer-is-a-top first), and what refactor answers it?

Found
: where: lpoco/src/main.rs 17-108 (search, version gate, run), 131-170 program() for man and completions, 172-235 (177 about, 184 mcp 'lab'); cli.rs 5-35. principle: every-layer-is-a-top, dry, derive-dont-verify. refactor: dispatch and builtins modules; program().commands and about derived from the contract. pin first: tests/dispatch.rs, help.rs, mcp.rs, golden man and completions. public surface: no. size: S.

About
: our-tools-refactor-to-the-canon


<a id="remark-lab-tools-lpoco-own-version-list-twice"></a>
### remark-lab-tools-lpoco-own-version-list-twice

Brief
: lpoco's OWN_VERSION = [attended, manifest] in code restates release-plz.toml's version-group exceptions; a comment says so, nothing derives one from the other

Project
: linux-phone-oco/lab-tools

Date
: 2026-12-20

Question
: Where is lab-tools out of alignment with the software canon (every-layer-is-a-top first), and what refactor answers it?

Found
: where: lpoco/src/main.rs 19; release-plz.toml 13-14, 68. principle: dry, practice 47, executable-facts. refactor: a test reading release-plz.toml and comparing the sets; later the set read at build time. public surface: no. size: S.

About
: our-tools-refactor-to-the-canon


<a id="remark-lab-tools-tone-exit-codes-conflated"></a>
### remark-lab-tools-tone-exit-codes-conflated

Brief
: lpoco-tone documents exit 0 found / 1 not found, but an unreadable file also exits 1 through anyhow; no test pins it (health's copy uses 2)

Project
: linux-phone-oco/lab-tools

Date
: 2026-12-20

Question
: Where is lab-tools out of alignment with the software canon (every-layer-is-a-top first), and what refactor answers it?

Found
: where: tone/src/main.rs 17-20, 83-112; cli.rs 5. principle: fail-fast, illegal-states-unrepresentable. refactor: I/O errors exit 2. pin first: find on a missing file and on a silent one. public surface: yes (an exit code a check may read). size: S.

About
: our-tools-refactor-to-the-canon


<a id="remark-lab-tools-tone-lib-four-jobs-main-hand-checks"></a>
### remark-lab-tools-tone-lib-four-jobs-main-hand-checks

Brief
: lpoco-tone's lib.rs is synthesis, Goertzel, PCM and WAV I/O; main checks flag scope by hand against a third table TREE beside the enum and TOKENS

Project
: linux-phone-oco/lab-tools

Date
: 2026-12-20

Question
: Where is lab-tools out of alignment with the software canon (every-layer-is-a-top first), and what refactor answers it?

Found
: where: tone/src/lib.rs 1-251; main.rs 50-66; cli.rs 141 TREE (comment 7: as lpoco-lab does). principle: every-layer-is-a-top, dry, declared-invocation-surface. refactor: synth, find, pcm, wav modules; flag scope by argenv subcommands:, TREE deleted; the finding JSON in the lib (with remark-lab-tools-health-tone-second-front-door). pin first: lib tests, tests/help.rs. public surface: yes. size: M.

About
: our-tools-refactor-to-the-canon


<a id="remark-lab-tools-tone-two-names-no-end"></a>
### remark-lab-tools-tone-two-names-no-end

Brief
: one tone main.rs builds two bins, lpoco-tone and tone ('the old names stay'), with no owner and no end

Project
: linux-phone-oco/lab-tools

Date
: 2026-12-20

Question
: Where is lab-tools out of alignment with the software canon (every-layer-is-a-top first), and what refactor answers it?

Found
: where: tone/Cargo.toml 19-27; README 37; devlab/tests/one_program.rs pins the pair. principle: practice 32, every-limit-has-an-owner. refactor: record the callers still needing tone or a removal date; then drop the bin. public surface: yes. size: S.

About
: our-tools-refactor-to-the-canon


<a id="remark-lab-tools-ffs-acm-three-programs-one-crate"></a>
### remark-lab-tools-ffs-acm-three-programs-one-crate

Brief
: lpoco-ffs-acm holds three programs at three layers - a USB FunctionFS console, a console font scaler, a reboot syscall - and console-scale is tagged lpoco-ffs-acm-v...

Project
: linux-phone-oco/lab-tools

Date
: 2026-12-20

Question
: Where is lab-tools out of alignment with the software canon (every-layer-is-a-top first), and what refactor answers it?

Found
: where: ffs-acm/Cargo.toml 7-21; src/main.rs (ffs-acm), console_scale/, restart2/; packaging/console-scale; README 30 'phone-side helpers'. principle: every-layer-is-a-top, screaming-architecture. refactor: first ffs-acm into src/ffs_acm/ beside its siblings; then three crates. pin first: tests/console_scale.rs, restart2.rs, the bin names, make build-ffs-acm-aarch64, lpoco/tests/ci_cross.rs, package and tag names. public surface: yes (bin, package, tag names). size: M.

About
: our-tools-refactor-to-the-canon


<a id="remark-lab-tools-ffs-acm-main-chain-of-exits"></a>
### remark-lab-tools-ffs-acm-main-chain-of-exits

Brief
: ffs-acm's main is six unnamed steps (ep0, descriptors, shell, UDC, bind, event loop) with seven inline exit(1) sites, each its own kmsg line

Project
: linux-phone-oco/lab-tools

Date
: 2026-12-20

Question
: Where is lab-tools out of alignment with the software canon (every-layer-is-a-top first), and what refactor answers it?

Found
: where: ffs-acm/src/main.rs 294-379. principle: story-grammar, fail-fast. refactor: each step a function returning Result<_, Stop>; main the checklist, one place exits. pin first: golden bytes of descriptors() and strings() (a test at 381) and each failure's kmsg text. public surface: no. size: S.

About
: our-tools-refactor-to-the-canon


<a id="remark-lab-tools-ffs-acm-gadget-facts-twice"></a>
### remark-lab-tools-ffs-acm-gadget-facts-twice

Brief
: /dev/ffs and usb_gadget/g1/UDC are constants in ffs-acm and typed again in bringup's init that makes the gadget

Project
: linux-phone-oco/lab-tools

Date
: 2026-12-20

Question
: Where is lab-tools out of alignment with the software canon (every-layer-is-a-top first), and what refactor answers it?

Found
: where: ffs-acm/src/main.rs 6, 13-15; bringup/src/init.sh 35; init.rs 65. principle: dry, practice 47. refactor: init passes the gadget path (an argenv flag or env), one owner of the default. pin first: tests/init.rs output and the ffs-acm descriptor tests. public surface: yes. size: S.

About
: our-tools-refactor-to-the-canon


<a id="remark-lab-tools-console-scale-defaults-twice"></a>
### remark-lab-tools-console-scale-defaults-twice

Brief
: console-scale's defaults (/dev/fb0, 6 terminals, /usr/share/consolefonts) are consts in main and prose in the cli summaries, so help can drift

Project
: linux-phone-oco/lab-tools

Date
: 2026-12-20

Question
: Where is lab-tools out of alignment with the software canon (every-layer-is-a-top first), and what refactor answers it?

Found
: where: ffs-acm/src/console_scale/main.rs 14-16 against cli.rs 12, 39, 57. principle: derive-dont-verify, declared-invocation-surface. refactor: contract default: values read back. pin first: tests/console_scale.rs and the help text. public surface: no. size: S.

About
: our-tools-refactor-to-the-canon


<a id="remark-lab-tools-cross-build-twice"></a>
### remark-lab-tools-cross-build-twice

Brief
: the aarch64 cross-build lines (RUSTUP_HOME, CARGO_HOME, nix-shell -p rustup, linker) are in the Makefile for ffs-acm and in health/build.sh for health, differing only in the crate

Project
: linux-phone-oco/lab-tools

Date
: 2026-12-20

Question
: Where is lab-tools out of alignment with the software canon (every-layer-is-a-top first), and what refactor answers it?

Found
: where: Makefile build-ffs-acm-aarch64 (~118-131), cross-aarch64 (53-64); health/build.sh 14-17 (logic, no marker). principle: dry, practice 21. refactor: one cross-build route taking package and target, called by both. pin first: lpoco/tests/ci_cross.rs and the target/<t>/release/ output paths. public surface: no. size: S.

About
: our-tools-refactor-to-the-canon


<a id="remark-lab-tools-github-scripts-carry-logic"></a>
### remark-lab-tools-github-scripts-carry-logic

Brief
: lab-tools' .github check-changelog.sh and check-apk-origin.sh carry git plumbing, sed, awk and loops, one tested by a shell test; changelog_check.rs already tests in Rust

Project
: linux-phone-oco/lab-tools

Date
: 2026-12-20

Question
: Where is lab-tools out of alignment with the software canon (every-layer-is-a-top first), and what refactor answers it?

Found
: where: .github/check-changelog.sh (39 lines), check-apk-origin.sh (21), test-check-apk-origin.sh (28); lpoco/tests/changelog_check.rs. principle: practice 21, practice 26, test-at-the-seams. refactor: port both to a Rust repo check; those tests are the pin; with remark-lab-tools-lpoco-tests-guard-the-repository. public surface: no. size: M. Part of the open item lab-tools-shell-logic-to-rust.

About
: our-tools-refactor-to-the-canon


<a id="remark-lab-tools-packaging-three-shapes"></a>
### remark-lab-tools-packaging-three-shapes

Brief
: lab-tools' packaging has three shapes: alpine's conveyor.toml at the root, neard/ and console-scale/ holding their own; lpoco-health spans packaging/alpine, packaging/deb and health/suite

Project
: linux-phone-oco/lab-tools

Date
: 2026-12-20

Question
: Where is lab-tools out of alignment with the software canon (every-layer-is-a-top first), and what refactor answers it?

Found
: where: packaging/README.md 3-4, 12; packaging/conveyor.toml; packaging/alpine/APKBUILD 8; health/suite/lpoco-health.{initd,service,timer}, lpoco-awake.*; parts/health/suite.toml 1-5; packaging/neard/ (a C NFC daemon in a repo for the lpoco tools). principle: screaming-architecture, every-layer-is-a-top, dry. refactor: one folder per package with its conveyor.toml and both init forms (packaging/lpoco-health/{alpine,deb}); neard's home raised as a gap. pin first: osfact/tests/packaged_neard.rs, packaged_deb.rs, console_readable.rs, the paths in .github/workflows/packages.yml. public surface: yes (conveyor and workflow paths). size: M.

About
: our-tools-refactor-to-the-canon


<a id="remark-lab-tools-root-pin-and-maps-drift"></a>
### remark-lab-tools-root-pin-and-maps-drift

Brief
: lab-tools' nixpkgs pin sits at the root and bringup include_str!s it from outside its crate; AGENTS.md lists six of the eleven family tools while the README map holds all

Project
: linux-phone-oco/lab-tools

Date
: 2026-12-20

Question
: Where is lab-tools out of alignment with the software canon (every-layer-is-a-top first), and what refactor answers it?

Found
: where: nixpkgs.nix used by bringup/src/ensure.rs 17 and shell.nix 4; AGENTS.md 5; README 7-32 (guarded by readme_names.rs). principle: every-layer-is-a-top, dry, practice 47. refactor: AGENTS.md points to the README map instead of listing; the pin gets a declared home shared with shell.nix. pin first: bringup/tests/ensure*.rs, readme_names.rs. public surface: no. size: S.

About
: our-tools-refactor-to-the-canon


<a id="remark-lab-tools-map"></a>
### remark-lab-tools-map

Brief
: lab-tools' remark map: 67 refactors ranked by how much each blocks reading the whole; amalgam mains and libs first, one-fact-twice next, local signs last

Project
: linux-phone-oco/lab-tools

Date
: 2026-12-20

Question
: In what order should lab-tools be refactored to the software canon, every-layer-is-a-top first?

Found
: Read 2026-12-20 at lab-tools main d0153fdf by three programmer reviews (code reading, nothing run). Each remark is its own row remark-lab-tools-ID (where, sign, principle, refactor, pins, public surface, size); this row alone owns the order. Ranked: 1 host-main-is-an-amalgam, 2 osfact-install-is-a-cycle, 3 devlab-command-tree-typed-three-times, 4 attended-lib-is-the-whole-runner, 5 bringup-five-jobs-one-crate, 6 host-lib-is-a-catch-all, 7 devlab-main-holds-the-how, 8 osfact-flat-pub-modules, 9 manifest-lib-tables-and-a-renderer, 10 health-main-is-not-a-top, 11 devlab-lower-layers-reach-up-to-cli-env, 12 ffs-acm-three-programs-one-crate, 13 host-one-fact-typed-many-times, 14 attended-steps-hold-the-boot-policy, 15 manifest-newtypes, 16 health-report-row-untyped, 17 osfact-main-holds-the-check-verb, 18 bringup-ensure-three-jobs, 19 bringup-main-is-the-program, 20 layer-lib-mixes-packaging-check-export, 21 manifest-health-env-three-owners, 22 health-env-read-three-ways, 23 health-tone-second-front-door, 24 devlab-kernel-entries-as-shell-strings, 25 devlab-phone-three-transports, 26 health-suspend-and-json-in-shell, 27 attended-log-format-typed-twice, 28 osfact-pack-two-plan-routes, 29 host-release-client-has-no-home, 30 tone-lib-four-jobs-main-hand-checks, 31 devlab-device-mirrors-manifest, 32 manifest-no-read-owner, 33 host-swallowed-errors, 34 osfact-helpers-in-the-wrong-layer, 35 host-timer-units-three-copies, 36 osfact-step-rendered-twice, 37 lpoco-tests-guard-the-repository, 38 lpoco-main-two-jobs, 39 packaging-three-shapes, 40 make-runs-a-toolchain, 41 host-share-helper-is-shell-logic, 42 devlab-suite-list-and-retired-alias, 43 github-scripts-carry-logic, 44 health-data-and-help-outside-contract, 45 health-check-named-two-ways, 46 bringup-scratch-and-run-copied, 47 osfact-processes-and-scratch-without-owner, 48 bringup-shell-and-gadget-facts, 49 bringup-pub-surface-wider-than-use, 50 attended-home-silently-empty, 51 attended-bin-main-mixes-verbs-and-limits, 52 ffs-acm-main-chain-of-exits, 53 ffs-acm-gadget-facts-twice, 54 layer-main-retypes-the-preamble, 55 layer-format-tokens-by-order, 56 cross-build-twice, 57 lpoco-own-version-list-twice, 58 tone-exit-codes-conflated, 59 tone-two-names-no-end, 60 console-scale-defaults-twice, 61 host-revoke-retired-route, 62 manifest-osfact-reexport-two-routes, 63 layer-stale-doc-and-pub-surface, 64 osfact-readme-stale, 65 root-pin-and-maps-drift, 66 host-process-calls-spread, 67 manifest-retired-rename-guards. Answered, no refactor: ntfy-copy-is-decided (decision 2026-12-02-devlab-keeps-its-publish-only-notify-copy). Order of work is not this order alone: a crate orchestration's builder has claimed waits (osfact now), and cheap S items in unclaimed crates may go first to keep the work moving. Signs most seen across crates: a 1000-2900 line main.rs or lib.rs holding several layers; a command surface typed two or three times beside argenv; one fact (paths, formats, health.env, tool versions) with several writers; shell holding logic; temp dirs and children cleaned by hand.

About
: our-tools-refactor-to-the-canon


<a id="remark-lab-tools-make-runs-a-toolchain"></a>
### remark-lab-tools-make-runs-a-toolchain

Brief
: lab-tools' Makefile downloads and checks nfpm with curl/sha256sum/tar and builds e2fsprogs, while lpoco host has an archive route for nfpm; tool versions typed in several files

Project
: linux-phone-oco/lab-tools

Date
: 2026-12-20

Question
: Where is lab-tools out of alignment with the software canon (every-layer-is-a-top first), and what refactor answers it?

Found
: where: Makefile 13-16, 106-117, 120-170 (the TOOLS-dir bin targets); .github/workflows/ci.yml 28; host/tests/release_archive.rs 13-16; release-plz 0.4.3 in Makefile and ci.yml; nfpm 2.49.0 in Makefile, host/tests and osfact tests. principle: practice 21, dry, practice 47. refactor: a gap to raise: can lpoco host prepare read one tools file that Makefile and ci.yml both name, given make needs it before cargo? pin first: make -n land-check, host/tests/release_archive.rs, osfact packaged_deb tests. public surface: no. size: L.

About
: our-tools-refactor-to-the-canon


<a id="orchestration-how-it-stands"></a>
### orchestration-how-it-stands

Brief
: Lanes paused again 2026-12-20 on the author's word, each after a natural finish. lab-tools at rest: osfact 0.46.0, four host/devlab refactors in; walleye on osfact 0.44.0, run 41 done.

Project
: linux-phone-oco/docs

Date
: 2026-12-20

Question
: Where does orchestration's work stand, for a renewed o-lpoco-o--orchestrator--linux-phone-oco--owner to take it up without the old session's context?

Found
: Role: linux-phone-oco's one lasting owner (o-lpoco-o--orchestrator--linux-phone-oco--owner); reports to c-t-o--coordinator--top--owner (local_12b18c70). Owns docs' base and briefs, rhizoid.graph.toml, lab-tools' queue ranks. Session local_83bfb8b1. PAUSED 2026-12-20 by the author's turn (finish what is in hand, then pause; earlier the same day: work in parallel where lanes don't collide). Sessions: lab-tools owner b-lt-o--builder--lab-tools--owner = local_a1d01640 (at rest; lab-tools' AGENTS.md: only its owner lands there); refactor owner b-ot-rttc--builder--our-tools--refactor-to-the-canon = local_83a854e7 (the Top's, refactors lab-tools then tad then argenv to the canon; prepares one reviewed branch per refactor, pushed unlanded, filed as a docs row --project lab-tools, landed by b-lt-o; asks orchestration which crates are claimed before each branch); walleye coordinator lc-w-o--lane-coordinator--walleye--owner = local_8317062f (paused, phone on Android slot b, run 41 gwl #2003); lab-machine owner b-lm-o = local_de72f782 (holds quiet windows until host-quiet-window exists; rhizoid-bump.timer held 15:07 UTC for walleye's run, restart asked on walleye's end line). Landed 2026-12-20, lab-tools: rust-script-cache-owned #815; osfact-packs-a-start-left-to-itself #817 (osfact 0.43.0); osfact-way-back-from-the-image-shell #824 (0.44.0); osfact-image-proves-its-started-slot #832 (0.45.0); manifest-names-an-image-s-root-sum #834 (0.46.0, lpoco-manifest 0.66.0, lpoco-* 0.61.6); e2fsprogs second source #825; refactors host timers #819, host lib #822, host main #827, devlab #830. Walleye pins by rhizoid: osfact 0.43.0 #1983, 0.44.0 #1998; lpoco-bringup/lab 0.60.10, 0.61.2 (#1985, #1986, #2000, #2002); the timer did #1987-#1989. Walleye's pin moves only on its coordinator's word (reviewed dry-run texts of the fall-back and step 2 are checked on each bump). On resume: walleye's osfact 0.44.0 -> 0.46.0 on its word; its follow-ups (declare started_slot and root_sha256 in device.toml, move steps_rootfs_sha256 out of tests/host/proven-images.toml). lab-tools queue: 4 kernel-gate-in-lab-tools (waits on rust-ide-one's kernel-checks-in-the-table, open; rust-ide-one builder card task_6952cdc6 proposed, not started - kernel-checks-in-the-table first, then kernel-b4-config-verb, kernel-check-tool, kernel-cocci-named-check), 5 awake-not-a-workaround, 8 host-quiet-window, 9 rust-script-cache-bounded-for-procedures (122 GB ~/.cache/rust-script unbounded), 11 refactor-attended-lib-is-the-whole-runner (branch at 148adb10, ready to land), 12 refactor-bringup-five-jobs-one-crate (not cut, paused), 13 devlab-cli-split-by-command-group, 14 attended-state-owned-by-its-modules. Open in lab-tools, not taken: #836 rhizoid bump lpoco-manifest 0.65.10 (behind 0.66.0), #795 host-timers-pause (open since 2026-12-09). Ways: name each builder by ikb name at its start, set medium effort; the app refuses session starts on a turn another session's message began - propose a card or ask the Top. Pins: rhizoid bump now --fetch --only FOLLOWER from a docs worktree, land each rhizoid/bump/* from its own worktree (rebase first). Signs: ikb backlog --needs build refuses an item with no device, so lab-tools refactor rows borrow --device google-walleye. Not known yet: a phone run of osfact's way back, started_slot and root_sha256.

About
: agent-folder


<a id="lore-2026-12-21-daily"></a>
### lore-2026-12-21-daily

Brief
: lore 12-19..12-21: quiet; CPR v16 sent twice (resend); q6afe clk-vote fix is in mainline and stable (CVE); msm8998 icc v2 no new reply, no v3; nothing on our sent items

Project
: linux-phone-oco/docs

Date
: 2026-12-21

Question
: What new on lore.kernel.org touches our watched subjects since 2026-12-19, and is our Tested-by carried?

Found
: Read through firecrawl (plain curl gets 403). (1) Our tag: MSM8998 interconnect v2 (12-17) has no reply and no v3 since 12-19; nothing to add to lore-2026-12-19-daily. (2) Baryshkov CPR3/CPR4/CPRh v16 70 patches was sent twice (his machine crashed while sending, Mark Brown asked, reply 12-21): the second send is the real one; walleye lane to look, unchanged. (3) q6afe: 'ASoC: qcom: qdsp6: q6afe: fix clk vote response type mismatch' (Val Packett, which our walleye-audio-adsp-q6 carries) is in mainline: CVE-2026-142824 announced 2026-12-03 and queued to every stable tree; the RESEND v2 of 12-16 was a duplicate. walleye lane: drop our carried q6afe patch on the next rebase onto 7.3.x. (4) tas2562: three volume fixes are upstream (Validate values for volume writes, CVE-2026-80526 of 2026-08-26; fix DVC coefficient write order; fix broken entries in the volume lookup table): our drafts tas2562-volume-patch and tas2562-slot-length-patch overlap; upstreams lane to re-read them against mainline before they are sent (not new on 12-21, seen now). (5) Watchdog: Roeck pull request 'watchdog updates for v7.5-rc1' 12-19; pm8916_wdt PM_OPS conversion (6/8 of the Hoang series) not seen merged; check when pmic-wdt-gen2-v1 is un-held. (6) drm/msm MDSS reset series v4 (sm8150 add MDSS reset, Baryshkov 12-19): bears on walleye-mdss-reset, walleye lane to look. (7) ufs-qcom: Camano UFS binding v3 (12-20), nothing on msm8998. (8) Not ours: MSM8974 GPU SMMU v2, SDM630 SLIMbus v2, wcd937x fixes unchanged. No reply on any item of ours; none sent. No try proposed. GitHub: gh works (no 401); outside his orgs only jmpsec/osctrl#1304 updated 12-20 (arch-packaging-watch's); kmscon#650 last 12-03. Seen only, nothing tested.

About
: audio-mic


<a id="lore-2026-12-22-daily"></a>
### lore-2026-12-22-daily

Brief
: lore 12-21..12-22: quiet; msm8998 icc v2 no new reply, no v3; CPR v16 unchanged; nothing on our sent items

Project
: linux-phone-oco/docs

Date
: 2026-12-22

Question
: What new on lore.kernel.org touches our watched subjects since 2026-12-21, and is our Tested-by carried?

Found
: Read through firecrawl (plain curl gets 403). Searches msm8998, our devices, icc/clocks/cpr/ufs, pm8916_wdt/pmi8998/tas2557/tas2562/wcd937x: nothing newer than 12-18 on our subjects. msm8998 interconnect v2 (12-17, carries our Tested-by on 4/6): replies of 12-17 only (Konrad, Krzysztof, sashiko-bot), no v3. Only msm8998 hits since 12-21 are not ours: Camano v4 (OnePlus Nord CE 4), Eliza HDMI v3, Venus MSM8937 resources, Netrani TLMM, AUTOSEL stable mails. No reply on any item of ours; none sent. No try proposed. GitHub: gh works (no 401); outside his orgs only kmscon#650 (last 12-03, unchanged); osctrl and lem are arch-packaging-watch's. Seen only, nothing tested.

About
: audio-mic


<a id="surya-beside-walleye"></a>
### surya-beside-walleye

Brief
: Surya has more working parts, walleye the better-kept system; 11 steps take surya there, 6 without the phone; others report cameras and GPS working on surya

Project
: linux-phone-oco/docs

Date
: 2026-12-22

Question
: How far apart are surya and walleye, what must surya do to be organized as walleye is, and what can come next?

Found
: Parts: surya's last suite (20261119-174310, 33 days old, under Sxmo) passes speakers, microphones, earpiece, Wi-Fi, sensors, touch, display; calls, SMS and data passed with a SIM on 2026-11-17. Walleye's composed base (proven/4, v7.3) has display, touch, storage reads and a root booted from its slot (runs 33, 35, 38); its modem crashes about 16 s after up (run 41), so no radio, and no sound yet.
Organization: walleye is plain Alpine from osfact with parts, a proven composition, kernel topics and named images; surya is a Nura Sxmo image changed in place, nine commits in a line on v7.2 (end of life), no parts, no composition, one copy of its stock image.
Gap: eleven ordered steps, in the material with size, dependency and phone need. The first six need no phone. The one missing tool piece is an EFI disk-image boot format in osfact: compose accepts surya's device.toml for Alpine and Debian, check stops at a missing arch, pack at a missing [boot], and the only adapter is Android's.
Distribution: decision 2026-11-19-base-distro waits on the author; pick Alpine first, Debian second; it bears on the parts step (systemd units against OpenRC), not on the four before it.
Next: others report all five cameras (pulpoff) and GPS (pulpoff, woodyst) working on surya; not measured by us. Both suit surya better: walleye has no driver for its camera block and its GPS waits on its modem. GPS first (no kernel work, one try under open sky), then the main and front cameras; authorship and license are read file by file before any kernel change is carried.

Sources
: pulpoff-linux-surya,woodyst-surya-pmos,redlicorice-linux-surya,sm7150-mainline-pr71,sm7150-mainline-pr66,sm7150-mainline-issue54

About
: xiaomi-surya

Material
: research/xiaomi-surya/2026-12-22/


<a id="surya-on-debian"></a>
### surya-on-debian

Brief
: Surya on Debian: kernel is sound and calls only; modem, sensors, firmware and way back also carry; no new boot format needed; nothing found against Debian

Project
: linux-phone-oco/docs

Date
: 2026-12-22

Question
: What of surya moves to a bare Debian made by osfact, what is replaced or dropped, in which order, and does anything real stand against Debian first?

Found
: Page: surya-on-debian.md in the material; it takes the place of the steps in surya-beside-walleye.md, the rest of which stands.
KERNEL: 29d92793b is nine commits by us and pulpoff on the tip of sm7150-mainline's branch named v7.2 (its Makefile says 7.1.0; 'on v7.2' in the estimate was wrong). Eight are sound, the ninth is call audio. Beneath them the chip's whole support is sm7150-mainline's tree, not mainline's.
SYSTEM, carried: firmware (came silently with Nura; surya's own and its Wi-Fi board file are not in Debian; a local package, never published), the sound profile, the pd-mapper order, the audio heal, the uplink capture, a mobile data connection, the patched hexagonrpcd (no release can write the registry version file), a sleep hook, two way-back settings. Replaced: q6voiced, bootmac and the SIM set-up by Debian's qcom-phone-utils 0.4.2 (base-distro-device-layer counted the first two as ours: wrong). Dropped: ui/, Sxmo, Phosh, Plasma, Nura's packages, an old module overlay.
DEBIAN: trixie. Too old there: tqftpserv 1.1 (the modem stays off before 1.2; Alpine 3.24's 1.1.1 has the same fault), iio-sensor-proxy 3.7, no libssc2. Testing has all three (1.3-1, 3.9-1, 0.4.4-2.1) and trixie meets their stated dependencies; not installed by us. Nothing found stands against Debian first.
BOOT: the U-Boot image surya starts today has header version 0, base 0, kernel 0x8000, ramdisk 0x1000000, tags 0x100, page 4096: walleye's values, which osfact packs. postmarketOS started Linux that way on surya until March 2025; others report fastboot boot from memory on this model. Neither is measured on ours. So osfact-efi-disk-image is a fallback only; osfact lacks writing to a phone without slots.
HEALTH: four of surya's checks (speaker-stereo, earpiece, microphone-hears, call-echo) are skipped without a graphical session, so a bare root could not show that sound works.
ORDER: Debian's root is first started in a virtual machine, surya's direct boot first shown by the small image alone; the first boot is from memory and writes nothing; the wipe comes after the baseline is met.
OSFACT: each step is marked free of osfact or waiting for its new shape; the page's 'What surya asks of osfact' is the case for that design. Making images needs nothing of the writing side.

Sources
: debian-archive-indexes-2026-12-22,debian-qcom-phone-utils,debian-droid-juicer,mobian-staging-sm7150-2026-12-22,pmaports-surya-direct-boot,ios-surya-memory-start,hexagonrpc-19,hexagonrpc-27,tqftpserv-releases,kernel-org-releases-2026-12-22,pulpoff-linux-surya,woodyst-surya-pmos

About
: xiaomi-surya

Material
: research/xiaomi-surya/2026-12-22/


<a id="lab-tools-as-it-is"></a>
### lab-tools-as-it-is

Brief
: lab-tools has 11 crates and one shared version for 8; no bundle is declared; manifest, layer, bringup and lab link osfact's code, and lab links ideal-agent

Project
: linux-phone-oco/docs

Date
: 2026-12-23

Question
: What are osfact and lab-tools today: crates, commands, versions, and what ships them?

Found
: Read at add64961. manifest takes its declaration types from osfact, so host and attended build osfact too. A first part: the other tools and the users outside are not drawn. Whole: the material.

About
: tools-and-bundles-picture

Material
: research/tools-and-bundles-picture/2026-12-23/


<a id="osfact-as-tools-that-work-together"></a>
### osfact-as-tools-that-work-together

Brief
: osfact makes images and also installs them; the cut that holds is maker, image-set.json, installer, and the installer keeps writing, starting and the way back together

Project
: linux-phone-oco/lab-tools

Date
: 2026-12-23

Question
: How does osfact become small tools with contracts at the seams, and what goes where?

Found
: Read at lab-tools add64961. Of osfact's 13,863 lines 4,375 write, start and take back a device; declaration, pack, relations and schema import their types. Page: interworkable-tools.md in the material.
OTHERS: nearly every writer takes a file, its digest and a logical target from the maker; none was found whose one format covers making, writing and trying.
FIRST DRAFT, dropped after an independent review of the code: a writer and a starter as two tools. A failed write today restarts the phone and confirms it is back; a writer that knows nothing of starting would lose that, and rules between write, activation and root entry would become claims in a file. Surya has no Android to write from, so its writer stands on a system started from memory.
WALLEYE on paper: its device.toml and its plan files need no change; its commands do, when it moves.
SURYA on paper: images fit by adapters and data, but three things are missing: a part cannot say what stays off (a service, or a file a package brings), the deb adapter has no pin by name for a second suite, and a root cannot be made alone from the device's declaration.
TRAP: the retired lease form is refused by osfact's own version number; in a new crate of version 0.1 it would be accepted again.
Nothing here ran on a phone.

Sources
: rauc-reference,systemd-sysupdate-d,systemd-automatic-boot-assessment,bmaptool-readme,aosp-fastboot-readme,debian-metapackage,martin-package-principles

About
: our-tools-refactor-to-the-canon

Material
: research/osfact/2026-12-23/


<a id="all-tools-as-they-are"></a>
### all-tools-as-they-are

Brief
: Most tools stand alone; land, lpoco-lab, tad's pin mover and the undeclared lpoco family go against the rule; lab, bringup and osfact do three jobs with crossed lines

Project
: linux-phone-oco/docs

Date
: 2026-12-23

Question
: Who uses lab-tools from outside, do lab, bringup and osfact do one job, what is every other tool and bundle, and does the rule hold on all of them?

Found
: Walleye's lab takes each tool at its own pin; surya's leans on lpoco-lab. Making, putting on a phone, and working with a running phone are three jobs; lpoco-lab flash is a third writer and also bakes into images. Only lpoco-lab takes the phone's lock. Nearly every tool is built with argenv, so 'never each other's code' was too strict: a tool may stand on what is beneath it. Bundles: rust-ide-one, ideal-agent and idealkb are declared; the lpoco family and the lab machine's pins are not. Whole: the material.

Sources
: martin-design-principles-and-patterns,ubuntu-metapackages

About
: tools-and-bundles-picture

Material
: research/tools-and-bundles-picture/2026-12-23/


<a id="osfact-debian-root-built-without-docker"></a>
### osfact-debian-root-built-without-docker

Brief
: A pinned small Debian entered by osfact's kind of namespace builds arm64 trixie roots on the lab machine, offline, byte-equal twice, three named packages from testing

Project
: linux-phone-oco/lab-tools

Date
: 2026-12-23

Question
: Can the lab machine build a Debian root with no docker and no root install, twice the same, with testing's three packages for surya?

Found
: Yes, on the lab machine, 2026-12-23, with no network, no docker and no root install. A small Debian (the official trixie-slim layer for amd64, 95e67d9a, and 20 packages, mmdebstrap 1.5.7 among them) was unpacked and entered in the kind of user namespace osfact makes; in it mmdebstrap --mode=root --variant=minbase built arm64 roots, their scripts run by the pinned qemu-aarch64.
ROOTS, each built twice and byte-equal, all four at once in under two minutes: trixie with systemd-sysv, 82 packages, tar 5d923089; the same with testing's tqftpserv 1.3-1, iio-sensor-proxy 3.9-1 and libssc2 0.4.4-2.1, 97 packages, tar b94aaf1f. Read from the root's dpkg status: the three are installed whole and every other package is at trixie's version, with testing forbidden (-1) but for the three names (990).
SOURCES: snapshot.debian.org at 20261218T000000Z; both release files' signatures good by gpgv with the base's keys.
LEARNED: (1) minbase is every package of priority required, not only the essential ones: resolved wrongly by hand, the first build stopped half way at eight missing files; osfact must resolve the set it really installs and name what is missing first. (2) The root's sources.list names whatever the build used, so osfact has to write the real servers. (3) A pack keeps its tool folder's files and list too, so the whole build can be repeated.
NOT SHOWN: that either root starts, in a virtual machine or on a phone. The recipe and the lists are in the material; the files are in ~/lab-material/debian/trial-20261218 (117 packages, the base, three indexes; 113 MB).

Sources
: mmdebstrap-1,snapshot-debian-org,apt-preferences-5

About
: osfact-root-deb

Material
: research/osfact/2026-12-23-debian-trial/


<a id="debian-root-first-start-in-a-virtual-machine"></a>
### debian-root-first-start-in-a-virtual-machine

Brief
: A Debian root of osfact starts in a virtual machine: reached over the cable by key after one fix; two more faults found that no check of the packed root shows

Project
: linux-phone-oco/lab-tools

Date
: 2026-12-23

Question
: Does a Debian root osfact packed start, and does it show what surya-lab's debian/first-start.md asks of a first start?

Found
: Yes, after one fix in osfact. It was the first start of any of our Debian roots, 2026-12-23, under qemu-system-aarch64 with Debian's own arm64 kernel; the page in the material folder has each line of the list with what was seen, and the scripts.
THREE FAULTS, none of which a check of the packed root had shown:
1. No Debian root could be reached over ssh. The root is packed without host keys, and Debian's sshd-keygen.service makes them only at a first boot (ConditionFirstBoot=yes), which the empty machine id of our roots is not. Cured in osfact: branch builder/osfact-first-boot-files-are-made, a drop-in, seen working in a root osfact built.
2. The cable's lease can lock the lab machine out for 12 hours. dnsmasq keeps its leases in /var/lib/misc, the part has one address to give, and a lab machine that comes back with another MAC address gets "no address available". Cured by dhcp-leasefile=/run/dnsmasq.leases in the part's etc/dnsmasq.conf: two starts with two new MAC addresses, a lease each. It is the parts' to change (surya, walleye's lab/usb-access); a root run from memory never showed it.
3. lpoco-health says fail, not skip, for hardware the machine has not: 19 fail, 7 pass, 10 skip, with no device profile given.
THE CABLE'S TIMES, emulated, so only their order says something: usb0 configured 14.7 s after the kernel's start, dnsmasq up at 17.2 s, the lab machine's address 22.5 s after power-on, ssh at 26.7 s. dnsmasq waits for network-online.target, so for NetworkManager-wait-online: under 3 s here, where NetworkManager manages nothing; with Wi-Fi to join it may be much longer. Not tried.
UNITS THAT FAIL WITHOUT THE PHONE: qrtr-ns and tqftpserv (no QRTR in this kernel), qcom-modem-setup (45 s, then "No modem available"). rmtfs stays inactive. No other unit failed.
WHAT IT RAN ON: qemu 11.1.2 from the nix store, /nix/store/xpzp1g6k9328b96c8gwv16kkh5vpysh9-qemu-11.1.2, found there, not installed; nix's clean-up may take it. A lasting proof on CI pins: qemu-system-arm as a .deb of the same dated snapshot, by sha256, unpacked like osfact's own tool folder; the kernel linux-image-6.12.122+deb13-cloud-arm64 6.12.122-1 and busybox-static 1:1.37.0-6+b9 of that snapshot, by sha256 (list-6.txt in the material); and the root's own pins and kept files.
NOT SHOWN: surya's kernel, firmware and drivers; her own two packages and the sensor unit that stands on them; a real USB gadget (a network card named usb0 stood in for it); an upgrade of a package.

About
: osfact-debian-root-starts-in-a-virtual-machine

Material
: research/osfact-debian-root-starts-in-a-virtual-machine/2026-12-23/


<a id="surya-whole-debian-root-starts-in-a-virtual-machine"></a>
### surya-whole-debian-root-starts-in-a-virtual-machine

Brief
: Surya's whole Debian root, her own two packages in it, starts in a virtual machine and holds her list; osfact cannot yet take a package the lab keeps to itself

Project
: linux-phone-oco/lab-tools

Date
: 2026-12-23

Question
: Does surya's root hold her list with her own two packages, NetworkManager's wait kept off, and as two copies side by side?

Found
: Yes. The root with firmware-xiaomi-surya and hexagonrpcd-sns, 211 packages, starts, and every line of surya-lab's debian/first-start.md that a virtual machine can answer holds, but for one: lpoco-health's word for missing hardware (first round; not asked again). The sensor unit is skipped, its writable copy is made and owned by fastrpc, and a file put in it by hand is there after a second start; two copies started side by side differ in keys and machine id; a lab machine with a new MAC address gets its lease. Only tqftpserv and qcom-modem-setup fail, for want of the modem.
With NetworkManager-wait-online kept off nothing but dnsmasq asks for the network being online. It was no faster here, 24.6 s to the lab machine's address: NetworkManager had nothing to wait for in either round.
A GAP: osfact has no way to take a package file the lab keeps to itself. A throwaway signed repository on this machine did it for the trial, and the root then names an address no phone can reach.
Still only the phone shows: surya's kernel and drivers, the sound processor, a real USB gadget.
The build was removed after the record: it held the firmware, which may not leave the lab machine.

About
: osfact-debian-root-starts-in-a-virtual-machine

Material
: research/osfact-debian-root-starts-in-a-virtual-machine/2026-12-23/


<a id="lab-layout-proposed"></a>
### lab-layout-proposed

Brief
: Proposed: a phone's lab holds declarations and tries only; what the next phone would copy is lab-tools'; build/, tools/, dt/, patches/ and provision/ go

Project
: linux-phone-oco/docs

Date
: 2026-12-23

Question
: Which folders has a phone's lab, what belongs in each, and what belongs in lab-tools instead?

Found
: # One layout for a phone's lab: a proposal

**A proposal, not agreed yet.** Made 2026-12-23 by surya's lane for walleye's, on the author's word that both labs are cleaned. Once agreed it
becomes a decision here and goes into `device-template`; a lab then points to it and says only where it differs, and why.

## The rule

A lab says what is true of **one phone**, and what a person or keeper **runs on it**. How a kernel is built, a root packed, an image made or a
start guarded is the same for every phone and lives in lab-tools. One question decides a file: **would the next phone copy it?** Then it is
lab-tools', or a shared part. Would nobody ever need it again? Then git's history has it.

Three things follow. A lab holds declarations, not builders. It has programs only for its tries, in Rust, in one crate. What a build puts out is
outside git, and the lab names it by sha256.

## The folders

| Folder | What belongs in it | What does not |
|---|---|---|
| `device.toml` | the phone as facts, and the values its procedures use: one place for each | prose about old systems; a value a tool can read off the phone |
| `parts/` | what one piece of the root needs, as osfact reads it: `parts/PART.toml`, the lab's own in `parts/lab/`; `[[composition]]` names the proven ones | a part another phone would name the same: lab-tools' `parts/` |
| `rootfs/PART/` | the files a part lays into the root, each at the path it has there; ends when a part can take a file by name (docs `osfact-small-gaps-from-surya`) | a whole root, packages lists, runlevels |
| `packages/NAME/` | what a distribution lacks and only this phone needs: control file, patch, pinned source | the script that packs or checks them: lab-tools (`arm64-debian-root-check-tool`, `lpoco layer`) |
| `kernel/` | `topics.toml` and the phone's config | patches and device trees: topic branches of the kernel fork |
| `procedures/` | one whole try per file, `NAME.rs`, run as one command; its steps in the one crate `procedures/steps`; the text a person follows, `NAME.md` | shell with logic; a program that is not a try |
| `tests/` | by where they run: `ci/`, `host/` (the lab's declarations agree with each other), `health/` (this phone's own checks), `results/` (written by `lpoco lab`) | a check every phone needs: the shared suite |
| `research/ABOUT/DATE/` | the material behind a research row | run logs nobody cites |
| the base: `data/`, `queries/`, `records/`, `docs/`, `tables.toml`, `idealkb.toml`, `devicebase.toml`, `bin/` | as idealkb and docs lay them; `bin/` only for its install scripts | anything of the phone's |

**Not in a lab at all:** `build/`, `tools/`, `dt/`, `patches/`, `provision/`, and trial folders named by a subject (`sleep/`, `adsp/`, `ui/`).

## Where each of those goes

| Today | Goes to |
|---|---|
| a script that builds a kernel, an initramfs or an image | the shared tool: `lpoco bringup kernel` and `initramfs`, `osfact`; a lab's init is generated, with its programs in `[[boot.start]]`. Where the tool cannot do it yet, an item at lab-tools and the script stays, naming that item |
| a program of the lab's own under `tools/` | a step in `procedures/steps`, if only a try uses it; lab-tools under a neutral name, if the next phone would (as the petter and the restart tool did today) |
| a device tree or a kernel patch | a topic branch, named in `kernel/topics.toml` |
| what a fresh phone is given | a part |
| a trial of November | research, if a row cites it; else history |

## Outside git, on the lab machine

| Place | What |
|---|---|
| `~/.local/share/devlab/CODENAME/` | what must last: `way-back/`, `kernel/RELEASE/`, `packages/`, `root/VERSION/`, images, `tools/`, private read-offs; each folder with its `SHA256SUMS`. A lab reaches it by a link `build/NAME`, kept out of git |
| `~/.config/devlab/CODENAME/`, `~/lab-material/` | secrets and keys, mode 600 |
| `$AGENT_BUILD` | everything else a run puts out: gone after it |

`~/Projects/walleye-build` and `~/Projects/surya-audio` came before this; what an image or a way back needs moves over when it is next made.

## Both labs beside it

| | surya | walleye |
|---|---|---|
| fits already | `parts/`, `rootfs/PART/`, `kernel/`, `procedures/` with one crate, the base | `parts/`, `kernel/`, `procedures/` with one crate, the base |
| goes | `adsp/`, `sleep/`, `ui/`, `dt/`, `patches/`, `provision/`; `debian/` becomes `packages/` and lab-tools' tool | `build/` (147 files, many inits), `tools/` (19 programs), `dt/`, `provision/`, the old Alpine `rootfs/`; walleye's lane says what each becomes |
| its own, on purpose | no second slot: the way back is a kept image; an old system on the storage until the wipe | two slots with stock Android on one: `boot-chain.toml`, which partitions no flash may touch, and the tries from Android |

## Open, for walleye's lane

1. `packages/` as the folder's name: both labs now make .debs, and walleye packs .apk as well.
2. `boot-chain.toml`: a file of its own, or a table of `device.toml`? Every phone has partitions no flash may touch.
3. `tests/host` is 189 shell files at walleye. Is a check that two declarations agree a test in `procedures/steps`, as surya does it, or shell?
4. The place outside git: is `~/.local/share/devlab/CODENAME/` right for images of tens of gigabytes?
5. What in `build/` and `tools/` has no shared tool yet: that list is lab-tools' work, and the most useful thing both cleanings can give it.

About
: device-template

Material
: research/device-template/2026-12-23-lab-layout/


<a id="coordinator-how-it-stands"></a>
### coordinator-how-it-stands

Brief
: Top Coordinator, 2026-12-23: walleye's modem online, surya's own Debian starts in a VM, osfact split from its installer; both phone labs being cleaned; four things wait on the author

Project
: linux-phone-oco/docs

Date
: 2026-12-23

Question
: How do the lanes stand, and what must the next Top Coordinator know?

Found
: Hand-over of the Top Coordinator (c-t-o--coordinator--top--owner). Renewed at stable points; between them its working notes are beside its brief. Check each line against main and the queues.

HOW THIS ROLE WORKS: ideal-agent's coordinator card (0.3.125): reads the work before it relays it, looks for what is stuck, goes after what rested on a fallen premise. What waits on the author is one of four things: his hands, money, a post in his name, a word on direction (ideal-agent decision 2026-12-23-four-things-wait-on-the-author). His go before anything is written to surya stands.

WALLEYE: the modem is online under our Linux (run 46); the first run with a SIM is built and waits only on the card. The charger check passes on the proven root (run 47). osfact 0.54.0; its osfact, lpoco-bringup and lpoco-lab edges are held until the Top's word, since the installer becomes a tool of its own (image-install) and walleye moves there by a migration. Its repository is being cleaned by the inventory of #2110, one group per landing.
SURYA: Debian is decided, a clean replacement. Its trial root starts in a virtual machine; its small image is landed and a keeper starts it from memory, no person beside the phone. Then the Debian root from memory. The wipe waits on the author's go and on a second copy of the stock image off the lab machine's one disk.
LAB-TOOLS: osfact is split: it makes images, image-install puts them on a device (built, landing). Next: the health check for both Debian roots (arm64 packages, skip for hardware a machine has not), then the device packages.
ONE-OVERVIEW: public, with layouts to choose and the canon's judgements; its next three questions are in its hand-over.

LEARNED ON 2026-12-23: freed is not started: an item without a rank is taken by nobody. A visit or hold that is called off leaves traces in pins, timers, pages and queues; look for them the same hour. A role subagent's compaction overwrote its parent session's role (reported to ideal-agent with evidence).

About
: agent-folder


<a id="init-hands-over-to-a-root"></a>
### init-hands-over-to-a-root

Brief
: PID 1 of the shared init hands over to a root, proven in VMs with surya's kernel, ramdisk and root; a root busybox cannot start would panic, so the check is wide; not run on a phone

Project
: linux-phone-oco/lab-tools

Date
: 2026-12-23

Question
: How does the shared bring-up init hand a phone over to a full root without losing its watchdog, and what of walleye's own solution does it take?

Found
: [boot] hand_over = true: switch_root in the image's shell asks PID 1 (walleye's shape), which checks the root (mount point of another filesystem, not noexec or under /proc /sys /dev, program for this machine, interpreter, loader, libraries), answers 0 or 2 with why, ends udhcpd, telnetd and terminal shells, moves /proc /sys /dev and runs busybox switch_root. The petter (--root ROOT, beat at most 2 s) keeps the watchdog open and reads the lease on the root's own /run; its hard limit counts from boot. A process whose standard input is not a terminal stays (surya's kmsg sender). In QEMU with surya's kernel, small ramdisk, packed root and image-install 0.1.0: systemd running, lease renewed past the window; let go, it restarts. One broken run was image-install's 60 s limit on unpacking under an emulated, loaded CPU, before any ask. Not on a phone.

About
: init-hands-over-to-a-root

Material
: research/init-hands-over-to-a-root/2026-12-23/


<a id="phone-lab-layout-look-around"></a>
### phone-lab-layout-look-around

Brief
: One flow and one lab layout read off both labs at main: walleye's 405 lines of images hold 3 in use; others split device facts from tools and count tries, not state

Project
: linux-phone-oco/docs

Date
: 2026-12-23

Question
: What does a phone's lab really hold and read today, how do others split device facts from tooling and fall back after a failed start, and so what one layout and one flow to the default fit both labs?

Found
: Read at origin/main, 2026-12-23, by a steward with both lane coordinators' answers (material: one-flow-and-lab-layout.md, walleye-proven-5-gaps.md, surya-facts.md). Walleye's device.toml is 915 lines; [images.*] 405 lines for 34 images: 3 the chain in use (N, its lease image, N-1), 11 live tries a procedure boots, 12 kept as control or ancestry, 6 read by nothing live, 2 programs. Surya keeps 240 run reports (4.4 MB) in git. core, lab/usb-access and lab/health exist in both labs in one shape. Others: postmarketOS pmaports (device-, firmware-, linux- packages, deviceinfo schema, archived/), AOSP and LineageOS (device/VENDOR/NAME, vendor/, kernel/ trees), Android A/B boot-control with retry counts, systemd-boot boot counting and bless-boot, RAUC and Mender, ostree/bootc, ChromeOS and NixOS generations (their separate-state half dropped, by the author's correction): take the tries, the counting at the bootloader and the fall-back, and keep no state of our own. rmtfs runs -r on both phones, so the modem needs no kept state. Not known yet: surya's recovery start, whether fastboot boot touches slot state, walleye's ABL branch, a base-only surya kernel's 35 checks (section 11).

About
: one-flow-to-the-default

Material
: research/bringup/2026-12-23/


<a id="lab-tools-how-it-stands"></a>
### lab-tools-how-it-stands

Brief
: lab-tools 2026-12-23 late: main f6be965d, osfact 0.61.1, lpoco 0.65.3; nothing in flight; the renewed owner starts at rank 2, a phone without slots

Project
: linux-phone-oco/lab-tools

Date
: 2026-12-23

Question
: Where does lab-tools stand when its owner renews on the night of 2026-12-23, and what does the renewed owner take first?

Found
: STATE AT RENEWAL, 2026-12-23 late: lab-tools origin/main f6be965d - osfact 0.61.1, lpoco family 0.65.3, lpoco-manifest 0.71.2, lpoco-attended 0.47.50 (0.47.51 is release PR #908, on lpoco-manifest 0.71.2 by #907, which another landed; the host timer lands it: read it back and tell surya's coordinator), image-install 0.1.0, image-set 0.1.0. Since the list below was written: lpoco-health-lab-pieces-asks-the-package-tool is DONE (#905, lpoco-health 0.65.3, arm64 .deb sums in its row and with surya's coordinator). No build, branch, worktree or process of this owner is in flight.
THE ORDER NOW, orchestration's ranks on docs main (the Top's word; this replaces the order in the next paragraph where they differ): rank 2 osfact-writes-a-phone-without-slots with image-install-plan-names-its-declaration (image-install's work: a named partition written and read back by partlabel alone, wrong names and sizes refused, the way back's files and sums asked first, shown on a virtual machine's disks; surya-lab item surya-write-read-back has what surya needs); rank 3 osfact-image-carries-its-date-as-the-clocks-floor, then lpoco-health-report-says-what-its-clock-rests-on (two crates, two landings; agree osfact's files with the osfact builder b-of-it-2, local_f4e036d8-f6fd-4595-b21e-8276c2dd29a3); rank 4 console-readable-on-debian - nothing to build, open until surya's health run passes it - and kernel-gate-in-lab-tools; rank 5 devlab-judges-against-n; rank 6 refactor-attended-lib-is-the-whole-runner - finished 2026-12-20 on branch builder/refactor-attended-lib-is-the-whole-runner at 148adb10 (its worktree of that name is still there) with 27 golden runs, forgotten in the pause, and it ages with every lpoco-attended release: rebase it on main (attended/ has moved: the lpoco-manifest pin, several releases), run the golden runs again, have it reviewed, land, before the promote procedure; rank 7 promote-procedure with lease-petter-falls-back-to-a-choice; rank 8 shared-parts-before-hardware (decision 2026-12-23-one-lab-layout-and-the-flow-to-the-default). After surya's points also health-sound-checks-without-a-graphical-session (6).
HOW THIS OWNER WORKED, for the next: each item to a builder subagent with the row whole, the files' owner's terms and a stop before landing; a programmer review inside it; the owner reads the diff, lands one at a time, reads the release back from the tags and the assets against their sums, records, and sends the lab its versions. A pin of lpoco-attended moves by rhizoid's bump PR alone.
FIRST FOR THE RENEWED OWNER, the Top's order of 2026-12-23 night - surya's road to the wipe (surya-lab procedures/road-to-the-wipe.md) waits on lab-tools for these, in this order: (1) lpoco-health-lab-pieces-asks-the-package-tool - in work: a builder subagent of this owner is on branch builder/lpoco-health-lab-pieces-asks-the-package-tool (worktree of that name), committed and not landed when done; read its diff, land it, read the lpoco-health release and its arm64 .deb sums back, tell surya's coordinator. (2) osfact-writes-a-phone-without-slots: a named partition written and read back by image-install, wrong names and sizes refused, by partlabel alone (sdX letters move on surya), shown on a virtual machine's disks; image-install-plan-names-its-declaration belongs with it (ask before the write). (3) The clock: osfact-image-carries-its-date-as-the-clocks-floor, then lpoco-health-report-says-what-its-clock-rests-on. (4) console/readable's Debian mapping: read on lab-tools main 4d5078cf, it is there - font-terminus maps to console-setup-linux in Debian's [names.packages], kbd and libdrm-tests are Debian's own names, lpoco-console-scale's arm64 .deb is on each lpoco-health release and its unit has an [Install] - so surya takes the part with [package_files]; nothing to build unless its next root says otherwise. After these: health-sound-checks-without-a-graphical-session (surya's sound part comes in a few runs). BUILDS ON THE LAB MACHINE, the Top's word: low priority while the author may be at it - nice, idle I/O, at most half the cores; a land's own make land-check runs whole, so start one landing at a time.
SHOWN ON A PHONE 2026-12-23: surya's Debian root started from memory on the first try on lpoco-bringup 0.65.0's hand-over, lpoco-lease-petter, image-install 0.1.0 and the lpoco-health .deb of 0.64.2 (the numbers are surya-lab's research).
Hand-over of b-lt-o--builder--lab-tools--owner (the session the scheduled lab-tools-builder task started on 2026-12-23 and orchestration renewed into; it reports to o-lpoco-o--orchestrator--linux-phone-oco--owner, who starts the renewed owner from this row). Read back from lab-tools origin/main 4d5078cf: osfact 0.61.1, image-install 0.1.0, image-set 0.1.0, lpoco family 0.65.2, lpoco-manifest 0.71.2, lpoco-attended 0.47.50 (pins lpoco-manifest 0.71.0), lpoco-lease-petter 0.2.0.
LANDED by this owner on 2026-12-23, each diff read first: #874 udev and kmod (osfact 0.57.0); rhizoid's pin bumps #877, #883, #898 with lpoco-attended 0.47.46, 0.47.47, 0.47.50; b-of-it-2's #879 and #881; landing 4, #885 image-install (osfact 0.59.0); #888 no-declaration in lpoco-health; #890 the arm64 .debs on the lpoco-health release (from 0.64.2 on); #896 the notify test; #900 a timer-carried service on systemd (osfact 0.61.0); #902 the boot image made at pack time (lpoco-layer 0.65.2, osfact 0.61.1). Landed by others and released here: #891 and #893 (pin bumps), #895 init-hands-over-to-a-root by the Top's builder (lpoco-bringup 0.65.0, osfact 0.60.0). The items are recorded done with their proofs; each of the two last was built by a builder subagent, reviewed by a programmer subagent and read by the owner.
OPEN: #904, rhizoid's bump of lpoco-attended's pin to lpoco-manifest 0.71.1 (main has 0.71.2 since; whether it lands or the next one is orchestration's word). #795 (host timers) stays open, its item paused. No worktree, branch or process of this owner is left; builder/refactor-attended-lib-is-the-whole-runner is another's.
QUEUE, by orchestration's rank: image-install-plan-names-its-declaration (5, the Top's: ask before the write), fastboot-asks-the-product (5), then the rows the picking query gives. Filed this day and not built: bootimg-made-on-the-phone-by-a-program, neard-deb-needs-its-source-beside-it (orchestration weighs it: walleye may take Debian's own neard), release-plz-bumps-lease-petter-for-others-changes. Rows with what was read: init-says-ready-without-usb0 (still so on 2026-12-23 before #895; read again), osfact-file-names-its-reader (no second case).
FOR THE LABS: surya has every version and sum from this owner (lpoco-attended 0.47.50, osfact 0.61.0's binary and Debian file sums, the lpoco-health .debs of 0.64.2); walleye's coordinator gets image-install's version from the Top, and for its Debian root needs osfact 0.61.x (the timer), the lpoco-health and lpoco-console-scale .debs of an lpoco-health release, and for its device .debs what lpoco-layer-pack-device-debs-whole's row lists.
HOLDS: walleye's osfact, lpoco-bringup and lpoco-lab edges are held; surya's osfact and image-install pins are held on docs' main; move no pin by hand.
WAYS learned this day: a background land prints nothing while its local make land-check runs (10 to 15 minutes now, the hand-over's tests start virtual machines) - an empty output is not a dead land, and a second land on the same branch races the first. After every release main's Cargo.lock moves: a branch cut before it is rebased, main's lock taken and cargo metadata run, before land; a pull request left conflicting gets no CI run at all (land then says no checks appeared). rhizoid opens a bump as a draft when its gate fails: read the gate's output, and if it was a fetch failure mark it ready (gh pr ready) and land. The lpoco-attended pin line conflicts on rebase after each lpoco-attended release: keep main's version, the branch's tag. A Release run can fail on GitHub's side (createCommitOnBranch): re-run the failed job once. A CI job can stall in apt-get on the runner: cancel and re-run it, then read main's CI on the merge commit, since land merged while the re-run was in progress (told to ideal-agent's owner). The real Debian build job now takes about 15 minutes of its 30. Messages to a session need its whole id.

About
: osfact-boot-and-pack


<a id="attended-reply-path-on-a-real-ntfy-server"></a>
### attended-reply-path-on-a-real-ntfy-server

Brief
: lpoco-attended 0.47.51 against a real ntfy 2.26.0 on 127.0.0.1: one publish with its button parsed, another id's reply ignored, the prompt's own reply ends the ask as by: ntfy

Project
: linux-phone-oco/lab-tools

Date
: 2026-12-23

Question
: Does ask_author's reply path work against a real ntfy server, not only the test's stand-in?

Found
: On the lab machine, lab-tools main ebbd51c9 (lpoco-attended 0.47.51), ntfy-sh 2.26.0 from lab-tools' nixpkgs pin, served on 127.0.0.1 with a message cache, topics of its own, no token; the example procedure with the test's stand-in phone; no phone and no topic of the author's (live.sh is the whole run). The server stored one message on the topic: title 'ask the author: ...', body do/check/until/reply, and the Actions header parsed into one http action, label ok, method POST, url SERVER/REPLY_TOPIC, body 'ID ok', clear true (published.jsonl). A reply '0-0 a blank screen' left the run waiting 8 s later; a POST of 'ID ok' to the reply topic - what the button's action says - ended the ask within 3 s: 'answer: ok; by: ntfy', all steps passed, exit 0 (run.log, replies.jsonl). since= with the publish's own time field returned both replies. Not measured: a tap of the button in the phone's app, and a server that needs the token to read the reply topic.

About
: attended-ask-author-direct

Material
: research/attended-ask-author-direct/2026-12-23/
