# Debian as walleye's base - material (2026-12-02)

Research lead for docs row `debian-as-walleye-base`, on the author's question of 2026-12-02 (session log
`2026-12-02-author-asks-debian-as-a-supported-base`). Read from origin/main of docs, lab-tools and
google-walleye-lab, measured on the lab host (containers, osfact built from lab-tools main 4abc7f08);
nothing on a phone was touched. Rows: research `debian-as-walleye-base-measured`, decision
`2026-12-02-walleye-debian-beside-alpine-first-on-a-measure`.

## 1. Our own earlier steps

| record | what it decided or built | what is still missing |
|---|---|---|
| decision 2026-11-19-base-distro-any-arm-base | any general aarch64 base; a base-neutral device layer; walleye's base "a close call", Debian if the layer should be something a distribution takes from us | - |
| decision 2026-11-20-walleye-distro-alpine-minimal | walleye's first root is plain Alpine; Debian minimal (the research's own recommendation then) rejected because "Alpine is where the upstream work goes" | that reason rests on Alpine's AI policy, which research giving-back-by-distro reads as **unclear** (council #697); Debian's allows human-signed AI-assisted work |
| decision 2026-11-24-plain-alpine-not-nura | plain Alpine, our own boot.img trigger and firmware rule | - |
| research base-distro/2026-11-19 | the device layer per base: Debian carries qrtr, rmtfs, tqftpserv, qbootctl, ModemManager, feedbackd, iio-sensor-proxy | - |
| lab-tools #703-#713, row osfact-root-deb | osfact builds an aarch64 Debian trixie root by mmdebstrap, rootless, the same bytes twice, on CI; pins kept, keyring by package | walleye's pack with distributions/debian: its kernel and device layer as .deb parts (the walleye lane) |
| row osfact-walleye-two-distros | osfact's own failing test, `osfact/tests/walleye_two_distros.rs`: one walleye declaration, an Alpine and a Debian image | blocked by osfact-root-deb |
| row conveyor-deb-lane | nfpm deb + a signed apt repository on pages | blocked by layer-apk-via-nfpm; **not needed for a lab image**: osfact takes .deb parts from `--built` |
| row osfact-deb-publish-kept-and-repository | publish our deb repository and kept pins | blocked by conveyor-deb-lane |
| google-walleye-lab #1759, row walleye-debian-root-deb-parts | queued walleye's Debian root from .deb parts | was blocked by walleye-install-rootfs-debian-min, an item **dropped** on 2026-11-20: a stale block |

So both of the author's expectations hold, with a qualification: the Debian direction was planned in
osfact (its own failing test names Alpine and Debian), and osfact's Debian root works; what is left is
not osfact's engine but packaging our own pieces as .deb and making two parts base-neutral.

## 2. Measured on our phones' terms

### systemd and OpenRC, for what we carry

