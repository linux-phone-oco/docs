# Surya beside walleye, 2026-12-22

How far apart the two phones are, what surya needs to be organized the way walleye is, and what can come
next. The finding in short is the research row `surya-beside-walleye`. Written from the records, runs and
code on main; no phone was touched. "surya" is the POCO X3 NFC (xiaomi-surya), "walleye" the Pixel 2
(google-walleye).

In one line: **surya has more working parts, walleye has the better-kept system.** On surya sound, calls, SMS,
data and Wi-Fi have worked, on a Nura image with the Sxmo shell. On walleye the screen and touch work and storage reads,
on a bare Alpine that osfact makes from our own declarations; no radio and no sound works there yet.

## The parts

How to read it: *works* and *partly* name what was measured; *not* is measured or known to be missing;
*not known yet* means nobody measured it. Surya's evidence is one health-suite run, `20261119-174310`
(kernel `7.1.0-sm7150-calls+`, Sxmo running), unless another is named: 33 days old, not repeated since.
Walleye's runs are its keeper's numbered runs, recorded in google-walleye-lab.

| Part | surya | resting on | walleye | resting on |
|---|---|---|---|---|
| Boots mainline | works | 20261119-174310 | works | runs 21, 28, 29; composed base proven/4 on v7.3 |
| Root on its own storage | partly: a loop image inside userdata | 20261119-174310 | partly: from slot system_a, read only under a memory overlay | run 38 (2026-12-13) |
| Storage | works | 20261119-174310 (root) | partly: 1344 MiB read, sustained; writes not tried on this base | run 35 |
| Display | works | 20261119-174310 | works: seen by the author | runs 21, 28, 29 |
| Touch | works | 20261119-174310 | works | runs 21, 31, 33 |
| Readable console | not known yet | - | works | run 29 |
| Speakers | works | 20261119-174310; by ear 2026-11-09 | not: amplifier patches in work | `parts`, google-walleye-lab |
| Microphones | works, both | 20261119-174310 | not known yet | `parts` |
| Earpiece | works | 20261119-174310 | not known yet | `parts` |
| Headphones | partly: the jack detector only | 20261119-174310 | not known yet | `parts` |
| Calls | works, both ways | 2026-11-17, 20261117-094741 | not: needs the modem | run 41 |
| SMS | works, both ways | 20261117-094741 | not: needs the modem | run 41 |
| Mobile data | works | 20261117-124832 | not: needs the modem | run 41 |
| Modem itself | works; SIM out since 2026-11-17 | 20261117-124915 | not: comes up, then crashes about 16 s later | run 41 (2026-12-20), row `modem-whole-logs-run` |
| Wi-Fi | works | 20261119-174310 | not known yet: needs the modem first | `parts` |
| Bluetooth | partly: hears devices, never paired | 20261119-174310 | not known yet | `parts` |
| NFC | partly: controller present, no tag read | 20261119-174310 | partly: polls, no tag read | run 18 (2026-12-01) |
| Motion, light, proximity | works | 20261119-174310 | not known yet: the sensor hub is prepared only | `parts` |
| Vibration | partly: driver present, not felt | 20261119-174310 | partly: driver bound, not felt | `parts` 2026-11-19 |
| Battery gauge, charger | works | 20261119-174310 | partly: the gauge was read; the charger seen once, in one cable state | step `charger-online`, 2026-11-18 |
| Buttons, clock alarm | partly: present; no press and no alarm start proven | 20261119-174310 | not known yet | - |
| Deep sleep | not: the chip never reaches its deep states, some resumes hang | surya-lab `deep-sleep` rows | not known yet | - |
| Cameras | not here (others have them, below) | 20261119-174310, `image-sensor` fails | not: no driver for its camera block | `walleye-camera-way` |
| GPS | not known yet here (others have it, below) | no test exists: `gps-measurable` | not known yet: needs the modem | - |
| Fingerprint | not | 20261119-174310 fails | not known yet: no mainline driver | `parts` 2026-11-19 |
| Way back after a bad boot | partly: worked, but one reboot froze and one trial hung | `surya-unreachable-after-calls4-try` | works: falls back to Android by itself | run 39 |

Two readings to be careful with. "Vibration works" in surya's own table rests on a driver being present:
pulpoff reports that the same driver never moved the motor on this chip until fixed. And the walleye run 38
suite has 40 checks: 19 pass, 11 skip, 10 fail; none of the failures is a part already called proven.

## The organization

