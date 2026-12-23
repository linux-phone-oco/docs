# One layout of a phone's lab, and one flow to the default (steward, 2026-12-23, on paper)

This file holds the design for one layout of a phone's lab repository, together with one flow for every phone. The flow is
compose N plus one change, try it from memory, judge it by health against N, write it as the new default, then go on. The
layout is where each part of that flow lives. The design answers docs item `one-flow-to-the-default` points (a) to (f),
under decision `2026-12-23-the-default-is-the-newest-proven-composition` and the author's correction of tonight (no kept
state). It contains:
- what the two labs hold and read today, measured at origin/main;
- each folder and file kind classified as the phone's fact, a tool's, or history;
- walleye's image tables, counted, and where they go;
- what other projects do, with sources;
- the one layout;
- the ordered steps for each lab, small and proven by that lab's own checks;
- device-template, made last from the result.

Nothing here has moved in any lab. The orchestration records and lands after the Top has read it. Where I say "pick", it is my
choice of an open point, with my reason. It is not a decision until it is recorded.

Read at: google-walleye-lab 49d5240a, surya-lab 56c1e96, device-template d004f8d, lab-tools eddecb95, docs 64e99990 (all
origin/main, 2026-12-23). Lane facts are taken from the two notes beside this file (`phone-lab-layout--walleye-proven-5-gaps.md`,
`phone-lab-layout--surya-facts.md`) and are not asked again.

## 1. Where things stand

| | google-walleye-lab | surya-lab | device-template |
|---|---|---|---|
| tracked files | 1497 (research 850, tests 217, tools 119, procedures 115, build 67) | 680 (tests 257, research 234, procedures 49) | 117 |
| `device.toml` | 915 lines | 393 lines | 3.4 KB skeleton |
| kernel lists (`kernel/topics.toml`) | 17 lists, `[lists.proven]` with 10 entries, tag `int/walleye/proven/v7.3/4` | one list, `[lists.running]`, 4 topics, all `trying`; no proven list | none |
| `[[composition]]` with runs | yes: 6 parts, runs 26 and 29 (alpine) | 8 parts, no run named (debian) | no |
| from memory | yes (proven-4, its lease image, runs 35-39) | yes (run 20261223-195612: 8 parts, outcome (a), 35 pass, 0 fail) | - |
| written to storage | slot `{other}` by run 38 (system + boot, read back), left unmarked (decision 2026-12-13-slot-a-stays-unmarked) | nothing yet (items surya-write-read-back, surya-starts-from-boot) | - |
| fall-back | the bootloader's retry count back to Android's slot, proven in run 39 | to the bootloader by restart2's word, proven only from the old system | - |
| run reports in git | none (`tests/results/.gitkeep`) | 240 files, 4.4 MB (`tests/results/2026111*.jsonl`, 5 of today) | `.gitkeep` |
| CI | check.yml (shellcheck, about 20 selftests, tools' cargo tests), tad.yml, gather.yml | check.yml (shellcheck, `pack-root.rs --stage parts`, steps crate, procedures' dry runs), tad.yml, gather.yml | check.yml, tad.yml |
| `ideal-agent layout-check` in CI | no | no | no |

The open branch `rhizoid/bump/walleye-image-install-migration` changes 3 lines: osfact 0.54.0 to 0.61.0, lpoco-bringup and
lpoco-lab 0.62.8 to 0.65.1.

## 2. What each folder is: fact, tool's, or history

Readers named here: `lpoco-manifest` (lab-tools `manifest`, the types of device.toml that every lpoco program reads; it refuses
unknown keys), osfact, image-install, `lpoco bringup`, `lpoco-attended`, `devlab`, `lpoco-health` (on the phone), rhizoid, tad and
ikb, and CI.

