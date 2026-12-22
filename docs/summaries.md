<!-- Generated from data/ by tad. Do not edit by hand. -->

# Summaries

### Row 1

About
: audio-mic

Date
: 2026-11-17

Says
: Both built-in microphones of surya work on mainline (2026-11-17): the bottom one (AMIC1) on the WCD9375's ADC1, the top one (AMIC3) on ADC2 at INP3 with its own master port 3, over the TX SoundWire bus (capture DAI 1), the TX macro's decimators and the DSP's TX_CODEC_DMA_TX_3; the sound server records them through UCM's Mic and TopMic. The phone proves it every boot: mic-hears-speaker and mic-top-hears-speaker find a soft 1 kHz beep 40-60 dB above the noise. Kernel: linux-phone-oco/linux test/surya-mic, four WCD9375 fixes (PRs 3-6). Decision 2026-11-17-microphones-analog-wcd-path, resting on microphones-are-analog. Dead ends, not to retry: DMICs and the VA macro's path - surya has no digital mics (the DMIC routes were Qualcomm's QRD board) and this ADSP refuses the VA port (bolero-v1-capture-family); start-up ringing then exact zeros means no input reaches the decimator - look at the SoundWire stream, not the DMA (mic-zeros-meant-no-input); the codec's sleep pin state pulled it off the bus (microphone-codec-drops-off). Test kernels are built from pushed branches (2026-11-17-test-kernels-from-branches). Open: upstream through sm7150-mainline PR 60 (mic-upstream); the headset mic not yet tried (verify-headphone-mic-earpiece). Pixel 2 and 2 XL: not known yet.

Condenses
: 2026-11-11-microphone-nearly, 2026-11-11-placed-word, 2026-11-11-recording-tries, 2026-11-11-the-codec-comes-up, 2026-11-11-the-microphone-frontier, 2026-11-11-the-recording-map, 2026-11-11-two-recording-tries, 2026-11-17-microphones-analog-wcd-path, 2026-11-17-research-microphones, 2026-11-17-test-kernels-from-branches, bolero-v1-capture-family, mic-zeros-meant-no-input, microphone-codec-drops-off, microphones-are-analog


### Row 2

About
: lpoco-health

Date
: 2026-11-17

Says
: lpoco-health is linux-phone-oco's one health suite, shipped on the phone (renamed from devlab-health, same checks and results). Shell checks print pass|fail|skip lines; a static Rust runner gathers them into the test_results shape. What the phone finds out itself (no SIM, no modem, no network) is a detected condition reported as a skip; what somebody chooses is a switch (lpoco-health off TEST --reason ..., on, list) kept on the phone with who and when. Docs hold only hardware facts and results. Provisioned by devlab suite put now (lab-built runner; migrates old reports) until the Alpine package can be signed. Carried by research 2026-11-17-lpoco-health-landscape, decision 2026-11-17-lpoco-health, backlog lpoco-health (on the phone queue), lab-tools #75.

Condenses
: 2026-11-17-lpoco-health, 2026-11-17-lpoco-health-landscape


### Row 3

About
: google-walleye

Date
: 2026-11-17

Says
: Nothing runs on walleye yet; the phone is in fastboot, unlocked, A/B, bootloader mw8998-003.0085.00, nothing written (walleye-fastboot-first, google-walleye-bootloader-first-look). Mainline v7.3 has no Google board; kcxt's walleye dts is a 13-line stub; porthole's mainline-7.2.2 kernel (263 patches) is a working Pixel 2 XL port whose walleye board file nobody has run (walleye-mainline-prior-art). Walleye's parts (S6E3FA5 command-mode panel, Synaptics touch, WCD934x + TAS2557, DRV2624, PMI8998 charger/gauge) are in google-walleye-vendor-kernel-hardware; what mainline already has and lacks is walleye-mainline-reuse. First boot: v0 boot.img, dtb appended with qcom,msm-id 0x124/0x20001, no bootargs in the dts, USB 2.0 gadget as the only sign of life (walleye-first-boot-recipe); unknown: walleye's boot.img header, whether fastboot boot works with a mainline dtb and the dtbo. Decision 2026-11-17-walleye-first-kernel: v7.3 + a minimal own dts; eight items with proofs in the walleye backlog (walleye-kernel-dts first).

