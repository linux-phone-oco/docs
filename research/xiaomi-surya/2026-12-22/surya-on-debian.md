# Surya on Debian, a clean replacement, 2026-12-22

What of surya (POCO X3 NFC) moves to a bare Debian root made by osfact, what is replaced, what is dropped, and in
which order it happens. It answers the author's turn of 2026-12-22 on the estimate next to this file
([surya-beside-walleye.md](surya-beside-walleye.md)) and takes the place of its steps. In the base: research
`surya-on-debian`, decision `2026-12-22-surya-debian-first-a-clean-replacement`. Read from our records, the code
on main, the public trees and the Debian archive; no phone was touched and nothing was built.

In short:

- **In the kernel there is indeed little beside the sound:** eight of our nine commits are sound, the ninth is call audio.
- **In the system around it there is more:** the modem, calls, sensors, firmware and the way back each need something.
  Most of it is small, and Debian ships more of it than any record of ours said.
- **Nothing found stands against Debian first.** Three packages in the stable release are too old for this phone; their
  newer versions are in Debian's testing release and ask for nothing stable lacks.
- **No new boot format is needed.** The phone already starts an Android boot image of the kind osfact packs for walleye.
  So the two unproven things the plan had to keep apart become one unproven thing and one small check.

## The sort: the kernel

The running kernel is `29d92793b`. It calls itself 7.1.0: it was cut from the tip of sm7150-mainline's branch named
v7.2 before the 7.2 release. The estimate said "on v7.2"; that was the branch's name, not the release.

| Commit | What it does | Verdict |
|---|---|---|
| `cadeb5a68` codec wired up on surya | microphones, headphone | carry: topic, sound |
| `7089300651` a clock dropped, the voice macro's clock corrected | without it the boot hangs once sound is on | carry: topic, sound |
| `c2815377c` amplifier slot length | the right speaker | carry: topic, sound; upstream candidate |
| `2e6c6521d` amplifier digital volume | volume order, table, after sleep | carry: topic, sound; upstream candidate |
| `35f292752` SoundWire pin functions | microphones | carry: topic, sound; upstream candidate |
| `12102e524` SoundWire controllers and clocks | microphones | carry: topic, sound |
| `413fc07dd` codec reset | codec stays alive over sleep | carry: topic, sound |
| `c93385cd9` capture through the SoundWire port | microphones | carry: topic, sound |
| `29d92793b` voice calls (pulpoff, from sdm845-mainline) | sound in calls, both ways | carry: topic, calls; its author kept |

Under these nine lies what really makes surya boot: **sm7150-mainline's own tree** (the chip's and the board's device
trees, panel, touch, sensors' bus). Mainline does not have it, so it is the base our topics stand on, not a topic of ours.
The PMIC watchdog series (`topic/pmic-wdt-wake-in-suspend`) is not in the running kernel. It is carried later, as its own
step: it is the only way back from a hang of all processors, and walleye uses the same series.

## The sort: the system

"Debian" names the package and version in trixie, the stable release, read from the archive on 2026-12-22, unless said
otherwise. "Ours" is a file or package we keep.

### Carried