| path | walleye | surya | kind | who and what reads it | converged |
|---|---|---|---|---|---|
| `device.toml` `[device] [connection] [fastboot] [boot] [health] [install*] [layer*] [hazard] [hear]` | yes | yes | fact | lpoco-manifest (every lpoco tool), osfact, image-install, procedures | stays |
| `device.toml` `[[composition]]` | yes | yes | fact (the flow's N) | osfact pack, `96-composed-base.sh` through the root's composition file | stays; names runs on both |
| `device.toml` `[images.*]` | 34 images, 405 lines | 4 images | mixed: N, N-1 and live tries are fact; the rest is history | lpoco-manifest, `lpoco bringup image ensure`, procedures, `walleye-images-complete` | only N, N-1, the candidate, and the try images a procedure still boots (section 3) |
| `device.toml` `[kernel_builds.*] [kernels]` | 56 lines | - | fact for the proven builds; history for the rest | lpoco bringup, procedures (`[kernels] test`) | stays for N and the candidate |
| `device.toml` `[procedures.*]` | 137 lines | 5 tables | fact (each procedure's values) | the procedures' Settings | stays, one table for each procedure that exists |
| `device.toml` `[static_builds] [package_files]` | - | yes | tool's (pins of lab-tools builds and packages) | lpoco, osfact | stays as pins |
| `boot-chain.toml` | yes | - | fact (the never-write list) | flash_boot tests | stays; surya's partitions by partlabel go there too |
| `kernel/topics.toml` | yes | yes | fact (the lists) in rhizoid's format | rhizoid assemble, `lpoco bringup kernel`, osfact check | stays: `[lists.proven]` and one candidate list for each candidate; tried-out lists go to git |
| `kernel/*.config` | `build/walleye.config`, `build/walleye-wdt.config` | `kernel/surya.config` | fact | the core part, `[layer.kernel] config` | `kernel/` in both |
| `dt/` | 6 files ("moving to kernel branches") | - | fact, in the wrong home | the build scripts | goes to topic branches; folder goes |
| `parts/` (own) | core, modem, nfc, ufs | core, kernel, no-storage, way-back | fact | osfact (device, then distribution, then commons) | stays: the phone's own parts only |
| `parts/lab/` | usb-access, health | usb-access, health, words-to-the-kernel-log | half tool's: the same shape, with the phone's values | osfact | the shape goes to lab-tools; the values stay (section 6 a) |
| `rootfs/` | 2 files (older Alpine pins; `qrtr-lookup.sh` reads one) | 21 files, one folder for each part; texts copied into parts and held equal by `pack-root.rs` | walleye: history. surya: a second copy | `pack-root.rs`, `debian/check.sh` | goes in both: the part is the one home |
| `debian/` | - | 14 files (firmware and sensor packages, the kernel's package, the arm64 check) | fact (packages the distribution lacks) and lab scripts | `debian/*.sh`, CI | stays (open choice 8) |
| `build/` | 67 files: shell build scripts, nix pins, initramfs-* trees, modem-tools patches | - | tool's (osfact pack, lpoco bringup, lab-tools nixpkgs) and history (retired images' ramdisks) | the image recipes, CI selftests | goes: configs to `kernel/`, the rmtfs patch to its fork, the rest out with its images |
| `procedures/` + `procedures/steps` | 19 procedures, steps crate | 6 procedures, 5 md, steps crate | fact (the phone's own runs); the flow's own steps are tool's | lpoco-attended, keepers, CI dry runs | stays for the phone's runs; try, judge, write and fall-back become lab-tools steps (6 c) |
| `tools/` | 17 crates | - | the lab's own programs; several have a shared twin coming (petter, reboot) | CI, procedures | stays for what no shared tool does |
| `provision/` | packages.txt | - | history (the older install) | `lpoco lab provision` | goes: a fresh phone gets the default N |
| `tests/ci`, `tests/host`, `tests/health` | yes | yes | fact (the phone's checks) | CI, the lab machine, lpoco-health through parts | stays |
| `tests/host/proven-N-image.sh` ×3, `proven-images.toml` | yes | - | the first: shell copies of one check. The second: a stand-in for manifest keys that now exist (`unproven_part`, `root_sha256` in lab-tools manifest) | CI, `walleye-proven-image` | into the tool and into `[images.proven-N]` |
| `tests/fixtures/device-toml/*` | 2 whole device.toml copies, 976 KB with the other fixtures | - | history kept as test input | walleye-images-complete, the steps crate | stays until those tests take small fixtures |
| `tests/results/` | empty | 240 reports | history | devlab gather | out of git: the lab machine's state, with a pointer row |
| `research/ABOUT/DATE/` | 850 files, 5.4 MB | 234 files, 2.0 MB | history (the material of research rows) | people; but walleye's `proven-images.toml` and `[procedures]` read plans from it | stays; no tool reads research/ (6 d) |
| `data/ queries/ records/ tables.toml idealkb.toml devicebase.toml docs/ bin/ oco.toml` | yes | yes | the base (tad and ikb); docs/ rendered | tad, ikb, docs' pull | stays |
| `.github/workflows` | check, tad, gather | check, tad, gather | CI | GitHub | adds the layout check |

## 3. Walleye's image tables, measured

The 405 lines are in `[images.*]` (34 images and their recipes). With `[kernel_builds.*]` and `[kernels]` (56 more lines) that
makes 461, about the 468 named. Field use across the 34 images: path 34, kernel_tag 22, recipe control 19, self_reboot_window 12, dtb 12,
ramdisk 12, kernel 10, boot_wait 7, cmdline 5. No image says whether it is retired: lpoco-manifest's `Image` has no such key
(path, sha256, root_sha256, kernel_tag, recipe, boot_wait, self_reboot_window, self_reboot_hold, unproven_part). Retirement is
said only in comments. `[kernels] test` lists 21 images. `tests/host/images-outside-test.toml` gives a reason for 4 more.

What I counted as a reader: a file outside device.toml that names the image. That means a procedure, the steps crate's
settings, a tool, a CI selftest, or a fixture. I found these by a text search of the names, so whether a procedure still runs
comes from the items, not from the search.

| group | images | lines | read by | where they go |
|---|---|---|---|---|
| A. the flow's chain | proven-4 (N), proven-4-lease (N for storage), proven-3 (N-1) | 49 | slot-fallback procedure, `walleye-proven-image` tests, CI | stay. From then on only N, N-1 and the candidate. |
| B. live tries | z21 (kept), board, display-panel-series, display-panel-series-defconfig, modem-defconfig, nfc, osfact-display-nfc, slpi, wdt1-a, pon-read, ufs-match | 147 | each by its procedure (touch-guided, boot-image dry run, glass-read, display-smmu-on, modem-boot, osfact-display-nfc, slpi-boot, pmic-watchdog-v1, pon-control-read, ufs-matched) | each goes when its subject is a part of a proven N and its procedure is a health check or goes. Glass read: walleye's proven/7 (5 c). |
| C. programs, not images | walleye-reboot, walleye-nfc-up | 12 | `[install.way_back.to_bootloader]`, the steps crate; the nfc ramdisk | walleye-reboot goes with item walleye-takes-lpoco-lease-petter (restart2). nfc-up goes into the nfc image's recipe, or goes with it. |
| D. kept as a control or as ancestry | proven-1, proven-2, touch-composed, z20, b-r5, b-r5-smmu, b-r5-smmu-id, b2, b-d5, modem-radio, wdt1-b, nfc-defconfig | 140 | one selftest, the steps crate's settings or reboot_hold table, or another image's recipe `control` | retired with their reader: proven-1/-2 with their shell checks; b2 and b-d5 with walleye-steps-shed-the-display-looks; modem-radio and wdt1-b with walleye-steps-shed-the-stage-2-kinds; z20 with z21; nfc-defconfig with ufs-on-board; b-r5* with osfact-display-nfc |
| E. read by nothing live | b1, l6, display-panel-series-unstubbed, ufs-on-board, wdt2-hard, wdt2-warm | 54 | only the two fixture copies, `walleye-images-complete`'s test (b1, l6) and images-outside-test.toml (wdt2-warm) | retired first, in one change |

Where a retired image goes. Its table leaves device.toml in the change that removes its last reader. Its facts (path, sha256,
kernel_tag, recipe) stay in git at the commit before the removal. One research row for each retirement batch names every image
with its sha256, that commit, and the reason. The built file stays outside git under `~/Projects/walleye-build/` for as long as
the lane keeps it.

Rejected:
- A separate `images.toml`: a second file the manifest would have to learn, and two places for one kind of fact.
- An archive folder with a reason line, as pmaports' `device/archived/` does: git plus the row already is our archive, and
  pmaports' archive grew to 462 devices against 38 in community.

## 4. How others do it (look-around)

Device ports (researcher, 2026-12-23):
- **postmarketOS pmaports** (hosts now redirect to nura.eco). `device/{main,community,testing,downstream,archived}/`; one
  package per folder. `device-*` holds APKBUILD and `deviceinfo` (flat facts), `firmware-*` pins a blob repository by commit and
  sum, and `linux-*` pins a kernel and its config. `deviceinfo_schema.toml` specifies the facts, and a CI test refuses a folder
  out of place. Retired devices move to `archived/` with an `# Archived: reason` line. Surya there is a
  `firmware-xiaomi-surya` package beside the generic `device-qcom-sm7150` and `linux-postmarketos-qcom-sm7150`.
  https://gitlab.nura.eco/nura/pmaports ;
  https://gitlab.nura.eco/nura/pmaports/-/raw/main/docs/packaging/device-categorization.md ;
  https://gitlab.nura.eco/nura/pmaports/-/raw/main/deviceinfo_schema.toml ;
  https://gitlab.nura.eco/nura/pmaports/-/raw/main/.ci/testcases/test_directory_structure.py
- **AOSP and LineageOS**. The trees are `device/VENDOR/NAME`, a common tree (`device/google/wahoo` for walleye and taimen),
  `vendor/VENDOR/NAME` (blobs listed in `proprietary-files.txt`, pulled by `extract-files`) and `kernel/VENDOR/NAME`, each its
  own repository joined by `lineage.dependencies`. What is built is held apart in `hudson`. A device's facts are in
  `lineage_wiki/_data/devices/CODENAME.yml`, and `maintainers: []` marks it discontinued.
  https://source.android.com/docs/setup/create/new-device ;
  https://github.com/LineageOS/android_device_google_walleye ; https://github.com/LineageOS/android_device_google_wahoo ;
  https://github.com/LineageOS/android_device_xiaomi_surya ; https://github.com/LineageOS/hudson ;
  https://github.com/LineageOS/lineage_wiki
- **meta-qcom (Yocto)**, the cleanest split. `conf/machine/BOARD.conf` holds facts only, `conf/machine/include/qcom-SOC.inc`
  holds what the SoC shares, `recipes-*/` holds how to build, and `ci/base.lock.yml` pins the other layers.
  https://github.com/qualcomm-linux/meta-qcom
- **Mobian**: `devices/FAMILY/configs/SOC.toml`, then a short `[[device]]` list read by shared recipes.
  https://salsa.debian.org/Mobian-team/mobian-recipes

Defaults, tries and fall-back (researcher, 2026-12-23):
- **Android A/B**. A slot is marked unbootable while it is written, then made active, then marked successful only after the
  post-boot checks (`update_verifier`). In Qualcomm ABL's GPT bits, priority is 48-49, active 50, retries 51-53 (at most 7),
  successful 54 and unbootable 55. ABL falls to the other slot only if that slot is successful and bootable. From Linux,
  linux-msm's `qbootctl` reads and marks the slots.
  https://source.android.com/docs/core/ota/ab ;
  https://android.googlesource.com/platform/hardware/libhardware/+/refs/heads/main/include_all/hardware/boot_control.h ;
  https://git.codelinaro.org/clo/la/abl/tianocore/edk2/-/raw/uefi.lnx.4.0.r1-rel/QcomModulePkg/Library/BootLib/PartitionTableUpdate.c ;
  https://raw.githubusercontent.com/linux-msm/qbootctl/main/README.md
- **systemd boot assessment**. The tries left are in the entry's name (`+LEFT-DONE`). Health units are ordered before, and
  required by, `boot-complete.target`, and `systemd-bless-boot` then clears the counter. It does not bless a start that
  bypassed the stored entry.
  https://systemd.io/AUTOMATIC_BOOT_ASSESSMENT/ ;
  https://raw.githubusercontent.com/systemd/systemd/main/man/systemd-bless-boot.service.xml
- **greenboot** (Fedora IoT). `required.d` checks gate success and `wanted.d` checks only report. After the maximum tries it
  rolls back. A Rust rewrite, greenboot-rs, replaces the shell version.
  https://github.com/fedora-iot/greenboot ; https://raw.githubusercontent.com/fedora-iot/greenboot-rs/main/README.md
- **RAUC and Mender**. RAUC has `mark-good`/`mark-bad`/`mark-active`, attempt counters, a bootloader backend for each board,
  and A/B-plus-rescue and asymmetric layouts; I found no recipe for a single bootable slot. Mender runs its health checks in
  `ArtifactCommit_Enter`, where a failure rolls back and a commit is final.
  https://rauc.readthedocs.io/en/latest/scenarios.html ; https://rauc.readthedocs.io/en/latest/integration.html ;
  https://docs.mender.io/artifact-creation/state-scripts
- **ChromeOS**: priority, tries and successful bits on kernel partitions. The firmware spends a try before it jumps, so a
  hang still counts. https://www.chromium.org/chromium-os/developer-library/reference/device/disk-format/
- **NixOS**: `nixos-rebuild test` activates without making it the boot default, `boot` makes it the default, and old
  generations stay in the boot menu. https://nixos.org/manual/nixos/stable/
- **ostree and bootc**: the rollback deployment is kept and a rollback only reorders deployments.
  https://ostreedev.github.io/ostree/atomic-rollbacks/ ; https://bootc.dev/bootc/man/bootc-rollback.8.html
- **non-A/B Android**: recovery is a second whole system, with `misc` holding its command; no rollback is described.
  https://source.android.com/docs/core/ota/nonab

What I take:
- The phone's facts as checked data, apart from how they are built (deviceinfo, the machine .conf). That is device.toml under
  lpoco-manifest, which we already have.
- What two phones share lives once in the shared place, named and never copied (wahoo common, qcom-SOC.inc). That is
  lab-tools `parts/`.
- Retired things leave the build list with a reason. For us that means git plus a row, not a folder.
- "Try" and "make default" are two separate verbs (NixOS test/boot). A candidate's own start never marks the stored default
  (bless-boot). Success is marked by required checks (greenboot). Installed, activated and committed are three states (Mender,
  RAUC). The try is spent before the jump (ChromeOS).
- The bootloader's own slots and retry count on walleye (ABL), and qbootctl to mark them, rather than our own counter.

What I set aside:
- Every separate-state mechanism: ostree's /etc merge and /var, bootc's state, Android's userdata checkpoint, Mender's /data.
  This follows the author's correction: the composition depends on no state outside itself.
- An `archived/` folder.
- A chooser of our own in surya's boot partition (kexec and counters): costly, and it needs a counter, which is kept state.

## 5. The one layout

```
LAB/                     one phone; README's Map is this list, read by `ideal-agent layout-check` in CI
  README.md AGENTS.md LICENSE LICENSES/
  device.toml            the phone's facts, and the flow's state: N, N-1 and the candidate
  boot-chain.toml        what is never written: the boot chain, calibration and radio partitions, by partlabel
  kernel/                topics.toml ([lists.proven] + one list for each candidate) and config fragments
  parts/                 the phone's own osfact parts; parts/lab/ holds only this lab's values
  procedures/            the phone's own runs, one command each; their steps crate
  tools/                 the lab's own programs, only where no shared tool does the job
  debian/                packages the distribution lacks (surya; open choice 8)
  tests/                 ci/ host/ health/ fixtures/  - no results/
  research/ABOUT/DATE/   the material behind research rows; no tool reads it
  data/ queries/ records/ tables.toml idealkb.toml devicebase.toml docs/ bin/ oco.toml   the base
```

These go from both labs: `build/`, `dt/`, `rootfs/`, `provision/`, `tests/results/`. They are never at the top: run logs,
built images, worktrees, copies of other repositories (as both READMEs already say).

Where each step of the flow lives:

| step | what the lab declares | what a tool does (named, never copied) | what it leaves |
|---|---|---|---|
| 1. compose N+1 | `kernel/topics.toml` proven list + candidate list; `[[composition]]` (N's parts, each with its run) + the one part added (`[images.CANDIDATE] unproven_part`) | `rhizoid assemble` (tag `int/DEV/LIST/BASE/N`, `--reproduces`); `osfact pack` (root, boot, the root's composition file); the shared parts in lab-tools `parts/` | the candidate image set on the lab machine, by sum |
| 2. try from memory | `[install]`, `[install.lease.*]`, `[boot]` | image-install (from memory, switch-root), lpoco-lease-petter, restart2 | nothing on the phone; the run's report on the lab machine |
| 3. judge against N | the phone's own checks in `tests/health`, named by its parts; `[health]` | lpoco-health on the phone (suite + parts' checks); devlab watch and gather on the lab machine; devlab's baseline, kept for each composition (new, 6 c); `96-composed-base.sh` | a test_runs row for each start; the verdict naming the change and the check |
| 4. write as default | `[install.partition_root]` and the default's place (walleye: slot; surya: boot + userdata, by partlabel) | image-install write and read-back; walleye: qbootctl marks the slot | the default on storage; one start from storage and its health |
| 5. go on | the moved states: topics known-good with their run, `[[composition.part]] run`, `[images.proven-N+1]` | rhizoid tag of the proven list (reproducing the candidate's tree) | N-1 kept on the lab machine (image set and kept packages, by sum); images older than N-1 retired (section 3) |

## 6. The flow, point by point (item one-flow-to-the-default)

### (a) Both labs, step by step: shared, its own, or missing

| piece | walleye | surya | shared or should be |
|---|---|---|---|
| kernel proven list | `[lists.proven]`, 10 entries, tag proven/v7.3/4 | missing: `[lists.running]` only, 4 trying | rhizoid's format, the lab's file |
| candidate declaration | `[images.proven-N]` + `tests/host/proven-images.toml` (unproven_part, root sum) | `[images.surya-root]`, no sum | lpoco-manifest has `unproven_part` and `root_sha256` now. Walleye moves to them after its pin moves. |
| core part | own, 6 lines | own, 6 lines; differs only by the config path | the phone's fact (its config). It stays in each lab. |
| lab/usb-access | own, 32 lines | own, 33 lines; differs by address, range, key and a leasefile line | the shape is shared and the values are the phone's. This is osfact design §5's first computed value (item osfact-profile-is-only-the-distro). |
| health runner | `health/suite` (shared) + lab/health (walleye's checks, health.env) | lab/health takes the `lpoco-health` package itself: a second way, with no service | surya takes `health/suite` when osfact can enable its timer on systemd (item surya-health-scheduled's wait). health.env repeats device.toml `[health]`: a computed value, as above. |
| health/awake | shared, run 29 | shared, no run | shared |
| console/readable | shared, run 29 | missing ("no line asks for a console font") | surya takes it, or writes why not (decision point 4) |
| from memory, nothing of storage | image-install root in RAM; the storage root read-only with a tmpfs overlay (`[install.partition_root]`) | own part `no-storage` (no gpt-auto) | the read-only, no-automount rule belongs to every composition: a shared part |
| words to the kernel log | missing, or elsewhere (not known yet) | own part `lab/words-to-the-kernel-log` | a lab part every phone takes (the lab machine reads kmsg) |
| way-back sysctl | in the image's cmdline, as far as I read (not checked) | own part `way-back` | the phone's fact (its stall reasons), keep own |
| proven-image check | `walleye-proven-image` tool + 3 shell copies | missing | one tool in lab-tools for every phone, reading `[images.proven-N]` and the tag (item walleye-proven-image-checks-one-tool, widened) |
| judge against N | the watch + a device-wide baseline (every check that ever passed) | the same tools, not yet run | missing: a baseline for each composition, and a judge verb |
| write + read back | run 38 (the osfact plan, `[[install.step]]`) | missing (surya-write-read-back) | image-install |
| fall-back | ABL retry count (run 39) | bootloader by restart2's word (surya-starts-from-boot) | each phone its own, behind one step "falls back" |
| N-1 kept | `~/Projects/walleye-build` (packs, kept packages) | `~/.local/share/devlab/xiaomi-surya/` (root, way-back) | one home on the lab machine for each phone, named in docs MAP |
| run reports | lab machine | 240 in git | lab machine |

### (b) Surya's proven/1

From surya's facts: today's start ran `[lists.running]` whole, but no check touched its four topics (sound and calls), so none
of them is proven on Debian. Pick:
- **Kernel**: `[lists.proven]` holds the base `fd78d17954a8` alone, assembled as `int/surya/proven/fd78d17954a8/1` (item
  surya-kernel-proven). It needs one start from memory with the same eight parts; that start is the run that proves the
  kernel half.
- **Parts**: the eight parts of run 20261223-195612, each named with that run in `[[composition.part]]` (core, way-back,
  lab/usb-access, kernel, no-storage, lab/words-to-the-kernel-log, lab/health, health/awake). If the base-only start shows any
  check worse, the parts' runs are the new start's.
- **Composed-base check**: `[health] composed_kernel_mark` set, so `96-composed-base.sh` stops skipping.
- **Then one change at a time, in the lane's order**: touch (its firmware package), then sound with its two or three sound
  topics, then calls with voice-calls, then Wi-Fi/BT, the modem, sensors and console/readable.

Rejected: today's tree as proven/1 with its four topics marked known-good. That would call proven something no check measured.

### (c) Promotion: one procedure for every phone

What "stable" means. Pick:
- at least **3 starts from memory**, each from a cold restart;
- on each start, **no check of N's baseline worse**: devlab's `regressions()` against N's own baseline is empty;
- the **added part's own checks pass**;
- the kernel log has **no warning outside `[health] known_warnings`**;
- one of those starts **stays up 60 minutes** under a lease. Walleye uses its lease image; for surya this is item
  surya-root-hour.

Reason: three starts separate a flaky probe from a working one, the hour is already surya's own bar, and both are numbers
lpoco-health and the watch already report.

Who counts:
- lpoco-health on the phone, and devlab watch and gather on the lab machine;
- devlab judges, because it already holds the baseline, the watch and the device's state folder. It needs one change: a
  baseline for each composition, `state/DEV/baseline-proven-N.txt`, in place of "every check that ever passed".

What it writes, in one change of the lab, through `land`:
- the topics' state set to known-good with the run;
- `[[composition.part]] run`;
- `[images.proven-N+1]` (sha256, root_sha256, kernel_tag);
- test_runs rows;
- the rhizoid tag `int/DEV/proven/BASE/N+1`, assembled from the moved list with `--reproduces` against the candidate's tree.
Then image-install writes it to the default's place and reads it back. The phone starts from storage once and its health is
read again. Only when that health is no worse than the memory starts does the default count as N+1.

What it refuses, each refusal naming the change and the check:
- more than one unproven part (`96-composed-base.sh` already fails it);
- a run that was not from memory;
- fewer starts than stated, or less time up;
- any baseline regression;
- a proven tag whose tree is not the candidate's;
- a read-back that differs;
- a storage start that is worse than the memory starts.
A refused candidate changes nothing.

What it is built from (nothing new where something exists): rhizoid assemble, osfact pack and its composition file,
`96-composed-base.sh`, lpoco-health, devlab watch/gather/baseline, image-install (from memory, `partition_root`, write), the
lease petter, restart2, and qbootctl for walleye's slot marking. New pieces:
- the baseline for each composition and the judge verb, in devlab;
- one shared procedure "promote" as lpoco-attended step groups, which each lab runs with its own device.toml.

### (d) Where the default lives, and how it falls back

The rule for both phones: a start from memory never marks or writes anything (the bless-boot lesson). Only the promote step
writes, and it writes once.

Walleye:
- Today Android is on one slot and our proven-4 has been written to the other (run 38). The bootloader's retry count returns
  to Android's slot (run 39, tries given at set_active: 1 when last printed).
- First default (pick): our slot, made active and **marked successful**. That is the author's one ask, by the decision.
  Android's slot stays as the fall-back.
- While Android stays, each later promotion overwrites our slot with N+1 using the same tries, so a failed N+1 falls to
  Android by itself. N-1 is kept on the lab machine and goes back by `fastboot flash`.
- When the author lets Android's slot go (his word, not asked now), the slots alternate, as Android A/B does: N+1 goes to the
  slot not running, with tries; the judge marks it successful (qbootctl); otherwise ABL falls to N's slot.
- Rejected: our own try counter. ABL already counts, and a counter we keep would be kept state.

Surya (one boot partition):
- The default N is our boot image in `boot` and its root on `userdata`, read-only under a tmpfs overlay (the
  `[install.partition_root]` shape). Partitions are named by partlabel only, since the sdX letters move.
- Fall-back without a counter (pick): the petter holds the watchdog until the root says it is up. When it does not come up
  in time, the phone restarts with the word `bootloader` and waits in fastboot. Nothing loops and nothing is counted. The lab
  machine sees fastboot and starts N-1 from memory or writes N-1 back; N-1 is kept on the lab machine. This changes the plan
  in surya-starts-from-boot: there "a count of failed starts" would be kept on userdata, and that is now refused (section e).
- Recovery as a second start: **not known yet**, and not designed. It is known that recovery is 134217728 bytes (the size
  of boot) and holds the e/OS 3.1.4 recovery (header v2), and that misc has no command. It is not known which keys start
  it, whether `fastboot reboot recovery` or the word `recovery` does, or whether the bootloader ever falls to it by itself.
  The first step needs no write: restart with the word `recovery` and see whether e/OS recovery answers. Writing it is the
  author's go.

### (e) What survives a new default: nothing (the author's correction)

Each start begins from the composition as it was built:
- the root is read-only (on storage) or in RAM (from memory);
- every write goes to tmpfs and is gone at the restart;
- nothing is carried from one default to the next.

Two rules stay:
- **Never written**: the calibration and radio partitions. `boot-chain.toml` grows from the boot chain to these, by
  partlabel: persist, modemst1, modemst2, fsg, fsc, and walleye's equivalents.
- **Reports go to the lab machine**, never kept on the phone.

Findings where state seemed needed:
- **The modem: no state needed.** rmtfs runs `-r` on both phones: walleye's `modem-up` runs `rmtfs -r -s -v -o /rmtfs`, and
  surya's old system ran `rmtfs -r -P -s` with 0 written sectors, measured twice.
- **The clock on surya: a finding, not designed.** The RTC reads 1970 and counts on across a restart; the old system kept
  "now minus RTC" in a file. Without kept state the time comes from outside at each start: from the lab machine (over ssh from
  memory, or at gather), or from the network (timesyncd). The report is stamped by the lab machine when it is received. The
  offset file planned in surya-root-clock is kept state, refused.
- **The sensor registry**: the old system's `/var/lib/hexagonrpcd-sensors` is on surya's read-off list. Whether hexagonrpcd
  needs it kept, or rebuilds it from persist at each start, is not known yet. It is read when surya-part-sensors is tried.
- **The ssh host key** changes at each start unless it is built in. How the lab's known_hosts handles that today, on either
  phone, is not known yet. A built-in lab host key would be part of the composition, not state.

### (f) How others do it

See section 4. Used in (c): Mender and RAUC's commit and mark-good, greenboot's required checks. Used in (d): Android A/B and
ABL bits, qbootctl, ChromeOS's try spent before the jump, NixOS's test before boot. Set aside in (e): every separate-state
mechanism.

## 7. The pieces, in the order that brings both phones to the same flow soonest

Each line gives the owner, then what changes, then its proof (an existing check unless said). L = lab-tools, W = walleye,
S = surya, D = docs, T = device-template.

1. **W**: land `rhizoid/bump/walleye-image-install-migration`. Proof: CI, `lpoco-lab manifest check`.
2. **S**: proven/1 declared as (b) says (`[lists.proven]` the base alone, the eight parts with run 20261223-195612,
   composed_kernel_mark, `[images.surya-root]` sha256). Then one start from memory of the base-only kernel. Proof: CI
   (`pack-root.rs --stage parts`, the steps crate, the dry runs), tad check; on the phone, `96-composed-base` passes.
3. **W**: proven/5 is the charger check alone, the one change that is ready (root 50fa1f0a, run 47 passed). Then modem as
   proven/6: the two modem topics, parts/modem.toml with qcom/modem-userland, and a boot-time online service. Then the glass
   read as a health check as proven/7. Pick: split, because the decision says N plus ONE change, and the gaps file bundles
   three. Proof: the starts in (c); `walleye-proven-image --image proven-5`.
4. **L**: devlab keeps a baseline for each composition and gains the judge verb. Proof: its tests failing first on a made-up
   regression against N and on a candidate with two unproven parts.
5. **L**: osfact enables a timer on systemd. Then **S**: lab/health takes `health/suite` in place of the package. Proof:
   CI pack stage; on the phone, the report comes by itself after boot.
6. **L**: the promote procedure (lpoco-attended step groups: try, judge, write, start from storage, judge). Proof: its dry
   run in both labs' CI.
7. **W, S**: the first write of the default, asked of the author once on each phone, with walleye's slot mark. Proof (the
   item's own): on each phone the default started from storage names proven N.
8. **S**: console/readable taken or its reason written; then the parts in the lane's order (b), each through the promote
   procedure. Proof: one candidate from memory to N+1 with no hand, and one refused naming its check.
9. **L**: lab/usb-access as one shape with the phone's values (osfact computed value, item osfact-profile-is-only-the-distro);
   no-storage and words-to-the-kernel-log become shared parts. Then each lab drops its copy. Proof: `osfact check`, the packs
   equal before and after.

## 8. The layout steps, for each lab (small, by that lab's builder, proven by its checks)

Every step updates the README Map in the same change, records a row, and puts `Takes-out:` lines on removed files.

Walleye, after its migration lands:
- W1. Retire group E (b1, l6, display-panel-series-unstubbed, ufs-on-board, wdt2-hard, wdt2-warm; 54 lines). Their rows also
  leave images-outside-test.toml and `walleye-images-complete`'s expectations. One research row for the batch. Proof: CI's
  images-complete job, `bin/check-device-toml.sh`, tad check.
- W2. Retire proven-1 and proven-2 with `tests/host/proven-1-image.sh` and `proven-2-image.sh`; proven-3 stays as N-1.
  Proof: CI (`walleye-proven-image` tests, proven-parts-one-list).
- W3. Move `proven-images.toml`'s rows into `[images.proven-4]` and `[images.proven-4-lease]` (`unproven_part`,
  `root_sha256`). The plan paths that point into research/ become paths under the lab machine's build home. Proof: the
  manifest check, `walleye-proven-image` tests.
- W4. Move `build/walleye.config` and `build/walleye-wdt.config` to `kernel/` (core part, `[layer.kernel] config`). Proof:
  the CI pack stage, kernel-build check.
- W5. Retire group D with each item that removes its reader: b2 and b-d5 with walleye-steps-shed-the-display-looks;
  modem-radio and wdt1-b with walleye-steps-shed-the-stage-2-kinds; z20 with z21; nfc-defconfig with ufs-on-board, which
  is already gone in W1. Proof: the steps crate's tests, the procedures' dry runs.
- W6. Group C: walleye-reboot leaves with walleye-takes-lpoco-lease-petter; walleye-nfc-up goes into the nfc image's recipe.
- W7. `rootfs/` (2 files) goes when qrtr-lookup.sh's pin moves into parts/modem; `provision/` goes; `dt/` goes as its
  files become topics; `build/` goes in pieces with walleye-retire-build-scripts and walleye-shell-logic-to-rust.
- W8. Group B, one image with each promotion that makes its subject part of N.
- W9. `ideal-agent layout-check` as a CI step, reading the README Map.

Surya:
- S1. `tests/results/` (240 reports) leaves git for the lab machine's devlab state, with one pointer row. Before that, read
  whether gather.yml writes into it (not known yet); if it does, the workflow changes in the same step. Proof: CI, tad check.
- S2. For each part that is already a part (way-back, kernel, no-storage), its `rootfs/PART/` copy goes, and
  `debian/check.sh` checks the packed root rather than rootfs/. pack-root.rs's equality check goes for those parts. Proof:
  CI `pack-root.rs --stage parts`, the arm64 check.
- S3. Every other `rootfs/PART/` (sound, calls, modem, sensors) becomes its part when that part is tried. Then `rootfs/`
  is gone.
- S4. After the wipe (the author's go): `[images.nura-stock]` and the two u-boot images leave (item surya-old-half-cleaned).
- S5. `ideal-agent layout-check` as a CI step.

## 9. device-template, last

Made from the converged tree once W1-W4 and S1-S2 have landed. In one change:
- the 21 stale `docs/*.md` pages go, since a new lab renders its own at its first `tad render`. That closes
  template-stale-rendered-pages.
- the Map becomes section 5's list;
- `device.toml` gets the skeleton with `[[composition]]` (each part with `run`), `[images]` for N and the candidate, and
  `[install.partition_root]`;
- `kernel/topics.toml` starts with an empty `[lists.proven]`;
- `boot-chain.toml` starts with partlabels;
- `provision/` and `tests/results/` go;
- `made-once` follows;
- the layout check goes into its CI.
Proof: docs' template-drift check, the template's CI, and item template-stale-rendered-pages's own proof.

## 10. Open choices, with my pick

1. Walleye's image tables. Pick: shrink them in device.toml and retire to git plus a row. Rejected: a separate images.toml
   (a new reader), an archive folder.
2. Surya's proven/1 kernel. Pick: the base alone, with one start. Rejected: the running tree marked proven, with no check behind it.
3. Promotion numbers. Pick: 3 starts, 60 minutes up, no regression against N, nothing new in the log.
4. Who judges. Pick: devlab, which owns the baseline and the watch. Rejected: image-install, which writes and should not judge;
   a new tool beside them.
5. Walleye's default while Android stays. Pick: our slot overwritten at each promotion, Android's slot the fall-back, N-1 on
   the lab machine. Android's slot leaving is the author's word.
6. Surya's second start. Pick: none for now: fall to fastboot by the word, N-1 from the lab machine. Recovery is read first
   without a write.
7. Surya's rootfs/. Pick: it goes and the part is the one home (as walleye does). Rejected: rootfs/ as the source with parts
   generated from it (a second copy, held equal by a check).
8. `debian/`. Pick: keep the name until a second lab has packages of its own; then `packages/FORMAT/` in both.
9. walleye's fixtures with whole device.toml copies. Pick: keep them until `walleye-images-complete` takes small fixtures.
10. Walleye's proven/5. Pick: the charger alone, then the modem, then the glass read (one change each).

Only these go to the author: the first write on each phone, walleye's slot mark, Android's slot leaving, and writing surya's
recovery.

## 11. Not known yet

- Which keys or words start surya's recovery, and whether its bootloader falls to recovery or fastboot by itself.
- Whether either phone's `fastboot boot` touches slot state. It must not mark N's slot.
- Whether walleye's ABL is the codelinaro branch the bits were read from.
- Where walleye says words-to-the-kernel-log and its way-back sysctls, if it does.
- Whether surya's gather.yml writes into tests/results/.
- Whether hexagonrpcd needs its registry kept; how known_hosts meets a changing host key.
- Whether a base-only surya kernel (no sound topics) passes the same 35 checks.
- Which tool reads research/ paths besides walleye's proven-images.toml and `[procedures.*]` plan keys: found by text
  search only.

## 12. To record, after the Top's reading (orchestration)

- docs research row `phone-lab-layout-look-around` (about bringup), with the sources of section 4; material: the two
  researchers' reports.
- docs decision for the layout (section 5), with what was rejected (sections 3, 10), resting on that row.
- items for each owner as listed in sections 7 and 8; item one-flow-to-the-default's note answered by section 6.
- surya-starts-from-boot's note changed: no kept failed-start count.
- surya-root-clock's design: time from the lab or the network, no offset file.

## 13. The Top's reading (2026-12-23): what changed, and the order now

The Top read all of it. Picks 1, 2, 4, 5, 6, 7, 8, 9 and 10 stand. Where this section and an earlier one disagree, this one
holds.

1. **One fall-back rule for both phones** (changes (d) for walleye). Once walleye's slot is marked successful, ABL stops
   counting, so a later default that does not come up would restart for ever and never reach Android. So surya's rule holds
   for walleye too: the lease petter keeps the watchdog until the root says it is up; when it does not, the phone goes to the
   bootloader by the word, and the lab machine puts N-1 back. ABL's tries guard only the first starts after a write; the
   petter guards every later one. lab-tools item lease-petter-falls-back-to-a-choice becomes part of piece 6.
   Neither covers a hang before the petter runs (bootloader, kernel before init): there only the power key helps. That is a
   known limit, not designed for.
2. **Stable (pick 3)**: 3 starts from memory and 60 minutes up, and the hour's health is read at its END too and compared
   with N's. A check at boot alone does not see what an hour breaks.
3. **console/readable is surya's first change after proven/1**, not the last of (b): no radio, no hand, the author's own
   example of a shared part, and the easiest candidate to run the whole flow once, from memory to N+1.
4. **Shared parts (piece 9) come before surya's hardware parts**: no-storage, words-to-the-kernel-log and the usb-access
   shape go to lab-tools before touch and sound are added, so no further part is built on copies.
5. **A refusal is proven on purpose** (adds to (c)): once, a candidate with a known fault is given to the judge and must be
   refused by name. That is part of one-flow-to-the-default's proof.

Section 11: "does fastboot boot touch slot state" is answered before walleye's first write; the rest where it is met.

Order, under the week's budget (about three quarters gone until Sunday 18:00): pieces 1 to 4 now; the layout steps of
section 8 only where a phone's work touches the same files anyway; device-template (section 9) after Sunday. Before piece 6,
lab-tools lands refactor-attended-lib-is-the-whole-runner (finished 2026-12-20, branch
builder/refactor-attended-lib-is-the-whole-runner at 148adb10, 27 golden runs): the promote procedure builds on
lpoco-attended's step groups.

The pieces now: 1 W migration; 2 S proven/1 and its base-only start; 3 W proven/5 = charger alone (then modem as /6, glass
read as /7); 4 L devlab's baseline per composition and its judge verb (a refusal by name in its proof); 5 L+S the health
timer; 6 L promote procedure with the petter's fall-back (after the refactor lands); 7 W+S the first write, asked once of the
author on each phone, fastboot's slot question answered first on walleye; 8 S console/readable as the first N+1; 9 L shared
parts (no-storage, words-to-the-kernel-log, usb-access's shape); then S's hardware parts, each through promote.

## 14. Proven means healthy, with 0 fail (the Top, 2026-12-23, from walleye's run 54)

Walleye's run 54 reported UNHEALTHY, 10 failing of 42 (nine parts not brought up, one check reading an empty number),
and "the same as N" counted it as passed. So (c) gains a rule, beside "no check worse than N" and not in its place:
- a composition is proven only if its own health report says healthy with 0 fail;
- what is not there yet is declared as a known gap in the lab's manifest, naming its item;
- a known gap whose check starts to pass is reported, so that it is taken off the list.
devlab's judge refuses N itself when N has an undeclared failure. Test: N with one undeclared failure is refused as N.

## 15. The gate to the first write is quality (decision 2026-12-23-the-gate-to-the-first-write-is-quality)

The author is no longer asked before the first default on either phone (surya: boot and userdata, the old system goes;
walleye: our slot and its mark as successful). Section 10's "only these go to the author" falls for the first writes and
the slot mark. Android's slot on walleye and surya's recovery stay untouched: they are the fall-backs, so nothing in the
flow writes them. In place of the ask stands the gate; any point not met stops the write:
1. proven by the flow's rule: healthy with 0 fail, three starts from memory, the hour, health at its end (section 14);
2. the write shown whole on a virtual machine's disks laid out as the phone's: partitions by label, wrong names and sizes
   refused, read back;
3. the start from storage and its fall-back shown there too: a good root, a failing one, a hanging one;
4. the way back there and checked on the day: its files on two devices with equal sums, its dry run listing exactly its
   writes;
5. the plan writes nothing but the named partitions: never the boot chain, the partition table's layout, calibration or
   radio;
6. the lane's coordinator and the Top Coordinator have each read the evidence, not the report.
promote-procedure checks 1, 4 and 5 itself on every run and refuses by name; it names the evidence of 2 and 3 (their runs)
and refuses when either is missing or older than the plan; 6 stays with the two readers. What is lost for good is said to
the author beforehand, so that he can speak; no answer is waited for.