Condenses
: 2026-11-17-walleye-first-kernel, 2026-11-17-walleye-lane-started, 2026-11-17-walleye-mainline-research, 2026-11-17-walleye-vendor-research, google-walleye-android-reference-public, google-walleye-bootloader-first-look, google-walleye-how-it-stands, google-walleye-how-others-booted, google-walleye-vendor-kernel-hardware, walleye-fastboot-first, walleye-first-boot-recipe, walleye-lab-repo, walleye-mainline-prior-art, walleye-mainline-reuse, walleye-shortest-path


### Row 4

About
: deep-sleep

Date
: 2026-11-17

Says
: Surya does not reach the SoC floor: after real 15 s s2idle cycles (cluster state 0x4100c244 taken, CX/MX votes 0, sleep set clean but SH0 x=1,y=3) cxsd, aosd and ddr read 0; wake and way back are solved (decisions 2026-11-17-way-back, serial-wakeup-off). Ruled out by measurement: cluster parameters and a stopped audio DSP / all DSPs - but those were stops of DSPs that had run, so latched votes are not excluded. Others reach the floor on mainline s2idle only by removing holders (research 2026-11-17-floor-research); the path is decision 2026-11-17-floor-research-path: read what is held (cmdline, clocks, icc), boot with DSPs never started, then subtract WLAN, USB, the SH0 owner, one per cycle, each judged by way-back.sh cycle 15 bt-on and the soc-sleeps check, which fails until the floor. Not known yet: the holder; whether this firmware fills the counters (adsp 0, apss/display/gpu empty); standby current (sleep-standby-current).

Condenses
: 2026-11-10-suspend-crash-found, 2026-11-10-usb-flapping, 2026-11-17-1225-how-the-phone-stands, 2026-11-17-1500-sleep-wake-uart, 2026-11-17-1530-lpoco-health-on-the-phone, 2026-11-17-1550-lpoco-health-v017, 2026-11-17-1620-how-the-phone-stands, 2026-11-17-1650-how-the-phone-stands, 2026-11-17-a-coordinator-per-lane, 2026-11-17-adsp-is-not-the-floor, 2026-11-17-adsp-stopped-cx-aosd-ddr-stay-0, 2026-11-17-cluster-params-are-not-the-floor, 2026-11-17-cluster-params-clean-yet-no-collapse, 2026-11-17-deep-sleep-measured-s2idle, 2026-11-17-deep-sleep-researched, 2026-11-17-deep-sleep-way-back, 2026-11-17-floor-research, 2026-11-17-floor-research-path, 2026-11-17-keeper-6-adsp-floor, 2026-11-17-qca-uart-wake-across-suspend, 2026-11-17-serial-wakeup-off, 2026-11-17-sleep-adsp-awake-first-try, 2026-11-17-surya-first-s2idle-cycle, 2026-11-17-surya-s2idle-bt-blocked-hang, 2026-11-17-surya-s2idle-wakes-at-once, 2026-11-17-surya-way-back-inventory, 2026-11-17-the-macro-hw-vote-release-stays-out-of-the-kept, 2026-11-17-way-back-decided, 2026-11-17-way-back-measured, 2026-11-17-way-back-proven, dropping-the-lpass-macros-hw-votes-at-runtime, qcom-sleep-blockers, qcom-sleep-path, qcom-wake-for-calls, sleep-other-ways, sm7150-cluster-params, surya-sleep-measured


### Row 5

About
: phone-side-pieces

Date
: 2026-11-18

Says
: Phone-side pieces (what lpoco puts on a phone) are decided, not built. Every lab phone's pieces ride the lab-tools package - the keep-awake first, as lpoco-health awake (lpoco-awake) - and walleye's gadget init and ACM console go under lpoco bringup (bringup-generic-init); a device names roof pieces by token and keeps only its own files (decision 2026-11-18-phone-side-pieces-under-the-roof). Drift is named, not trusted: the phone reports each package version and each declared file's git blob id every boot (health-reports-pieces), and lpoco host check names a stale one from the last gathered report (phone-pieces-drift-named, its failing test written first; text in research/phone-side-pieces/2026-11-18/). device.toml stays data, declared once in Rust with a schema projected per release (decision 2026-11-18-device-manifest-schema-from-rust, manifest-one-schema and one row per device repository). Upstream: three questions (sxmo autosuspend backoff, sxmo suspend stops by profile, qcom_wdt armed in suspend) wait on the author's word. Hand-over: phone-side-pieces-how-it-stands.

Condenses
: 2026-11-18-device-manifest-schema-from-rust, 2026-11-18-phone-side-pieces-under-the-roof, 2026-11-18-research-phone-side-pieces, device-declaration-typed-landscape, phone-side-pieces-how-it-stands, phone-side-pieces-landscape