| | walleye | surya |
|---|---|---|
| System | plain Alpine 3.24, made by osfact from a declaration | a Nura v26.06 Sxmo image, changed in place |
| Shell | none | Sxmo; Phosh and Plasma images beside it |
| Its parts | `parts/` in the lab, joined with lab-tools' shared `parts/` | none declared; packages and files listed for provisioning |
| Which parts are proven together | `[[composition]]` in `device.toml`, each with its run | none |
| Kernel | `kernel/topics.toml`, one topic branch per change, `int/walleye/proven/v7.3/N` tags | nine commits in a line, no list (`29d92793b`) |
| Kernel line | v7.3 | 7.1.0, cut from sm7150-mainline's branch named v7.2; ended. No 7.3 branch exists there yet |
| Images | `[images.NAME]` with hashes | the only copy of the stock image is one folder on the lab machine |
| Boot | Android boot image; osfact writes it | U-Boot (itself such an image, with the same header values), then an EFI partition inside a disk image |
| Health suite | the shared suite as a part, run in the root | the same suite plus 14 checks of its own, run under Sxmo |

What was tried on the lab machine, changing nothing: `osfact compose` accepts surya's `device.toml` as it is with
the shared parts health/suite, health/awake and qcom/modem-userland, for Alpine and for Debian. `osfact check`
stops at a missing `arch`. With that added, `osfact pack --dry-run` stops at a missing `[boot]` table, and the
one boot format osfact has is Android's (`osfact/src/boot.rs`, 0.43.0; the walleye pin is 0.46.0, not tried).
So the declaration is close. This page first called an EFI disk-image format the missing tool piece; surya can start from
an Android boot image instead, so it is only a fallback ([surya-on-debian.md](surya-on-debian.md)).

## Surya's steps

They are in [surya-on-debian.md](surya-on-debian.md), written later the same day: Debian first, and a clean
replacement. The eleven steps that stood here put the new system beside the old one and picked Alpine; the author
turned down the first, and the comparison turned the second. They are in this file's history.

## What can come next

The largest finding: **others already report cameras and GPS working on surya.** Our records knew pulpoff's tree
only for calls and microphones. None of this has been measured by us.

| | Known outside | Missing here | Better on |
|---|---|---|---|
| Cameras | pulpoff/linux-surya (7.2.15, pushed 2026-12-20) reports all five sensors streaming: IMX682 main, S5K3T2 front, Hi-1337 wide, Hi-259 macro, OV02B1B depth. The key was one clock every CSIPHY needs (sm7150-mainline PR #71, open). woodyst/surya-pmos reports main and front with autofocus | the sensor drivers, the wl2866d regulator, C-PHY support; a health check that takes a frame; image tuning (also missing there) | **surya**. Walleye has no driver for its camera block at all |
| GPS | pulpoff: the modem starts with its position engine locked; one `qmicli --loc-set-engine-lock=none` per boot, no kernel work. woodyst unlocks it for good in the modem's memory | a component and a test (`gps-measurable`); one try under open sky | **surya**. Walleye's modem does not stay up |
| Fingerprint | pulpoff: Goodix reader through the secure world | everything; how clean the way is, is not known yet | surya |
| Deep sleep | pulpoff: stop both sensor helpers before sleeping, and turn off one serial wakeup | our own open rows already chase these two | surya |
| Vibration | pulpoff: a driver fix for the AW8624 | a person to feel it | surya |
| Reboot hang | sm7150-mainline PR #66 (open) fixes a hang at shutdown; whether ours is the same is a guess to test | one trial of the patch | surya |

Order proposed: **GPS first** (no kernel work, one attended try), **then the main and front cameras**. The work
is reading, checking authorship and license, carrying each change as a topic, and measuring it by our own check,
not first discovery. Neither repository states a license GitHub recognises; kernel files carry their own headers,
which have to be read file by file before anything is carried. Walleye's next is its modem, since Wi-Fi, calls,
data and GPS all wait on it.

## Signs seen on the way

- Every part of both phones reads "unknown" in this base's `support_status`: decision
  `2026-11-17-parts-staleness-and-unknown` turns a claim older than 30 days to unknown, and surya's lane is paused.
  Right for a phone in use; for a paused one it hides what was measured.
- Surya's own table still says the sensors are broken, though run 20261119-174310 passes them.
- Walleye's parts table predates its December runs of touch, storage and display; its steps table has them.

## Sources

pulpoff/linux-surya, woodyst/surya-pmos, RedLicorice/linux-surya, sm7150-mainline/linux (PR #66, #71, issue #54),
all read 2026-12-22; ids in the research row.