| service | Debian trixie | Alpine 3.24 | ours |
|---|---|---|---|
| ModemManager, rmtfs, tqftpserv, dnsmasq, ssh | units in the packages (measured: `ModemManager.service`, `rmtfs.service`, `tqftpserv.service`, `qrtr-ns.service`, `dnsmasq.service`, `sshd-keygen.service`) | `-openrc` scripts (measured in /etc/init.d) | - |
| lpoco-health (+ timer), lpoco-awake | our systemd units are the first form | OpenRC scripts written for Alpine: health-openrc-after-boot (12-01), lpoco-awake-openrc (lab-tools #715, 12-02) | both forms kept |
| lpoco-console-scale | **no unit yet** | `lpoco-console-scale.initd` only | ours |
| neard | **not in trixie** (no candidate) | not in Alpine either: we build it (packaging/neard, our `neard.initd`) | ours on both |
| logind inhibitors, suspend | systemd-logind | elogind | not known yet on walleye (no suspend work there) |
| feedbackd, iio-sensor-proxy | packaged (0.8.2, 3.7) | packaged | not composed on walleye yet |

The OpenRC forms are a recurring cost of ours: in the week to 2026-12-02 four items wrote an OpenRC form
of something that exists as a systemd unit (health after boot, lpoco-awake, the firmware service's init
shape, the test root's usb0 networking), plus the dbus/empty machine-id failure on the 0.16 root.

### glibc and musl

Nothing walleye runs needs glibc: mainline Qualcomm userspace (qrtr, rmtfs, tqftpserv, pd-mapper in the
kernel) builds on musl and is packaged on both; the vendor's own userspace is Android's (bionic), which
neither base runs; our ramdisk tools are static (nix, musl) whatever the base. glibc is a gain for
prebuilt third-party binaries and for most upstream CI, not for any part walleye has today.

### Debian's kernel and firmware against our device layer

Debian's `linux-image-arm64` does not drive MSM8998 phones; walleye's kernel is ours on every base
(`int/walleye/proven/v7.3/1`), as are the boot.img and the ramdisk. Debian's `firmware-qcom-soc`
(non-free-firmware, a component the distribution file already lists) carries linux-firmware's qcom
files; the phone's own blobs come from its partitions on both bases (Debian: `droid-juicer`, Mobian's
extractor, is packaged; we keep our own rule). The deb boot trigger is a kernel-install plugin
(osfact `mechanism.rs`), the apk one a kernel-hooks script: the same script behind both.

### Size (measured; amd64 containers as a proxy - no arm64 emulation on the lab host)

| base, walleye's set (sshd, dbus, ModemManager, qrtr, rmtfs, tqftpserv, dnsmasq, kbd/console font, libdrm-tests, ifupdown) | installed | packages |
|---|---|---|
| Debian trixie (+ systemd-sysv, console-setup; neard left out: not in trixie) | 220 MB | 167 |
| Alpine 3.24 (+ alpine-base, eudev, the -openrc scripts) | 54 MB | 99 |

Both fit walleye's system partition many times over (the old Debian item allowed 2.5 GiB). Boot time to
login on walleye: **not known yet** for either root (no timed boot recorded); the keeper's run of
`walleye-debian-root-boots-and-reports` reads both.

### What osfact lacks for an installable Debian walleye image

1. walleye's kernel and device layer as .deb (`lpoco layer pack` makes debs through nfpm; never run for walleye);
2. lpoco-health, lpoco-console-scale and neard as .deb (only APKBUILDs exist: `packaging/`), and a systemd unit for console-scale;
3. parts that write OpenRC-only files: `parts/lab/usb-access.toml` writes `etc/conf.d/dnsmasq` and `etc/network/interfaces` (Debian's base set has no ifupdown): usb0 would stay down;
4. `osfact check` says "ok" for walleye on both distributions (measured): it does not see 2 or 3. `osfact pack now --dry-run` composes the same 8 parts for both;
5. the first boot's proof (sshd-keygen remakes the host keys osfact removed).

### The deb lane's cost

For lab images, none: osfact installs .deb parts from `--built`. The conveyor's deb lane (signed apt
repository) is needed only for upgrading a running phone with apt; it waits on layer-apk-via-nfpm
anyway. Estimate for 1-3 above: about 10-14 agent-hours of building, then one keeper run.

## 3. Others

- **Mobian** (blog, 2025-02): "Qualcomm-based devices can be supported using only packages present in
  Debian"; Mobian's own packages for them are effectively only the kernels; firmware by droid-juicer
  from the phone's partitions. It covers SDM845, SM6350, SM7225, SC7280, SDM670 - not MSM8998. Its
  images are made by debos (mobian-recipes). This is our device-layer model, proven on a distribution.
- **postmarketOS** moved its GNOME and Plasma images to systemd (announced for v24.12, default from
  v25.06); Sxmo and console images stay on OpenRC. The phone ecosystem's main UIs expect systemd.
- **Droidian** runs Debian on Android's vendor userspace through libhybris: not our path (mainline), so
  it bears only as another Debian phone distribution.