### Row 6

About
: upstream-forks

Date
: 2026-11-18

Says
: Our forks live under the author's account - grenudi/sxmo-utils (fork-sxmo-utils, a mirror of sr.ht) and grenudi/linux (fork-linux), transferred from the organisation so one history stays (decision 2026-11-18-upstream-forks, research upstream-forks-landscape). Each upstream item is a topic branch off the untouched tracking branch; a never-rebased lab/test branch is what phones run - sxmo-utils as a tagged lab apk (sxmo-utils-lab-apk), kernels by each lab's route. One upstreams lane coordinates (upstreams-lane, waiting on orchestration). Written, unsent, each waiting on its phone proof then the author's word: the sxmo series of three (sxmo-autosuspend-backoff, sxmo-suspend-stop-by-profile, sxmo-surya-sensors-suspend; research sxmo-suspend-fixes; spec in the series) and the RFC kernel series pmic-wdt-wake-in-suspend, which supersedes qcom-wdt-armed-in-suspend (research pmic-wdt-way-back; proofs surya-pmic-wdt-proof, walleye-pmic-wdt-proof in the device bases). rhizoid is not used yet; what it needs went to it as rhizoid-carries-mail-forks.

Condenses
: 2026-11-18-upstream-forks, sxmo-suspend-fixes, upstream-forks-landscape


### Row 7

About
: base-graph

Date
: 2026-11-18

