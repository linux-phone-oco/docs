# How the kernel world organises kernel work into one tested kernel, and how walleye's work is organised

The material behind research `kernel-world-organises-one-tested-kernel` and decision
`2026-11-29-walleye-kernel-work-in-topics-one-proven-list` (item kernel-work-organised-like-the-kernel-world).
The author's turn: the result of the project is one working kernel and its drivers, not workarounds
spread across tools (session log 2026-11-29-author-kernel-is-the-result). Read 2026-11-29 from main.

## Ours, read 2026-11-29

From linux-phone-oco/linux (origin), google-walleye-lab origin/main, docs main 5bda356.

- **Topics.** 12 `topic/*` branches on v7.3 (c03c1a145) for walleye: pmic-wdt-wake-in-suspend (6),
  pmic-wdt-s2-type (on it, +1), ufs-match-android (6), walleye-fuel-gauge-rfc (3, others' RFC),
  iommu-arm-smmu-qcom-msm8998-mdss-identity (1 line), walleye-mdss-reset (1), walleye-panel-s6e3fa5 (1),
  walleye-drv2624 (4), walleye-audio-adsp-q6 (8), walleye-tas2557-v3 (2, FROMLIST), and
  pmic-wdt-next-prep (on linux-next 20261118, not on v7.3). 7 `archive/*`, 1 `wip/walleye/*`.
  Six topics' subjects carry `OURS(item)`; mdss-reset, panel, drv2624, audio do not yet.
- **No topic holds the board.** `msm8998-google-walleye.dts` is in no topic or v7.3; only
  `archive/walleye-dts-polish` has it. The lab's `dt/` keeps six board variants (walleye, -display,
  -display-splash, -f, -modem, -ufs) and four overlays (nfc, tas2557, ufs-match, overlay-stubs). Each
  image picks its own. The NFC node, the modem's remoteproc, the display's panel node live only there.
- **No topic holds the config.** `build/` keeps ten fragments (walleye, diag, display, display-late,
  drv2624, fg, modem, nfc, ufs-root, wdt) merged per image over arm64 defconfig; 17 build scripts remain
  (about 175 at the peak).
- **Lists.** `kernel/topics.toml` has 7 lists - ufs-off, ufs-on, ufs-off-wdt2, ufs-off-modem,
  display-smmu-id and two frozen ones - each with an `int/walleye/LIST/v7.3/1` tag. **Every entry is
  `state = "trying"`**: none is `known-good` naming a run, though display (SMMU on), NFC, touch, modem
  and UFS are proven on the phone. No list holds every proven part; display-smmu-id still takes the
  watchdog from an archive ref; the modem list has no display, the display list no modem.
- **Images.** One image per part (z21, slpi, nfc, modem, wdt2-*, display B-r5-smmu-id, ufs-root...),
  each `[images.X]` in device.toml naming its own tag, config fragments and dtb sha256. osfact's
  display+NFC image is the first that carries two parts in one kernel (decision
  2026-11-28-walleye-osfact-display-nfc-kernel-old-config-nfc-overlay), with NFC as an overlay.
- **Assembly.** rhizoid assemble (decision 2026-11-23-structure-git-flows-run-on-rhizoid): base + list,
  rerere, stops at a textual conflict naming both, tags `int/`. lab-tools' kernel assemble refuses
  unrecorded commits first (decision 2026-11-27-topic-lists-made-before-kernel-assemble-s-record). Run by
  hand when a builder needs an image; nothing re-runs it when a topic moves.
- **Upstream.** 14 upstream items carried in the fork (`tad q carried`), one `held` (pmic-wdt), the rest
  `draft`. Nothing sent. The send path is decided (2026-11-23-structure-kernel-topics-and-integration):
  rebase onto the maintainer tree, format-patch --base into upstream/LIST/ITEM/vN-draft/, the author signs.

## The kernel world

- **Discovering.** Every patch is mail on a list, archived at lore.kernel.org (public-inbox; `lei`
  queries across lists). A feature is a series: a cover letter, a version, a `base-commit:`, a change-id.
  `b4 am`/`b4 shazam MSGID` applies a series exactly from lore with its trailers; `b4 prep` keeps one
  series per branch with its cover letter; `b4 trailers -u` collects reviews. patchwork tracks each
  series' state per list (linux-arm-msm has one). The 0-day bot (Intel LKP) and KernelCI build series
  off the lists and answer by mail. **So a feature is found and carried by its message-id, not copied.**