| What | What it does, and the evidence | On Debian | As |
|---|---|---|---|
| Firmware | sound, modem, Wi-Fi, graphics, touch need it | generic parts: `firmware-qcom-soc`, `firmware-atheros` 20250410. Surya's own are not in Debian; its Wi-Fi board file is not in Debian's `board-2.bin` either | part `firmware`: a package built on the lab machine from sm7150-mainline's firmware repositories at a pinned commit, never published (no licence to pass it on). `droid-juicer` 0.4.3 (testing) can read the same from the phone's own partitions: the later, cleaner source |
| Sound profile, `ucm/` | stereo, both microphones, earpiece, calls; 20261119-174310 | `alsa-ucm-conf` 1.2.14 has none for surya; Mobian's copy has a speaker-only mono one | part `sound`; then to alsa-ucm-conf upstream |
| `devlab-pd-mapper.conf` | the sound card appears: missing in 8 of 42 boots before, in 0 of 21 with it | kernel module, one line of ours | part `sound` |
| `devlab-audio-heal` | restarts the sound processor when a boot has no card | ours, a systemd unit already | part `sound`, marked as a workaround (`surya-adsp-audio-boot-race`) |
| Modem daemons | without them no SIM, calls, data | `qrtr-tools` 1.1, `rmtfs` 1.1, `modemmanager` 1.24.0 fit. **`tqftpserv` 1.1 does not**: before 1.2 it never writes the modem's short files, and the modem stays off (`modem-online-tqftpserv`) | the shared part `qcom/modem-userland`, with `tqftpserv` 1.3 from testing |
| `mobile.nmconnection` | mobile data; 20261117-124832 | `network-manager` 1.52.1 | part `modem` |
| `devlab-call-uplink` | the other side hears us only while a capture runs | ours, a systemd unit already | part `calls` |
| Sensor daemon with our patch | the registry version file must be writable, else the sound processor crashes; 150 s without a crash with it | `hexagonrpcd` 0.3.2, testing 0.4.0, upstream 0.5.0: **none can write it**; the pull request was closed unmerged, the issue (#19) is open | part `sensors`: our build |
| Sensor reader | orientation, light, proximity | `iio-sensor-proxy` 3.7 in trixie cannot read this sensor hub; testing's 3.9 with `libssc2` 0.4.4 can | part `sensors`, both from testing |
| `devlab-sensors-resume`, stop before sleep | the sound processor crashed after resume with the sensors attached, 0 of 3 with them stopped | ours, a systemd hook | part `sensors` |
| `90-lpoco-way-back.conf` | a stalled resume turns into a restart | two kernel settings | shared: no line of it is surya's |
| Orientation rule from the Nura image | the sensor sits turned by 180 degrees | one udev line | part `sensors` |

### Replaced

| What | By what |
|---|---|
| `q6voiced` from Nura, and `q6voiced.conf` | Debian's `qcom-phone-utils` 0.4.2, which ships it with a systemd unit. Its default is sound device 4, surya's is 6: one line of ours |
| `bootmac` (Wi-Fi and Bluetooth addresses), `msm-modem-uim-selection` (the SIM slot) from Nura | the same package: `bootmac`, `qcom-modem-setup` |
| `soc-qcom`'s sound settings from Nura | the same package; ours only if a check fails without them |
| `devlab-edge.list` (a newer Alpine's packages) | the three packages pinned from Debian's testing |
| `msm-firmware-loader`, `pd-mapper` from Nura | the firmware part; the kernel's own pd-mapper, which already runs |
| `patches/pinctrl-…-swr-mux` | commit `35f292752`, the same change |
| `patches/qcom-wdt-keep-armed-in-suspend` | the PMIC watchdog series, once proven |
| U-Boot, systemd-boot, the EFI partition, Nura's boot-deploy and initramfs | an Android boot image from osfact, below |
| USB network and login from Nura | `lab/usb-access` in walleye's form, address read by systemd |
| `provision/`, overlays, masks and enables in `device.toml` | the parts above; nothing is changed in place any more |

`qcom-phone-utils` also brings `qbootctl` and a hook that writes boot images. Surya has no A/B slots and osfact writes
its image, so both stay switched off.

### Dropped

| What | Why |
|---|---|
| `ui/`, the Sxmo profile and its four files, Sxmo, Phosh, Plasma | the author's word |
| Nura's image and every package named for it | the author's word |
| `snd-soc-tas2562.ko` overlay | built for 7.1.0-rc3; its fix is in the kernel commit |
| `hexagonrpcd-adsp-rootpd` mask | our part does not install that unit, so there is nothing to mask. It killed the sound processor at 24 of 24 sleep attempts |
| `firefox` in `provision/packages.txt` | no shell |
| `swclock-offset`, UPower and feedbackd settings, the idle workaround in calls (PulseAudio) | each serves a desktop or another phone; no check of ours rests on one. The clock at boot is to be read on the first try |

`adsp/`, `sleep/`: these are test tools, not the system. They stay in the lab repository and move with the item that uses them.

### The 14 health checks of its own

| Checks | Verdict |
|---|---|
| amplifiers, microphone, call-audio, bt-suspend, sleep-way-back | carry as surya's |
| boot-basics | rewrite: it expects the old root (a loop image) |
| pon-reason, power-radios-basics, buttons-rtc-sim | not surya's own: offer them to the shared suite |
| speaker-stereo, earpiece, microphone-hears, call-echo | carry, **but they would all be skipped on a bare root**: they play through a graphical session's sound server, and there is none. They need a sound server run as a service (PipeWire 1.4.2 is in trixie), or to use the sound device directly |
| sms-loopback | carry, without its Sxmo path |

Without the fourth row the sound that works today could not be shown to work after the move. It is part of the plan.

## Where "little beside the sound" holds

| Part | Holds? |
|---|---|
| Kernel | yes: eight of nine, and the ninth is call sound |
| Calls | nearly: Debian ships the daemon; ours are one line, one capture service and the call profile |
| Modem | no code of ours, but one package newer than stable has, and the firmware |
| Sensors | no: our patched daemon, two newer packages, a writable registry and a sleep hook |
| Watchdog and way back | no: two settings now, the PMIC watchdog series later |
| Firmware | no: it came silently with the Nura image |
| Wi-Fi, Bluetooth | only the board file for Wi-Fi |

## Does anything real stand against Debian?

No. What was looked for, and found:

- **Old packages in stable:** `tqftpserv`, `iio-sensor-proxy` and the missing `libssc2`. All three are in testing, and every
  dependency they name is met by trixie. Not installed by us yet. Alpine 3.24 has the same fault in its `tqftpserv` (1.1.1).
- **Ours on any distribution:** the patched sensor daemon, the firmware package, the sound profile.
- **osfact on Debian is younger than on Alpine:** it cannot yet pack a proven root again from its recorded versions
  (`osfact-deb-pack-installs-pinned-versions`), and the lab machine has no `mmdebstrap`, so roots are built on CI.
  Both slow the work; neither blocks a first boot.

For Debian: `q6voiced`, `bootmac` and the SIM set-up come packaged (Alpine without Nura has none of them); surya's services
are systemd units today; pulpoff's camera and GPS work runs on Debian; and `droid-juicer` knows surya. Two earlier notes
counted `q6voiced` and `bootmac` as ours on Debian; that was wrong.

**Trixie, not testing**, as walleye has it: one release on both phones, with the newer packages pinned by name.

## The boot, without a new format

The estimate said osfact needs a new disk-image format. It does not:

- The U-Boot image surya starts today has a header of version 0, base 0, kernel at `0x8000`, ramdisk at `0x1000000`, tags at
  `0x100`, pages of 4096. **Those are walleye's values in `device.toml` too**, and osfact packs that format. Read from the file.
- Until March 2025 postmarketOS started Linux on surya directly from such an image, device tree appended
  (`sm7150-mainline/pmaports`, `device-xiaomi-surya/deviceinfo`).
- Public guides start images on this phone model from memory with `fastboot boot`, writing nothing. Reported by others,
  not measured on ours.

So surya can take walleye's road: a small image is started from memory, answers on USB, receives the root and enters
it. The disk-image format stays filed as the fallback, for the case that our phone refuses Linux this way.

What osfact lacks instead is small: it writes only to "the other slot", and surya has no slots. That is needed for
the installation, not for the first boot.

## The steps

"Who" is whose repository the work lands in. Nothing starts while surya's lane is paused.

| # | Step | Who | Size | After | Phone |
|---|---|---|---|---|---|
| 1 | A second, checked copy of the way back: the kept image and both U-Boot images, with the flashing steps written down | surya | small | - | no |
| 2 | The kernel split into topics, reproducing `29d92793b`, and packed as an Android boot image | surya | medium | - | no |
| 3 | `device.toml` in walleye's shape: Debian, `[boot]`, starting from memory; the Sxmo files out | surya | small | - | no |
| 4 | A Debian root with our services starts in a virtual machine, makes its keys, lets us in and reports its health | lab-tools | medium | - | no |
| 5 | Surya's parts: core, USB access and health; then firmware, sound, modem, calls, sensors | surya | large | 3 | no |
| 6 | The sound checks run without a graphical session | lab-tools | medium | - | no |
| 7 | Boot image and bare root packed twice, equal; the root starts in the virtual machine | surya | medium | 2, 4, 5 | no |
| 8 | Everything only the phone holds is read off it, below | surya | small | - | **yes**, reading only |
| 9 | First boot, attended, from memory: first the small image alone, then the Debian root | surya | medium | 1, 7, 8 | **yes**, a person |
| 10 | Parts added one at a time, still from memory, until run 20261119-174310 is met | surya | large | 6, 9 | **yes** |
| 11 | osfact writes to a phone without slots | lab-tools | small | - | no |
| 12 | **The wipe:** Debian written to the phone as its only system, the old one gone | surya | small | 10, 11 | **yes**, a person, the author's go |
| 13 | SIM back in: calls, SMS, data measured | surya | small | 12 | **yes**, a person |
| 14 | The kernel on a supported line; the PMIC watchdog with it | surya | large | 2, 12 | **yes** |

**This is not a system beside the old one.** Nothing is set up to choose between two systems. Until step 12 the old
system is only what is still on the storage while the new one runs from memory. If the phone refuses to start from
memory, steps 11 and 12 come before 9, and the way back is the reflash alone.

### Keeping the unproven things apart

| Unproven | Proven first by |
|---|---|
| osfact's Debian root starts at all | step 4, in a virtual machine: no phone, and good for both phones |
| surya starts Linux straight from its bootloader | step 9's first half: the small image answers on USB before any distribution is there |
| The two together | step 9's second half, with each half already seen |

A virtual machine does not show the phone's kernel, firmware or drivers. It shows what Debian adds: systemd, our units
switched on, the keys made at first boot, login, the health report. Walleye's own Debian boot
(`walleye-debian-root-boots-and-reports`) would show the same on a phone; it is worth having but surya does not wait for it.

**What walleye gains:** a Debian root already seen starting before its keeper spends a run on it; the shared modem part with
a `tqftpserv` that works on both distributions (its lane met the same fault on 2026-12-20); USB access in a form both
systems read; sound checks for a phone without a shell, which walleye has always been.

### How the first boot is made safe

1. Nothing is written. A person holds the power key; the phone then starts what is on its storage.
2. If something was damaged all the same: the kept image to `userdata`, U-Boot to `boot`, both from the lab machine. That is
   why step 1 is first: today one folder holds the only copy, and its download is gone.
3. In November the phone also still held an e/OS recovery on a partition of its own, which no step writes.
4. The phone is attended: in November one reboot froze and one trial boot hung, neither leaving a trace.

### What the wipe would lose, read off first (step 8)

- `/etc/devlab/private/own-number`, which exists only on the phone (to the lab machine, never a repository)
- saved Wi-Fi and mobile connections; the SSH host keys if the phone is to keep its identity
- the sensor hub's written registry in `/var/lib/hexagonrpcd-sensors`
- health reports, the journal and crash logs since November; the list of installed packages and enabled services
- the test kernels on the EFI partition, by name and hash, against what the lab machine holds
- the panel's name (Huaxing or Tianma) and the Wi-Fi and Bluetooth addresses
- **the calibration partitions** `persist`, `modemst1`, `modemst2`, `fsg`, `fsc`, and `dtbo`, `vbmeta`. The wipe does not write
  them, but the phone's identity and calibration are there, and no copy was found in the lab machine's two folders for phone material.

### The kernel line, weighed again

| | For | Against |
|---|---|---|
| **The same sources first (pick)** | the baseline run was made with them, so whatever fails is the new system | 7.1 has ended; no fixes until step 14 |
| 6.18, long-term | supported (6.18.70 on 2026-12-20); sm7150-mainline has a v6.18 branch and Mobian builds 6.18.51 from it for this chip | our nine commits and the call driver go back several releases |
| 7.2.15, as pulpoff | the nearest step, and cameras and GPS were shown on it | ended as well |
| 7.3 or 7.4 | walleye's line | no sm7150 branch exists for either |

The old reason, one suspect at a time, still holds even without the old system to compare with: the comparison is
with the recorded run. After step 12: sm7150-mainline's newest branch if it is on a supported release by then, otherwise 6.18.

## Not known yet

- whether our phone takes `fastboot boot`, and Linux straight from its bootloader
- whether the testing packages work on trixie on the phone (their stated dependencies are met)
- whether `ipa_fws` in the root is harmless: `droid-juicer` leaves it out for surya, saying it crashes the boot; the Nura image has it
- whether the USB gadget modules have to go into the small image's ramdisk

## Sources

Debian archive: package indexes and file lists of trixie, trixie-backports and testing, and the contents of
`qcom-phone-utils` 0.4.2 and 0.4.5, `droid-juicer` 0.4.3 and `firmware-atheros` 20250410; Mobian's staging index;
`sm7150-mainline` pmaports, `firmware-xiaomi-surya`, `firmware-qcom-sm7150-ath10k`; `linux-msm/hexagonrpc` issue 19 and
pull request 27; `linux-msm/tqftpserv` releases; kernel.org's release list; `pulpoff/linux-surya` and `pulpoff/vibeos`;
`android-a5y7lte/ios-surya` (starting from memory). In the base: `modem-online-tqftpserv`, `2026-11-17-sns-reg-version-served`,
`2026-11-18-resume-stall-how-it-stands`, `base-distro-device-layer`, `debian-as-walleye-base-measured`.