Says
: The repository graph (idealkb, docs, device-template, the device bases, lab-tools' pins, the forks) was measured on 2026-11-18 (research base-graph-measured): 12 edges, 3 moved by a job, 6 by hand, 5 behind; nothing carries a change up - own is a one-way exit, an edited followed file stops at a person - and the parts contract is declared by the template and read by docs. The world (base-graph-world) offers no Rust or shell tool for root-level files both ways (copybara only, JVM) and four rules: one owner per file, named overrides with a status, pins per ancestor, a scheduled integrator report. Decided 2026-11-18-device-layer-from-docs: idealkb -> docs -> every device base, docs giving the device layer from device-layer/, the template a follower keeping its seed files; own needs an item; edits go up as PRs; graph-drift.sh daily; forks tracked daily; git-rhizoid after, by conformance. Nothing built yet: graph-drift.sh 36 FAIL; next idealkb's from-prefix (upstream item), then device-layer-in-docs (backlog base-graph). How it stands: base-graph-how-it-stands.

Condenses
: 2026-11-18-rhizoid-graph-research, base-graph-how-it-stands, base-graph-measured, base-graph-world


### Row 8

About
: device-template

Date
: 2026-11-18

Says
: device-template (made 2026-11-17 as a GitHub template from what surya proved; a lab holds data, tools are lpoco's) has two children, surya-lab (re-based by hand) and google-walleye-lab (Use this template). Its 10 statements and 4 device tables reach them only by hand; the pin is a date (research device-template-drift-measured, template-drift.sh). Decision 2026-11-18-device-template-follows-by-release (the template releases and is followed) is superseded by 2026-11-18-device-layer-from-docs: the device layer comes from docs (device-layer-in-docs), so a contract such as parts or steps has one home beside the feed that reads it; the template becomes a device base like the others, pinning idealkb and docs and keeping its made-once seed files (template-classifies-its-files, template-follows-docs); the labs follow docs (surya-follows-template, walleye-follows-template); template-releases and template-followed-by-update-pins are closed, not done. The manifest's shape is the schema's (template-manifest-schema). The whole graph: summary base-graph.

Condenses
: 2026-11-18-device-layer-from-docs, 2026-11-18-device-template-follows-by-release, 2026-11-18-template-research, device-template-drift-measured, device-template-follow-world, device-template-how-it-stands


### Row 9

About
: bringup-steps

Date
: 2026-11-18

Says
: Bring-up steps are data: docs keeps the generic steps (bringup_stages, bringup_steps, bringup_step_edges; goal steps linux-runs, daily-usable-phone, complete-phone), each device base claims its own status per step (steps table and record step in docs' device layer, released in 0.18.0; data/steps.json, steps = 1 in its devicebase.toml), and docs pulls the claims into step_status (feed-device-steps; unclaimed, invalid or unreadable reads unknown, not known yet, with why). Read with tad q bringup-chain [--device] [--goal STEP] and tad q milestone-steps (milestones name step:ID@DEVICE, a goal derived from its needs; surya-daily-phone). Kept whole by make verify: test-steps-contract, test-feed-device-steps, check-bringup-steps, test-bringup-chain-goal, test-milestone-steps. Decisions 2026-11-18-bringup-steps-generic-in-docs-status-in-each-base and ...-phone-stages-and-goal-steps; research bringup-steps-landscape, -coverage-map, -phone-stages; tad q prior-art. No base has claimed yet: bringup-chain-walleye.sh and daily-phone.sh fail for want of claims (every step unknown). Waiting: the lanes' claims (walleye-steps-claimed, surya-steps-claimed, each needs steps = 1), the guidebook, helper map and runner.

Condenses
: 2026-11-18-author-yes-bringup-steps, 2026-11-18-bringup-steps-generic-in-docs-status-in-each-base, 2026-11-18-bringup-steps-off-side, 2026-11-18-bringup-steps-phone-stages-and-goal-steps, 2026-11-18-docs-builder-bringup-chain-goal, 2026-11-18-docs-builder-bringup-shape-check, 2026-11-18-docs-builder-components-for-the-phone-steps, 2026-11-18-docs-builder-feed-device-steps, 2026-11-18-docs-builder-milestones-name-goal-steps, 2026-11-18-docs-builder-milestones-name-steps, 2026-11-18-docs-builder-tad-q-prior-art, 2026-11-18-docs-builder-the-landscape-record, 2026-11-18-docs-builder-the-steps-contract-in-docs-device, 2026-11-18-phone-stages-research, 2026-11-18-research-bringup-steps, bringup-steps-coverage-map, bringup-steps-how-it-stands, bringup-steps-landscape, bringup-steps-phone-stages


### Row 10

About
: nura-relation

Date
: 2026-11-19

Says
: Nura (postmarketOS until 2026-09-27) is the distribution surya runs whole - the v26.06 image, the generic qcom-sm7150 port, its sm7150-mainline kernel package, the UI packages - and lpoco lab kernel boots by its names (pmos.conf, the postmarketOS title). walleye runs no Nura yet. We redistribute nothing of Nura's; we redistribute sxmo-utils (AGPL-3.0-only) on our apk page, whose source directions are missing. Nura forbids AI-made contributions, so agents send or prepare nothing for it; giving back directly is the author's own act. Recorded in landscape nura and upstream nura-pmaports (research nura-relation-how-it-stands, decision 2026-11-19-nura-relation). Open: apk-pages-origin-licence, built-on-nura-line, surya-base-image-named, lpoco-nura-names-one-place, nura-give-back-by-hand (waits on the author).

Condenses
: 2026-11-19-nura-relation, nura-relation-how-it-stands


### Row 11

About
: agent-folder

Date
: 2026-11-28

Says
: How linux-phone-oco's agents work the conveyor. One agent at a time across the project (2026-11-24-one-agent-at-a-time); lanes run by coordinators that start launcher sessions (builder, keeper, research) from their queues; the lanes waker nudges a stalled lane hourly and a session running with no activity 30 min counts as stalled (2026-11-19-running-is-not-moving). Measured 2026-11-28 (research flow-gaps-from-a-working-piece-to-the-phone): the lanes stood idle 35% of a day, 55% of the long gaps waiting on the hourly waker. So a hand-off now starts on the report, archiving after, the waker only a safety net (2026-11-28-a-hand-off-starts-on-the-report, backlog flow-hand-off-on-the-report); release bump PRs land without a session (2026-11-28-bump-prs-land-without-a-session); land re-runs a completed stuck run (2026-11-28-land-reruns-a-completed-stuck-run); the gaps measured daily (flow-gap-measured-daily). Earlier: roles read stale shared clones (stale-clones-where-roles-read).

Condenses
: 2026-11-17-a-backlog-item-names-its-device, 2026-11-17-agent-folder, 2026-11-17-briefs-in-head-form-for-the-stored-starts, 2026-11-17-briefs-restored, 2026-11-17-ideal-agent-upstream, 2026-11-17-orchestration-3-start, 2026-11-18-briefs-name-intents, 2026-11-18-class-question-places, 2026-11-19-ready-is-the-go, 2026-11-19-research-stale-clones, 2026-11-19-roles-read-origin-main-not-shared-clones, 2026-11-19-running-is-not-moving, 2026-11-20-orchestration-pause, 2026-11-22-orchestration-pause-for-structure-review, 2026-11-25-docs-own-build-items-the-site-its-checks-go-to, 2026-11-28-a-hand-off-starts-on-the-report, 2026-11-28-bump-prs-land-without-a-session, coordinator-how-it-stands, flow-gaps-from-a-working-piece-to-the-phone, orchestration-2026-11-17-evening, orchestration-2026-11-17-late, orchestration-2026-11-17-night, orchestration-2026-11-18-morning, orchestration-how-it-stands, orchestration-renewed-2026-11-18-host-060, orchestration-renewed-2026-11-18-suspend-cycle, stale-clones-how-it-stands, stale-clones-where-roles-read, start-weight-measured


### Row 12

About
: test-layer

Date
: 2026-11-28

Says
: Hardware tests run in a layer with no phone shell (decision 2026-11-19-hardware-test-layer, waiting the author's word for surya; measured cost test-layer-sxmo-cost-measured). 2026-11-28: walleye's osfact test image is to boot its root the same standard way (decision 2026-11-28-test-image-boots-its-root-by-a-real-init, research test-image-stack-whole-our-harness-vs-standard): switch_root into the pushed root's OpenRC, ssh over USB, udev/dbus/ModemManager/neard as services, the bring-up ramdisk kept only for a part's first light; its three-run shell loss was our own harness (the judge's done line and the init's 180 s deadman). Items: osfact-image-self-reboot-window (first), osfact-enter-by-switch-root, alpine-test-root-runs-its-services; surya's: health-test-layer-quiet, surya-test-layer-entry, surya-test-layer-default, surya-sxmo-from-nura, sxmo-apk-retired, sxmo-fork-retired, awake-not-a-workaround, suspend-cycle-stops-services, steps-shell-stage-split. Test: test-layer-quiet. Detail: test-layer-how-it-stands.

Condenses
: 2026-11-19-hardware-test-layer, 2026-11-19-research-test-layer, 2026-11-28-test-image-boots-its-root-by-a-real-init, test-image-stack-whole-our-harness-vs-standard, test-layer-how-it-stands, test-layer-landscape, test-layer-sxmo-cost-measured


### Row 13

About
: agnostic-layer

Date
: 2026-11-30

Says
: A distro-agnostic device layer: each phone described once, any base built from it. Carried by the device layer (2026-11-19-device-layer-declared-once) and osfact (2026-11-27-osfact-own-rust-in-lab-tools: rootless, reproducible, apk and android-bootimg adapters). Review 2026-11-30 (research osfact-design-review): engine right, description not yet - accepted on a condition as 2026-11-30-osfact-parts-are-declared-units-profile-is-the-distro (one proven part = one declared unit, image = device + distro + parts, profile only the distro); items osfact-part-unit, osfact-profile-is-only-the-distro, osfact-services-and-names-neutral, osfact-ramdisk-from-parts. Its point 6 is settled (research osfact-install-scripts-under-qemu, decision 2026-11-30-osfact-runs-package-scripts-under-qemu-user-in-a-user-namespace): the packages' own install scripts run, rootless, with the package tool as root of a user namespace with its own binfmt_misc (Linux 6.7) and a pinned static qemu-user - tried on the lab host, the root got messagebus, klogd, dnsmasq, shadow and /sbin/init; next item osfact-scripts-in-user-namespace (failing test lab-tools osfact/tests/root_scripts.rs), then walleye-profile-drops-script-glue (walleye's dbus, google-walleye-lab #1534). Debian (osfact-root-deb, osfact-walleye-two-distros) proves neutrality.

Condenses
: 2026-11-19-author-yes-device-layer-declared-once, 2026-11-19-device-layer-declared-once, 2026-11-19-layer-pack-slice-11-kernel-cmdline-d, 2026-11-19-research-agnostic-layer, 2026-11-27-author-image-factory-any-distro, 2026-11-27-author-os-factory-any-device, 2026-11-28-author-accepts-osfact, 2026-11-28-author-focus-osfact, 2026-11-28-author-osfact-data-intelligible, 2026-11-28-every-family-member-includes-osfact, 2026-11-28-osfact-is-first-released-with-the-walking, 2026-11-28-osfact-receiver-job-control, 2026-11-28-osfact-s-tables-in-device-toml-are-read-and, 2026-11-28-release-family-skipped-members, 2026-11-30-author-approves-osfact-parts-on-a-condition, 2026-11-30-author-osfact-design-review, 2026-11-30-osfact-parts-are-declared-units-profile-is-the-distro, 2026-11-30-osfact-runs-package-scripts-under-qemu-user-in-a-user-namespace, 2026-11-30-research-osfact-design-review, agnostic-layer-how-it-stands, device-layer-agnostic-prior-art, osfact-design-review, osfact-install-scripts-under-qemu


### Row 14

About
: bringup

Date
: 2026-12-01

Says
: Bring-up's tools live under the lpoco roof in lab-tools (decision 2026-11-17-bringup-in-lab-tools: lpoco-bringup, lpoco-attended, osfact). Since 2026-12-01 a walleye part is brought up on the composed base (decision 2026-12-01-bringup-on-the-composed-base, research bringup-on-the-composed-base-how-it-stands): the kernel is the proven list plus the part's topic, the root osfact's image of the proven parts plus the new one; the root says its composition (lab-tools osfact-image-says-its-composition), lpoco-health runs in it and lpoco-lab watch is silent when well and notifies a change (health-watch-notifies-a-change, health-openrc-after-boot); attended asks show on the phone's screen (attended-ask-on-the-device-screen, first walleye-touch-guided-test). The failing test is composed-base (walleye tests/health/base/composed-base.sh). First step: walleye's touch composed run, whose list becomes proven/1.

Condenses
: 2026-11-17-bringup-in-lab-tools, 2026-11-17-bringup-parts-hook, 2026-11-17-orchestration-lpoco-roof, 2026-11-17-research-bringup-follow, 2026-11-17-research-bringup-tools, 2026-12-01-author-asks-bringup-on-the-composed-base, 2026-12-01-author-research-looks-inside-first, 2026-12-01-bringup-on-the-composed-base, 2026-12-01-research-bringup-on-the-composed-base, bringup-family-names, bringup-home-follow-and-rhizoid, bringup-on-the-composed-base-how-it-stands, bringup-one-roof, bringup-tools-landscape


### Row 15

About
: typed-system-relations

Date
: 2026-12-02

Says
: Decided 2026-12-02 (2026-12-02-system-relations-are-osfact-s-typed-model, on research typed-system-relations-osfact-is-the-model): the relations between init, package format, distribution and parts become osfact's typed data, and tests ask osfact instead of parsing. First relation: which paths each init reads - failing test lab-tools #717, carried by osfact-check-sees-a-distribution-gap; then osfact-file-names-its-reader, osfact-composition-as-data, osfact-verify-root. Shell refactor order: the research material, section 5.

Condenses
: 2026-12-02-author-asks-typed-system-relations, 2026-12-02-system-relations-are-osfact-s-typed-model, 2026-12-02-typed-system-relations-researched, typed-system-relations-osfact-is-the-model


### Row 16

About
: base-distro

Date
: 2026-12-22

Says
: We maintain no distribution: each phone has a device layer on a plain general one (2026-11-19-base-distro-any-arm-base). Two are supported, both packed by osfact from the same base-neutral parts: Alpine with OpenRC and Debian trixie with systemd. walleye: Alpine first (2026-11-24-plain-alpine-not-nura), Debian beside it, first once its root reports no worse on the phone (2026-12-02-walleye-debian-beside-alpine-first-on-a-measure, item walleye-debian-root-boots-and-reports). surya: Debian first and only, a clean replacement of its Nura and Sxmo system, on the author's word (2026-12-22-surya-debian-first-a-clean-replacement, research surya-on-debian, item surya-moves-to-debian; the lane is paused). Nura, Mobian and other phone distributions are out as bases. No Debian root of ours has started anywhere yet: next is osfact-debian-root-starts-in-a-virtual-machine, good for both phones. Known gaps: tqftpserv is too old for our modems in trixie and in Alpine 3.24 (modem-userland-tqftpserv-writes-short-files); a proven Debian root cannot yet be packed again from its versions (osfact-deb-pack-installs-pinned-versions). A reason to reopen Alpine: its AI policy (base-distro-triggers).

Condenses
: 2026-11-19-base-distro, 2026-11-19-base-distro-any-arm-base, 2026-11-19-research-base-distro, 2026-11-24-plain-alpine-not-nura, 2026-12-02-author-asks-debian-as-a-supported-base, 2026-12-02-research-lead-debian-as-walleye-base, 2026-12-02-walleye-debian-beside-alpine-first-on-a-measure, 2026-12-22-surya-debian-first-a-clean-replacement, base-distro-candidates, base-distro-device-layer, base-distro-how-it-stands, debian-as-walleye-base-measured, plain-alpine-carries-a-phone-layer