- **Assembling, per maintainer.** The qcom tree (git.kernel.org qcom/linux.git, Bjorn Andersson and
  Konrad Dybcio) takes Qualcomm SoC and board work in topic branches per kind - `arm64-for-X.Y` (dts),
  `drivers-for-X.Y`, `clk-for-X.Y`, `arm64-defconfig-for-X.Y` - merged into its `for-next`. A board's
  dts goes in as its own patch beside the binding and driver patches that need it, through the qcom
  tree; the driver goes through its subsystem (watchdog, scsi, drm, input). A driver needed on a board
  gets its `arm64: defconfig: Enable X` patch (=m) through the qcom tree. **Board dts and config live in
  the tree, as patches with their own homes**, never in a side repository.
- **Assembling, all at once.** linux-next (Stephen Rothwell; Mark Brown in his absence) merges every
  tree named in Next/Trees, in a fixed order, onto Linus' tip **every working day**, builds it on many
  arches, and publishes `next-YYYYMMDD`. A conflict is fixed with rerere and mailed to both maintainers;
  a tree that breaks the build is dropped for that day (its previous state used). Conflicts between
  features are found weeks before the merge window, never in it. A prerequisite two trees need is an
  **immutable shared topic branch** (a signed tag both merge). qcom-next (qualcomm-linux/kernel-config,
  kernel-topics) does the same for one SoC vendor: a config listing tech topic branches, automerge,
  shared rr-cache, and a **premerge job on every topic pull request** that refuses a topic which no
  longer merges or builds with the others.
- **Testing.** KernelCI builds every tree's tips (mainline, next, stable, maintainers' for-next) and
  boots them on real boards in labs (LAVA), runs test suites, bisects a regression to its commit and
  mails it. A board counts only when a lab owns it; the result is per tree, per commit, per board.
  `make dtbs_check` validates a board's dts against the bindings; checkpatch and W=1 builds before
  sending.
- **The phone trees.** msm8998-mainline/linux and sdm845-mainline/linux keep one branch per kernel
  release (`sdm845/6.x-release`), every supported phone's board dts in it, tagged releases pinned by
  pmaports. postmarketOS builds **one kernel per SoC family** (linux-postmarketos-qcom-msm8998,
  device/testing; its config `config-postmarketos-qcom-msm8998.aarch64` in pmaports, checked by
  `pmbootstrap kconfig check`), and every device of the family boots it with its own dtb. Their weak
  point (research structure-review-look-around): per-release branches flatten the series, so the
  upstream home of a patch is lost and upstreaming lags.

## Gaps and overlaps

| Kernel world | Ours | Gap or overlap |
|---|---|---|
| A series has a home: a topic branch, a message-id on lore | topic/ITEM + upstream-item row | Fits. Gap: carried others' series (fuel-gauge RFC, TAS2557 v3) not fetched by message-id, so not reproducible from lore |
| Board dts and defconfig are patches in the tree | board dts in lab `dt/` (6 variants + 4 overlays), config in 10 lab fragments | **Gap**: the board cannot be sent, and no one kernel exists - each image has its own board |
| linux-next: one integration of all trees, every day | 7 lists, each for one image; none holds all proven parts | **Gap**: conflicts between features are not looked for; display and modem never met in one kernel |
| Assembly never edited, re-made from the list | rhizoid assemble, from base each time | Fits |
| A list's entries known to work | every entry `trying` | **Gap**: known-good is never written, so the list cannot say what is proven |
| Merge conflict → mailed and fixed; build break → tree dropped for the day | rhizoid stops naming both | Fits for textual; **gap** for build and runtime conflicts (no build or boot follows automatically) |
| KernelCI boots each tip on real boards | per-part images booted by the keeper, by hand | **Gap**: no boot test follows a topic change; overlap: ten per-part images do what one image with every part's health check would |
| qcom-next premerge on every topic change | none | **Gap**: a topic change is not tried against the others before it is taken |
| pmOS: one kernel per family, config in the package | one kernel per part | Overlap: per-part kernels, configs and build scripts repeat each other |
| Sending: maintainer tree's for-next, b4 or format-patch | decided, not used yet | Fits; the base sent must be what was boot-tested |
