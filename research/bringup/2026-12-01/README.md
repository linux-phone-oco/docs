# Bring-up on the composed base (2026-12-01)

The author's question (session logs 2026-12-01-author-asks-bringup-on-the-composed-base and
2026-12-01-author-research-looks-inside-first): each walleye bring-up adds one part to the last proven
composition - kernel: mainline + carried series + proven topics; root: osfact parts, distribution x device - so
everything brought up stays up; a small on-phone check suite over all proven parts, silent when well, tells the lab
of a change; attended steps prompt the person on the phone's own screen. Research row
`bringup-on-the-composed-base-how-it-stands`; decision `2026-12-01-bringup-on-the-composed-base`.

Everything below was read from main of docs (5a48a9b), google-walleye-lab (5f3a1a68), lab-tools (7872d8f) and
surya-lab (382d667) with `tad q find` / `tad q row`, not from memory. Nothing on a phone was read or changed.

## 1. Our own earlier steps toward this

| Step (record) | What it decided | What was built | Dropped or stalled, and why |
|---|---|---|---|
| walleye research `walleye-bringup-order-plan-made`, decision `2026-11-18-walleye-bringup-order` (material research/walleye-bringup-order-plan/2026-11-18/) | An order of parts: PMIC, clean probes, charger, UFS read-only; then USB net, fuel gauge, touch, display, Wi-Fi; audio and radios last. Each part with its proof. | The ranked items; the generic bring-up steps (docs `2026-11-18-bringup-steps-*`, 26 steps, 37 edges). | It ordered parts but said nothing of *what each is tested on*: every part was then proven on an image of its own (z21 for touch, L7/B-r5 for the display, nfc, modem images). The order was kept loosely; the PMIC and charger items went to research. |
| docs `2026-11-17-lpoco-health`, `2026-11-17-health-checks-shell-and-rust`, `2026-11-17-health-ships-as-a-package`, research `health-suite-organisation` | One suite on the phone: shell checks printing `pass|fail|skip TEST COMPONENT detail`, a static Rust runner, conditions and switches, shipped as an Alpine package; layers base, shell, telephony, witnessed. | lab-tools `health/` (lpoco-health, 15 base checks, a timer 120 s after boot), the Alpine package; walleye `tests/health/base/` (12 checks, among them kernel-from-proven-list, failing on purpose). | Never ran on walleye: walleye has no login (`[connection] login = "none"`, item walleye-declare-transport-login), so `lpoco lab suite` says "not applicable"; lpoco-health is not in walleye's root (item walleye-install-rootfs-health-binary, rank 40: "due when a step needs the binary on the phone"). |
| The health watch: docs `health` ("Health, after every boot ... devlab test, health, watch: regressions raise one board task", 2026-11-10), `health-gather` (one command), lab-tools `devlab/src/watch.rs` and `health.rs` | The baseline is every check that ever passed; a regression is a baseline check that no longer passes (or did not run); never-passed checks are gaps, not alarms; the lab's watch is silent when well, one line when not, one when well again, and gathers once the phone is quiet. | `lpoco-lab watch`, `lpoco-lab health`, `gather now` - built and used on surya. | Exactly the author's "silent when all is well, tells on a change" - built for surya and inert on walleye for the same reason as the suite (no login). It writes to its journal; it does not push a message. |
| The battery checks: walleye item walleye-battery-watch, `tests/host/battery-ok.sh`, `[health] battery_floor_mv`, docs `2026-11-21-pre-boot-gates-are-argv-before-the-fastboot-boot`, `2026-11-19-attended-keys-in-the-manifest` | No try starts below the floor; pre-boot gates run as argv before a fastboot boot. | battery-ok.sh with its selftest; pre_boot gates in lpoco-attended. | Live and used every keeper run. They guard the phone, not the parts: they say nothing of what still works. |
| Attended procedures: docs `2026-11-19-procedures-chain-small-device-agnostic-steps`, research `2026-11-19-attended-procedure-prior-art`, `2026-11-28-ask-author-through-ntfy-by-curl`, `2026-11-28-a-test-never-reaches-the-authors-notify-file`; the one-command rule (walleye decision 2026-12-01-walleye-touch-on-the-composed-base-guided-on-screen: "the author is called only when it is one command away"; walleye's many "X as one command" procedures) | A procedure is a chain of small device-agnostic library steps; attended and unattended share one step type; the author is reached by ntfy and answers there; called only when the sequence is scripted, rehearsed, one launch away. | lpoco-attended (Rust, rust-script procedures, dry run, rehearse, bounds, ask_author by ntfy), walleye's 30-odd procedures with rehearsals. | The ask goes to the author's *own* phone (ntfy), never to the phone under test: run 19 asked him to swipe a glass that showed nothing, and he could not see which step he was in. The steps' library-lift waits for a second device. |
| Composing the kernel: docs `2026-11-29-walleye-kernel-work-in-topics-one-proven-list`, research `kernel-world-organises-one-tested-kernel`, `walleye-kernel-work-what-is-2026-11-29`, lab-tools `kernel-proven-list-gate` (#547, done) | All of walleye's kernel work as topics; one proven list `[lists.proven]` re-built and boot-tested on every topic change: all proven parts' checks pass or the change is refused (linux-next's / qcom-next's way). | `lpoco bringup kernel propose --health` (refuses a conflict, a build failure, a failing or stale health csv); walleye's topics (board, display, NFC, touch, modem made 2026-11-29..12-01, item walleye-parts-into-topics). | **Stalled at the last step**: `[lists.proven]` does not exist in walleye's kernel/topics.toml; item walleye-proven-list is rank 14, blocked by the whole of parts-into-topics (UFS included); producing the health csv from a keeper boot is not built. Each part's topic was then proven on its *own* list (ufs-off-touch, ufs-off-modem-part, nfc-defconfig) - the isolated way the author now asks to leave. |
| Composing the root: docs `2026-11-27-osfact-own-rust-in-lab-tools`, `2026-11-28-osfact-is-first-released-with-the-walking`, walleye `2026-11-28-walleye-osfact-skeleton-proven-parts-grow-it`, docs `2026-11-30-osfact-parts-are-declared-units-profile-is-the-distro`, `2026-11-30-osfact-declarations-stay-data-distribution-x-device`, research `osfact-part-unit-design` (lab-tools osfact/docs/design.md), items `osfact-part-unit` (done), `osfact-part-checks-against-bases` (open) | One image grows: "the modem and NFC grow the same image". A part = one proven unit (topics, early modules, firmware, packages, services, files, **health ids**, **the run that proved it**, needs); a part with no proving run is unproven and enters only when named; an image is DISTRIBUTION@DEVICE. | osfact 0.x: the walking skeleton (run 4, boots from RAM, enters the root, way back); parts trees (walleye parts/core, modem, nfc, lab/usb-access; lab-tools parts/qcom/modem-userland); switch_root into OpenRC with sshd (2026-11-30 services run read rc-status over ssh). | Grew as intended for display + NFC (osfact-display-nfc); then the parts-into-topics work went back to an image per part. The part's health ids and proving run are declared but nothing checks them against the suite or a run (osfact-part-checks-against-bases open), and nothing runs them after an install. |
| The test layer: docs `2026-11-19-hardware-test-layer`, `2026-11-28-test-image-boots-its-root-by-a-real-init`, research `test-image-stack-whole-our-harness-vs-standard` | Hardware tests run in a booted root with a tty, getty, ssh, services and lpoco-health, no shell; the bring-up ramdisk is kept only "for a part's first light". | The osfact root with OpenRC and ssh; getty on tty1 is in the decision (walleye-touch-composed-image's proof). | This is the "running base" the author names; it was used for display + NFC but not as the place every later part is proven. |
| The keeper and its lease: docs `2026-11-17-the-phone-keeper`, `2026-11-17-a-coordinator-per-lane`, `keeper-release-hardening`; walleye AGENTS.md | One session at a time changes the phone, under a lease, from a queue (backlog needs=phone, each with its proof); witness=person items need a go (ikb backlog-go). | `lpoco-lab keeper take/release/status`, the walleye keeper, `tad q phone-queue`. | Works. It is indifferent to what an image is composed of: it runs the item it is given. |
| The lanes, the waker, the slot: docs `2026-11-19-running-is-not-moving`, `2026-11-24-one-agent-at-a-time`, `2026-11-28-a-hand-off-starts-on-the-report`, research `flow-gaps-from-a-working-piece-to-the-phone`, `2026-12-01-lanes-hand-the-slot-to-each-other-directly` | One agent at a time; hand-offs start on the report; the walleye and lab-tools lanes pass the slot directly; the waker every 30 min as a backup. | The coordinators' briefs, the lanes waker. | Works; its cost is that every extra phone run is a slot. Isolated images cost runs: touch took runs 19 and the z21 tries, and the reason (no RMI4_F12) was read afterwards. |

**The regression the isolated way hid.** walleye's parts table says touchscreen *works*: 3593 events on z21,
2026-11-19 (research walleye-z21-touch-events-pass). Run 19 (2026-12-01) booted touch as its own topic image and
counted zero events: the topic's defconfig lacked CONFIG_RMI4_F12 (research walleye-touch-run-19-no-f12). A part
that worked stopped working when it was rebuilt alone, and nothing said so until a person had stood at a dark glass
twice. On a composed base that already carried a working touch, the touch check would have failed at the first boot.

**What these steps share.** Every piece the author asks for exists in part: the composition (proven list + osfact
parts with proving runs), the check suite (lpoco-health), the silence-when-well (lpoco-lab watch's baseline), the
guided attended step (lpoco-attended). They were never joined on walleye, for three reasons: the proven list was
left behind the whole of parts-into-topics; walleye's connection declares no login, which switches the suite and
the watch off; and the attended ask was sent to the author's phone instead of the phone under test.

## 2. How our organizing works now, and where this plugs in

- **Bases.** docs holds the commons (decisions that bind every lab, generic tests, lab-tools' backlog by
  `--project lab-tools`); each lab its own base (google-walleye-lab's backlog with needs phone/build/research,
  ranks, witness, go). Records go through `ikb` (named records); reads through `tad q`.
- **Lanes and roles.** The Top Coordinator; walleye's coordinator with its keeper (the phone), builders and
  research; orchestration with the lab-tools builder; one agent at a time, the slot passed directly.
- **Procedures, recipes, releases.** A phone run is one procedure (`bin/attended run NAME`, rehearsed first) or
  osfact's one command; every image has a recipe and a sha256 rebuilt in CI; tools reach the lab only as pinned
  releases (lab-tools release, `lab.toml`, `bin/install-osfact.sh`).
- **Where a run's result lands.** In the lab's base: a research row per run, "How the phone stands" session logs,
  the item's status, `ikb part` claims (docs pulls them). The suite's reports go by `gather now` to test_results /
  test_runs - on surya; on walleye nothing has gone there, because no suite runs.

**Plugs in:** the proven list and `kernel propose --health` (the kernel half, built); osfact parts with health ids
and proving runs (the root half, built); lpoco-health and `lpoco-lab watch` (the suite and the silence, built);
lpoco-attended steps (the attended half); the keeper's queue (each part's composed run is one item); docs'
support status derived from results (`2026-11-17-support-read-off-results`).

**Clashes, each with its way out:**
1. `login = "none"` switches suite, health and watch off on walleye -> the osfact root is a named connection with
   ssh and the test-image key; the ramdisk images keep login none.
2. The proven list waits on all of parts-into-topics -> it starts from the touch composed image (board + display
   + touch); later parts enter by `kernel propose`.
3. The root does not say what it composes -> osfact writes the composition (kernel tag, each part with its proving
   run or `unproven`) into the root, and the composed-base check reads it.
4. The watch writes a journal line, the author is reached only by attended asks -> the watch publishes a change
   (only a change) through the same notify file lpoco-attended uses.
5. Attended asks go to the author's phone -> the ask goes on the phone's own tty1 (walleye-touch-guided-test
   first), lifted into lpoco-attended once proven.
6. "A part's first light" on a bring-up ramdisk (2026-11-28-test-image-boots-its-root-by-a-real-init) -> kept,
   but only as first light: a part is proven, and a person is called, only on the composed base.
7. OpenRC has no systemd timer for lpoco-health -> an OpenRC after-boot service in the package or the lab part.
8. One agent at a time -> unchanged: a composed run is one keeper item like an isolated one, and saves re-runs.

## 3. Others

- **postmarketOS**: a device package per phone in pmaports; device categories (testing, community, main) keyed on
  maintainers testing their device at each release (device-categorization.md; "testing one device per SoC is
  enough for community devices"); its hardware CI runs small `postmarketos-test-*` shell tests on a few phones
  (source pmos-hardware-ci). The test is always the whole image - kernel, device package, UI - never a part alone.
- **KernelCI and LAVA**: KernelCI boots the integrated trees (linux-next, maintainers' trees) and runs test suites
  on every board; regressions against the last good result go to regzbot (source kernelci-regzbot); bootrr checks
  that the board's expected drivers probed. LAVA jobs boot one image and run test definitions over it; interactive
  test actions wait on a prompt with a fail condition (source lava-interactive-tests) - for a serial console, not a
  person at a screen. The base is always the whole integrated kernel, never a topic alone.
- **Mobian and Droidian**: Mobian builds one image per device family from its kernel and device packages (debos),
  tested by people per release; Droidian runs over the vendor's Android stack (Halium) - there the base is Android
  itself. Neither tests a part apart from the image.
- **Android VTS/CTS**: one Generic System Image over the vendor image; VTS and CTS are many modules (a HAL, a
  kernel feature each) all run against that one composed build on every change - regression per part on the whole
  (source android-vts). Android's factory and field tests (the hidden test menus) show a person one step on the
  screen and judge the touch themselves.

Everyone tests a part on the integrated whole, and keeps the last good result as the baseline. Nobody we found
guides a person on the device's own screen from an open, scriptable test - Android's own test menus do it, closed.

## 4. Vectors

| | What | Cost | Risk | Proof |
|---|---|---|---|---|
| A | Status quo: each part on an image of its own topic, the base unchanged | none | the run-19 kind: a working part lost unseen; a person at a dark glass | none new |
| B | **Composed base**: kernel = [lists.proven] + the part's topic; root = osfact's DISTRIBUTION@walleye of the proven parts + the new one; the root says its composition; lpoco-health in the root, lpoco-lab watch silent when well and notifying a change; attended asks on the phone's tty1 | ~6 builder items, 2 keeper runs before the modem joins | a part that breaks the boot hides the others -> first light stays on a ramdisk | composed-base (failing today), kernel-from-proven-list, each part's check under the watch |
| C | B for the kernel only (proven list), checks run from the lab by procedures over telnet | ~2 items | no silence, no on-phone suite; every check is a procedure's | kernel-from-proven-list |
| D | Adopt LAVA (or KernelCI's lab) as the runner | large | Python dispatcher (practice 21); a farm's machinery for one phone; rejected before (2026-11-17-health-checks-shell-and-rust, 2026-11-28-test-image-boots-its-root-by-a-real-init) | LAVA job results |

Chosen: B, first step the touch composed run (walleye-touch-composed-guided-run) whose list becomes proven/1.

## 5. The essentials not on the base: UFS, charger, fuel gauge (added at the Top's question)

The author, 2026-12-01 (relayed verbatim by the Top): "we dont work with "one-offs" images, we have no need to,
dont we ? ... all we care about is the speciffic kernel work, drivers that made that possible, a patch/branch/topic
with it, with ability to compose it into a working rolling base". So image U-d5 (walleye
walleye-install-ufs-root-display-image, built 2026-11-23, never booted) retires unbooted; the question is only
where each part's kernel work stands and what keeps it from the rolling base. Read from the fork
(linux-phone-oco/linux) and walleye's kernel/topics.toml on 2026-12-01:

| Part | Proven | Where its kernel work is | Topic? | On the base? | What is missing |
|---|---|---|---|---|---|
| Charger (smb2, qcom_smbx) | walleye-charger-smb2 done (image c1) | the charger node, its battery and the TPS61099 boost pin are in topic/walleye-board's dts | yes (the board) | yes, once [lists.proven] exists (board first) | a health check on the phone (charger-online: a USB power_supply, online follows the cable); today only the host's charger-check.sh reads saved phone text |
| Fuel gauge (PMI8998 FG gen3, RFC 2025-11-24) | walleye-fuel-gauge done (fg1, 2026-11-19) | topic/walleye-fuel-gauge-rfc (others' patches, carried) | yes | no: only on the old ufs-on list, never on a board list | join [lists.proven] by kernel propose with a phone health check (battery-capacity: capacity and voltage_now within 100 mV of fastboot's reading) |
| UFS | walleye-ufs-readonly done (z11); the card read with Android's path (stage 2) | topic/ufs-match-android: 6 commits (UFS_RESET gpio, PHY tables by host revision, the card's one quirk and the purge guard, DME give-back, revision hand-over, read-only register print); the Hynix quirks are an archive tag | yes, but not on topic/walleye-board | no: the board says UFS off (decision 2026-11-19-walleye-ufs-off-by-a-gate); the node enable, reset-gpios, the always-on l26 and the gear-3 operating points live in dt/msm8998-google-walleye-ufs-match.dtso and build/walleye-ufs-root.config | the UFS part of walleye-parts-into-topics: the board's UFS node and its enable (and the OPP table that holds HS-G3 under load, research walleye-ufs-opp-g3-needs-201mhz) into the topic on the board; then the UFS-off gate becomes a part's check, not a refusal of every image |

**What stops the rolling base from carrying them**: no [lists.proven] yet (walleye-proven-list); no on-phone
checks for charger and fuel gauge; UFS's board half outside its topic. None is a missing driver.

**The author's stage go for UFS** (per stage, not per step; never bootloader, GPT written by our code, erase or
purge): the first UFS-on run of the composed base - [lists.proven] + topic/ufs-match-android, RAM-booted, UFS
read-only, the suite and bootchain read-back passing; then the rw write of our root to the spare slot's system
partition by the existing one-command procedure (walleye-install-rw-write-procedure). The A/B slots are the
fallback: Android stays on one slot; our boot and root go to the other; set_active tries it and the bootloader's
retry count falls back to Android by itself; marking the slot successful writes GPT attribute bits and needs the
author's yes.

**Why the lane moved to display, NFC and touch while U-d5 waited**: the records show U-d5's try waiting on the
author's look and go from 2026-11-23, and on system_a being written with rootfs v4; meanwhile the author's focus
went to osfact (2026-11-28-author-focus-osfact) and the kernel work was reorganised into topics
(2026-11-29-walleye-kernel-work-in-topics-one-proven-list), whose parts-into-topics took display, NFC, touch and
modem first because their runs need no stage go. UFS was left last in that item - the one part whose run does.
