<!-- Generated from data/ by tad. Do not edit by hand. -->

# Backlog

<a id="kernel-fork-repo"></a>
### Fork sm7150-mainline/linux into linux-phone-oco and wire it into the lab's build and boot route (devlab)

Project
: linux-phone-oco/docs

Status
: done

Note
:  Done, found 2026-12-23 in orchestration's pass over unranked items: Done in fact: grenudi/linux is the fork of sm7150-mainline/linux (upstreams-lane note) and kernels are assembled from its topics (rhizoid assemble, walleye proven/N tags).

Opened
: 2026-11-04

About
: surya-boots


<a id="custom-matrix-render"></a>
### A custom render.py that draws support_status as a real device x component matrix, not one page-section per row

Project
: linux-phone-oco/docs

Status
: open

Note
: The generic engine renders it as plain rows for now (it has no reason to detect this shape specially); a matrix is much easier to scan at a glance once there is more than one device.

Opened
: 2026-11-04

Rank
: 30


<a id="adsp-sensor-crash-loop"></a>
### The ADSP crashes every 13-25 s, restarting audio each time

Project
: linux-phone-oco/docs

Status
: done

Note
: Cause found 2026-11-09 by tracing every request the ADSP makes (a verbose hexagonrpcd build on the phone): the sensors service (hexagonrpcd -s) attaches the ADSP sensor process, whose registry init re-reads the sensor configs and needs to write (temp.json); hexagonrpcd refuses all writes, the firmware asserts (SNS_REG_INIT) and the whole ADSP restarts, taking audio with it. No registry state fixes it (packaged, or the phone own from persist, readable, with the version marker - which hexagonrpcd also never serves: a real gap, patch drafted). Fix in place on the phone: hexagonrpcd-adsp-sensorspd masked. Result: 0 ADSP crashes across three boots and many minutes, the POCO X3 sound card up at about 12 s, playback without crashes. Trade-off: no ADSP sensors, which did not work anyway. Next: propose upstream (do not start sensorspd on surya until registry writes are supported; serve sns_reg_version in hexagonrpcd); see sensors-registry-writes. Settled 2026-11-11: fixed by masking the audio processor's helper services (hexagonrpcd rootpd, sensorspd).

Opened
: 2026-11-09

About
: sensors


<a id="wcd937x-dt-aoncc"></a>
### WCD937x device tree: drop aoncc, clock the VA macro from q6afecc

Project
: linux-phone-oco/docs

Status
: done

Note
: The boot hang (RCU stalls) with the WCD937x patch is the aoncc clock controller at 0x03380000, an SM8250 address with nothing near it in the SM7150 tree: with only aoncc disabled the phone boots (2026-11-09). Without aoncc the VA macro has no mclk, so the macros, SoundWire and the sound card stay deferred. Fix as SM8250 does: no aoncc, VA macro mclk from q6afecc. Audit tools and results in linux-phone-oco/surya-lab and on linux-phone-oco/linux#1. Settled 2026-11-11: in linux-phone-oco/linux pull request #1; the codec comes up.

Opened
: 2026-11-09

About
: audio-mic


<a id="audio-cold-boot-race"></a>
### One cold boot came up without audio services

Project
: linux-phone-oco/docs

Status
: done

Note
: With the sensors service off, one boot (2026-11-09) never announced the ADSP audio services, so no sound card until the ADSP was restarted by hand. Not reproduced in two further valid cold boots (audio services about 0.1-0.2 s after the ADSP, card present). Watch for it; if it recurs, check whether the in-kernel pd-mapper was loaded before the ADSP booted.

2026-11-17: no longer rare - 3 of 8 boots that night (stock and test kernels alike) came up with the ADSP running but no audio services, so no sound card; restarting remoteproc0 (stop, start) brought the card back each time. The speaker's support is only as good as this; a fix, or at least a recovery at boot, is next after the microphone - or before it if it keeps recurring.

2026-11-17, read from the phone's journal (bring-up): in a bad boot the ADSP comes up but the APR audio services (aprsvc:service:4:3/4/7/8) are never added; in a good boot they appear 0.2 s after 'remote processor adsp is now up'. In the bad boot they appeared only right after the manual ADSP restart. So the protection-domain up notification (PDR, through the in-kernel PD mapper) never arrived. qcom_pd_mapper is a module nothing depends on (lsmod: used by 0), so it can load after the ADSP has booted. Next: load qcom_pd_mapper before the remoteprocs (modules-load.d through the device manifest, or the initramfs), count bad boots over twenty reboots before and after; then the kernel fix (pas depending on the PD mapper) for upstream.

2026-11-17 trial (bring-up): with /etc/modprobe.d/devlab-pd-mapper.conf on the phone (softdep qcom_q6v5_pas pre: qcom_pd_mapper) 13 of 13 boots came up with the sound card, against 8 failing of 42 health runs before. Other distributions do the same (omarchy puts qcom_pd_mapper in the initramfs for Snapdragon laptops). Next: twenty more boots, then carry the file in device.toml's flash overlays with its reason, and the kernel-side fix (the remoteproc driver depending on the PD mapper) for upstream.

Done 2026-11-17 (bring-up): 21 of 21 boots with the sound card since the PD mapper loads before the remoteproc driver; surya's device.toml now carries lab/devlab-pd-mapper.conf to /etc/modprobe.d in every flash. The kernel-side form for upstream is backlog upstream-pd-mapper-order.

Opened
: 2026-11-09

About
: surya-sound


<a id="upstream-tas2562-slot-length"></a>
### Upstream: tas2562 sets the I2S slot length from the sample width

Project
: linux-phone-oco/docs

Status
: open

Note
: Purpose: the tas2562 slot-length fix proven on surya reaches upstream, so every phone with this amplifier gets it without our fork. | Kernel patch on linux-phone-oco/linux branch fix/tas2562-i2s-slot-length (one commit, compiles for arm64, verified on surya as a module built from the exact v7.1_rc3 source). Send to sm7150-mainline and to ALSA upstream (alsa-devel, the TAS2562 maintainers), signed off by the user. Branch fix/tas2562-i2s-slot-length pushed to linux-phone-oco/linux 2026-11-10 (it had stayed local); patch 0001 in the upstream queue.

Opened
: 2026-11-09

Rank
: 20

About
: audio-speaker


<a id="upstream-ucm-surya-stereo"></a>
### Upstream: stereo speaker UCM profile for surya

Project
: linux-phone-oco/docs

Status
: open

Note
: Purpose: surya's stereo speakers work from alsa-ucm-conf itself, so any distribution on surya gets both speakers without our copy. | surya-lab ucm/Xiaomi/surya/HiFi.conf: two channels, top amplifier (0x4d) left, bottom (0x4c) right. For alsa-ucm-conf (Xiaomi/surya), once the kernel fix is accepted or at least posted.

Opened
: 2026-11-09

Rank
: 30

About
: audio-speaker


<a id="microphone"></a>
### Microphone: check, and make it work

Project
: linux-phone-oco/docs

Status
: done

Note
: 











Taken up 2026-11-17 by the bring-up session, as the weakest link the data shows: audio-mic and audio-earpiece are both broken and two milestones rest on them (surya-sound, and the calls of surya-phone and lp-calls-and-messages), while the other broken parts (cameras, fingerprint, sensors) rest only on every-part and the modem waits for a SIM card. Where it stands (surya-audio/wcd-boots, 2026-11-11): with the LPI pin-mux fix (pins 19 and 23: swr_tx_data and swr_rx_data at their right function index) the WCD9375 enumerates on both SoundWire buses, binds, and the card POCO X3 is made with the codec's controls. Capture then fails at prepare: the TX SoundWire master (62ed0000) reads nothing back from the codec (swrm_wait_for_rd_fifo_avail read underflow, reading DPN_PortCtrl of port 1, addr 0x102), so Program transport params fails with -5 - also with the bus and codec held awake. Next: a health check that records from the main microphone and fails until it hears a signal (test first), then the read-back on the TX bus: compare the TX data pins and the controller's read settings with the vendor kernel and sibling SoCs (sm6150, sm7125).

2026-11-17, night (bring-up): the check mic-records runs after every boot (a known gap until it passes). In one-off test kernels the cause narrowed: about a millisecond after the sound card registers, the WCD9375 drops off both SoundWire buses at once and is never enumerated again, so the capture's port setup gets no answer. Ruled out: the clock-stop resume path, runtime suspend, headset detection, and any traced register write, supply or GPIO in that window. Lead: our device tree's active reset pin state drives the active-low reset low, where the vendor's drives it high. Next: a try with the reset's active state output-high, logging the bus-level SoundWire writes at card registration. Full record: surya-lab research/microphone.md.

2026-11-17, later (bring-up): the drop is explained and fixed - ASoC puts idle components into their sleep pin state, and the codec's sleep state held its reset low (traced to snd_soc_bind_card). Fixed on linux-phone-oco/linux PR #4 (with the SoundWire pin-mux fix as PR #3), both queued in upstream-queue for sm7150-mainline, waiting for the author to send. With it the codec stays attached and capture prepares, but delivers exact zeros. The built-in microphones are digital mics (TX DMIC1-3); this DSP rejects the VA capture port, so they go through the TX macro. Next: why the TX decimators deliver zeros (register sequence against the vendor's tx-macro), then the DMIC route. Tests use no sound louder than the author allows (lab-tools test-sound-level-setting).

2026-11-17, ~04:40 UTC (bring-up): THE MICROPHONE WORKS, on a test kernel built from branches (linux-phone-oco/linux test/surya-mic). The last fault: the capture link used the TX SoundWire controller's playback DAI (swr2 0); capture through DAI 1 (PR #6, found in pulpoff/linux-surya, a mainline surya tree on Mobian whose device tree also confirmed tonight's other fixes). surya's microphones are analog (ADC1 bottom, ADC2 top). Proof decided by the phone: surya's check mic-hears-speaker plays a 1 kHz tone at -6 dBFS and 20% volume (the author heard it: 'nice and soft') and finds it 57 dB above the noise - pass. All four fixes queued in upstream-queue for sm7150-mainline, waiting for the author. Next: the proven kernel as the phone's default (lab-tools kernel-promote, asked of the conveyor) so audio-mic leaves the known gaps and the face keeps works; then the top mic (ADC2), the headset mic, a UCM capture profile, and the earpiece through the WCD EAR PA.

Correction (2026-11-17, bring-up): where this item and research/microphone.md (steps 10, 11, 14) speak of surya's built-in microphones as digital mics, that reading came from the vendor's QRD reference board and is wrong for surya: its microphones are analog, WCD9375 ADC1 (bottom) and ADC2 via INP3 (top), both proven by mic-hears-speaker. The DMIC path is dropped (research decision 2026-11-17-microphones-analog-wcd-path). The kept kernel records with both on every boot; audio-mic left surya's known gaps. Queue from the research, in order: mic-ucm-capture, mic-held, mic-upstream, mic-dmic-dropped.

Done 2026-11-17: both microphones work on the kept kernel, proven every boot by mic-hears-speaker and mic-top-hears-speaker; audio-mic works on the face. Upstream patches queued (upstream-queue linux/sm7150-wcd).

Opened
: 2026-11-09

Needs
: phone

Proof
: mic-hears-speaker

About
: audio-mic


<a id="org-board"></a>
### A board for linux-phone-oco

Project
: linux-phone-oco/docs

Status
: done

Note
: Purpose: the author and every agent see at a glance what each linux-phone-oco place is doing, waits on and does next, without asking a session. Much of it is now read off the work (tad q next, tad q ready, docs' composed pages and the face graph); what a board would add beyond those is not known yet. | The user's idea: a shared board for the org, like the one the retired lab-agent kept. Later. | Closed 2026-12-24 into grenudi/one-overview (the Top's word): the overview now shows most of his idea of 2026-11-09 - every project and tool, what it is for, where it lives, what it uses. What it lacks - what each place is doing now, waits on and does next (read off each base's tad q next and how-it-stands rows) - is sent to one-overview's owner through the Top; this row ends here.

Opened
: 2026-11-09

Rank
: 40


<a id="plasma-silent"></a>
### Plasma Mobile: speakers silent, the chain playing

Project
: linux-phone-oco/docs

Status
: done

Note
: Plasma Mobile (fresh Nura image, sound fixes applied on the phone): speakers were silent with the whole chain playing. Two causes, both confirmed: (1) the image restores a saved mixer state with both amplifiers' digital volume at 0 = -110 dB; (2) a tas2562 driver bug: setting the Digital Volume Control changes only the driver's cache, the chips (page 2, 0x0c-0x0f) stay at -110 dB. Writing 0x40000000 straight into both chips with i2cset made sound work: the user heard YouTube in Firefox, 2026-11-10. Not persistent: after a power-off the restore and the driver bug bring the silence back. Needed: the driver fix (upstream-tas2562-volume), and until then a boot-time step that writes the volume into the chips. Root cause found and fixed 2026-11-10: the tas2562 driver's maximum volume (0 dB) read past the end of its lookup table, which muted the amps; with two more faults (the latch byte written first, resume skipping bytes). Fixed module installed and proven on the phone by I2C reads; every flash bakes it in. Listen on Plasma when it is next run.

Opened
: 2026-11-10

About
: audio-speaker


<a id="upstream-tas2562-volume"></a>
### Upstream: tas2562 digital volume writes do not reach the chips

Project
: linux-phone-oco/docs

Status
: open

Note
: Purpose: the tas2562 volume fix reaches upstream, so volume writes reach the chips on every phone with this driver, not only on our fork. | See plasma-silent. Reproduce: set the Digital Volume Control, read page 2 registers 0x0c-0x0f live with i2cget. Then a driver fix (write through, or restore on power-up) and a report. Fixed 2026-11-10 (three faults: write order, a short and corrupt table, the defaults table): linux-phone-oco/linux PR #2, branch fix/tas2562-volume; patch 0002 in ~/Projects/linux-phone-oco/upstream-queue/linux on the lab machine - to send with the slot-length patch when the user decides.

Opened
: 2026-11-10

Rank
: 20

About
: audio-speaker


<a id="upstream-sxmo-profile"></a>
### Upstream: the Sxmo device profile for surya

Project
: linux-phone-oco/docs

Status
: done

Note
: Written and in use (2026-11-10): both panel variants, values from a running Sxmo, shellcheck clean; Sxmo loads it (SXMO_DEVICE_NAME=xiaomi,surya-huaxing, scale 3). Kept on linux-phone-oco/sxmo-utils, branch deviceprofile/xiaomi-surya; the patch waits in ~/Projects/linux-phone-oco/upstream-queue/sxmo-utils on the lab machine. sxmo-utils takes patches by mailing list (sourcehut) - to send signed off by the user, when the user decides. Until then surya-lab provisioning installs it.

Sent 2026-11-17 04:25 UTC by the author, signed off by him, with git send-email (plain text; the first try through the Gmail connector was refused by lists.sr.ht for its HTML part): '[PATCH sxmo-utils] deviceprofiles: add xiaomi,surya (POCO X3 NFC)', rebased on upstream master eb237fe, in the list archive lists.sr.ht/~mil/sxmo-devel. Review comments are watched there; replies in his name need his word.

Opened
: 2026-11-10

About
: sx-upstream


<a id="adsp-suspend-crash"></a>
### The audio DSP crashes right after resume from suspend

Project
: linux-phone-oco/docs

Status
: done

Note
: Trigger found 2026-11-10, one change at a time: with hexagonrpcd's RootPD helper (a FastRPC client) attached, the audio DSP dies on every suspend attempt - 24 of 24 (fatal error EX:kernel:0x0:IST46:0x132:PC=0xf0049be4, about 30 ms after the attempt; the attempts abort at once because the USB link cannot go idle). Without the helper: 0 of 8, and on a clean boot with it masked 0 of 9, all checks passing; sound does not need it. Not a first-boot effect, not the sensor proxy, no stream open. The earlier "rare" crash (2 of 28, both early in a boot) was the same one: there the helper died with the first crashes and stayed down. Fixed in the lab: hexagonrpcd-adsp-rootpd masked in the device manifest, baked in at every flash. Still open, for upstream: why an attached FastRPC client makes the DSP assert across a suspend attempt (the kernel's fastrpc and remoteproc suspend handling, or hexagonrpcd), and why the helper restarts after each crash on a fresh system. Settled 2026-11-11: fixed with the same masks and the awake service.

Opened
: 2026-11-10

About
: deep-sleep


<a id="device-template"></a>
### A device template: the conveyor any phone's support is built on

Project
: linux-phone-oco/docs

Status
: done

Note
: Asked for 2026-11-10: the conveyor as a repo of its own, so anyone can bring support to another phone with the same conveyors, CI, tests, tad page and automatic integration into the grand picture; surya is the first instance, not the mould.

Design. (1) linux-phone-oco/device-template, a GitHub template repository: Use this template makes <vendor>-<codename>-lab. (2) device.toml, one manifest per device - codename, SoC, compatible strings, panel variants, image sources, how to reach the phone - read by every script; no script edited per device. (3) Generic machinery, generalized from surya-lab: the phone library (USB or Wi-Fi, commands on stdin), flashing with built-in fixes, provisioning (packages, Wi-Fi from private files), switching shells, device-tree audits, an upstream queue with send commands generated by get_maintainer.pl. (4) Tests as small independent checks, one file each declaring its component and what it needs, so a device runs the checks that apply; results as JSON lines with a versioned schema. (5) Device-independent analysis in linux-phone-oco/lab-tools (Rust): tone (speaker tests microphone) first. (6) Onboarding conveyor: a lab-tools command reads a running phone (compatible, inputs, outputs, sound devices) and fills device.toml - and from the same facts generates the Sxmo device profile. (7) Each device repo publishes its own tad data (support status, test runs, wiki claims) with CI that validates it and renders its page. (8) Integration: a feed in linux-phone-oco/docs discovers device repos by a GitHub topic and pulls their published tables, so a new device appears in the devices table and the support grid (tad draws device x component as a matrix) with no hand edits. (9) Conventions in AGENTS.md: explicit intent for state changes, lists as arguments, secrets outside repos, fingerprints before trusting images. (10) Proof: surya-lab re-based onto the template as its first instance - still 18 of 18 through it. Landscape read 2026-11-10 (see the landscape table): build on what exists - device.toml derives from postmarketOS deviceinfo; tests take the shape of pmOS's initramfs CI tests and use bootrr for driver probes; the lab aims to be a CI-tron-compatible setup and surya a device under test in pmOS's hardware farm; flashing leans on pmbootstrap. 

2026-11-17: made - linux-phone-oco/device-template (a GitHub template): a lab is device.toml, tests/health, tests/results and its records; every tool is devlab's. Proven on surya the same day: the phone checks its own health after every boot (devlab-health, a static Rust runner, generic checks in postmarketOS's test shape, [health] in the manifest, known gaps measured but not ill health), every change devlab makes ends with that report, devlab gather now files the runs here (9 runs filed, a week of filing by hand caught up), devlab mcp is the door for agents. Open: surya-lab re-based onto it, a second phone through it, device.toml read off a running phone, the Alpine package through the package conveyor. Done, found 2026-12-23 in orchestration's pass over unranked items: Done in fact: linux-phone-oco/device-template exists and is followed (template-follows-docs done; device-template #26 pins docs; surya and walleye follow it).

Opened
: 2026-11-10

About
: dt-any-phone


<a id="rust-toolset"></a>
### The device toolset in Rust, for any phone

Project
: linux-phone-oco/docs

Status
: done

Note
: Asked for 2026-11-10: tooling must not be tied to surya - surya is the test subject; the work is a conveyor for any phone, built as one Rust toolset (rust-script for small scripts) as we go, informed by existing projects (postmarketOS tooling first). Plan: one CLI in linux-phone-oco/lab-tools reading the device manifest (device.toml): phone (find over USB or Wi-Fi, run commands with no quoting layer), kernel install/try/log/remove (the safe test-kernel boot proven on surya 2026-11-10: one try by boot counting, a stalled initramfs saves its log and reboots into stock), provision, test (the checks, results as versioned JSON lines), tone. Port surya-lab's shell tools one at a time behind tests; surya-lab shrinks to data and a manifest - the first step of device-template. Read first, as reference and to reuse conventions: pmbootstrap (flasher, initfs, sideload, ci), postmarketos-mkinitfs hooks, pmaports CI and testing. 

2026-11-17: devlab grew suite (put, run, latest), gather, mcp; every reboot, kernel try and provision ends with the phone's health. tests/to-docs.sh (filing through tad's Python) is replaced by devlab gather. Done, found 2026-12-23 in orchestration's pass over unranked items: Done in fact: the lpoco family in lab-tools (dispatcher, lab, bringup, health, osfact, attended) reads device.toml; further shaping is our-tools-refactor-to-the-canon.

Opened
: 2026-11-10


<a id="check-crash-on-resume"></a>
### The check counts crashes on resume wrongly

Project
: linux-phone-oco/docs

Status
: done

Note
: The check's pattern used \| in sed, which the phone's BusyBox sed does not have: it matched nothing and always counted 0. Rewritten in awk alone - a crash between "suspend entry" and two seconds after "suspend exit" - and checked against a boot that had 24.

Opened
: 2026-11-10

About
: deep-sleep


<a id="usb-flapping-on-suspend"></a>
### The phone kept reconnecting on the host's USB

Project
: linux-phone-oco/docs

Status
: done

Note
: On USB a suspend cannot complete (the link cannot go idle): each attempt aborts at once, and a shell that suspends when idle retried every 12 seconds, each time dropping the link - 26 USB disconnects in 5 minutes on the lab machine. Fixed independently of any shell: a service holds a kernel wake lock while the port is connected to a host (devlab-usb-awake, baked in by the device manifest), with a check.

Opened
: 2026-11-10

About
: deep-sleep


<a id="tty-first-shell"></a>
### The author's TTY-first shell

Project
: linux-phone-oco/docs

Status
: dropped

Note
: His own shell for Linux, mobile first and at home on a desktop: built from nothing, on the best existing parts or their reimplementation in Rust. It starts as the raw console the lab's agent uses for the shell-free base, and grows from there. Not started; recorded so it is not forgotten. Dropped from the queue 2026-12-23 on the Top's word: it lives under the author's crius direction (the shell as a Rust program, typed live data between programs), to be taken up there.

Opened
: 2026-11-10


<a id="support-from-results"></a>
### Support status read off the suite's results

Project
: linux-phone-oco/docs

Status
: done

Note
: derive/support-status.sql: broken on a failing latest run, works on a passing test that proves the part works, otherwise judged; tried beside the hand-written status - naive reading disagreed on 8 of 19, the rule with proofs agrees on all 19. devlab runs every derive/*.sql after filing, so a regression turns its part broken on the face by itself. Next: the witnessed tests (heard, seen) filed the same way, so works can be proven for more parts than wifi.

Opened
: 2026-11-17

About
: surya-tested


<a id="gaps-on-the-face"></a>
### Known gaps shown as gaps on the face, not as failures

Project
: linux-phone-oco/docs

Status
: done

Note
: The phone's own verdict leaves out the known gaps (surya: fingerprint, sensors, both cameras - healthy, 4 in known gaps), but test_runs counts them as failed, so every bar on the Tests page carries red. A run's row should say its gaps apart (a gaps count, read from the report's verdict or the manifest's [health] gaps), and the face draw them in their own colour.  Done 2026-11-17 (orchestration): test_runs has a gaps column - failures in the manifest [health] gaps, counted apart from failed as the phone verdict counts them (devlab gather files it so; the runs filed before were counted again with surya gaps); the engine draws them in their own colour on the Tests page (ocoeco-engine #60), and a run with only gap failures is a run that works.

Opened
: 2026-11-17

About
: surya-tested


<a id="android-reference"></a>
### What Android does on the same phone, measured once and kept

Project
: linux-phone-oco/docs

Status
: open

Note
: The project's goal is phones as good as Android; the face says it from tests that prove parts present or working, but nothing measures 'as good'. ArtCraft keeps reference corpora an oracle compares against (photocraft-corpus: Photoshop's own renders). For a phone: on stock Android (MIUI) on a surya - a second one, or this one by the author's choice - measure what the suite can also measure on Linux: sleep current over an hour screen-off, wake-up latency for a call, speaker and microphone levels, sensor readings, Wi-Fi throughput, boot time. Kept as reference data beside the results; the face then draws each part against its Android figure. Needs the author: which phone runs Android for it.

Opened
: 2026-11-17

Rank
: 40


<a id="a-second-phone"></a>
### A second phone in the lab

Project
: linux-phone-oco/docs

Status
: done

Note
: One phone serialises everything that changes it: four sessions now share surya, and devlab holds the phone so that changes queue. A second phone doubles what can be tried at once and proves the device template (device-template dt-second-phone). Best: another SM7150 phone (a second surya, or a sibling such as the Redmi Note 9 Pro / Poco M2 Pro on sm7125) so the bring-up work carries over; it could also carry the Android reference (android-reference). Needs the author: the purchase and its place on the lab's USB. 

2026-11-17: the author - not now. The one phone stays shared, changes queued by devlab's hold; not to be asked again until the author raises it. Done, found 2026-12-23 in orchestration's pass over unranked items: Done in fact: walleye (Pixel 2) is the lab's second phone with its own lane and base (google-walleye-lab).

Opened
: 2026-11-17

About
: dt-any-phone


<a id="sleep-measured-once"></a>
### Deep sleep measured once: the SoC's own counters across one suspend

Project
: linux-phone-oco/docs

Status
: done

Note
: Done 2026-11-17 by surya-keeper: one cycle by hand, soc-sleeps = fail (cxsd 0, aosd 0, adsp never asleep, cluster S2 never entered). Research 2026-11-17-surya-first-s2idle-cycle. The phone woke after 2.4 s, not 60: sleep-wake-source is next. Still wanted from lab-tools: the cycle as a devlab verb (health-suspend-cycle).

Opened
: 2026-11-17

Needs
: phone

Proof
: soc-sleeps

Rank
: 1

About
: deep-sleep


<a id="devlab-mcp"></a>
### devlab mcp: the phone for any agent

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: devlab mcp (rmcp 3.10, stdio): run, put, get, health_report, health_run, kernel_install, kernel_try, kernel_status, reboot - each the function the command line calls; nothing but the protocol on standard output (what the functions said is returned, their talk goes to standard error). Proven 2026-11-17 against surya by a raw MCP exchange: initialize, the 9 tools listed, health_report with the phone's own verdict, kernel_status, run as root.

Opened
: 2026-11-17

About
: dl-reaches


<a id="flash"></a>
### Flashing

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: devlab flash did its first real flash (2026-11-10): the pristine stock image, the manifest's fixes baked in, the device tree fingerprinted (a43d069d0a49adcd), the phone back with all 20 checks passing.

Opened
: 2026-11-10

About
: dl-safe


<a id="gaps-counted-apart"></a>
### A known gap counted apart from a failure, when a run is filed

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: devlab gather files each run test_runs row with gaps: failures in the manifest [health] gaps, counted apart from failed, as the phone own verdict counts them (docs gaps-on-the-face). Columns are named in the insert, so the table order may change without a filing breaking. Proven 2026-11-17 by filing run 20261117-013421 again into a copy of docs: 25 pass, 4 failed, 5 in gaps, 1 skipped - as the backfill counted it.

Opened
: 2026-11-17

About
: surya-tested


<a id="gather-once-quiet"></a>
### Gathered once the phone is quiet, landed again if main moved

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: Measured 2026-11-17 (conveyor session): in about 2 h the watch gathered 5 times and 2 landings failed, other sessions having landed in docs and surya-lab meanwhile; each boot cost two PRs, two CI rounds and a Pages build. Now the board hears the verdict at once, but gathering waits until the phone has gone 15 minutes without a new boot (a run of kernel tries is one landing per place), and a landing that does not go through closes its own PR and branch and is tried again from main as it then is, 3 times in all; what is still unfiled is filed in the next quiet period.

Opened
: 2026-11-17

About
: dl-reaches


<a id="guard-stop-unlanded"></a>
### A turn does not end with unlanded changes

Project
: linux-phone-oco/lab-tools

Status
: open

Note
: Purpose: no session ends a turn leaving changes unlanded, so work never sits forgotten in a worktree. | A Stop hook (devlab guard stop) that refuses to end a turn while a place the session worked in holds changes not landed: the places are read off the transcript (the cwd of its Bash calls and the files it edited), each checked with git status and its branch against origin/main. Waits on: telling what the session worked in from the hook input alone, cheaply.

Opened
: 2026-11-17

Rank
: 30


<a id="guard-the-ways"></a>
### The ways, held for agents: devlab guard

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: Claude Code hooks on the lab call devlab guard: PreToolUse refuses git push to main, python/pip, and ssh/scp/sftp/rsync/sshpass to a phone address devlab has met (each manifest leaves its addresses in the state); SessionStart prints lab-agent guide and the inbox. Proven by replaying each event to the built binary (refused with exit 2 and the reason; a branch push, ls, grep python allowed) and by unit tests of each shape (sudo, env, timeout, xargs, sh -c, $(...), lab-agent root-exec).

Opened
: 2026-11-17


<a id="health"></a>
### Health, after every boot

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: devlab test, health, watch: regressions raise one board task.

Opened
: 2026-11-10

About
: dl-reaches


<a id="health-after-change"></a>
### Every change ends with the health report

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: Every change devlab makes ends with the phone's health: phone reboot and kernel try wait for the report the new boot writes by itself (the test kernel's boot is measured like any other), provision runs the suite at once; the verdict is said, the report brought to the lab's tests/results, and the command fails when the phone is unhealthy. Proven 2026-11-17 by a reboot of surya: back, then healthy (29 pass, 4 in known gaps) and the report brought, 3 minutes in all. kernel try uses the same step and is not yet proven live. A change made by hand through phone sh/root has no step to end: devlab suite run, or the MCP door's health tool.

Opened
: 2026-11-17

About
: dl-safe


<a id="health-apk"></a>
### devlab-health as an Alpine package

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: Done 2026-11-17: surya takes the suite from its Alpine package. devlab suite put now (lab-tools #51) adds lab-tools' signed repository and key to the phone once, installs or upgrades devlab-health, and takes away the files devlab once put by hand; the phone's own checks and health.env stay devlab's; --runner FILE still copies an unreleased runner to try it. Proven on surya: devlab-health-0.1.0-r0 installed from https://linux-phone-oco.github.io/lab-tools/alpine/v3.24/lab-tools, apk owns the runner, every generic check and the units, the timer runs /usr/lib/systemd/system/devlab-health.timer, and the suite ran healthy: 30 pass, 4 in known gaps, 0 fail. Left: the systemd units in a -systemd subpackage, as postmarketOS keeps them (abuild warns).

Opened
: 2026-11-17

About
: dl-upstream


<a id="health-carry-old-checks"></a>
### The checks surya-lab ran from the lab, carried into the suite

Project
: linux-phone-oco/lab-tools

Status
: open

Note
: Purpose: the four checks lost when surya-lab's checks.sh retired measure again, in the one suite every phone runs. | surya-lab tests/automatic/checks.sh retired on 2026-11-17 (its decision 2026-11-17-the-lab-s-own-conveyor-retires); four of its checks are not yet in the phone suite: bt-sees-devices (a 6 s bluetoothctl scan; skip when none answers - generic, 70-bluetooth.sh), modem-ready for modem-calls and modem-sms as well as modem-data (the modem state once a SIM is in - generic, 60-modem.sh), the audio DSP crashes that came with a suspend counted apart (awk between PM: suspend entry and 2 s after exit - generic, 30-processors.sh), and speaker-stereo (the HiFi__Speaker sink is 2ch - surya own, tests/health, bring-up). The retired file is in surya-lab history before that decision.

Opened
: 2026-11-17

Rank
: 12

About
: surya-tested


<a id="health-gather"></a>
### Gathering is one command

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: devlab gather now: the phone's reports into the device lab's tests/results, every unfiled run into docs' test_results and test_runs. Proven 2026-11-17: 5 reports brought from surya, 9 runs filed (5 from 2026-11-10 never filed by hand; one run spoiled by a check of mine that could not write was taken out everywhere). Next: a device lab keeps its runs as its own data once the language gives a test run a shared shape (ocoeco sign a-test-run-has-no-shared-shape).

Opened
: 2026-11-17

About
: dl-reaches


<a id="health-on-phone"></a>
### The phone checks its own health after every boot

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: devlab-health (static Rust runner, health/) and the generic checks: storage, kernel (oops, new warnings, processor crashes, failed units), signal processors, sound cards, Wi-Fi, modem, Bluetooth, display and input, the other parts, then the shell's sound output; a phone's own checks and expectations from its manifest ([health]); known gaps measured but not ill health. Proven on surya 2026-11-17: put by devlab suite put now, the phone ran it by itself 120 s after a reboot and said healthy: 29 pass, 4 in known gaps, 1 not measured, 0 fail.

Opened
: 2026-11-17

About
: dl-reaches


<a id="health-suspend-cycle"></a>
### One controlled suspend and wake in the suite

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: 2026-11-18: built and released in lab-tools v0.4.1 (PR 125): lpoco-health suspend plan|cycle, manifest [health] suspend_guard (way back) + suspend_quiet, soc-sleeps reads the boot's cycle; 10 fixture tests of the verb + 3 of soc-sleeps. The phone cycle on surya (soc-sleeps skip to pass/fail) is surya-lab's queue: set suspend_quiet in surya's device.toml to the serial wakeup file, put the suite with lpoco lab suite put now, run lpoco-health suspend cycle --seconds 15.

Opened
: 2026-11-17

Needs
: build

Device
: xiaomi-surya

Proof
: fixture tests of the verb (plan with no phone, counters parsed before/after, refuses without a declared way back); then one cycle on surya through surya-lab's queue, the report's soc-sleeps turning from skip to pass or fail

Rank
: 1

About
: deep-sleep


<a id="hear"></a>
### The lab's ear

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: devlab hear and devlab health --hear work: a tone on each channel, recorded through the lab's microphone, measured against the silent room; heard checks join the one baseline when listened for. Its first results on surya were withdrawn - the microphone was being worn. It counts when the microphone has been placed by the phone, on notice.

Opened
: 2026-11-10

About
: dl-manual


<a id="hear-asks-first"></a>
### devlab hear asks for the word first

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: devlab hear and devlab health --hear refuse without --placed, and say the procedure: tell the microphone's keeper, wait for their word. The lab's microphone can stay named: nothing plays by accident.

Opened
: 2026-11-10

About
: dl-manual


<a id="hear-fixed-microphone"></a>
### The microphone, placed on notice

Project
: linux-phone-oco/lab-tools

Status
: open

Note
: Purpose: a listening test counts only when the microphone is placed by the phone, so a pass means the sound was really heard. | The microphone can be relied on when it is placed by the phone. Before any listening test the agent notifies its keeper and waits for his word; only then is the test run, with --placed, and counted. The tool refuses otherwise.

Opened
: 2026-11-10

Rank
: 30

About
: dl-manual


<a id="hear-phone-mic"></a>
### The phone's own microphone, heard the same way

Project
: linux-phone-oco/lab-tools

Status
: open

Note
: The lab plays a tone, the phone records it: the instrument for the long-open microphone work. And a second lab microphone, to tell left from right.

Opened
: 2026-11-10

Rank
: 30

About
: audio-mic


<a id="hear-quiet-hours"></a>
### Listening by itself, at decent hours

Project
: linux-phone-oco/lab-tools

Status
: open

Note
: The watcher stays silent: a tone after every start could sound at night. For it to listen unasked the lab needs to say when sound is welcome.

Opened
: 2026-11-10

Rank
: 40

About
: dl-manual


<a id="hear-room-silence"></a>
### A room of exact zero means the microphone did not record

Project
: linux-phone-oco/lab-tools

Status
: open

Note
: Purpose: a microphone that recorded nothing fails the hearing test, instead of tones passing on digital silence. | Right after a reboot the room recorded at -240 dBFS (digital silence) and the tones still passed. devlab hear should refuse in that case.

Opened
: 2026-11-11

Rank
: 30

About
: dl-manual


<a id="kernel"></a>
### Safe test kernels

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: devlab kernel: one try by boot counting, a timeout that falls back to stock.

Opened
: 2026-11-10

About
: dl-safe


<a id="lpi-debugfs-hangs"></a>
### Never read LPASS pins through debugfs while LPASS is idle

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: Found by the bring-up session, 2026-11-17: reading /sys/kernel/debug/gpio and the LPASS LPI pinctrl debugfs on surya while the LPASS clocks were off stalled the bus; the phone hung until a person held power. A guard for agents: devlab phone root (and the MCP door) could refuse or warn on those paths, or the health suite never touch them. Recorded in surya-lab research/microphone.md.  2026-11-17 (orchestration): devlab now refuses, saying why, any command it carries to the phone (phone sh|root, the MCP door) that names a path in the manifest [[hazard]] list; the hand-written ssh it might go around is refused by the lab hooks (devlab guard). Next: surya-lab device.toml names its hazards (bring-up: /sys/kernel/debug/gpio and the LPI pinctrl debugfs under 62b40000), then the item is done.

Done 2026-11-17: devlab refuses any command it carries to the phone (phone sh|root, the MCP door) that names a path in the manifest's [[hazard]] list (orchestration, lab-tools main). surya's device.toml names /sys/kernel/debug/gpio and /sys/kernel/debug/pinctrl/62b40000 with why (bring-up, surya-lab main). Learned since: the hang came from the old 32-pin LPI driver of the WCD test kernels mapping the sensor DSP's pins; the branch driver (pinctrl at 62b52000) reads safely.

Opened
: 2026-11-17

About
: dl-safe


<a id="manual-tests"></a>
### Half-manual tests

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: Sequential tests with an observer - a person now, a rig later. Done, found 2026-12-23 in orchestration's pass over unranked items: Done in fact: lpoco-attended runs sequential steps with an observer (attended sessions on walleye, google-walleye-lab #1034; surya's procedures).

Opened
: 2026-11-10

About
: dl-manual


<a id="phone"></a>
### Reaches the phone

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: devlab phone: USB or Wi-Fi, no quoting layer, boot ids.

Opened
: 2026-11-10

About
: dl-reaches


<a id="pmos-conventions"></a>
### Built on postmarketOS's conventions

Project
: linux-phone-oco/lab-tools

Status
: dropped

Note
: device.toml from deviceinfo; tests in the shape of pmOS's initramfs CI; bootrr. Dropped 2026-12-23: device.toml has its own schema generated from Rust (manifest-one-schema), and surya goes to Debian (decision 2026-12-22-surya-debian-first-a-clean-replacement).

Opened
: 2026-11-10

About
: dl-upstream


<a id="provision"></a>
### Provisioning

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: Packages, files by {compatible}, Wi-Fi; the shared connection undone by a guard. It sets a fresh phone's clock and grows its system to fill its partition first.

Opened
: 2026-11-10

About
: dl-safe


<a id="rig"></a>
### A proper rig

Project
: linux-phone-oco/lab-tools

Status
: open

Note
: Asked for by the author, for the future: a microphone fixed in place, a webcam that sees the screen, servos that press the buttons and touch the glass - so the tests that need a hand, an eye or an ear can run by themselves, for any phone.

Opened
: 2026-11-10

Rank
: 40

About
: dl-manual


<a id="suite-put-runner-default"></a>
### suite put: find the runner by itself

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: Done 2026-11-17 (lab-tools PR 72): devlab suite put now --runner (no file) builds devlab-health with health/build.sh in the lab-tools devlab was built from and copies it with that tree's checks; --runner FILE as before. The lab's devlab is now built from ~/Projects/linux-phone-oco/lab-tools at main, so that tree lasts. Not yet put on the phone by it: the keeper's to do on its next suite put.

Opened
: 2026-11-17

About
: dl-reaches


<a id="test-sound-level-setting"></a>
### Test sounds at a level the manifest sets - quiet by default

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: Asked by the author, 2026-11-17 (~03:00 local): 'please use quieter sound for tests, asap' and 'there should be a setting in the test suite'. The bring-up session had played a full-scale speaker-test sine through surya's speakers at night. devlab hear plays at a hard-coded LEVEL = -12 dBFS with the sink set to 60%. Wanted: one setting in device.toml, e.g. [hear] level_dbfs (default -40) and volume (default 25%), read by devlab hear and written into the phone's /etc/devlab/health.env (TEST_TONE_DBFS, TEST_VOLUME) so any check that plays a sound - the coming microphone-hears-speaker test first - uses it; nothing in the suite plays louder. The analysis already measures SNR, so a quiet tone near the phone's own microphone is enough. 

2026-11-17: done (conveyor, at the author's urgent word through bring-up): [hear] level_dbfs (default -40) and volume (default 25, percent) in device.toml; devlab hear plays at them, never above 0 dBFS or 100%, and restores the phone's volume after; devlab suite put writes TEST_TONE_DBFS and TEST_VOLUME into the phone's health.env, and the suite's lib.sh tells every sound-playing check to use them.

Opened
: 2026-11-17

About
: dl-manual


<a id="try-kernel-read-as-stock"></a>
### kernel try: a try whose release equals the test kernel's is read as stock

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: Done 2026-11-17 (lab-tools PR 71): where LoaderEntrySelected is empty, devlab kernel try reads the booted entry off the running cmdline's initrd=initramfs-NAME, and the release only where neither says; Booted says the phone stays on the try until the next reboot. Installed on the lab (old at ~/.local/bin/devlab.before-try-initrd).

Opened
: 2026-11-17

About
: dl-safe


<a id="try-reports-outcome"></a>
### kernel try reports what came back

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: devlab kernel try reports what the try came to, said by the phone after a new boot answers: booted, not chosen, stopped early, or timed out with its log. Proven 2026-11-11: booted the microphone kernel in 81 s.

Opened
: 2026-11-11

About
: dl-safe


<a id="dt-made"></a>
### The template, made from what surya proved

Project
: linux-phone-oco/device-template

Status
: done

Note
: device.toml with every section devlab reads (connection, provision, flash, health) and what to change; tests/health for a phone's own checks; tests/results for its reports; AGENTS.md conventions; CI for its scripts; its mark. Every tool is devlab's, reading the manifest - nothing is copied.

Opened
: 2026-11-17

About
: dt-any-phone


<a id="dt-onboard"></a>
### device.toml read off a running phone

Project
: linux-phone-oco/device-template

Status
: open

Note
: Purpose: a new phone's device.toml starts from what the running phone reports, so onboarding is a proposal to review, not a file typed by hand. | devlab reads a running phone (compatible, sound cards, signal processors, inputs) and proposes its device.toml, [health] included - the onboarding step of the device-template design (linux-phone-oco/docs backlog device-template, point 6).

Opened
: 2026-11-17

Rank
: 40

About
: dt-any-phone


<a id="dt-second-phone"></a>
### A second phone through the template

Project
: linux-phone-oco/device-template

Status
: done

Note
: The proof that surya is not the mould: a second postmarketOS phone's lab made by Use this template, reaching healthy with only its device.toml filled. Done: walleye and surya both follow the template (walleye-follows-template, surya-follows-template).

Opened
: 2026-11-17

About
: dt-any-phone


<a id="dt-shell-switch"></a>
### Switching the phone shell, a word of devlab

Project
: linux-phone-oco/device-template

Status
: dropped

Note
: surya-lab ui/switch.sh switches the shell in place (postmarketOS UI packages, tinydm session, reboot, then the shell, DSP and speaker checked); nothing in it is surya own. As devlab shell switch NAME now, it serves every lab, held and ending with the health report. Dropped 2026-12-23: devlab is lpoco now and the phone shell is a later layer (decision 2026-11-19-hardware-test-layer); Sxmo is retired.

Opened
: 2026-11-17

About
: dt-any-phone


<a id="dt-surya-from-template"></a>
### surya-lab re-based onto the template

Project
: linux-phone-oco/device-template

Status
: done

Note
: surya-lab keeps scripts the template no longer needs (lib/phone.sh, tests/run.sh, tests/to-docs.sh, tests/automatic/checks.sh, flash/, provision/provision.sh): each one retires once devlab does its work, its reasons carried first (Chesterton's fence). Done when surya-lab holds only data a template-made lab holds.  Done 2026-11-17 (orchestration, surya-lab #81): lib/phone.sh, tests/run.sh, tests/automatic/checks.sh, tests/to-docs.sh and flash/flash-dtb.sh retired, each reason carried first (surya-lab decision 2026-11-17-the-lab-s-own-conveyor-retires; the four checks not yet in the suite on lab-tools health-carry-old-checks); ui/switch.sh reaches the phone through devlab. What surya-lab still holds beyond the template is its own hardware work (dt/, adsp/, patches/, ucm/, research/ - data a template-made lab holds too), the USB wake lock (dt-usb-awake) and the shell switch (dt-shell-switch).

Opened
: 2026-11-17

About
: dt-any-phone


<a id="dt-usb-awake"></a>
### The lab's USB wake lock, carried by devlab

Project
: linux-phone-oco/device-template

Status
: dropped

Note
: Every lab phone on USB needs devlab-usb-awake (a suspend attempt drops the link); surya carries it as its own overlay. It belongs to devlab, written at flash for any phone. Superseded: the USB wake lock is lpoco-awake, carried as a package (phone-side-pieces done).

Opened
: 2026-11-17

About
: dt-any-phone


<a id="more-devices"></a>
### More phones

Project
: linux-phone-oco/sxmo-deviceprofiles

Status
: dropped

Note
: Profiles for other devices, made the same way. Dropped 2026-12-23 with Sxmo (sxmo-fork-retired).

Opened
: 2026-11-10

About
: sx-more


<a id="surya-profile"></a>
### surya's profile

Project
: linux-phone-oco/sxmo-deviceprofiles

Status
: done

Note
: Both panel variants; Sxmo loads it; scale 3.

Opened
: 2026-11-10

About
: sx-surya


<a id="surya-upstream"></a>
### surya's profile upstream

Project
: linux-phone-oco/sxmo-deviceprofiles

Status
: done

Note
: In sxmo-utils master as 1fd7822 (sxmo-profile-patch landed).

Opened
: 2026-11-10

About
: sx-upstream


<a id="kernel-promote"></a>
### devlab kernel: make a proven test kernel the phone's default

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: Done 2026-11-17 (orchestration, lab-tools kernel-keep): devlab kernel keep NAME now rewrites the test kernel's entry to sort ahead of stock with 3 tries and systemd-bless-boot no longer masked; its first good boot is blessed and it stays the default, 3 bad boots in a row put stock back by themselves, the initramfs timeout still guards each boot; devlab kernel unkeep NAME now gives the default back to stock. Proven on surya: kept mic, rebooted - back on 7.1.0-sm7150-mic+ by default, systemd-bless-boot marked the boot good (entry now pmos-mic.conf), healthy with mic-records and mic-hears-speaker passing. Not yet seen: a second reboot staying on the blessed entry, and a bad kept kernel falling back (the counting is the same systemd-boot counting the tries rest on). Sign: kernel remove finds modules by a release ending in -NAME, so the release 7.1.0-sm7150-mic+ would leave its modules behind.

Opened
: 2026-11-17

About
: dl-safe


<a id="mic-ucm-capture"></a>
### Capture through the sound server: a UCM profile for both mics, the headset mic when plugged

Project
: linux-phone-oco/docs

Status
: done

Note
: 















































































































































































First step of decision 2026-11-17-microphones-analog-wcd-path. Every check so far sets the mixer with amixer; an application records through PipeWire/PulseAudio, which needs UCM. Step: a capture side for surya's UCM beside its stereo speaker profile (upstream-ucm-surya-stereo): a Mic device (bottom: TX DEC0 MUX=SWR_MIC, TX SMIC MUX0=ADC0, ADC1 switches, TX_AIF1_CAP Mixer DEC0, MultiMedia2 Mixer TX_CODEC_DMA_TX_3), the top mic as a second channel (DEC1 from ADC2, ADC2 MUX=INP3) or its own device, and Headset Mic (ADC2 MUX=INP2, MIC BIAS2) on jack detection; gains from the passing checks (ADC1 Volume 18, TX_DEC0 Volume 104), pulpoff's README for the call side (top mic for the uplink: less speaker echo). Proof: mic-hears-speaker made to record from the sound server's default source with no amixer, passing; the headset mic stays unknown until a person plugs one (verify-headphone-mic-earpiece).

2026-11-17 05:16 UTC (bring-up): both microphones through the sound server, no mixer set by hand. surya-lab ucm/Xiaomi/surya/HiFi.conf has SectionDevice Mic (bottom, ADC1, priority 10000 - above Sxmo's loopback card) and TopMic (ADC2 at INP3, 9950), gains ADC 18, DEC0 104; PulseAudio makes them two card profiles, HiFi (Mic, Speaker) the default. Proof: surya's mic-hears-speaker now records the default source and the TopMic profile with parecord - bottom heard at -23.0 dBFS against -89.5, top at -32.4 against -94.6, both pass. Left: the Headset Mic (ADC2 at INP2, mic bias 2, on jack detection) - needs a headset plugged in and the author's word.

Done 2026-11-17: both microphones through the sound server (UCM Mic, TopMic). The headset mic needs a headset plugged in and the author: carried by verify-headphone-mic-earpiece.

Opened
: 2026-11-17

Needs
: phone

About
: audio-mic


<a id="mic-upstream"></a>
### Upstream: surya's capture joins sm7150-mainline PR 60

Project
: linux-phone-oco/docs

Status
: open

Note
: Purpose: surya's microphones work from sm7150-mainline itself, by joining PR 60 rather than carrying a capture series of our own. | sm7150-mainline/linux PR 60 (davinci, open since 2026-08) already carries the swr_tx_data mux, the TX wakeup IRQ, the port numbering and the capture DAI 1. Step: review and test it on surya, comment with surya's findings (ADC2 needs its own port, <2 3 4 5>, as pulpoff found; the codec node without pin states, linux-phone-oco/linux PR 4; the SoundWire addresses, PR 5), and send surya's device tree on top once it lands, through upstream-queue. Proof: the surya patches merged in sm7150-mainline, and a kernel built from it passes mic-hears-speaker and mic-top-hears-speaker.

Opened
: 2026-11-17

Rank
: 30

About
: audio-mic


<a id="mic-dmic-dropped"></a>
### Keep the DMIC experiment out: surya has no digital mics

Project
: linux-phone-oco/docs

Status
: done

Note
: 

























































































Bring-up's experiment commits (DMIC pins at mux 1, TX DMIC routing, VA DMIC clocks on a module switch, clock pins without output-high) answered a question surya does not ask: its mics are analog (research microphones-are-analog). Step: keep them out of every branch that goes to the conveyor or upstream; the pin table's DMIC functions (mux 1 against the table's 2, the 'gpi26' spelling) are still worth fixing upstream as their own patch, for boards that have DMICs. Proof: test/surya-mic and the PRs carry no EXPERIMENT commit, and the mic checks still pass.

Done 2026-11-17 (bring-up): the DMIC experiment (pin table swap, DMIC routes, the VA DMIC clock switch) lived only as experiment commits on the local test branch and in surya-audio/patches; they were dropped before test/surya-mic was pushed, and none is in a pull request or the upstream queue.

Opened
: 2026-11-17

About
: audio-mic


<a id="mic-held"></a>
### The microphones held across boots

Project
: linux-phone-oco/docs

Status
: done

Note
: 



























































































The mic kernel is the phone's default (devlab kernel keep) and audio-mic is out of surya's known gaps (surya-lab #102, bring-up). Left: show that it holds. Proof: mic-hears-speaker and mic-top-hears-speaker pass in three consecutive boots of the kept kernel; a boot without audio services (audio-cold-boot-race) would show here.

Done 2026-11-17 (bring-up): three reboots in a row on the kept kernel (health 05:21, 05:24, 05:27 UTC), each healthy with mic-records, mic-hears-speaker and mic-top-hears-speaker passing.

Opened
: 2026-11-17

About
: audio-mic


<a id="earpiece"></a>
### Earpiece: through the WCD9375's EAR amplifier, proven by the top microphone

Project
: linux-phone-oco/docs

Status
: done

Note
: Taken up 2026-11-17 (bring-up), after the microphones work on the kept kernel. The earpiece is driven by the WCD9375's EAR amplifier (pulpoff/linux-surya: MultiMedia3 -> RX_CODEC_DMA_RX_0 -> RX macro RX0 -> INT0 -> codec RX1 -> RDAC3_MUX RX1 -> EAR_RDAC -> EAR PA), not by the two TAS amplifiers. Tried on the phone: the whole path powers on in DAPM (RX INT0_1 MIX1, RX1, RDAC3_MUX, RDAC3, EAR_RDAC, EAR PGA, EAR all On), EAR_PA Volume at its loudest (+6 dB), class-H mode set (CLS_H_LOHIFI), and with pulpoff's qcom,rx-channel-mapping <1 2 1 1 2 1 1 2> too - yet a 1 kHz tone (-6 dBFS, RX digital -20 dB) is not found by the top microphone next to the earpiece. Next: ask the author whether the earpiece is heard at all (a witnessed check), compare the RX SoundWire port programming during playback with pulpoff's (regmap and SoundWire debug), and read pulpoff's earpiece route if published. The rx-channel-mapping change is on local branch dt/surya-wcd-rx-channel-map, not pushed until it proves something. Proof when done: a mic-hears-earpiece check in surya's suite (works).

Done 2026-11-17 (bring-up), with the author's ear: the WCD9375's EAR amplifier makes no sound at all (he heard nothing with his ear on the earpiece, twice) - on surya it is not connected to anything one hears. The earpiece is the top speaker: the TAS2564 at 0x4d (the left channel of the stereo pair), which the author heard from the earpiece slot. surya-lab ucm/Xiaomi/surya/HiFi.conf now has SectionDevice Earpiece (conflicting with Speaker): the top amplifier takes both channels mixed (LeftRightDiv2) at -18 dB, the bottom one silent. Proof decided by the phone: surya's check earpiece-heard plays a soft tone as a mono stream through the Earpiece and the top microphone finds it 50 dB above the noise - pass. pulpoff/linux-surya's note that the earpiece is the WCD EAR PA does not hold on this phone (the Huaxing variant at least).

Opened
: 2026-11-17

About
: audio-earpiece


<a id="kernel-remove-keeps-shared"></a>
### kernel remove never takes modules another kernel boots with

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: Asked by bring-up, 2026-11-17: its ear try is the same 7.1.0-sm7150-mic+ build as the kept mic kernel, so removing ear could have taken the default kernel's modules. Now install says the release in the entry (# devlab release, a comment the bootloader skips) and remove keeps the release's modules when the running kernel is it, another entry boots with it, another entry does not say its release, or a package owns them; the kept kernel is not removed at all. Proven by a test that runs the removal under sh in a fake boot tree (lab-tools kernel.rs); on surya, mic and ear were installed before entries said their release, so removing ear removes its own files only.

Opened
: 2026-11-17

About
: dl-safe


<a id="kernel-try-dtb"></a>
### A device-tree change is one boot: kernel try --dtb

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: Asked by bring-up, 2026-11-17: a device-tree experiment on the kept kernel took unkeep, a stock reboot, try and keep again. devlab kernel try NAME --dtb FILE now boots installed kernel NAME's kernel, initramfs and modules once with the new device tree (entry NAME-dt, one try, sorted ahead of the kept kernel, never blessed, its release said so remove keeps the modules), and a try is judged by the entry the bootloader says it booted (LoaderEntrySelected, read on surya) rather than by the release's name, which two entries can share. Proven by tests and by running the entry script in a fake boot tree; not yet tried live (the phone's experiments are bring-up's).

Opened
: 2026-11-17

About
: dl-safe


<a id="upstream-pd-mapper-order"></a>
### Upstream: the ADSP must not boot before the in-kernel PD mapper

Project
: linux-phone-oco/docs

Status
: open

Note
: Found 2026-11-17 on surya (bring-up): remoteproc's qcom_common only adds an auxiliary pd-mapper device when it prepares a remote processor; qcom_pd_mapper is a module that udev loads later, so on about one boot in five the ADSP asks for its domains before the mapper answers and its audio PD never comes up (no APR services, no sound card). Worked around in the device lab with 'softdep qcom_q6v5_pas pre: qcom_pd_mapper' (21 of 21 boots good); other distributions put qcom_pd_mapper in the initramfs (omarchy, Snapdragon laptops). Next: check lore for an existing fix; otherwise a patch (a MODULE_SOFTDEP in qcom_q6v5_pas or qcom_common, or making the mapper built-in where remoteproc is), queued for the author; and for postmarketOS, qcom_pd_mapper in the SM7150 initramfs modules.

Opened
: 2026-11-17

Rank
: 12


<a id="kernel-orphan-modules"></a>
### Modules no entry boots with, taken away

Project
: linux-phone-oco/lab-tools

Status
: dropped

Note
: Seen 2026-11-17: removing bring-up's ear try proved remove keeps shared modules (it removed ear's entry only; mic stays). Left on surya: /lib/modules/7.1.0-rc3-sm7150-wcd, from the wcdswr experiment removed before entries said their release. Wanted: devlab kernel prune now - remove the modules of every release that no entry says it boots with, that is not running and that no package owns, saying each; once mic is reinstalled or its entry says its release (until then an unmarked entry keeps every release, as remove does). Dropped 2026-12-23 (the Top's look): the modules are on surya's old system, which is wiped (decision 2026-12-22-surya-debian-first-a-clean-replacement); walleye's Alpine root comes from osfact, not from those entries.

Opened
: 2026-11-17

Rank
: 30

About
: dl-safe


<a id="calls-q6voice-kernel"></a>
### Calls 1: q6voice and the VoiceMMode1 link in surya's kernel

Project
: linux-phone-oco/docs

Status
: done

Note
: First step of 2026-11-17-calls-proven-by-echo-call. On linux-phone-oco/linux, a branch with q6voice (q6mvm, q6cvs, q6cvp, the voice DAI) from sdm845-mainline and pulpoff/linux-surya's SM7150 changes (CVD 2.3 from the CVP version, codec DMA ports, zeroed command buffer, start in prepare), and in surya's device tree the APR voice services and a hostless VoiceMMode1 link; merged into a test branch over test/surya-mic and tried by devlab kernel try. Proof: surya-lab's check call-audio-path passes (the VoiceMMode1 PCM, 'TERT_MI2S_RX Voice Mixer VoiceMMode1', 'VoiceMMode1 Capture Mixer TX_CODEC_DMA_TX_3', q6voiced); it fails today.

Done 2026-11-17 (bring-up): pulpoff/linux-surya's c314b3bdf cherry-picked onto test/surya-mic as test/surya-calls (linux-phone-oco/linux PR #7), CONFIG_SND_SOC_QDSP6_Q6VOICE=m; the VoiceMMode1 link is PCM 0,6 here. Kernel 7.1.0-sm7150-calls+ is the kept default; call-audio-path passes.

Opened
: 2026-11-17

About
: modem-calls


<a id="calls-voice-ucm-uplink"></a>
### Calls 2: UCM Voice Call, TX topology 0x10F70, the 1-channel uplink capture

Project
: linux-phone-oco/docs

Status
: done

Note
: In surya-lab ucm/: a Voice Call verb (earpiece and speaker, bottom mic; 'VoiceMMode1 TX Topology' 0x10F70), and a small service that runs a 1-channel capture on TX_CODEC_DMA_TX_3 for as long as ModemManager has an active call (pulpoff's surya-call-uplink), writing it to a file when the echo check asks. Proof: with no call, alsaucm lists the verb and setting it sets the routes (a base check); the call itself is proven by calls-first-call.

Done 2026-11-17 (bring-up): surya-lab has the Voice Call verb (ucm/Xiaomi/surya/VoiceCall.conf, listed by ucm/conf.d/sm8250/POCO-X3.conf) with Earpiece, Speaker and Mic; PulseAudio dropped the verb until its MultiMedia1 and MultiMedia2 routes were in it too (it test-opens the devices' PCMs). q6voiced reads /etc/conf.d/q6voiced (card 0, PCM 6); devlab-call-uplink keeps a 1-channel capture on MultiMedia3 during a call. The TX topology 0x10F70 is now set in the HiFi verb at boot: the DSP builds its voice processor once, at the first call, with whatever topology is set then - a first call placed before the switch kept the uplink silent for every later call until a reboot.

Opened
: 2026-11-17

Waits
: calls-q6voice-kernel

About
: modem-calls


<a id="calls-first-call"></a>
### Calls 3: the first supervised call - tone line, then echo line

Project
: linux-phone-oco/docs

Status
: done

Note
: With the author's word (2026-11-11-modem-read-only-first), the bring-up session calls +49 89 721010 99702 (blueSIP's tone line) and then +49 89 721010 99701 (blueSIP's echo) through mmcli, 20 s each, recording the uplink capture. Settles: whether the lines answer from this SIM, whether VoLTE or GSM carries the call, the round-trip delay, the downlink level at the mic. If the echo line is dead, the fallback is the SIM's own mailbox (record, then play back by DTMF). Proof: a tone found in the recording of the tone-line call, and the played pattern found again a round trip later in the echo call.

Done 2026-11-17 (bring-up), with the author's word: blueSIP's tone line answered from this SIM and its 1004 Hz tone reached the microphone through the earpiece at -9.9 dBFS, 78 dB above the noise (the downlink works). The echo line plays an announcement of about 19 s first (the author heard it; tones played before it ends are not echoed), then echoes at once: a 1500 Hz burst at 20 s came back round after round, losing 6-7 dB a second (-14.9, -21.9, -28.9 ... dBFS) - the uplink works.

Opened
: 2026-11-17

Waits
: calls-voice-ucm-uplink; the author's word

About
: modem-calls


<a id="calls-echo-check"></a>
### Calls 4: call-echo, the daily automatic echo call

Project
: linux-phone-oco/docs

Status
: done

Note
: A telephony-layer check in surya-lab tests/health (generic in lab-tools once a second phone calls): skip as unknown without modem, SIM, registration, voice, call-audio-path, a number in the manifest, or with today's call already made (a stamp under /var/lib/devlab/health); else call the echo line, play three tones (800, 1300, 1900 Hz, 200 ms, 300 ms apart) quietly on the loudspeaker, record the uplink capture, hang up within 25 s, and let 'devlab-health call echo' find the pattern twice at one delay of 150-1500 ms, 15 dB above the noise. Proof: its pass is the works test for modem-calls (docs' tests row call-echo, works).

Done 2026-11-17 (bring-up): surya-lab tests/health/shell/call-echo.sh, once a day: Voice Call profile before dialing, the echo line, 20 s for the announcement, a 1 s 1500 Hz tone on the earpiece, the microphone recorded through the call; devlab-health tone find looks 1-2 s after the tone ended. First run: pass, the echo at -48.4 dBFS against -81.2 dBFS of noise. About 30 s of a landline call a day.

Opened
: 2026-11-17

Waits
: calls-first-call

About
: modem-calls


<a id="health-analysis-in-rust"></a>
### devlab-health tone make|find on the phone, the awk Goertzels retired

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: Done 2026-11-17 (conveyor-health): devlab-health is a multi-call binary. tone make|find links lab-tools' tone crate (its clap command a feature now; one WAV reader shared by tone, devlab hear and the runner), lab-tools #57, released 0.1.2. surya's microphone-hears and earpiece checks call it instead of awk (surya-lab #115); lib.sh's json_field reads its JSON. Static aarch64 runner: 528,656 -> 594,192 bytes (+64 KiB, +12%). On surya, 20261117-092300 and 093527 both healthy, with the same verdicts as the awk runs: earpiece -22.1 dBFS (awk -22.4), mics about 5 dB higher under the Hann window. speaker-stereo has no Goertzel (its awk only parses pactl). Next on it: call echo.

Opened
: 2026-11-17

About
: dl-reaches


<a id="health-coverage-query"></a>
### A coverage query: each device's parts with no test proving works

Project
: linux-phone-oco/docs

Status
: done

Note
: Done 2026-11-17 (orchestration): queries/coverage.sql - tad q coverage [--device D] lists every part of a device whose work no test on that device proves, with its best proof (present or none), its status and the tests that measure it. On xiaomi-surya it lists 14: fastboot with no test at all; modem-calls, modem-sms, nfc, bluetooth, audio-headphone, audio-speaker, the display, touch, haptics, the cameras, fingerprint and sensors proven present only.

Opened
: 2026-11-17

About
: surya-tested


<a id="calls-audio-q6voice"></a>
### Call audio both ways: q6voice, with the uplink from the microphone

Project
: linux-phone-oco/docs

Status
: done

Note
: Researched (research call-audio-on-surya) and decided (2026-11-17-calls-proven-by-echo-call); the work continues as calls-q6voice-kernel, calls-voice-ucm-uplink, calls-first-call and calls-echo-check.

Opened
: 2026-11-17

About
: modem-calls


<a id="health-data-check"></a>
### The mobile-data check made generic, counting its bytes against a budget

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: Done 2026-11-17 (conveyor-health): telephony/10-mobile-data.sh in the generic suite (lab-tools #60, fixed by #62 to measure the data bearer and never IMS), with devlab-health data plan|spent keeping the month's ledger (/var/lib/devlab/health-data) and the manifest's [health] data_budget_mb (250 MB by default; surya says it, surya-lab #116, whose own base/mobile-data.sh retired). On surya with 0.1.4 (run 20261117-093527, healthy): the week's run downloaded 5 MB at 1.2 MB/s, 5.40 MB moved; a plain run downloads 100 kB and moves 118 kB; with a 1 MB budget it skips with 'the month's budget is spent: 5.5 of 1 MB'.

Opened
: 2026-11-17

About
: modem-data


<a id="sms-loopback"></a>
### SMS: the phone texts itself and receives it, after every boot or daily

Project
: linux-phone-oco/docs

Status
: done

Note
: Opened 2026-11-17 (bring-up), with mobile data working (Vodafone.de network, a 1&1 SIM). A check sends a short SMS from the phone to its own number with mmcli and waits for it to arrive - proving modem-sms works without messaging anyone else. The number is kept in a private file on the lab machine (~/.config/devlab/xiaomi-surya/own-number, mode 600), never in a repository. Cost: one SMS a run; daily rather than every boot.

Done 2026-11-17 (bring-up): the author gave the number; it lives in ~/.config/devlab/xiaomi-surya/own-number on the lab and /etc/devlab/private/own-number on the phone (root only), in no repository. surya-lab tests/health/base/sms-loopback.sh sends a unique token to the phone's own number and finds it within 90 s - in ModemManager, or in Sxmo's own log, because Sxmo takes each incoming SMS, shows it and deletes it from ModemManager (the first try missed it for that reason; the author saw the SMS pop up). It clears its own pop-up. First pass: received in 3 s. At most one SMS a day; other runs repeat that day's result.

Opened
: 2026-11-17

Waits
: the SIM's own phone number (the SIM does not store it)

About
: modem-sms


<a id="upstream-alpine-tqftpserv"></a>
### Upstream: tqftpserv >= 1.2 in Alpine v3.24-stable

Project
: linux-phone-oco/docs

Status
: open

Note
: Found 2026-11-17 on surya (bring-up): Alpine v3.24 (postmarketOS v26.06) ships tqftpserv 1.1.1, which never writes the modem's short state files, so SM7150/SM7125 modems never come online and their SIMs read as missing (pmaports #4441). Edge has 1.3 (fixed upstream in 9ef11c0); surya takes it from edge as tqftpserv@edge until then. To send: an aports merge request (or a backport request on the 3.24-stable branch) upgrading tqftpserv to 1.3, citing pmaports #4441 and this phone's result (online, LTE, data on the next boot). 2026-12-23: no finished text exists (upstream/alpine-aports/alpine-tqftpserv-request/message.md is the 2026-11-17 note), so nothing waits on the author; and both phones' roots are Debian now (2026-12-22): read what Alpine 3.24-stable and Debian ship today before writing it, and drop it if neither needs it. 2026-12-23: it counts for walleye's Alpine root too (walleye stays Alpine first), so it is still wanted unless Alpine 3.24-stable ships tqftpserv >= 1.2 when read.

Opened
: 2026-11-17

Rank
: 30

About
: modem-data


<a id="expert-primer"></a>
### A domain's expert primer: one named query that shows a fresh session everything docs knows of a component - research, decisions, backlog, tests, sources, support status, its how-it-stands row

Project
: linux-phone-oco/docs

Status
: done

Note
: Done 2026-11-17 by kb-about-link: tad q about --subject COMPONENT is the primer - status, research (its how-it-stands row once written with --about), decisions, open work, log, tests and the sources cited.

Opened
: 2026-11-17


<a id="briefs-end-and-route"></a>
### Briefs say when a session ends and how questions route: hand-over into the domain's how-it-stands row, end before compaction, ask the record, then the live owner directly, then a consult

Project
: linux-phone-oco/docs

Status
: done

Note
: Decision 2026-11-17-experts-written-not-standing. Next: orchestration edits prompts/bring-up.md, feature-research.md and orchestration.md; the first how-it-stands rows are audio-mic's and deep-sleep's, moved from the side-session notes. Done in another form: ideal-agent's role cards say each role's hand-over (its how-it-stands row), its renewal at 150k or 250k, and that a specific is asked of the record first, then the live owner (practice 46); the old prompts/ folder is gone (read 2026-12-23).

Opened
: 2026-11-17


<a id="health-telephony-layer"></a>
### The telephony layer: checks that cost something, at most once a day

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: Per decision 2026-11-17-health-checks-shell-and-rust, asked by bring-up for surya's SMS loopback and mobile data: devlab-health 0.1.1 runs a third layer after base and shell, telephony (a call, an SMS, mobile data), and lib.sh's once_a_day NAME lets such a check run once on a day and skip with 'ran today' after; devlab suite put carries a lab's tests/health/telephony/. Released by release-plz, published and installed on surya.

Opened
: 2026-11-17

About
: modem-calls


<a id="suite-put-from-main"></a>
### suite put puts the lab as its main has it

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: Seen 2026-11-17 (orchestration's own slip): suite put run in a surya-lab clone 40 commits behind main put old checks and a known gap main had left (audio-mic) onto the phone, until the suite was put again from main. Now suite put reads the lab's manifest and checks from devlab's own clone at main (state places-put); --here takes the clone's, to try a check before it lands. Proven: run from the stale clone, it put main's 19 checks.

Opened
: 2026-11-17

About
: dl-reaches


<a id="reports-not-in-clones"></a>
### A change's health report stays on the phone until the watch files it

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: Seen by bring-up 2026-11-17: a suite run from its worktree brought the phone's reports into that worktree and they rode along in a landing. devlab no longer brings reports into the clone a command runs from (after a reboot, a try, a suite run, or through the MCP door); the watch gathers every report into devlab's own clone and lands it, the only way in. devlab gather now (without --land) still writes into the lab it is asked to, by its name. Proven: a suite run from the shared surya-lab clone left its tests/results as it was.

Opened
: 2026-11-17

About
: dl-reaches


<a id="kb-about-link"></a>
### Every record names what it is about, checked: an about field on research, backlog, session_log and concepts (decisions has one, free text in four spellings), one references rule to components, features, milestones and devices, backfilled; and the query about SUBJECT

Project
: linux-phone-oco/docs

Status
: done

Note
: Done 2026-11-17: about on research, backlog, session_log and concepts beside decisions, one references rule per table (components, features, milestones, devices, backlog); 11 drifted spellings in decisions caught by the rule and set to plain ids (the face's milestone badges match plain ids; ocoeco's language now lets a decision be about a component, feature or device too); 185 rows backfilled - every research row, most backlog and log rows; the rest are about the project as a whole. tad q about --subject X: the microphone in 22 KB (pages: 206 KB), the modem in 17 KB, the subjects in 1.3 KB. Next: kb-entry.

Opened
: 2026-11-17


<a id="agent-folder"></a>
### The agent specifics of linux-phone-oco in their own folder, ideal-agent-linux-phone-oco/: prompts/ moved there with git mv, the domain part of practice 42 beside them, extending ideal-agent

Project
: linux-phone-oco/docs

Status
: done

Note
: Done 2026-11-17: prompts/ moved with git mv into ideal-agent-linux-phone-oco/ beside phone-keeper.md, with a README holding practice 42's domain part and the table of briefs; pointers fixed in the briefs, the keeper brief, AGENTS.md and the patrol's scheduled task. ideal-agent's own wording (the project's prompts/) is its owner's - told.

Opened
: 2026-11-17


<a id="sensors-upstream"></a>
### Sensors upstream: configs at the vendor mtime, SM7150 data to hexagonrpc

Project
: linux-phone-oco/docs

Status
: open

Note
: Purpose: surya's sensors work from upstream packages, and the same fix may end davinci's ADSP loop, so neither phone carries our copy of the configs. | Decided 2026-11-17 (research-sensor-hub, decision 2026-11-17-sensors-registry-kept-current). After sensors-without-crash. Offer: firmware-xiaomi-surya (sm7150-mainline) and pmaports install the sensor configs at mtime 1230768000 (or hexagonrpcd reports a fixed mtime for served configs), which may also end davinci's ADSP loop (#3871, #4674); a comment on hexagonrpc #19/#29 with surya's finding; iio-sensor-proxy !409 confirmed on SM7150. Messages upstream go out in the author's name: his word first.

Opened
: 2026-11-17

Rank
: 30

About
: sensors


<a id="kb-entry"></a>
### AGENTS.md is the one entry: under 3 KB, an orientation table from typical question to the command that answers it, tad statements for the rest, never read data/ or docs/ to answer; CLAUDE.md is @AGENTS.md; editing recipes move to CONTRIBUTING

Project
: linux-phone-oco/docs

Status
: done

Note
: Done 2026-11-17: AGENTS.md is 2.1 KB - two lines, linux-phone's own questions and idealkb's generic part (the orientation table, the rule never to read data/ or docs/); the editing recipes are in CONTRIBUTING.md; CLAUDE.md is @AGENTS.md. Measured again in kb-navigation-remeasured: the modem question 0.2 KB, the microphone 15.9 KB as csv (91 KB in box format: compact output is idealkb's backlog compact-query-output).

Opened
: 2026-11-17


<a id="idealkb-from-template"></a>
### grenudi/ideal-knowledge-base: a new repository that pins tad's release and adds the knowledge-base layer - the file-or-table rule, the about link, the generic queries (about, next, find, recent), the short AGENTS.md entry and the standing tables (backlog, session_log, decisions, research); with tad init in tad for a bare database, and text-as-data-template retired with a pointer once its reasons are carried over

Project
: linux-phone-oco/docs

Status
: done

Note
: Done 2026-11-17: tad init in tad 0.7.0 (tad-engine decision 2026-11-17-tad-init); grenudi/ideal-knowledge-base made and released 0.1.0 (public, oco-project, its own tad base: concepts, decisions, research with 18 sources, backlog, log); text-as-data-template's reasons carried into both and the template retired (archived) with a pointer; docs follows idealkb 0.1.0 (decision 2026-11-17-docs-follows-idealkb). What is left is idealkb's own backlog: tad q next in grenudi/ideal-knowledge-base.

Opened
: 2026-11-17


<a id="bring-up-brief-light"></a>
### The bring-up brief over budget (13.3 KB, budget 8 KB): its detail behind summaries and queries

Project
: linux-phone-oco/docs

Status
: done

Note
: Done 2026-11-17 (orchestration): bring-up folded into phone-keeper.md (5.7 KB) and bring-up.md left as a pointer (0.4 KB); the keeper's first paragraph is its whole start - purpose and the exact commands (phone-stands, phone-queue --format csv, about --subject S, devlab suite latest) - and the rest is read only when a step names it. start-weight: phone-keeper 29.4 -> 26.2 KB, bring-up 38.2 -> 21.0 KB. orchestration, feature-research and the README point to the keeper.

Opened
: 2026-11-17

About
: agent-folder


<a id="start-weight-on-the-face"></a>
### The start weight per role, a number on the face

Project
: linux-phone-oco/docs

Status
: open

Note
: Purpose: each role's start weight shows on the face beside its budget, so a start that grows too heavy is seen before it slows every session. | Housekeeping (ideal-agent practice 45) measures the bytes a fresh session reads per role (scripts/start-weight). Next: a table or named record for the measurement (role, bytes, date), filed by the patrol, and a line per role on the face beside its budget.

Opened
: 2026-11-17

Rank
: 30

About
: agent-folder


<a id="patrol-measures-the-start"></a>
### The patrol measures the start weight each run and files bring-up-brief-light-like items when over budget

Project
: linux-phone-oco/docs

Status
: done

Note
: Done 2026-11-17 (orchestration): the linux-phone-patrol round measures the start with ideal-agent's scripts/start-weight on docs at main each run, and files one backlog item about agent-folder when a role or part is over the budget of keep-the-start-light; its leftover ocoeco note problems step for lab-agent signs is gone (said in its report instead).

Opened
: 2026-11-17

About
: agent-folder


<a id="kb-summaries"></a>
### A summary over many records, and research kept aside, from idealkb 0.3.0

Project
: linux-phone-oco/docs

Status
: done

Note
: Done by summary-and-research-layers on 2026-11-17: pin 0.3.0; docs' own about, research record and tables.toml take summaries, material and supersedes; audio-mic summarised (15.9 KB to 4.8 KB); Open Handset Commons moved into research/open-handset-commons/2026-11-10/.

Opened
: 2026-11-17


<a id="summaries-due"></a>
### Write the summaries tad q about shows as due: deep-sleep, dl-reaches, sensors

Project
: linux-phone-oco/docs

Status
: dropped

Note
: On 2026-11-17, after audio-mic's: deep-sleep 15.7 KB in 17 records, dl-reaches 10.9 KB in 15, sensors 11.3 KB in 10. Each is written by the session that next records into it, or its keeper at hand-over (tad r summary --about S --says ...). tad q about shows which are due. Dropped 2026-12-23: tad q about says which summaries are due by itself, and each is written by the session that next records into its subject (AGENTS.md); a backlog item for them only goes stale (deep-sleep is summarised; sensors is not due).

Opened
: 2026-11-17

Proof
: tad q about shows none of them as summary due

About
: kb-summaries


<a id="sleep-wake-source"></a>
### Why the first s2idle woke after 2.4 s, not 60

Project
: linux-phone-oco/docs

Status
: done

Note
: Answered 2026-11-17: IRQ 157, the serial at 88c000 (research 2026-11-17-surya-s2idle-wakes-at-once); the fix is sleep-wake-uart.

Opened
: 2026-11-17

Proof
: soc-sleeps

Rank
: 2

About
: deep-sleep


<a id="sleep-wake-uart"></a>
### Suspend ends at once: the serial's interrupt 157 is a wake source and a storm

Project
: linux-phone-oco/docs

Status
: done

Note
: 2026-11-17 (surya-keeper-4): done. The wake was irq 158, the UART's RX wake pin, armed by the serial's power/wakeup; way-back.sh cycle SLEEP bt-on turns it off for the cycle with Bluetooth unblocked. 3 cycles (5, 5, 15 s) ended by the RTC alarm, hci0 up and scanning after (decision 2026-11-17-serial-wakeup-off). What it did not do: soc-sleeps still fails (cxsd 0, aosd 0), so the SoC did not reach its lowest state.

Opened
: 2026-11-17

Proof
: soc-sleeps

Rank
: 2

About
: deep-sleep


<a id="sleep-bt-resume"></a>
### Bluetooth dies across a suspend and hangs the resume

Project
: linux-phone-oco/docs

Status
: done

Note
: 2026-11-17 (surya-keeper-4): not seen again. With Bluetooth unblocked and the serial's wakeup off, 3 cycles of 5-15 s resumed in time and hci0 scanned afterwards (no tx timeout, no QCA retries in dmesg). The earlier hang came with the wakeup on or Bluetooth blocked; only these 3 cycles are counted, nothing longer than 15 s.

Opened
: 2026-11-17

Proof
: soc-sleeps

Rank
: 3

About
: deep-sleep


<a id="lpoco-health"></a>
### lpoco-health: the one health suite on the phone, with switches and run-time detection

Project
: linux-phone-oco/lab-tools

Status
: in-progress

Note
: Purpose: every phone is measured by one health suite, its checks called by their new names and switchable with a reason, so the devlab-health compat names can go. | Landed 2026-11-17: lab-tools #75, #77 (compat names), package default (next); put on surya by the keeper, runs gathered (docs #213). Open: the surya-lab checks call the new names (keeper repointing); then drop the devlab-health compat names; try the first switch on the phone (lpoco-health off TEST --reason ...); upstream: revisit when pmOS has system tests.

Opened
: 2026-11-17

Rank
: 12

About
: lpoco-health


<a id="ikb-recording"></a>
### Record into docs with ikb: one command per record, one page (IKB.md)

Project
: linux-phone-oco/docs

Status
: done

Note
: docs follows idealkb 0.6.1 and ikb 0.1.1; IKB.md generated, kept fresh by make verify; machine records named in idealkb.toml.

Opened
: 2026-11-17


<a id="devlab-fastboot-mode"></a>
### devlab reaches a phone over fastboot (walleye speaks nothing else until Linux runs)

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: Done 2026-11-17 (lab-tools PR 79, device-template fastboot-serial): device.toml [fastboot] serial + writes (false unless said); devlab fastboot state | getvar NAME | boot now BOOT.IMG | reboot now [--bootloader], by serial, held, nothing written; lease and hold already per codename. devlab flash names its serial and refuses without writes = true; the guard refuses raw fastboot but devices/getvar/help. Read on the lab: devlab fastboot state on google-walleye (product walleye, unlocked yes, slot-count 2, current-slot a). Wanted next: google-walleye-lab's device.toml gets [fastboot] serial = FA81N1A00790 (its own lab's change). boot now not yet tried on walleye: no boot image yet.

Opened
: 2026-11-17

About
: google-walleye


<a id="upstream-records"></a>
### Upstream work is kept as records: upstreams and upstream_items (idealkb 0.8), the upstream-* items headed in them

Project
: linux-phone-oco/docs

Status
: in-progress

Note
: Purpose: every upstream and outgoing patch is a record agents can ask, so drafts move to sent on the author's word and nothing lives only in upstream-queue. | Seeded 2026-11-17: six upstreams, nine items (sxmo profile sent; tas2562 x2, WCD series, UCM, pd-mapper, tqftpserv, PR 60 comment as drafts); patches and messages copied into upstream/UPSTREAM/ITEM/. Next: the author's word moves a draft to ready; the surya coordinator writes the deep-sleep upstream plan as items. upstream-queue/README stays a copy until it is retired.

Opened
: 2026-11-17

Rank
: 20


<a id="walleye-spec-records"></a>
### A spec record: what the observer learned, with evidence kind, file, hash, command

Project
: linux-phone-oco/docs

Status
: open

Note
: Purpose: what a clean-room observer learns is kept as evidence a writer can cite, ready before the first part (likely the display panel) needs it. | Wanted before the first part that needs clean-room observation (display panel init is the likely first). Ask the ikb session to add a spec record (fields from research 2026-11-17-cleanroom-agents); first trial on a part surya already solved. Not needed for the first kernel.

Opened
: 2026-11-17

Rank
: 30

About
: google-walleye


<a id="sleep-adsp-awake"></a>
### The audio DSP sleeps when nothing plays

Project
: linux-phone-oco/docs

Status
: in-progress

Note
: Purpose: the phone's SoC reaches deep sleep when nothing plays; what is left here is whether the ADSP firmware fills its own sleep stat. | 2026-11-17 keeper-6: two floor tests (adsp stopped; adsp+cdsp+modem stopped) still gave cxsd 0, aosd 0, ddr 0 - the DSP is not what holds the SoC (research 2026-11-17-adsp-stopped-cx-aosd-ddr-stay-0). Left here only: does the ADSP firmware fill its own qcom_stats entry (not known yet). The cause of no CX/AOSS sleep is on the Apps/AOSS side: next is sleep-cluster-params.

Opened
: 2026-11-17

Waits
: a deeper decision: what on the Apps/AOSS side holds CX and AOSS (sleep set, cluster parameter, the UARTs' CX vote) is unknown

Waits kind
: none

Proof
: soc-sleeps

Rank
: 30

About
: deep-sleep


<a id="devlab-fastboot-boot-reads-slots"></a>
### devlab fastboot boot reads the slot variables before and after a try and says what changed

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: Done 2026-11-17 by lab-tools PR 80 (d510232), recorded there as fastboot-slots-told: devlab fastboot boot now reads current-slot and slot-unbootable/successful/retry-count of a and b before and after, says where the phone went and what changed; state reads them; set-active gated by [fastboot] slot_switch. Installed on the lab.

Opened
: 2026-11-17

Needs
: phone

Device
: google-walleye

Proof
: a test that fails when devlab reports a slot change as only refused

About
: google-walleye


<a id="floor-read-holders"></a>
### Read what is held before and at a cycle: cmdline, clocks, regulators, icc, genpd

Project
: linux-phone-oco/docs

Status
: done

Note
: Done 2026-11-17 (keeper-9): read at idle and before way-back.sh cycle 15 bt-on, research/deep-sleep/2026-11-17-floor-holders/README.md; what is held inside late suspend is not known yet (floor-suspend-late-dump).

Opened
: 2026-11-17

Needs
: phone

Proof
: soc-sleeps

About
: deep-sleep


<a id="floor-dsps-never-started"></a>
### Boot with the DSPs never started, then cycle 15 bt-on

Project
: linux-phone-oco/docs

Status
: done

Note
: Done 2026-11-17 (keeper-9): DSPs never started (remoteproc nodes disabled in a one-shot dtb), cycle 15 bt-on: cxsd/aosd/ddr 0 -> 0, soc-sleeps fails, processors never asleep: none. No DSP vote is the holder. research/deep-sleep/2026-11-17-floor-dsps-never-started/README.md

Opened
: 2026-11-17

Needs
: phone

Proof
: soc-sleeps

About
: deep-sleep


<a id="floor-no-ignore-unused"></a>
### Drop clk_ignore_unused / pd_ignore_unused if the cmdline has them

Project
: linux-phone-oco/docs

Status
: done

Note
: Closed 2026-11-17 (keeper-9): the cmdline has no clk_ignore_unused or pd_ignore_unused (floor-read-holders), nothing to drop.

Opened
: 2026-11-17

Waits
: floor-read-holders

Needs
: phone

Proof
: soc-sleeps

About
: deep-sleep


<a id="health-soc-sleeps-ddr"></a>
### soc-sleeps also reads ddr and says which rung is missing (lab-tools)

Project
: linux-phone-oco/docs

Status
: open

Note
: Purpose: the sleep check names which power rung a suspend missed, so deep-sleep work sees how far it got; it is the feature's failing test. | No phone. In lab-tools health/suite/checks/base/90-sleep.sh: read ddr Count and the DDR LPM stat too, and name the rung reached (cluster S2 usage, cxsd, aosd, ddr). Today a pass needs cxsd or aosd and the detail lacks ddr and the cpuidle usage; the check stays failing after a suspend until the floor is reached - it is the feature's failing test.

Opened
: 2026-11-17

Proof
: soc-sleeps

Rank
: 20

About
: deep-sleep


<a id="fastboot-slots-told"></a>
### fastboot boot says where the phone went and the slots' flags; set-active gated

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: Done 2026-11-17 (lab-tools PR 80, d510232), asked by walleye-coordinator after research walleye-first-fastboot-boot-tries: boot now reads current-slot and slot-unbootable/successful/retry-count of a and b before, watches up to 3 min (back in fastboot, Android adb 18d1:4ee7, Linux USB network), says what the flags became once back in fastboot; fastboot's own exit is no longer the verdict. state reads the flags (walleye now: current b, a unbootable). devlab fastboot set-active now SLOT, metadata only, refused unless [fastboot] slot_switch = true (by a recorded decision; walleye's stays false). Installed on the lab.

Opened
: 2026-11-17

About
: dl-safe


<a id="commons-only"></a>
### docs holds only what helps every device; each device has its own open base; docs derives progress from them

Project
: linux-phone-oco/docs

Status
: in-progress

Note
: Both lanes record only in their own base (google-walleye-lab #15, surya-lab #136; docs #353, #360); docs pulls their parts daily (feed-device-bases, #355; surya's base named #361) and the face reads them. Left: derive-parts-in-base, about-across-bases, device-template-follow.

Opened
: 2026-11-17

Rank
: 20


<a id="feed-device-bases"></a>
### docs pulls each registered device base's parts over HTTPS in CI and derives support_status; stale or missing shows as not known yet

Project
: linux-phone-oco/docs

Status
: done

Note
: Landed. Surya: when its rows have moved to surya-lab (data/parts.json non-empty), run: tad r device-base --device xiaomi-surya --base linux-phone-oco/surya-lab in the same change; until then docs keeps typing/deriving its status.

Opened
: 2026-11-17

Waits
: device-template-base

About
: commons-only


<a id="move-device-rows"></a>
### Move device rows to the device bases: backlog, research, decisions, log by device and project, test_runs and test_results

Project
: linux-phone-oco/docs

Status
: done

Note
: Both lanes moved: walleye (google-walleye-lab #15, docs #353) and surya (surya-lab, docs, 2026-11-17); rule: decision 2026-11-17-moving-a-lane.

Opened
: 2026-11-17

Waits
: device-template-base

About
: commons-only


<a id="launchers-per-device"></a>
### Lane launchers and briefs work in the device repository and ask its own base (tad q next, phone-queue); docs' lane-next stays for the general queue

Project
: linux-phone-oco/docs

Status
: done

Note
: Done in the moves: the walleye and surya coordinator briefs, phone-keeper.md, the walleye-keeper/research/builder and surya-keeper/research launchers and the waker work in the lab repository and ask its base (phone-next, lane-next --needs, phone-stands; ikb to record); docs' lane-next stays for general rows (needs --device).

Opened
: 2026-11-17

Waits
: move-device-rows

About
: commons-only


<a id="about-across-bases"></a>
### How a device row names a docs component or feature: the about rule works within one base

Project
: linux-phone-oco/docs

Status
: open

Note
: Purpose: a device base's rows can name a docs component or feature, so progress joins across bases; idealkb (ikb) and docs decide it together. | Open: proposal is docs:ID in text and a local components list in the device base seeded from docs; decide with the first device base. Owner: idealkb (ikb) with docs.

Opened
: 2026-11-17

Rank
: 30

About
: commons-only


<a id="device-template-base"></a>
### device-template gets a tad base: tables.toml following idealkb, the parts contract (status, evidence, date), next and phone-queue queries, ikb

Project
: linux-phone-oco/docs

Status
: done

Note
: Landed 2026-11-17 (linux-phone-oco/device-template #4, read back from main): data/ (12 empty tables), tables.toml (own: backlog + needs/proof/rank, devices, parts, test_runs, test_results), idealkb 0.9.1 pin with machine = test-run, devicebase.toml (template date, parts = 1: the contract docs validates), records backlog/backlog-status/backlog-needs/part/device/test-run, queries phone-queue/phone-next/parts (no --device: the base is the device), CI tad.yml (check + canon/render fresh), Makefile, README/AGENTS. device.toml untouched. surya-lab and google-walleye-lab are not changed: their keepers take it with move-device-rows. Next: feed-device-bases reads data/parts.json of each base against parts = 1.

Opened
: 2026-11-17

About
: commons-only


<a id="gather-into-device-base"></a>
### devlab gather files a device's runs and results into its own base

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: devlab gather files into the lab's own base when it has a devicebase.toml (same test-run record; filed() and derivations from the lab; land lands the lab alone); --docs keeps the old path; the output says where it filed. lab-tools #82, devlab rebuilt into ~/.local/bin. Dry check on a scratch walleye base: run filed, test_runs/test_results rows present.

Opened
: 2026-11-17

Waits
: move-device-rows

About
: commons-only


<a id="device-template-follow"></a>
### How a device repository takes later changes of device-template beyond idealkb's generic files

Project
: linux-phone-oco/docs

Status
: done

Note
: Route changed by decision 2026-11-18-device-layer-from-docs: device bases follow the device layer from docs (device-layer-in-docs), the template is a follower (template-follows-docs), the labs follow docs (surya-follows-template, walleye-follows-template). Proof: graph-drift.sh layer lines ok. Done, found 2026-12-23 in orchestration's pass over unranked items: Its proof steps are done: template-follows-docs, surya-follows-template, walleye-follows-template (graph-drift layer lines ok).

Opened
: 2026-11-17

About
: commons-only


<a id="fastboot-found-by-serial-or-port"></a>
### fastboot: a phone out of fastboot found by its serial or USB port, else gone from USB

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: Done 2026-11-17 (lab-tools PR 81, f904196), asked by walleye-coordinator: after a boot try devlab took surya's postmarketOS gadget (18d1:d001) and a shared address for walleye's Linux while walleye had left USB. Now only a USB device carrying the phone's serial, or one on the USB port it sat on in fastboot (remembered at STATE/CODENAME/usb-port), answers for it; ping and vendor:product alone are gone; nothing found after three minutes is said as gone from USB, needing hands. Installed. Sign: walleye's manifest shares surya's USB address 172.16.42.1 - when Linux runs on both, devlab phone must tell them apart (by interface/port), not by address.

Opened
: 2026-11-17

About
: dl-safe


<a id="bringup"></a>
### bringup: the host tool that makes a device's first boot images (boot image pack, unpack, swap, check; initramfs)

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: Decided 2026-11-17 (decision 2026-11-17-bringup-in-lab-tools): lpoco-bringup, a workspace member of lab-tools run as 'lpoco bringup' under one roof - the lpoco dispatcher (lpoco-dispatcher), one pin, one release - Rust with argenv, wrapping mkbootimg/avbtool and crates for cpio, compression and dtb. Replaces walleye's eight build/check scripts; device facts in device.toml [boot]. Steps: lpoco-dispatcher, bringup-image-v0, -swap, -initramfs, -pin-and-hooks, -release, lpoco-rename-lab-tone, lpoco-mcp-one-door. Next: lpoco-dispatcher with bringup-image-v0. Done, found 2026-12-23 in orchestration's pass over unranked items: All its steps are done: lpoco-dispatcher, bringup-image-v0, -swap, -initramfs, -pin-and-hooks, -release, lpoco-rename-lab-tone, lpoco-mcp-one-door.

Opened
: 2026-11-17

About
: bringup


<a id="bringup-image-v0"></a>
### bringup image info|unpack|pack|check for header v0, packed byte for byte as mkbootimg

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: Landed in lab-tools PR 85 (https://github.com/linux-phone-oco/lab-tools/pull/85): crate lpoco-bringup (lib+bin, argenv, family version 0.1.7, release-plz version_group), image info|unpack|pack|check for header v0, [boot] from device.toml; proof bringup-pack-matches-mkbootimg green (pack equals mkbootimg byte for byte, check fails a wrong ramdisk offset and passes the right one). Decision 2026-11-17-bringup-image-header-layer. Next, own items: swap, initramfs, pin-and-hooks, release; the device template's [boot] table with CHANGE values.

Opened
: 2026-11-17

Needs
: build

Device
: google-walleye

Proof
: bringup-pack-matches-mkbootimg

About
: bringup


<a id="bringup-image-swap"></a>
### bringup image swap: one part of a control image replaced, the AVB hash footer kept, and what differs said

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: Built and landed (lab-tools#110): lpoco-bringup image swap CONTROL --out IMG [--ramdisk|--kernel|--dtb|--cmdline]; proof bringup_swap_s0_reproduces_control passes. Bisect series and lz4 kernel are bringup-bisect-series.

Opened
: 2026-11-17

Blocked by
: bringup-image-v0

Needs
: build

Device
: google-walleye

Proof
: bringup-swap-s0-reproduces-control

Rank
: 8

About
: bringup


<a id="bringup-initramfs"></a>
### bringup initramfs build: a reproducible newc cpio, the gadget address as a variable, xz or gzip by the device

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: Replaces build-initramfs.sh. Test: from the walleye spec (busybox, /init, udhcpd.conf, device nodes) the archive is byte for byte what the kernel's gen_init_cpio -t 0 makes, then compressed with the codec the device names (xz for the 4.4 kernel, gzip otherwise; fixed settings, same bytes twice). The NET=43 rewrite becomes a variable in the template (172.16.{net}.1, the ECM MAC byte) and a build that leaves the old address behind fails. Crates: cpio, flate2, xz2. The QEMU self-test stays shell until a second device needs it.
Done 2026-11-18: lab-tools #114 (lpoco-bringup initramfs build), byte-identical to gen_init_cpio -t 0 against the real oracle, 6+ tests, programmer-reviewed; built by lab-tools-builder, landed by orchestration once main was green again (release #113 added host's missing 0.3.5 changelog).

Opened
: 2026-11-17

Needs
: build

Device
: google-walleye

Proof
: bringup-cpio-matches-gen-init-cpio

Rank
: 9

About
: bringup


<a id="device-template-names-bringup"></a>
### The device template names bringup and ships a [boot] table in device.toml

Project
: linux-phone-oco/device-template

Status
: dropped

Note
: AGENTS.md says where a device's first-boot images are made (lab-tools bringup, followed by pin, never a scripts folder of its own, never an edit of the tool); device.toml gets [boot] in pmOS deviceinfo's words and [tools] bringup = pin, every value marked CHANGE; a bringup hooks folder with an example; data/upstreams.json seeded with a lab-tools upstream beside idealkb and device-template (tad q upstreams shows it); idealkb's update-pins learns the [tools] line. Proof: a fresh lab made from the template runs 'bringup image check' on a stock boot.img with the manifest alone, and the weekly pin bump opens a pull request when bringup releases. Folded 2026-12-23 into device-template-says-osfact: the template describes a lab as walleye's is now (osfact, parts, a kernel list), [boot] with it.

Opened
: 2026-11-17

About
: bringup


<a id="bringup-pin-and-hooks"></a>
### bringup follows by pin and extends by hooks: [tools] version check, manifest-named step hooks, a library API a rust-script can use

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: Landed in lab-tools PR 88 (squash on main). Proof bringup-refuses-wrong-pin: bringup/tests/pin_and_hooks.rs (pin refusal, matching pin, parts hook changes ramdisk, failing/missing hook stops) and rust_script_step.rs (rust-script example through the library); cargo test --workspace passed in CI. Library docs cover pack, check, pin, hooks; there is no swap yet (not built), so none is documented.

Opened
: 2026-11-17

Blocked by
: bringup-image-v0

Needs
: build

Device
: google-walleye

Proof
: bringup-refuses-wrong-pin

Rank
: 3

About
: bringup


<a id="bringup-release"></a>
### bringup is released by release-plz (a bringup-vX.Y.Z tag) and installs on a lab host from the tag

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: Done: cargo install --git --tag per package, proven by bringup-installs-from-tag against 0.2.0 (lab-tools #90, read back from main f4e55b0).

Opened
: 2026-11-17

Blocked by
: lpoco-dispatcher

Needs
: build

Device
: google-walleye

Proof
: bringup-installs-from-tag

Rank
: 4

About
: bringup


<a id="derive-parts-in-base"></a>
### A device base derives its parts' measured fields from its own runs (a derive-parts record that devlab gather runs)

Project
: linux-phone-oco/device-template

Status
: open

Note
: After the move a device's runs are filed into its own base, while parts.measured/measured_run were derived by docs from docs' test_results (derive-support-status) and only seeded at the move. Without a derive in the base, parts.measured stays as seeded. Needs which test proves what of a part (docs' tests table is general): the base reads it, or carries the proof per test. devlab gather already runs every derive-* record of the place it files into.

Opened
: 2026-11-17

Rank
: 30

About
: commons-only


<a id="lab-tools-family-names"></a>
### devlab takes the family name (lpoco-...) when device repositories install it, keeping devlab as another name

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: Superseded 2026-11-17 by the one-roof decision: the rename is lpoco-rename-lab-tone, behind lpoco-dispatcher.

Opened
: 2026-11-17

Waits
: devlab first pinned or installed by a device repository

About
: bringup


<a id="lpoco-dispatcher"></a>
### lpoco: the dispatcher - lpoco NAME runs lpoco-NAME, one version for the family, list and completions

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: Landed in lab-tools PR 83 (https://github.com/linux-phone-oco/lab-tools/pull/83): lpoco NAME runs lpoco-NAME, refuses mixed versions, list/--version/completions/man from the argenv declaration, one family version (decision 2026-11-17-lpoco-family-version). Proof: tests lpoco_runs_subcommand_by_path, lpoco_refuses_mixed_versions in lpoco/tests/dispatch.rs. Next: lpoco-rename-lab-tone, bringup-image-v0.

Opened
: 2026-11-17

Needs
: build

Device
: google-walleye

Proof
: lpoco-runs-subcommand-by-path

About
: bringup


<a id="lpoco-rename-lab-tone"></a>
### devlab becomes lpoco-lab (lpoco lab), tone lpoco-tone; the old names stay as other names

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: Landed in lab-tools #86: packages lpoco-lab and lpoco-tone, second [[bin]] keeps devlab and tone running the same code; one family version 0.1.7 (release-plz version_group). Proof lpoco-lab-and-devlab-are-one-program: devlab/tests/one_program.rs (identical --help and --version for both names; lpoco list shows lab, health, tone, bringup at one version). Next: sweep the ~450 references in small changes.

Opened
: 2026-11-17

Blocked by
: lpoco-dispatcher

Needs
: build

Device
: google-walleye

Proof
: lpoco-lab-and-devlab-are-one-program

Rank
: 1

About
: bringup


<a id="lpoco-mcp-one-door"></a>
### lpoco mcp: one MCP server for the family, every subcommand's tools under its name, old names kept

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: done: lab-tools#87; proof lpoco-mcp-lists-every-family-tool (lpoco/tests/mcp.rs) green; read back from main

Opened
: 2026-11-17

Blocked by
: lpoco-rename-lab-tone

Needs
: build

Device
: google-walleye

Proof
: lpoco-mcp-lists-every-family-tool

Rank
: 2

About
: bringup


<a id="docs-phone-items-to-lanes"></a>
### Open docs items that need a phone go onto that phone's own queue (its base), or say they wait for a phone

Project
: linux-phone-oco/docs

Status
: done

Note
: Done 2026-11-18 (orchestration-renewed): devlab-fastboot-boot-reads-slots, floor-dsps-never-started, floor-read-holders, floor-no-ignore-unused, mic-ucm-capture, microphone and sleep-measured-once are done; health-suspend-cycle keeps its build part (needs=build, rank 1) and its phone proof goes to surya-lab's queue through the surya coordinator.

Opened
: 2026-11-17

About
: commons-only


<a id="lpoco-lab-argenv"></a>
### lpoco-lab's command line declared once with argenv (devlab's clap moves over)

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: landed lab-tools #98 (a365eb2), read back from main; proof devlab/tests/help.rs. Left: declared env still read by std::env::var in flash/provision/watch/phone/hear/device (route through the contract); 'lpoco-lab help X' gone; tone still on clap.

Opened
: 2026-11-17

Needs
: build

Device
: google-walleye

Rank
: 2

About
: bringup


<a id="lpoco-names-sweep"></a>
### The old names (devlab, tone, devlab-health, the MCP tool names) swept to lpoco ones in small changes, the aliases kept until the sweep ends

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: Left by lpoco-rename-lab-tone (lab-tools #86): ~450 references across AGENTS.md, READMEs, briefs, device.toml comments, launchers, devlab-watch@ units and scripts still say devlab or tone. Sweep one repository per change after lpoco-mcp-one-door lands; the second [[bin]] aliases go only when a grep across linux-phone-oco finds no old name in use.
Built with the programmer subagent's review (ideal-agent:programmer) before landing; nothing that needs the author's hands or a root rule change (the coordinator, 2026-11-18).
2026-11-18: slices landed and read back: lab-tools #99, #100; docs #400; device-template #12; surya-lab #166 (9 files, the lane's yes); google-walleye-lab #100 (10 files, the lane's yes). Left, staying as they are on purpose: history rows and research; the keeper-run and try/build scripts in both labs (the lanes said no); lab host files and devlab-watch@ (the lab's, through lpoco-host). Left to build: lab-tools' own source strings and comments (~340 refs) and lpoco lab mcp --help ('devlab's door'). The devlab and tone aliases stay while the scripts call them.
Done 2026-11-18 (orchestration): lab-tools #104 made the messages tell the reader to type lpoco-lab (kept so by a test). What still says devlab in lab-tools stays on purpose: internal names - temp dirs, the 10-devlab.preset file written onto phones (renaming it changes phone state), the ~/.config/devlab and state paths, DEVLAB_* variables; 78 source comments; the README line 'devlab's door'. Count on main at 44a3948: 44 strings, 78 comments, none of them a command a reader types. The devlab and tone aliases stay while the lanes' scripts call them. Removing the aliases is its own item, when a grep finds no caller.

Opened
: 2026-11-17

Needs
: build

Device
: google-walleye

Rank
: 6

About
: bringup


<a id="devlab-tone-on-argenv"></a>
### devlab and tone declare their command lines with argenv, not clap

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: Practice 43: a program on clap moves to argenv when it is next changed; devlab changed 2026-11-17 (lab-tools 71, 72, 79, 80, 81) and still parses with clap, as does tone; lpoco-health already moved. Each subcommand and env var (DEVLAB_ROOT, LAB_AGENT, --device) declared once; completions and man from the declaration; behaviour unchanged, the 59 devlab tests and the guard's still pass. Write it through ideal-agent's programmer subagent (write-code-by-the-canon), reviewed before land. Orchestration's. Done, found 2026-12-23 in orchestration's pass over unranked items: Done in fact: lpoco-lab-argenv, lpoco-tone-argenv and lpoco-lab-env-through-argenv are done ('the last clap in the family').

Opened
: 2026-11-17

About
: dl-reaches


<a id="lpoco-host"></a>
### lpoco host: the lab host prepared from the lab's and each device's declarations - udev access for gadget serials, host modules, the host's own tools at their pins; plan by default, prepare now to change

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: Done 2026-11-18 (orchestration-renewed): both acceptance halves passed on walleye as the lab user, no root. Block: walleye lab PR 70. Tty: walleye lab PR 182 - banner2 from slot b, gadget 1d6b:0104 SerialNumber walleye-first-boot (kernel log 10:26:47 CET), /dev/ttyACM0 root:users 0660 with the uaccess ACL, a plain cat read 2805 bytes, 29 WALLEYE-BANNER lines, banner-check passed. It took lpoco 0.6.0's gadget_group (lab-tools #129, lab-machine #48) and the banner image writing its declared serial (the earlier walleye-banner serial never matched the rule; lpoco host check names such a serial since 0.6.1, #131). The rest of the host stays on lpoco-host-rest.

Opened
: 2026-11-17

Waits
: the tty half of the acceptance: walleye's pk5l (the mainline ACM shell; on the vendor kernel the ACM console is parked, decision 2026-11-17-walleye-ffs-console-parked), then the walleye keeper opens /dev/ttyACM0 as the lab user

Device
: google-walleye

Proof
: host/tests/plan.rs plan_grants_gadget_serial_and_changes_nothing (first, failing); then plan_lists_host_tools_at_pins_and_installs_nothing; acceptance: lpoco host prepare now on the lab, then the walleye keeper reads /dev/sda and /dev/ttyACM0 as the lab user

About
: lpoco-host


<a id="lpoco-host-rest"></a>
### lpoco host, the rest: lab group for headless, watcher units, cross targets, host commands, foreign rules named, NCM

Project
: linux-phone-oco/lab-tools

Status
: open

Note
: Purpose: the lab machine is prepared by lpoco host alone - headless group, watchers, cross targets, host commands, NCM - so no host piece is set up by hand. | 2026-11-18, lab-tools-builder: part (2b) done (lab-tools #146, main 9b0cd88): an enabled devlab-watch@ unit that is not running (systemctl --user is-active exits 3) is started by prepare; plan names it. Proof: host/tests/plan.rs an_enabled_but_stopped_watcher_is_started_and_a_running_one_is_left (seen failing first). Open: a probe that cannot run proposes nothing, silently. 2026-11-18, lab-tools-builder: part (6b) done (lab-tools #144, main 74c8b29): device.toml [[host.gadget]] net_address = "a.b.c.d/n" (IPv4 CIDR, needs net_name; a net_name twice in one device refused) adds the host's address on the phone's USB net as a link config for the manager the host runs, detected from /run: NetworkManager keyfile /etc/NetworkManager/system-connections/NAME.nmconnection (mode 0600, then nmcli connection reload) when /run/NetworkManager exists, else systemd-networkd /etc/systemd/network/70-NAME.network (then networkctl reload) when /run/systemd/netif exists, else plan names that none runs and writes nothing. Planned in the diff, written only by prepare now. Proof: host/tests/plan.rs a_named_usb_network_gets_the_hosts_link_config_in_the_format_of_the_manager_it_runs_and_only_with_the_verb (seen failing first: unknown field net_address). Limits: the NM directory is root-only, so an existing keyfile is unreadable to the lab user and is rewritten at each prepare (same content); manager and mode are inferred from the destination prefix in root_commands/file_mode, not carried on FileChange (reviewer's tidy-up). Earlier: parts (2),(3),(4),(5),(6 stable name) done (#133,#140,#138,#136,#142). Open: lab group for headless (lab.toml gadget_group exists, not defaulted); a linked but stopped devlab-watch@ unit is not restarted; lab-machine setup/devlab-watch.sh to remove once prepare ran on the lab; health/build.sh could read targets from the declaration; devlab could use the stable name/address once a device declares one; no device declares net_address yet, so no lab proof on a phone. 2026-11-24, lab-tools-builder: the silent probe is done, lab-tools #408 (released v0.48.12, #409, with lpoco-manifest 0.48.0 via #407): a watcher whose 'systemctl --user is-active' cannot tell (no systemctl, no user bus: any exit but 0 and 3) is said 'not measured' in plan and prepare, neither started nor taken for running (watch_plan returns the unknown instances). Proof host/tests/plan.rs a_watcher_whose_state_cannot_be_read_is_said_not_measured_not_taken_for_running (seen failing first). Still open (each its own part): lab group for headless (lab.toml gadget_group exists, not defaulted); lab-machine setup/devlab-watch.sh to remove once prepare ran on the lab (lab-machine's builder); health/build.sh reading targets from the declaration; devlab using the stable name/address once a device declares one (none declares net_address, so no lab proof on a phone). 2026-11-24, lab-tools-builder: (a) done, lab-tools #411 (released v0.48.13, #412): without gadget_group in lab.toml the nodes get the lab user's primary group (passwd gid -> /etc/group) with MODE 0660, so a headless host reaches them without a seat's uaccess; a declared gadget_group wins; a user whose group is unknown gets none and plan says 'gadget group: none declared ...'. Proof host/tests/plan.rs without_a_gadget_group_the_lab_users_own_primary_group_is_the_default (seen failing first) + 2 more, lib.rs primary_group test. (b) done, same PR: 'lpoco host targets' prints the declared cross targets once, one a line; health/build.sh with no argument builds for each of them (a given target is the only one built; none declared and none given is refused). Proof host/tests/plan.rs targets_names_each_declared_cross_target..., host/tests/build_script.rs (3, seen failing first). (c) NOT DONE, checks failed: the lab runs lpoco 0.48.11, not 0.48.12/13 - follow's last round: 'cannot fetch ...releases (HTTP 403)'. Cause read: gh on the lab is logged in only through the GH_TOKEN environment variable (gh auth status: '(GH_TOKEN)'), which the follow service's environment lacks, so follow asks api.github.com anonymously and the shared address is rate limited (curl without a token now: 403). The lab-machine setup/devlab-watch.sh is therefore left. Also plan shows only devlab-watch@surya-lab declared and running; walleye's lab declares no watch. Next: follow must not depend on a token it cannot get - a conditional request (If-None-Match; a 304 does not count against the rate limit) or a stored gh login (the author's); a build item for the follow item. devlab's stable address waits for a device that declares net_address. 2026-11-24, lab-tools-builder: (c) done after the hand step and the git-tag follow: the lab runs lpoco 0.48.14 (host, layer too), follow says up to date, host check exits 0, plan shows the watcher template 'as declared, nothing to do' and devlab-watch@surya-lab active. setup/devlab-watch.sh was already gone from lab-machine; what was left of the old setup, setup/systemd/devlab-watch@.service, is byte for byte the unit prepare installs (watch_unit_text): removed in grenudi/lab-machine #127 (read back from main: no devlab-watch file left). Still open: devlab using the stable name/address once a device declares net_address (none does).

Opened
: 2026-11-17

Waits
: a device declares net_address (none does); the rest landed

Waits kind
: none

Needs
: build

Device
: xiaomi-surya

Proof
: per part, a plan test from fixtures that lists it and changes nothing without the verb; this run: part (2), devlab-watch@ user units planned for every device found, lab-machine setup/devlab-watch.sh named as replaced

Rank
: 9

About
: lpoco-host


<a id="lpoco-host-help"></a>
### lpoco-host --help prints its usage (argenv), as ikb and land do

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: Landed in lab-tools #93, released as lpoco-v0.2.2: --help and -h print the usage (arguments and environment read from the argenv declaration) in lpoco, lpoco-host, lpoco-bringup, lpoco-health; lpoco-tone and devlab already did (clap). Proof: help_prints_the_usage_and_exits_0 in each crate's tests/help.rs, failing first. Unblocks the lpoco-host acceptance: install 0.2.2.

Opened
: 2026-11-17

Needs
: build

Device
: google-walleye

Proof
: lpoco-host-help-prints-usage

Rank
: 1

About
: bringup


<a id="lpoco-host-script-tools"></a>
### lpoco host finds script tools (land, agent-env, oco-work) by rev and says what it found, and the devices glob takes a list

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: Seen writing lab.toml (lab-machine #36): plan says land 'found not found' and oco-work 'not installed' though both are in ~/.local/bin, since scripts print no --version and a script pin needs version (0.1.0 set as a label, rev is the real pin), so check fails for both. devices is one glob, so the clones are named [gs]*-lab. The land pin clones the private grenudi/lab-machine over https, which needs credentials. Failing test first: a fixture script tool pinned by rev is found on PATH and judged by its rev (a stamp the install writes, or the content hash), not by --version; devices accepts a list. Or land and agent-env learn --version (owners: lab-machine, ideal-agent).
Also (2026-11-17, orchestration): plan read the shared google-walleye-lab clone, detached at an old commit without [host], and so planned no udev rule at all. A device declaration read from a working clone drifts with that clone; read it from the repository's origin/main (git show after a fetch), or say which commit was read and how far it is behind.
Also: the off-the-pin advice for devlab and tone says to put ~/.cargo/bin before ~/.local/bin, but lpoco-host installs the family with --root ~/.local, so the advice should say to reinstall into ~/.local and remove any copy that shadows it.
Done 2026-11-18 (lab-tools #95, read back): script tools are judged by a rev stamp (~/.local/share/lpoco-host/rev-NAME, written by prepare now), not by --version; devices takes a list of globs; the off-the-pin advice says to reinstall into ~/.local. Proof host/tests/plan.rs. Left over: lpoco-host-reads-origin-main; the land pin clones the private grenudi/lab-machine over https and needs credentials. (Status set by orchestration: docs #393 meant to set done but landed without it.)

Opened
: 2026-11-17

Needs
: build

Device
: google-walleye

Proof
: lpoco-host-finds-script-tools

Rank
: 1

About
: bringup


<a id="lab-devlab-to-pin"></a>
### The lab's devlab (and tone) move from 0.1.0 in ~/.local/bin to the family pin 0.2.1, between surya keeper runs

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: Done 2026-11-17 23:12 in the surya lane's window (keeper idle, lease released): the 0.1.0 copy is kept as ~/.local/bin/devlab-0.1.0; lpoco-lab and lpoco-tone are cargo-installed at lpoco-v0.2.1 with --root ~/.local; devlab-watch@surya-lab was restarted and is active; lpoco host check shows devlab, tone and the family at 0.2.1 (agent-env and land still FAIL: lpoco-host-script-tools). devlab --version now prints lpoco-lab 0.2.1. cargo warns that devlab/src/main.rs and tone/src/main.rs are each in two bin targets; harmless, gone when lpoco-names-sweep ends the aliases.

Opened
: 2026-11-17

About
: bringup


<a id="lpoco-host-reads-origin-main"></a>
### lpoco host reads each device declaration from origin/main, or names the commit read and how far behind it is

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: Landed lab-tools #108 (15c7a7c), released v0.3.4. Proof: host test reads_each_device_from_origin_main_and_names_how_far_behind (seen failing first). version of script tools documented as label only.

Opened
: 2026-11-18

Needs
: build

Device
: google-walleye

Proof
: lpoco-host-reads-device-from-origin-main

Rank
: 7

About
: bringup


<a id="lpoco-tone-argenv"></a>
### lpoco-tone's command line declared once with argenv (the last clap in the family)

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: Landed in lab-tools #101, released in v0.3.1 (#97). Proof lpoco-tone-help-from-argenv: lab-tools tone/tests/help.rs, red first, 5 tests pass; programmer review fixed (out-of-range/zero rate and channels).

Opened
: 2026-11-18

Needs
: build

Device
: google-walleye

Proof
: lpoco-tone-help-from-argenv

Rank
: 4

About
: bringup


<a id="lpoco-lab-env-through-argenv"></a>
### lpoco-lab reads its declared environment through the argenv contract, not std::env::var

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: Landed in lab-tools #103 (fd1163d): the five declared env vars are read once in cli.rs; proof lpoco-lab-env-read-once seen failing, then green. Known: a non-UTF-8 HOME counts as unset; empty DEVLAB_ROOT exits 2 for every command.

Opened
: 2026-11-18

Needs
: build

Device
: google-walleye

Proof
: lpoco-lab-env-read-once

Rank
: 5

About
: bringup


<a id="suspend-irq-quiet-check"></a>
### Suite check suspend-irq-quiet: interrupts across one suspended cycle stay under a threshold

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: From surya-lab's backlog (floor research; the surya coordinator asked orchestration's builder, 2026-11-18). A generic check in lab-tools health/suite/checks/ with its row in docs tests (ikb test): reads /proc/interrupts before and after one 15 s s2idle cycle and fails above the threshold, printing the top three sources. The threshold comes from the manifest's [health] (set from floor-entry-trace's reading); unset, the check says not measured, never a guessed number. It suspends only with an RTC wake alarm set and the watchdog armed (phone-keeper.md's rule, surya-lab log 2026-11-18-sign-defused-watchdog); if either cannot be had, it skips saying why. The builder writes and tests it off the phone; putting it on the phone is the keeper's.
Built 2026-11-18: lab-tools #106 (v0.3.3), proof health/tests/suspend_irq_quiet.rs, made-up files only, not run on a phone. Left for the surya keeper: set suspend_irq_max (from floor-entry-trace) and suspend_guard (the way-back.sh check command) in surya's [health] and put the check on the phone; until both are set it skips. (Status set by orchestration: #412 meant to set done, but ikb backlog-status with --project linux-phone-oco/lab-tools matched no row and said nothing; the record now refuses that.)

Opened
: 2026-11-18

Needs
: build

Device
: xiaomi-surya

Proof
: suspend-irq-quiet

Rank
: 5

About
: deep-sleep


<a id="bringup-bisect-series"></a>
### bringup bisect FILE: a declared series of swaps (walleye's s0, s0n, s1, s2, s3), and the lz4 frame kernel part

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: Built and landed (lab-tools#123, 0bb6fdf on main): lpoco-bringup image bisect SERIES --out DIR; a TOML series (control, [[image]] name/kernel/dtb/ramdisk/cmdline/lz4/footer), each image counted against the control; proof bringup_bisect_runs_declared_series passes. Not done: walleye's own series file and retiring build-bisect.sh/check-bisect.sh in google-walleye-lab (walleye side); a real stock control not yet run through it; the family release follows release-plz.

Opened
: 2026-11-18

Needs
: build

Device
: google-walleye

Proof
: bringup-bisect-runs-declared-series

About
: bringup


<a id="release-plz-one-version"></a>
### Every release of the lpoco family bumps the version and tags what landed: no changelog-only release under an existing version

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: landed lab-tools #116 and #119; proof: release-tags-every-change, release_plz_ignores_its_own_release_commits (lpoco/tests/release_family.rs). release-plz.toml release_commits lists feat|fix|perf|refactor|docs|test|build|ci, so its own 'chore: release' commit opens no next release PR. Main's changelog test was green again after #117. Not yet seen live: release PR #118 (v0.3.7, opened before the fix) is still open and unmerged; after it merges no further release PR should open - the orchestration reads that back.
Live read-back 2026-11-18 (orchestration): landed release #118 (v0.3.7), then its follow-up #120. Main CI green after #120, and no release PR open 3 minutes later. The loop is gone (#119). The split is not: #118 again left bringup and host changelogs to a follow-up, and main was red between the two. Queued as release-plz-one-pr.

Opened
: 2026-11-18

Needs
: build

Device
: google-walleye

Proof
: release-tags-every-change

Rank
: 1

About
: bringup


<a id="release-plz-one-pr"></a>
### A family release is one release PR that writes every member's changelog; main never red between two

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: landed lab-tools#121; proof test a_release_where_one_member_changed_writes_every_changelog. Next release PR is the real read-back.

Opened
: 2026-11-18

Needs
: build

Device
: google-walleye

Proof
: release-pr-writes-every-changelog

Rank
: 1

About
: bringup


<a id="host-lab-toml-from-main"></a>
### lpoco host reads lab.toml from lab-machine's origin/main, as it reads each device.toml

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: Done 2026-11-18: lab-tools #127 (released v0.5.0, #128). lpoco host reads lab.toml through the same declared_text as device.toml: origin/main, rev named, differing working file ignored. Proof: host/tests/plan.rs reads_lab_toml_from_origin_main_and_ignores_a_working_file_that_differs (seen failing on 0.4.0 pins, then passing; 12 plan tests pass).

Opened
: 2026-11-18

Needs
: build

Device
: xiaomi-surya

Proof
: a plan test from a fixture clone whose working lab.toml is behind origin/main: the plan reads origin/main's pins and says which rev it read, the working file ignored

Rank
: 1

About
: lpoco-host


<a id="host-gadget-group"></a>
### lpoco host gives each declared gadget node a group the lab user already holds, so access does not wait on the seat's uaccess ACL

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: Landed in lab-tools PR 129 (main 6530e82): lab.toml gadget_group adds GROUP and MODE 0660 to each gadget rule line; check says the group and that the lab user is in it (list or primary gid). Proof: host/tests/plan.rs rule-line, check and primary-gid tests, seen failing first. Next: release (release-plz PR not open yet), then add gadget_group = "users" to lab-machine/lab.toml (its owner) and run lpoco host prepare now; then walleye's next z try reads /dev/ttyACM0 as the lab user.

Opened
: 2026-11-18

Needs
: build

Device
: google-walleye

Proof
: a plan test from fixtures: the rule line carries GROUP and MODE 0660 from lab.toml beside TAG+=uaccess; check says which group and that the lab user is in it; then walleye's next z try reads /dev/ttyACM0 as the lab user (walleye lab's queue)

Rank
: 2

About
: lpoco-host


<a id="host-undeclared-gadget-serial"></a>
### lpoco host check names a gadget that enumerated with a serial no device declares

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: Done in lpoco-host 0.6.1 (lab-tools PR 131/132): proof tests check_names_a_gadget_that_enumerated_with_a_serial_no_device_declares and check_does_not_report_a_gadget_whose_serial_a_device_declares. Not yet run on the lab against a live log; pin the lab to 0.6.1 by prepare now.

Opened
: 2026-11-18

Needs
: build

Device
: google-walleye

Proof
: a check test from a fixture kernel log: a 1d6b gadget with SerialNumber walleye-banner while device.toml declares walleye-first-boot is reported (device, serial seen, serial declared, when); a declared one is not

Rank
: 1

About
: lpoco-host


<a id="host-watch-declared"></a>
### lpoco host watches only the devices whose device.toml asks to be watched

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: Landed lab-tools #135, released v0.7.0 (#134), read back from main. Open for others: surya-lab device.toml needs [host] watch = true before the lab's prepare.

Opened
: 2026-11-18

Needs
: build

Device
: google-walleye

Proof
: a plan test from fixtures: a device with [host] watch = true gets its devlab-watch@ instance enabled; one without it gets none, and an enabled instance of a device that no longer asks is named in the plan (never stopped silently); surya-lab's device.toml declaring watch = true is the lane's change, read from origin/main

Rank
: 1

About
: lpoco-host


<a id="phone-side-pieces"></a>
### Phone-side pieces under the roof: carried by the lab-tools package, named by token in device.toml, a stale copy named by lpoco host check

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: Decision 2026-11-18-phone-side-pieces-under-the-roof. Steps: phone-pieces-drift-named (its failing test first), health-reports-pieces, lpoco-awake; then surya-awake-from-package on the phone. The manifest's one schema is manifest-one-schema (decision 2026-11-18-device-manifest-schema-from-rust). Done, found 2026-12-23 in orchestration's pass over unranked items: All steps done: phone-pieces-drift-named, health-reports-pieces, lpoco-awake, and surya-awake-from-package (done in surya-lab, read 2026-12-22).

Opened
: 2026-11-18

Waits
: surya resumes: its lab-tools steps are done (phone-pieces-drift-named, health-reports-pieces, lpoco-awake); only surya-awake-from-package on the phone is left

Needs
: build

Device
: xiaomi-surya

Proof
: host/tests/phone_pieces.rs check_names_a_stale_phone_piece and check_names_a_package_off_its_pin_and_passes_a_current_phone pass; acceptance: on the lab, lpoco host check names no stale piece of surya while surya holds the wake lock from the package, with no /usr/local/bin/devlab-usb-awake

About
: dt-any-phone


<a id="phone-pieces-drift-named"></a>
### lpoco host check names a stale phone-side piece, from the phone's last gathered report

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: Landed in lab-tools PR 165 (7b4a36a): lpoco host check names a stale or missing phone-side piece and a package off the pin, from the device's newest tests/results/*.jsonl at origin/main. Proof: host/tests/phone_pieces.rs (3 tests, seen failing first, now pass). Not built: lpoco lab naming the same at every change's end - see phone-pieces-drift-in-lab.

Opened
: 2026-11-18

Needs
: build

Device
: xiaomi-surya

Proof
: host/tests/phone_pieces.rs check_names_a_stale_phone_piece, check_names_a_package_off_its_pin_and_passes_a_current_phone (to write, failing first)

Rank
: 6

About
: phone-side-pieces


<a id="health-reports-pieces"></a>
### lpoco-health reports what lab pieces the phone holds: each package's version and each declared file's git blob id

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: Done: lab-tools PR 150 (feat(health): lab-pieces check reports each declared file's blob id and package version), read back from main; released with the family after 0.12.1. The phone's report is proven once surya-awake-from-package puts the suite on surya. Next: phone-pieces-drift-named reads it.

Opened
: 2026-11-18

Needs
: build

Device
: xiaomi-surya

Proof
: health/tests/pieces_report.rs under LPOCO_HEALTH_ROOT: a made-up phone with one declared file and one package reports both rows with the blob id git hash-object gives for that file (to write)

Rank
: 5

About
: phone-side-pieces


<a id="lpoco-awake"></a>
### The lab phone's keep-awake as lpoco-health awake: a unit in the package, gates named by device.toml, its generic check

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: Landed lab-tools PR 148 (3ac4c46): lpoco-health awake [--once], unit lpoco-awake.service and check 93-awake.sh in the package, [health] awake_gates in devlab. Proof health/tests/awake.rs (4 tests, seen failing first). Not yet on a phone: surya-awake-from-package enables the unit, retires the hand copy and moves /etc/devlab-allow-autosleep to /etc/lpoco/allow-autosleep; suite put does not enable the unit. Release PR from release-plz not seen yet.

Opened
: 2026-11-18

Needs
: build

Device
: xiaomi-surya

Proof
: health/tests/awake.rs under LPOCO_HEALTH_ROOT: the lock written always; with allow-autosleep, released when the UDC state is not configured and held again when the gate reports unsafe (to write); acceptance: surya-awake-from-package

Rank
: 4

About
: phone-side-pieces


<a id="manifest-one-schema"></a>
### device.toml declared once in Rust: one manifest crate all lpoco programs read, unknown fields refused everywhere, its JSON Schema projected per release

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: 2026-11-18, lab-tools-builder: done (lab-tools #179, main 20e99da). lpoco-manifest crate holds device.toml's types once, deny_unknown_fields everywhere; devlab Device::parse, host parse_device and Boot::parse read it; draft-07 schema projected to manifest/device.schema.json (lpoco-manifest schema). Proof: manifest/tests/schema.rs a_misspelled_table_is_refused (seen failing first against devlab's Device), schema_is_current, every_lab_manifest_validates (surya, walleye, template fixtures). Review follow-ups, open: validate fixtures against the schema with a draft-07 validator; schema marks device/connection optional but devlab requires them; fixtures are copies that drift from the lab repos (read the real ones in CI); host::parse_device still re-reads values by hand and bringup/src/pin.rs reads [tools] loosely; manifest/CHANGELOG.md is hand-written; device-template file with every field's doc beside it not made.

Opened
: 2026-11-18

Needs
: build

Device
: xiaomi-surya

Proof
: manifest/tests/schema.rs a_misspelled_table_is_refused ([[flash.overlays]] refused - fails against today's devlab Device), schema_is_current (the committed schema equals the projection), every_lab_manifest_validates (surya, walleye and template fixtures) (to write, the first failing first)

Rank
: 7

About
: phone-side-pieces


<a id="bringup-generic-init"></a>
### The bring-up init under lpoco bringup: configfs gadget (ECM, ACM, mass storage window), DHCP, shell and the FunctionFS ACM console, from the device's data

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: Done (orchestration, 2026-11-19): the generic init is shipped in seven slices - lab-tools #183, #185, #186, #188, #190, #192, #195 (released through v0.21.0): [boot.gadget] init and files, the read-only log window, ShellWord, lpoco-ffs-acm (MIT OR Apache-2.0 on the author's word) and console = "ffs". Walleye's selftest-initramfs.sh passed with the generated init in a scratch copy. The adoption is walleye-init-from-roof (walleye's lane); the lab-tools leftovers are bringup-init-finish.

Opened
: 2026-11-18

Needs
: build

Device
: google-walleye

Proof
: google-walleye-lab build/selftest-initramfs.sh (QEMU, dummy_hcd) passes with the init lpoco bringup makes from walleye's device.toml and none of walleye's own init files (to adapt)

Rank
: 8

About
: phone-side-pieces


<a id="surya-awake-from-package"></a>
### surya keeps awake by the package's lpoco-awake: the hand copy and its overlay gone

Project
: linux-phone-oco/surya-lab

Status
: done

Note
: Done in surya-lab's own base, where the item of the same id carries the proof (read 2026-12-22).

Opened
: 2026-11-18

Blocked by
: lpoco-awake

Needs
: phone

Device
: xiaomi-surya

Proof
: the generic awake check passes across a reboot, lpoco host check names no stale piece of surya, and no suspend loop for an hour on USB (dmesg PM: suspend entry count 0)

About
: phone-side-pieces


<a id="surya-manifest-schema"></a>
### surya's device.toml names the pinned schema and its CI checks it

Project
: linux-phone-oco/surya-lab

Status
: done

Note
: One #:schema line at the top, pinned to the lpoco release surya follows; a CI step validates (lpoco lab manifest check or taplo lint). Handed 2026-12-23 to surya-lab's own base (from before the labs had bases): its coordinator files it there if still true. Done, not only handed on (surya's coordinator, 2026-12-23): device.toml's first line names the schema pinned to lpoco-lab-v0.63.0 and surya-lab's CI reads it with the newest lpoco-lab; its proof tested with 0.63.1 - main's file accepted, a [helth] typo refused naming the line.

Opened
: 2026-11-18

Blocked by
: manifest-one-schema

Needs
: build

Device
: xiaomi-surya

Proof
: surya-lab CI fails a branch whose device.toml misspells a table, and passes main

About
: phone-side-pieces


<a id="walleye-manifest-schema"></a>
### walleye's device.toml names the pinned schema and its CI checks it

Project
: linux-phone-oco/google-walleye-lab

Status
: dropped

Note
: Moved to google-walleye-lab's own base on 2026-11-25 (same id), where walleye's builder reads its queue; this docs row was invisible to it. The template's piece is device-template #44.

Opened
: 2026-11-18

Blocked by
: manifest-one-schema

Needs
: build

Device
: google-walleye

Proof
: google-walleye-lab CI fails a branch whose device.toml misspells a table, and passes main

About
: phone-side-pieces


<a id="walleye-init-from-roof"></a>
### walleye's boot images take the init lpoco bringup makes; its own init variants retire

Project
: linux-phone-oco/google-walleye-lab

Status
: dropped

Note
: Moved to google-walleye-lab's own base on 2026-11-25 (same id), where walleye's builder reads its queue; this docs row was invisible to it. The template's piece is device-template #44.

Opened
: 2026-11-18

Blocked by
: bringup-generic-init

Needs
: build

Device
: google-walleye

Proof
: build/selftest-initramfs.sh passes with the roof's init; the next keeper boot shows the gadget serial walleye-first-boot

About
: phone-side-pieces


<a id="template-manifest-schema"></a>
### The template's device.toml is the generated one, naming the pinned schema, and its CI checks it

Project
: linux-phone-oco/device-template

Status
: done

Note
: 2026-11-25, lab-tools-builder: done (device-template #44). device.toml's first line is #:schema URL of lpoco-lab-v0.53.2's device.schema.json; bin/check-device-toml.sh requires that pin and reads the file with the pinned release and the newest. Proof: tests/ci/check-device-toml.sh, 13 cases, the pin and newest cases seen failing first; CI check passed on the PR. Moving the pin to a newer release is a one-line edit. Not done: no draft-07 validator runs, only lpoco-lab's types (same as the manifest-one-schema follow-up).

Opened
: 2026-11-18

Blocked by
: manifest-one-schema

Needs
: build

Device
: google-walleye

Proof
: device-template CI validates device.toml against the schema of the pinned release

Rank
: 1

About
: phone-side-pieces


<a id="device-template-idealkb-0-14"></a>
### device-template follows idealkb 0.14.0 (pinned at 0.9.1)

Project
: linux-phone-oco/device-template

Status
: done

Note
: Done 2026-11-18: device-template main pins idealkb 0.14.0 (PR #17, build: ideal-knowledge-base 0.14.0, landed by the idealkb update-pins run while this item was in work; read back: idealkb.toml version 0.14.0, installer pins ikb 0.6.1, tad and check workflows green on 7a49c83, make verify passes twice with nothing rewritten). tables.toml already had the 0.14 fields; only its generic-part comments differ from 0.14.0's, left as the base's own. PR #16 (the same bump, left open by update-pins as 'base changed a generic file') is superseded and still open.

Opened
: 2026-11-18

Needs
: build

Device
: google-walleye

Proof
: idealkb.toml pins 0.14.0 and the base's verify (tad check, make verify) passes on main


<a id="surya-lab-idealkb-0-14"></a>
### surya-lab follows idealkb 0.14.0 (pinned at 0.9.1)

Project
: linux-phone-oco/surya-lab

Status
: done

Note
: Done by idealkb's update-pins: surya-lab PR 221 (build: ideal-knowledge-base 0.14.0) merged; 220 closed as superseded.

Opened
: 2026-11-18

Needs
: build

Device
: xiaomi-surya

Proof
: idealkb.toml pins 0.14.0 and the base's verify (tad check, make verify) passes on main


<a id="google-walleye-lab-idealkb-0-14"></a>
### google-walleye-lab follows idealkb 0.14.0 (pinned at 0.9.1)

Project
: linux-phone-oco/google-walleye-lab

Status
: done

Note
: Done by idealkb's update-pins: google-walleye-lab PR 213 (build: ideal-knowledge-base 0.14.0) merged; 212 closed as superseded.

Opened
: 2026-11-18

Needs
: build

Device
: google-walleye

Proof
: idealkb.toml pins 0.14.0 and the base's verify (tad check, make verify) passes on main


<a id="upstream-forks"></a>
### Our own forks of each upstream we patch: fixes worked and proven there, carried until upstream takes them, mailed as working patches by the author

Project
: linux-phone-oco/docs

Status
: in-progress

Note
: Decision 2026-11-18-upstream-forks. Forks live under grenudi (grenudi/sxmo-utils, grenudi/linux; transferred from the org); three fixes written on topic branches (sxmo series of 3, kernel RFC series of 4), each waiting on its phone proof; the author's word on each mail.

Opened
: 2026-11-18

Rank
: 20


<a id="upstreams-lane"></a>
### Start the upstreams lane: one lane coordinator for the forks and every outgoing series

Project
: linux-phone-oco/docs

Status
: in-progress

Note
: Purpose: one lane coordinator carries every fork and outgoing series towards upstream, so no patch waits without an owner. | Lane coordinator upstreams-coordinator started 2026-11-18. Forks: grenudi/sxmo-utils (mirror of sr.ht ~mil/sxmo-utils), grenudi/linux (fork of sm7150-mainline/linux). Where each series stands: sxmo series of 3 (lab 6432ef9, tagged lab-20261118.1 for the apk) - apk asked of orchestration (lab-tools sxmo-utils-lab-apk), then surya-lab surya-sxmo-suspend-series; kernel RFC of 4 (grenudi/linux topic/pmic-wdt-wake-in-suspend e123d3bff) - surya-lab surya-kernel-pmic-wdt then surya-pmic-wdt-proof (also blocked by surya-unreachable-after-try4), google-walleye-lab walleye-kernel-pmic-wdt then walleye-pmic-wdt-proof; both asked of surya-coordinator and walleye-coordinator. Retired: deviceprofile/xiaomi-surya deleted on the fork (its profile files equal upstream 1fd7822). Not done: the fork's master is 303c755, behind upstream 1fd7822 (a push to master is refused by the guard; left to orchestration). Next: on each proof's pass, prepare the exact send (format-patch, cover letter, get_maintainer; kernel with Assisted-by: LLM and the author's Signed-off-by) for the author's word through the Top Coordinator. 2026-11-18 walleye (google-walleye-lab PR 236, image z9): the PMIC watchdog bit 20 s after arming, but the bite powered the phone off rather than restarting it, so a hand power cycle was needed. Walleye decision 2026-11-18-walleye-no-pmic-bite-until-reset-type; research lab PR 238. The series writes S2_CTL=0x07 (hard reset) once at probe, with no S2 EN clear, wait or read-back. The kernel series is not mailable until a fix makes the bite restart; that fix joins the series as a patch of its own. The wake-in-suspend half still waits on walleye suspending at all. 2026-11-18 the sxmo lab apk is out (lab-tools PRs 168/169/172, docs #499): sxmo-utils 1.18.1_p20261118-r0 and 18 subpackages are in the lab-tools aarch64 index, built from lab-20261118.1. surya-sxmo-suspend-series asked of surya-coordinator (install as sxmo-utils@lab; proofs suspend-retry-backs-off, sensors-after-suspend). For each new lab tag on grenudi/sxmo-utils, this lane also pushes the matching sxmo-utils-v tag in lab-tools by hand, which starts the apk build. 2026-11-18 ~17:50Z: surya went silent (no USB, no address) after the sxmo-utils@lab install (surya-lab surya-silent-after-sxmo-apk). The sxmo series is held, with no mail, until the keeper's reading is in. The lane's packaging read: the NM and polkit rootfs files equal Alpine 3.24 r4's (sha512); post-install scripts only print; udev rules unchanged since 1.18.1. Differences: -common no longer pulls modemmanager, mmsd-tng or vvmd (edge r5 layout); scripts are master 1fd7822, 51 commits beyond 1.18.1, plus ours. Sent to surya-coordinator. Hold lifted 2026-11-18: surya-lab PR 262 read the silence as a cable event (usb0 carrier down 15:36-17:47Z, the author had unplugged it; no suspend or reboot). ModemManager and sxmo-utils@lab are installed, NetworkManager did not take usb0, and the suite is healthy (44 pass, 0 fail, 6 not measured: no SIM). The sxmo series is not implicated. Next: surya's attended suspend proofs (suspend-retry-backs-off, sensors-after-suspend) with the fuse armed; on a pass, the send is prepared for the author's word. 2026-11-18: walleye parked its PON register items (lab PR 272). The lane researched the reset type itself (research pmic-wdt-reset-type) and added kernel patch 5/5, f5bb57d27 on grenudi/linux: set the S2 type with S2 disabled, then read it back. Surya was asked to build its kernel from f5bb57d27 and to read S2_CTL before an attended bite. research/upstream-forks/2026-11-18/patches/linux still holds the 4-patch export: it is regenerated at send time. 2026-11-18 surya's PON read (surya-lab PR 269, kernel at e123d3bff, before /dev/watchdog0 was opened): S2_CTL 0x856 = 0x07, S2_CTL2 0x857 = 0x00 (S2 not enabled at rest), 0x85a = 0x07. So on pm6150 the type write lands even without 5/5. Surya's attended bite tests the type itself; a restart there clears the gen2 path on pm6150. Walleye's 'written while S2 runs' cause stays open for walleye. Next: surya rebuilds at f5bb57d27 with dyndbg, then the attended read and bite. 2026-11-18 18:55Z surya on f5bb57d27 (pmicwdt+ #4, dyndbg on): probe OK; firmware's original S2_CTL = 0x01 (warm reset); the driver set 0x07 and the read-back passed. So 5/5 works on pm6150 (not yet bitten). Hazard sent to surya-coordinator: on this kernel the PMIC wdt is /dev/watchdog0, and surya-lab sleep/way-back.sh hardcodes watchdog0 as the APSS fuse, so the fuse would arm the device under test. way-back.sh should pick by identity (surya-lab's to fix); pmic-wdt-way-back.sh already does. 2026-11-18 18:57Z surya's PMIC bite RESTARTED the phone (pass: pmic-wdt-bites on pm6150; surya-lab PR 276). Finding: S2 stays enabled across the bite restart, so the next boot (calls+, no pm8916_wdt) looped every ~35 s until a full power-off from eOS recovery (surya-lab PR 278). Added patch 6/6, 8b2283da3: stop on reboot and unregister (LLVM W=1 and checkpatch clean, untested on hardware). A bite itself can't be cleared by a driver: after a bite, the next boot must carry pm8916_wdt. Rule suggested to surya; the cover letter must say it. Series at 6 patches; still to prove: pmic-wdt-wakes-in-suspend (surya), and walleye's bite on 8b2283da3 (parked). 2026-11-19: inventory of what we carry (docs #566): nothing is mailable without the author's SoB; nearest are tas2562 slot length, PMIC wdt gen2, walleye dts (dt checks: #568, #573, #576). The clk.c boot warning is cleared from the series: display-side, item dsi-pll-lock-failed-sm7150 (#594). sxmo series WITHDRAWN: SourceHut's terms bar LLM-written content (#580); author's yes to 2026-11-19-hardware-test-layer (#586); grenudi/sxmo-utils archived, surya back on Nura's sxmo-utils; no longer waiting on surya's sxmo proofs; the author may send his own patches by hand. Still held: PMIC wdt series, for pmic-wdt-wakes-in-suspend (surya) and walleye's bite at 8b2283da3 (parked). dt-check: lab-tools v0.22.1, image publish pending. 2026-11-19 05:40: PMIC wdt gen2 v1 prepared on next-20261118 (docs #604, research/upstream-forks/2026-11-19/pmic-wdt-gen2-v1/ with SEND-NOTES): 6 patches, fixes first (reset type with S2 disabled, Fixes 066951ca33ce; stop on reboot), binding with pm6150+pm8998 fallback, gen2 driver, pm8998 and pm6150 dts nodes; suspend patch and wakeup-source left for a later series. W=1, checkpatch (only SoB missing), dt_binding_check and CHECK_DTBS with nodes enabled: clean. Assisted-by dropped (next rejects it); disclosure sentence in each changelog and the cover letter. Waits on: the author's re-author + SoB and his word; walleye's test of patch 1 on PM8998 is the one hardware gap the cover letter names. The old 4-patch export of 2026-11-18 is removed. 2026-11-19: the author on gen2 v1: "Yes, test first" - unsent until a Pixel 2 bite with patches 1 and 2 shows a restart (walleye queues it attended for his next lab visit); then the cover letter's testing paragraph is updated and it goes back to him.

Opened
: 2026-11-18

Rank
: 20

About
: upstream-forks


<a id="sxmo-utils-lab-apk"></a>
### sxmo-utils from our fork as a lab apk: an APKBUILD forked from Alpine's, all subpackages, source the fork's lab tag, signed, installed as sxmo-utils@lab

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: Declaration landed (lab-tools PR 157); built, signed and published by the package conveyor 2026-11-18 (see sxmo-utils-lab-apk-deliver): sxmo-utils 1.18.1_p20261118-r0 and every subpackage at https://linux-phone-oco.github.io/lab-tools/, installed in a clean Alpine 3.24 aarch64. Not done here: installing it on surya as sxmo-utils@lab (nothing on a phone from this session); the phone proof suspend-retry-backs-off waits on that install.

Opened
: 2026-11-18

Needs
: build

Device
: xiaomi-surya

Proof
: suspend-retry-backs-off

About
: upstream-forks


<a id="host-install-atomic"></a>
### lpoco host prepare installs each tool by writing a new file and renaming it into place

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: Landed in lab-tools #162 (read back from main): prepare writes each tool, rev stamp and watcher unit beside the old file, fsyncs, renames over it (replace_file in host/src/main.rs). Proof: host test a_script_running_while_prepare_replaces_it_finishes_with_its_old_text, seen failing first. Cargo installs land by cargo's own temp-and-rename, not covered by a test.

Opened
: 2026-11-18

Needs
: build

Device
: xiaomi-surya

Proof
: a host test: a script tool being run while prepare replaces it finishes with its old text (the new file is renamed over, never written in place); cargo installs likewise land by rename

Rank
: 5

About
: lpoco-host-rest


<a id="test-bisect-parallel-flake"></a>
### bringup_bisect_runs_declared_series fails in a parallel workspace run, passes alone

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: 2026-11-19, lab-tools-builder: cause found: the test ran 'lz4 -dc' on the frame plus the appended dtb behind it; lz4 1.11.1 exits 34 (ERROR_frameType_unknown) on that trailing garbage and under load wrote 0 bytes to stdout. Seen failing first (diagnostic run 1 of the loop: 0 bytes, status 34, 246-byte kernel). Fixed (lab-tools #241, main d44af06): the test cuts the dtb off before decoding and asserts lz4 succeeds. Proof: cargo test -p lpoco-bringup --test bisect 30 runs in a row, cargo test --workspace 20 runs in a row at default parallelism, all passed.

Opened
: 2026-11-18

Needs
: build

Device
: google-walleye

Proof
: cargo test --workspace passes 20 runs in a row with default parallelism

Rank
: 4

About
: bringup


<a id="test-hold-parallel-flake"></a>
### hold::tests::the_phone_is_held_by_one_change_at_a_time fails in a parallel workspace run, passes alone

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: 2026-11-19, lab-tools-builder: the 20-in-a-row proof is reached with the bisect flake fixed (#241, main d44af06): cargo test --workspace 20 runs in a row, default parallelism, all passed.

Opened
: 2026-11-18

Needs
: build

Device
: xiaomi-surya

Proof
: cargo test --workspace passes 20 runs in a row with default parallelism

Rank
: 4


<a id="sxmo-utils-lab-apk-deliver"></a>
### Build, sign and publish the sxmo-utils lab apk as the sxmo-utils@lab repository

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: Delivered 2026-11-18. Conveyor v1.2.1 (v1 moved; PRs conveyor 19, 20): alpine.yml copies the APKBUILD's whole folder, keeps the live repository's other packages in the one signed APKINDEX, derives the front page and verify from it, installs the APKBUILD's makedepends in the signing container before the key, and refuses a deploy that would lose a live package; its own test (tests/alpine/run.sh, CI job alpine) runs the steps on two fixture packages. lab-tools PRs 168 (packaging/sxmo-utils/conveyor.toml, second packages job, tag sxmo-utils-v1.18.1_p20261118 pushed by hand), 169 (APKBUILD build()), 172 (restored 168/169 after #170 put the files back). Proof: lab-tools Packages run 44322521483: 19 packages verified against the committed key, https://linux-phone-oco.github.io/lab-tools/ offers lpoco-health 0.15.1 and sxmo-utils 1.18.1_p20261118-r0 (every subpackage listed), both installed in a clean Alpine 3.24 aarch64 from the page's own lines. Next: the phone takes it (apk add sxmo-utils from that repository tagged @lab) - the phone proof suspend-retry-backs-off.

Opened
: 2026-11-18

Needs
: build

Device
: xiaomi-surya

Proof
: suspend-retry-backs-off

Rank
: 4

About
: sxmo-utils-lab-apk


<a id="phone-pieces-drift-in-lab"></a>
### lpoco lab names a stale phone-side piece at every change's end, from the report it reads back

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: 2026-11-18, lab-tools-builder: done (lab-tools #170, main 27bd466). lpoco-lab test and health name a stale phone piece after the run, from the report just read back, judged by lpoco_host::stale_lines (shared with lpoco host check). Proof: host/tests/phone_pieces.rs the_lab_names_a_piece_off_main_from_the_report_it_reads_back (seen failing first) and the_lines_name_a_package_off_its_pin. Not tested end to end against a phone: devlab's wiring (health.rs name_stale_pieces) has no test of its own. Note: the commit named is now the oldest holding the stale blob (changes host check output). Report-name ordering checked: names are YYYYMMDD-HHMMSS, so the greatest sorts newest.

Opened
: 2026-11-18

Needs
: build

Device
: xiaomi-surya

Proof
: a test in lab-tools lpoco/tests (to write, failing first): after a change the lab output names a piece off main

Rank
: 6

About
: phone-pieces-drift-named


<a id="host-plan-unreadable-not-new"></a>
### lpoco host records each root file it installs, so plan reads an unreadable one as up to date

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: 2026-11-18, lab-tools-builder: done (lab-tools #173, main a4d4a3e). prepare records the git blob id of each root file it installs in ~/.local/state/lpoco-host/installed (lines 'HASH DST'), after every root command succeeded; plan reads a file under a folder the lab user may not enter (PermissionDenied) by that record: up to date when it matches, else planned as an install and worded 'unreadable, not known yet', never '(new)'. Proof: host/tests/plan.rs a_root_file_the_lab_user_cannot_read_is_judged_by_the_hash_recorded_at_its_last_install (seen failing first). Not done, now host-record-from-check: the lab has no record until the next prepare, so the first plan on it still names 50-lpoco.rules 'not known yet' and the first prepare reinstalls it (one sudo); a passing lpoco host check does not write the record; plan does not tie 'up to date' to the share check passing. The test assumes the suite does not run as root (mode 000 does not stop root).

Opened
: 2026-11-18

Needs
: build

Device
: xiaomi-surya

Proof
: host plan tests from fixtures: (1) a root file under an unreadable directory, whose staged content hashes to the hash recorded at its last install, is planned up to date with 0 root commands; (2) changed staged content is planned as a root install; (3) with no record, it is named as unreadable and not known, never '(new)'; (4) prepare now records the hash after each root install it runs

Rank
: 5

About
: lpoco-host-rest


<a id="template-classifies-its-files"></a>
### device-template names every file it has: generic (followed) or made-once (laid at creation); the skeleton followed, the hardware files left to idealkb

Project
: linux-phone-oco/device-template

Status
: done

Note
: Landed in device-template #26: made-once names the 18 seed files; every other file is followed from idealkb (its generic at the pin) or docs (device-layer/, v0.17.0); its own generic list is gone. The skeleton (Makefile, bin/install-tad.sh, the workflows, .gitignore, tests/health/README.md) stays made-once for now: moving it into docs' device-layer/ needs tad's pin job (tad-engine consumers) to keep a second copy of bin/install-tad.sh current. Proof: research/device-template/2026-11-18/template-drift.sh TEMPLATE IDEALKB DOCS says ok for classified and one-source.

Opened
: 2026-11-18

Proof
: docs research/device-template/2026-11-18/template-drift.sh device-template ideal-knowledge-base: its classified and one-source lines say ok (today 18 unclassified files, 3 with two sources)

About
: device-template


<a id="template-releases"></a>
### device-template releases by release-please from v0.1.0, and a lab's devicebase.toml names the release it follows

Project
: linux-phone-oco/device-template

Status
: done

Note
: Closed, not done: decision 2026-11-18-device-layer-from-docs supersedes the route - the template releases nothing and is followed by nothing; docs' release carries the device layer and update-pins follows docs (device-layer-in-docs, template-follows-docs).

Opened
: 2026-11-18

Blocked by
: template-classifies-its-files

Proof
: gh release list -R linux-phone-oco/device-template shows v0.1.0, and template-drift's pin line reads it for a lab pinned to it

About
: device-template


<a id="template-drift-in-ci"></a>
### template-drift's classified check runs in the template's CI; the labs' checks are graph-drift's (docs, daily)

Project
: linux-phone-oco/device-template

Status
: open

Note
: Purpose: the template's classified check runs on every template change, so a new lab never inherits drift that is found only later. | Reshaped again: template-drift.sh now reads the template, idealkb and docs (TEMPLATE IDEALKB DOCS) and keeps classified and one-source; the lab checks are graph-drift's. To run in the template's CI it needs clones or tags of idealkb and docs at the template's two pins (git fetch of the two repositories' tags); the check itself can be the same script, seeded as a made-once file or kept in docs and run from there.

Opened
: 2026-11-18

Blocked by
: template-classifies-its-files

Proof
: a test PR to the template adding an unclassified file fails its CI with a line naming it

Rank
: 30

About
: device-template


<a id="template-followed-by-update-pins"></a>
### The hourly update-pins moves a lab's template pin as it moves idealkb's: the template lists its consumers, each bump lands through the lab's CI

Project
: linux-phone-oco/device-template

Status
: done

Note
: Closed, not done: decision 2026-11-18-device-layer-from-docs supersedes the route - the template releases nothing and is followed by nothing; docs' release carries the device layer and update-pins follows docs (device-layer-in-docs, template-follows-docs).

Opened
: 2026-11-18

Waits
: grenudi/ideal-knowledge-base item follow-source-from-pin (follow.sh and update-pins read their source from the pin file)

Blocked by
: template-releases

Proof
: the first template release after v0.1.0 reaches surya-lab and google-walleye-lab as one bot PR each, landed by their CI, with template-drift exit 0 after

About
: device-template


<a id="surya-follows-template"></a>
### surya-lab follows docs' device layer and device-template's skeleton files: devicebase.toml names source = linux-phone-oco/docs and a version, its list copy gone, check.yml and tests/health/README.md taken

Project
: linux-phone-oco/surya-lab

Status
: done

Note
: Done: surya-lab PR 258 - devicebase.toml pins linux-phone-oco/docs 0.17.0, device markers in tables.toml; read back from main. Left for the lane: surya-lab still carries the template's old root 'generic' file (walleye removed its copy in PR 267).

Opened
: 2026-11-18

Blocked by
: device-layer-in-docs

Needs
: build

Device
: xiaomi-surya

Proof
: research/base-graph/2026-11-18/graph-drift.sh: layer-pin, layer-owner, layer-follow ok for surya-lab

About
: device-template


<a id="walleye-follows-template"></a>
### google-walleye-lab follows docs' device layer: devicebase.toml names source = linux-phone-oco/docs and a version, its list copy gone, its rust job in its own workflow, stale PR 208 closed

Project
: linux-phone-oco/google-walleye-lab

Status
: done

Note
: Done: google-walleye-lab PR 267 - devicebase.toml pins linux-phone-oco/docs 0.17.0, device tables between the device markers, the old generic list gone, checks passing; read back from main.

Opened
: 2026-11-18

Blocked by
: device-layer-in-docs

Needs
: build

Device
: google-walleye

Proof
: research/base-graph/2026-11-18/graph-drift.sh: layer-pin, layer-owner, layer-follow ok for google-walleye-lab

About
: device-template


<a id="bringup-steps"></a>
### Bring-up steps as data: every step that makes Linux run on a machine, generic in docs, each device's status claimed in its own base, a guidebook and helpers made from it

Project
: linux-phone-oco/docs

Status
: open

Note
: Decided 2026-11-18-bringup-steps-generic-in-docs-status-in-each-base (research bringup-steps-landscape). The pieces are the items about bringup-steps, unranked for the author.

Opened
: 2026-11-18

Blocked by
: bringup-steps-schema,bringup-steps-seed,feed-device-steps,walleye-steps-claimed

Proof
: research/bringup-steps/2026-11-18/bringup-chain-walleye.sh passes in docs: tad q bringup-chain --device google-walleye lists walleye's steps in order, each proven one with its proof and run, none unknown (fails today: no query bringup-chain)

Rank
: 30

About
: commons-only


<a id="bringup-steps-schema"></a>
### The bring-up step tables in docs: bringup_steps, bringup_step_edges, step_status, the records bringup-step and bringup-edge, and the query bringup-chain

Project
: linux-phone-oco/docs

Status
: done

Note
: Landed: tables bringup_stages (the stage list as rows, so it changes with ikb bringup-stage and no schema change), bringup_steps, bringup_step_edges, step_status (declared only; a feed fills it); records bringup-step, bringup-edge (refuses a cycle, a self-edge, a group mixing hard and soft), bringup-stage; query bringup-chain [--device] with a computed ready/waits. Reviewed by the programmer subagent (group-name collision, UNION for the depth walk, stage tie, device guard fixed). tad check: 37 tables; make verify twice clean. Test research/bringup-steps/2026-11-18/bringup-chain-walleye.sh: was 'no query bringup-chain'; with the schema and seed it gets 26 steps in order and fails only for lack of claims (walleye kernel-reaches-init is unknown, not done): walleye-steps-claimed and feed-device-steps make it pass.

Opened
: 2026-11-18

Proof
: tad check passes with the three tables; tad r bringup-edge refuses an edge that closes a cycle; tad q bringup-chain answers with no device (every status unknown)

About
: bringup-steps


<a id="bringup-steps-seed"></a>
### Seed the generic steps: 26 steps and 37 edges from walleye's real chain, surya's road checked against it

Project
: linux-phone-oco/docs

Status
: done

Note
: Landed: 8 stages, 26 steps and 37 edges recorded through ikb bringup-stage, bringup-step and bringup-edge (research/bringup-steps/2026-11-18/seed.sh, rerunnable). tad q bringup-chain lists 26 steps in order: stock-measured, stock-facts-read, slot-state-known and initramfs-gadget-emulated at depth 0, bootloader-unlocked at 1 (a soft need on stock-measured: an unlock may wipe the stock system), health-suite-runs last at 12; every status unknown until a base claims. Stages are rows of bringup_stages (prepare, boot, console, kernel, power, storage, userspace, lab), the draft awaiting the author's word: change them with ikb bringup-stage, no schema change. tad check passes; make verify twice clean.

Opened
: 2026-11-18

Blocked by
: bringup-steps-schema

Proof
: tad q bringup-chain lists 26 steps, bootloader and stock steps at depth 0, health-suite-runs last; tad check passes

About
: bringup-steps


<a id="steps-contract"></a>
### The steps contract in the template: a steps table, the record step, contract steps = 1 in devicebase.toml, data/steps.json empty, in the template's followed files

Project
: linux-phone-oco/device-template

Status
: done

Note
: Done: docs 0.18.0 carries the contract (device-layer/ steps table, records/step.sql, generic); the hourly follow landed it at 21:01-21:02 CET in device-template, surya-lab and google-walleye-lab (each at docs 0.18.0, tad check passes, tad r step writes one row, a status outside the six is refused; verified on main in a fresh clone). docs' feed reads data/steps.json from a base that says steps = 1. Each base still needs that one line in its own devicebase.toml (the pin file is never laid) with its first claim: the lanes' items walleye-steps-claimed and surya-steps-claimed.

Opened
: 2026-11-18

Blocked by
: bringup-steps-schema

Proof
: in the template, tad check passes with an empty steps table; tad r step --step shell-on-console --status done --proof X --run Y writes one row and refuses a status outside the six

Rank
: 1

About
: bringup-steps


<a id="feed-device-steps"></a>
### Pull each device base's steps into step_status: records/feed-device-steps.sql and a device-steps-unknown fallback in bin/run-feeds.sh

Project
: linux-phone-oco/docs

Status
: done

Note
: Landed: records/feed-device-steps.sql, device-steps-unknown.sql, run-feeds.sh runs both per device, bin/test-feed-device-steps.sh in make verify (fake base of the device layer alone: claim read, unclaimed unknown, invalid unknown with why, claimed twice counts once, unknown step's claim dropped and named, no steps = 1 and unreadable base unknown with why). Against the real bases today (no data/steps.json, no steps = 1) every step reads unknown, 'could not be read (HTTP 404 on data/steps.json)'. Run against a fake walleye base with its 26 claims (claims-walleye.sh through tad r step): bringup-chain-walleye.sh passes its order, count and six proven-step checks and fails at the last, 'walleye steps not known yet' - the 80 steps of the phone stages (plus linux-runs) that walleye's base does not claim. daily-phone.sh passes its shape half and fails for every device, 77 of 77 steps not done, until the base claims.

Opened
: 2026-11-18

Blocked by
: bringup-steps-schema,steps-contract

Proof
: run against a base without steps = 1, every step of that device is unknown with the reason; against google-walleye-lab after its claims, research/bringup-steps/2026-11-18/bringup-chain-walleye.sh passes

Rank
: 2

About
: bringup-steps


<a id="walleye-steps-claimed"></a>
### walleye claims its bring-up steps in its own base, from its records

Project
: linux-phone-oco/google-walleye-lab

Status
: dropped

Note
: Moved to google-walleye-lab's own base on 2026-11-25 (same id, rank 6), where walleye's builder reads its queue; the spec (claims-walleye.sh in research/bringup-steps/2026-11-18/) went with it. 2026-11-26: google-walleye-lab #1147 claims the whole chain (test-layer-boots open, not measured yet); after make feeds, research/bringup-steps/2026-11-18/bringup-chain-walleye.sh passes: 116 steps in order, proven steps with proof and run.

Opened
: 2026-11-18

Blocked by
: steps-contract,walleye-follows-template

Needs
: build

Device
: google-walleye

Proof
: research/bringup-steps/2026-11-18/bringup-chain-walleye.sh passes in docs after make feeds

About
: bringup-steps


<a id="surya-steps-claimed"></a>
### surya claims its bring-up steps in its own base, from its records (its road: a booting distribution, the image steps not-needed)

Project
: linux-phone-oco/surya-lab

Status
: done

Note
: Done in surya-lab's own base, where the item of the same id carries the proof (read 2026-12-22).

Opened
: 2026-11-18

Waits
: surya resumes (surya is paused)

Blocked by
: steps-contract,surya-follows-template

Needs
: build

Device
: xiaomi-surya

Proof
: tad q bringup-chain --device xiaomi-surya in docs shows health-suite-runs done with run 2026-11-17-1550-lpoco-health-v017, and no step unknown but pmic-bound and charger-online

About
: bringup-steps


<a id="bringup-guidebook"></a>
### The guidebook rendered from the steps: docs/guidebook.md by make render, a chapter per stage, each step's done-when, needs, proof, helper or gap, guide, and a column per device

Project
: linux-phone-oco/docs

Status
: done

Note
: Landed 2026-11-18 (PRs 548, 551, 554): docs/guidebook.md rendered by make render from the steps (bin/render-pages.sh, bin/guidebook.jq), 113 steps in 20 chapters with needs and enables off the edges and world gaps marked; the devices side by side is the face's steps view (bin/face-steps, lens view steps), the front page's Bring-up steps and Bring-up guide tabs lead to both and the tables; tests bin/test-bringup-pages.sh, test-face-steps.sh, test-face-guide.sh in make verify. A column per device stays in the face view, not in the guidebook.

Opened
: 2026-11-18

Blocked by
: bringup-steps-seed

Proof
: make verify fails when docs/guidebook.md is stale against the rows, and the page lists the 26 steps in bringup-chain's order with every hard need before its step

About
: bringup-steps


<a id="bringup-steps-helpers"></a>
### The helper map: lpoco bringup steps reads docs' chain and names, per step, its lpoco command or the gap

Project
: linux-phone-oco/lab-tools

Status
: open

Note
: Purpose: each bring-up step shows which lpoco command does it or that none does yet, so gaps become items and bringup-step-runner has its helpers. | Today: image pack/check/swap/bisect, initramfs build, lab fastboot, flash, provision, suite. Gaps: UART, banner, shell, dmesg map, PMIC, charger, storage. Each gap filled becomes its own item.

Opened
: 2026-11-18

Blocked by
: bringup-steps-seed

Proof
: a test in lab-tools: every helper named in docs' bringup_steps is a subcommand lpoco --help lists at the pinned release, and lpoco bringup steps --device google-walleye prints the gaps

Rank
: 20

About
: bringup-steps


<a id="bringup-step-runner"></a>
### Research: a runner that walks a device's ready steps - helper, then proof, then the claim in its base; a step that changes the phone queued to its keeper

Project
: linux-phone-oco/lab-tools

Status
: open

Note
: Purpose: a device's ready bring-up steps run in order by one runner, with steps that change the phone queued to its keeper, so a lane's file only chains steps. | 2026-11-19, orchestration: built by decision 2026-11-19-procedures-chain-small-device-agnostic-steps - steps are small device-agnostic library functions keyed to bring-up step ids, values from device.toml/[layer]; a lane's file only chains them; one step type for lpoco-attended and bringup-step-runner.

Opened
: 2026-11-18

Blocked by
: bringup-steps-helpers,feed-device-steps

Proof
: a research row and a decision with what was rejected, and its failing test: the runner on a made-up device with two ready steps runs each helper and proof and writes two claims

Rank
: 30

About
: bringup-steps


<a id="milestones-step-terms"></a>
### Milestones name steps: step:ID@device in criteria, read from step_status by milestone-readiness

Project
: linux-phone-oco/docs

Status
: done

Note
: Landed: tad q milestone-steps [--milestone ID] reads every step:ID@DEVICE term of a milestone's criteria from step_status (a term is met when the base claims done or not-needed, else not; ready when all of a milestone's step terms are met; a step or device that is none errs naming it), and records/milestone.sql (ikb milestone) which milestones had none. bin/test-milestone-steps.sh in make verify, in a scratch copy through a fake base and the feed: a walleye milestone over step:kernel-reaches-init@google-walleye and step:shell-on-console@google-walleye reads unmet, partial still unmet, ready when both are done. The readiness rung stays a person's word; goal steps (never claimed) are milestones-name-goals.

Opened
: 2026-11-18

Blocked by
: feed-device-steps

Proof
: milestone-readiness counts a step term done only when step_status says done for that device; a walleye milestone 'reaches a shell' over step:shell-on-console@google-walleye reads ready

Rank
: 8

About
: bringup-steps


<a id="host-record-from-check"></a>
### lpoco host check writes the install record for a root file it proves in place, so the first plan after 0.15 asks no sudo

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: 2026-11-18, lab-tools-builder: done (lab-tools #175, main 9458bfa). A passing share check (every measured device passed, at least one measured) records the staged hash of the polkit rule, share unit and helper that plan could not read and has no record for; check and prepare both do it. A file recorded with other content stays a root install; a failing check records nothing. Proof: host/tests/plan.rs a_passing_share_check_records_the_rule_it_proved_and_a_failing_one_records_nothing (seen failing first) and a_passing_share_check_does_not_vouch_for_a_rule_recorded_with_other_content. share::probe takes the fake root so /run state is testable. Not done: plan wording 'up to date' tied to the file's check passing. Limit: check now writes the install record.

Opened
: 2026-11-18

Needs
: build

Device
: xiaomi-surya

Proof
: host plan test from fixtures: with no record and an unreadable rules folder, a passing share check records the staged hash and the next plan lists 0 root commands for it; a failing check records nothing

Rank
: 5

About
: lpoco-host-rest


<a id="restore-share-per-device"></a>
### Restore the per-device phone share (#164) and the 0.14.2 changelogs that #165 reverted

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: Landed lab-tools #177 (main 570fcc7), released v0.17.1 (#178). share.rs carries #164 again with #175's fs_root; its two-shares test passes (it did not exist on main, #165 removed it with the code). Reviewer's fix applied: a share in use is NotMeasured, not Ok. Not done: lpoco host plan on the lab against the installed helper; the [0.14.2] changelog sections stay lost, since check-changelog.sh refuses a changelog changed without a version.

Opened
: 2026-11-18

Needs
: build

Device
: google-walleye

Proof
: host/src/share.rs on main carries #164's per-share nft table and shared forwarding state again, with #175's recorded-rule change kept; a share test (two shares, stopping one leaves the other's table and forwarding) passes, and fails on today's main; lpoco host plan with the next release shows /usr/local/libexec/lpoco-share unchanged against the installed helper

Rank
: 1

About
: lpoco-host-rest


<a id="base-graph"></a>
### Every edge of the repository graph moved by a tool and checked, both ways: files down from one owner, changes up as items, rows up by feeds

Project
: linux-phone-oco/docs

Status
: in-progress

Note
: Purpose: every file, change and row moves between our repositories by a tool and is checked both ways, so no copy drifts (graph-drift.sh: 36 FAIL when filed). | Decided 2026-11-18-device-layer-from-docs (research base-graph-measured, base-graph-world). graph-drift.sh: 36 FAIL today. Steps: device-layer-in-docs, docs-own-statements-up, docs-tables-idealkb-part, graph-drift-daily, tad-pins-every-base, lpoco-pin-follows (lab-tools), fork-tracking-job, template-follows-docs and template-classifies-its-files (device-template), surya-follows-template, walleye-follows-template; idealkb's side as upstream items idealkb-slice-from-prefix, idealkb-skip-unchanged-slice, idealkb-own-needs-item, idealkb-exit3-sends-up; git-rhizoid's scope as rhizoid-scope-every-edge.

Opened
: 2026-11-18

Proof
: research/base-graph/2026-11-18/graph-drift.sh exits 0

Rank
: 20


<a id="device-layer-in-docs"></a>
### docs gives the device layer: device-layer/ holds the 10 statements and the marked device part of tables.toml (devices, parts, test_runs, test_results; steps when it lands), a generic list (#! pin = devicebase.toml, #! marker = device, #! from = device-layer/), and takes device-template's place in idealkb's ./sources

Project
: linux-phone-oco/docs

Status
: done

Note
: Done: docs serves device-layer/ (docs #514, #515, release v0.17.0); idealkb ./sources names linux-phone-oco/docs in place of device-template; device-template (#26), surya-lab (PR 258) and google-walleye-lab (PR 267) pin docs 0.17.0, so idealkb's hourly job keeps them current.

Opened
: 2026-11-18

Waits
: idealkb: ./sources names docs in place of device-template (the ikb session)

Proof
: research/base-graph/2026-11-18/graph-drift.sh: layer-owner and layer-follow ok for every device base

About
: base-graph


<a id="docs-own-statements-up"></a>
### docs' six own statements (about, decision, research, backlog, session-log, source) each go up to idealkb as an item or are dropped for idealkb's

Project
: linux-phone-oco/docs

Status
: open

Note
: Purpose: docs keeps no record statements of its own beside idealkb's, so fixes made in idealkb reach docs at the follow. | Decision 2026-11-18-device-layer-from-docs (4). decision.sql lacks --supersedes/--amends/--scope/--tracked-by since idealkb 0.14.0 (this decision set them with ikb set). What docs adds (--project, a place per row) is the likely item: a base holding several places' records.

Opened
: 2026-11-18

Proof
: research/base-graph/2026-11-18/graph-drift.sh: own-behind ok for docs; ikb decision --supersedes accepted in docs

Rank
: 30

About
: base-graph


<a id="docs-tables-idealkb-part"></a>
### docs' tables.toml carries idealkb's marked part, so new generic fields and rules reach it at the follow

Project
: linux-phone-oco/docs

Status
: open

Note
: Decision 2026-11-18-device-layer-from-docs (4); idealkb's gap tables-own-drift. docs' tables.toml has no idealkb:begin today.

Opened
: 2026-11-18

Proof
: research/base-graph/2026-11-18/graph-drift.sh: own-part ok for docs

Rank
: 30

About
: base-graph


<a id="graph-drift-daily"></a>
### graph-drift.sh runs daily in docs' CI and each FAIL line becomes an item for the edge's owner

Project
: linux-phone-oco/docs

Status
: open

Note
: Purpose: drift between our repositories is found every day and handed to the edge's owner, instead of waiting for someone to run graph-drift.sh. | Decision 2026-11-18-device-layer-from-docs (5). Read-only, needs gh and the clones it reads (or fetches).

Opened
: 2026-11-18

Proof
: a scheduled run of the workflow, red today with the 36 FAIL lines, green when every edge holds

Rank
: 30

About
: base-graph


<a id="tad-pins-every-base"></a>
### Every base that installs tad is on tad-engine's consumers list and at its latest release (docs' CI is on 0.6.0)

Project
: linux-phone-oco/docs

Status
: done

Note
: tad-engine's owner adds device-template, surya-lab, google-walleye-lab to consumers; the weekly job then moves docs too. Done: google-walleye-lab, surya-lab and device-template each pin tad 0.19.1, current, moved by tad-update-pins (rhizoid bump, read 2026-12-23).

Opened
: 2026-11-18

Proof
: research/base-graph/2026-11-18/graph-drift.sh: tad-pin ok for every base

About
: base-graph


<a id="lpoco-pin-follows"></a>
### lab.toml's lpoco pin is moved by a job when lpoco releases, or says why it holds

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: Decision 2026-11-18-device-layer-from-docs (5). lab.toml (grenudi/lab-machine) pins 0.15.0, lpoco-v0.17.0 tagged the same day. The pin is the lab machine's; the job is the later rhizoid tool-pin edge. Done: docs' rhizoid.graph.toml has an lpoco [[tool]] edge to grenudi/lab-machine, moved by rhizoid-bump (read 2026-12-23).

Opened
: 2026-11-18

Proof
: research/base-graph/2026-11-18/graph-drift.sh: tool-pin ok

About
: base-graph


<a id="fork-tracking-job"></a>
### A daily lab job fetches each fork's upstream into its tracking branch, test-merges every topic onto it and retires topics upstream carries (git cherry)

Project
: linux-phone-oco/docs

Status
: open

Note
: Purpose: each fork stays current with its upstream and drops topics upstream already carries, so our patches always apply to upstream as it is. | Decision 2026-11-18-device-layer-from-docs (6); the upstreams lane's. grenudi/sxmo-utils master is 4 behind sr.ht today.

Opened
: 2026-11-18

Proof
: research/base-graph/2026-11-18/graph-drift.sh: fork-track ok for grenudi/sxmo-utils and grenudi/linux

Rank
: 30

About
: upstream-forks


<a id="template-follows-docs"></a>
### device-template becomes a device base like the others: it pins idealkb and docs (devicebase.toml source/version), drops its generic list, keeps its made-once files

Project
: linux-phone-oco/device-template

Status
: done

Note
: Landed in device-template #26: devicebase.toml pins linux-phone-oco/docs 0.17.0 (source, version, own = []); the device tables sit between device:begin and device:end; follow.sh of idealkb laid onto it changes nothing. graph-drift.sh: layer-pin, layer-owner, layer-follow, layer-equal ok for device-template.

Opened
: 2026-11-18

Blocked by
: device-layer-in-docs,template-classifies-its-files

Proof
: research/base-graph/2026-11-18/graph-drift.sh: layer-pin, layer-owner ok for device-template; template-drift.sh classified ok

About
: device-template


<a id="bringup-chain-goal"></a>
### bringup-chain --goal STEP: a goal and what it needs, hard edges all the way down (what a daily-usable phone needs)

Project
: linux-phone-oco/docs

Status
: done

Note
: Landed: queries/bringup-chain.sql takes --goal STEP (the draft of research/bringup-steps/2026-11-18-phone-stages/queries, unchanged); bin/test-bringup-chain-goal.sh in make verify: the rows are the goal and its hard-edge closure (78 for daily-usable-phone: the 77 steps daily-phone.sh counts and the goal itself; 23 for linux-runs), the goal last, --goal of a no step errs naming it.

Opened
: 2026-11-18

Proof
: tad q bringup-chain --goal daily-usable-phone gives the 77 steps daily-phone.sh counts, and --goal nope errs naming the step

Rank
: 3

About
: bringup-steps


<a id="bringup-shape-check"></a>
### make verify checks the steps' shape: every stage has a step, every phone step is needed by complete-phone

Project
: linux-phone-oco/docs

Status
: done

Note
: Landed: bin/check-bringup-steps.sh in make verify (every stage has a step, the three goals exist, every phone step is needed by complete-phone; it names what is wrong). Proof in a scratch copy: an empty stage (ikb bringup-stage) and a loose step in camera failed it naming 'zz' and 'loose-step'; as landed it passes (20 stages, 106 steps).

Opened
: 2026-11-18

Proof
: in a scratch copy, adding a stage with no step (ikb bringup-stage) makes make verify fail naming it; as landed it passes

Rank
: 4

About
: bringup-steps


<a id="prior-art-query"></a>
### tad q prior-art --about S: a subject's prior art - its research, each cited source with what we take from it

Project
: linux-phone-oco/docs

Status
: done

Note
: Landed: tad q prior-art --about S (queries/prior-art.sql): each research about the subject and each source it cites with its title, url and takes; superseded research leaves the answer. bin/test-prior-art.sh in make verify: for bringup-steps 68 cited sources of its researches (landscape, coverage-map, phone-stages among them).

Opened
: 2026-11-18

Proof
: tad q prior-art --about bringup-steps lists the sources of bringup-steps-landscape, bringup-steps-coverage-map and bringup-steps-phone-stages, each with its takes

Rank
: 5

About
: bringup-steps


<a id="landscape-record"></a>
### A landscape record (ikb landscape), so a session can add a project or effort to the landscape

Project
: linux-phone-oco/docs

Status
: done

Note
: Landed: records/landscape.sql (ikb landscape --id --name --effort --what --for-us --link [--checked]; effort is the landscape's project column, --project being the place), bin/test-landscape-record.sh in make verify (adds a row, replaces by id, refuses a link not https, in a scratch copy). First rows: ubports-devices, halium, android-cts (the three the item named).

Opened
: 2026-11-18

Proof
: ikb landscape --id ubports-devices ... records a row and tad check passes

Rank
: 6

About
: bringup-steps


<a id="phone-components"></a>
### Components for the phone steps that have none: GNSS, GPU, battery and charging, keys, front camera; and a component record

Project
: linux-phone-oco/docs

Status
: done

Note
: Landed: records/component.sql (ikb component --id --name --category), bin/test-component-record.sh in make verify; components gnss (connectivity), gpu (display), battery (power), buttons (input); gnss-fix, gpu-renders, battery-gauge-reads, off-mode-charging and buttons-report name them. The front camera needed no new part: camera-front is in the catalogue and no step is its first light. The new parts have no support_status row until the daily parts feed makes them unknown for each device with a base.

Opened
: 2026-11-18

Proof
: tad sql shows gnss-fix, gpu-renders, battery-gauge-reads and buttons-report each naming a component, and tad check passes

Rank
: 7

About
: bringup-steps


<a id="milestones-name-goals"></a>
### Milestones name goal steps: a device's daily-phone milestone is step:daily-usable-phone@DEVICE

Project
: linux-phone-oco/docs

Status
: done

Note
: Landed: milestone-steps reads a goal step (stage goals, never claimed) by what it needs: hard edges all the way down, done when every leaf is done or not-needed on the device, an alternative not taken (console over UART when the gadget's is done) not counted, partial when some are, unknown when none, its proof saying 'derived: N of M needs met'. Milestone surya-daily-phone (docs, subject xiaomi-surya, ord 7, rung 5 left for its keeper) over step:daily-usable-phone@xiaomi-surya reads unknown, not ready - 0 of 76 leaves; daily-phone.sh xiaomi-surya fails with 77 of 77 (it counts linux-runs too). bin/test-milestone-steps.sh in make verify tries the goal through the feed: ready only when every leaf is done (the console alternative untaken), mutation-checked.

Opened
: 2026-11-18

Blocked by
: milestones-step-terms

Proof
: a milestone surya-daily-phone over step:daily-usable-phone@xiaomi-surya reads not ready while daily-phone.sh xiaomi-surya fails, and ready when it passes

Rank
: 9

About
: bringup-steps


<a id="workarounds"></a>
### Workarounds - a script's line or a lane's rule - read one way: where each stands, its item, the item's state, its way out

Project
: linux-phone-oco/docs

Status
: done

Note
: Done: all three parts landed - the reader (ideal-agent 0.3.51), the markers on surya's post-bite rule and lab-tools' keep-awake, and patrol reading them; research/workarounds/2026-11-18/workarounds-read.sh passes against main's reader.

Opened
: 2026-11-18

Proof
: research/workarounds/2026-11-18/workarounds-read.sh exits 0


<a id="workarounds-reader-items-and-sites"></a>
### ideal-agent's scripts/workarounds reads backlog items across bases, sites only, and prints each workaround's way out

Project
: linux-phone-oco/docs

Status
: done

Note
: Done: ideal-agent 0.3.51 (grenudi/ideal-agent#95, decision 2026-11-18-workarounds-reads-sites-items-and-way-out): sites only, items from upstream_items then backlog, a way out on every line. research/workarounds/2026-11-18/workarounds-read.sh passes all checks against main's reader (orchestration ran it with WORKAROUNDS= set; sessions get it with the 0.3.51 plugin).

Opened
: 2026-11-18

Proof
: research/workarounds/2026-11-18/workarounds-read.sh checks B, C and D pass

About
: workarounds


<a id="workarounds-marked-where-they-stand"></a>
### The two live workarounds marked where they stand: surya's bite rule in surya-lab AGENTS.md, the keep-awake in lab-tools

Project
: linux-phone-oco/docs

Status
: done

Note
: Done: surya-lab AGENTS.md marks WORKAROUND(kept-kernel-with-pmic-wdt) (the post-bite boot rule) and lab-tools health/src/awake.rs marks WORKAROUND(sxmo-autosuspend-backoff); check A of workarounds-read.sh passes.

Opened
: 2026-11-18

Proof
: research/workarounds/2026-11-18/workarounds-read.sh check A passes

About
: workarounds


<a id="patrol-reads-workarounds"></a>
### The patrol runs scripts/workarounds over each lab at origin/main and files what is due as a sign to its lane

Project
: linux-phone-oco/docs

Status
: done

Note
: Done: patrol.md item 5 runs scripts/workarounds over docs, lab-tools and each lab; a due line, or a rule spoken of in a note but not marked, is a sign.

Opened
: 2026-11-18

Blocked by
: workarounds-reader-items-and-sites

Proof
: a patrol round's report names the reader's due list, or says none is due

About
: workarounds


<a id="user-config-drift-named"></a>
### lpoco host check names a phone user config file that differs from its package default or the base's declared copy

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: 2026-11-19, lab-tools-builder: done (lab-tools #201, released v0.22.0 #202). device.toml [[user_config]] path + expect (package default on the phone) | from (copy in the base), exactly one; lab-pieces reports config-file:PATH rows 'PATH BLOB DEFAULTBLOB'; stale_pieces names Stale::Config (DRIFTED, both blobs); a missing default or base copy is named; duplicates, expect==path, from outside the base refused. Proof: host/tests/phone_pieces.rs a_user_config_off_its_package_default_or_its_base_copy_is_named_and_a_matching_one_passes (seen failing first: no variant Config), health/tests/pieces_report.rs, devlab device.rs unit test. Open: no device declares user_config yet - surya should declare the sxmo hooks/profile; a copy edited deliberately against expect shows DRIFTED until it moves to from; the line does not name the commit the phone's copy came from.

Opened
: 2026-11-18

Needs
: build

Device
: xiaomi-surya

Proof
: host/tests/phone_pieces.rs from fixtures: a declared user config (expect = package default at /usr/share/...) whose reported blob differs is named with both blobs; one declared as a base copy that differs is named; a matching one passes; an undeclared file is not read

Rank
: 8

About
: phone-side-pieces


<a id="dt-check-verb"></a>
### lpoco-bringup dt-check: dt_binding_check and CHECK_DTBS in a digest-pinned container

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: Done: lab-tools #199 (main 6b9d527): lpoco-bringup dt-check binding|dtbs. Proof: bringup/tests/dt_check.rs, 6 tests seen failing first (digest-only image, source :ro, output under --out, make options refused, checker failure ends 1 with its lines, docker ending before a verdict is an error). Not measured: a real container run with the verb (fake docker in tests); the digest to pin is alpine@sha256:020dfcba... (edge, 3 months old) - the caller names it with --image or LPOCO_DT_IMAGE. Release PR left for the owner.

Opened
: 2026-11-19

Needs
: build

Device
: google-walleye

Proof
: bringup/tests/dt_check.rs from fixtures: the verb names the image by digest (never a tag), mounts the kernel source read-only and writes output only under the given scratch dir, runs the two make targets with the given DT_SCHEMA_FILES / dtbs; a run on a fixture with a known schema error ends non-zero and names it (the negative test of docs research upstream-forks/2026-11-19/dt-checks-in-a-container.md)

Rank
: 6

About
: bringup-steps


<a id="reference-capture-diff"></a>
### lpoco-bringup reference capture and diff: what the stock OS does for a part, against our mainline boot

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: 2026-11-19, lab-tools-builder: landed (lab-tools #197, main a4095b8). lpoco-bringup reference capture --via CMD --out DIR (script on stdin: adb shell su 0 sh, ssh HOST sudo sh; saves devicetree.txt normalised as 'node prop = value', plus gpio, pinctrl, regulator_summary, clk_summary, interrupts, drivers; what the phone did not give is 'not measured yet', stale files removed) and reference diff PART --live DIR --ours DIR [--match WORDS] (exit 1 differences, 2 not known yet or a side unmeasured). Proof: bringup/tests/reference.rs (14, seen failing first), walleye's UFS fixture names core_clk_ice, ufs-qcom-crypto only live, power-domains only ours, interrupts 0x0 vs 0x4; the real capture script run by sh against a fake device-tree folder exits 0. Not run on a phone. Open (reviewer): phandles are one placeholder, not the target node's name or the specifier cells, and the list of phandle properties is partial (gpios, interrupts-extended, assigned-clocks...); interrupts and clk_summary lines carry counters and never match - normalise before use; root-node properties dropped; part filter matches node names only (touch needs --match); debugfs mount is done by the script and not undone; no timeout on the transport; the stage in the steps table is not wired.

Opened
: 2026-11-18

Needs
: build

Device
: google-walleye

Proof
: bringup/tests/reference.rs from fixtures: capture normalises a device-tree, gpio, pinctrl, regulator, clk, interrupts and driver-binding snapshot taken over adb or ssh (fixture dirs); diff PART filters both snapshots to one part's nodes, supplies, pins and clocks and names each difference; walleye's UFS case (research walleye-first-fastboot-boot/2026-11-18-ufs-android-way: live-ufs-props vs ours-ufs-props) is reproduced as a fixture and its known difference is named

Rank
: 7

About
: bringup-steps


<a id="bringup-init-finish"></a>
### The generic init's leftovers: shellcheck on its templates, lpoco-ffs-acm cross-built, ffs in the self-test

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: Split from bringup-generic-init (done) so the picking query offers these on their own; the reviewer's caveat stands: an ffs function linked in both c.1 and c.2 is untested on hardware. 2026-11-24, lab-tools-builder: done, lab-tools #415 (released v0.49.0, #416). (1) bringup/tests/shellcheck.rs: the init for each console x rndis x window and udhcpc.script, selftest.sh pass shellcheck at warning level (CI's ubuntu image has shellcheck; on the lab LPOCO_SHELLCHECK='docker run --rm -i koalaman/shellcheck:stable'); a known-fault case proves the checker can fail; two real findings fixed with justified directives (SC2154 udhcpc env, SC2034 UDC in the FFS init). CI passed with it. (2) .github/workflows/ci.yml builds lpoco-ffs-acm for aarch64-unknown-linux-musl (aarch64 GCC as linker, as health/build.sh), proof lpoco/tests/ci_cross.rs; I built it here first: a static aarch64 ELF. (3) 'initramfs files' writes the self-test's console check by the manifest's console: ACM keeps the ttyGS0 check, ffs checks usb_f_fs in /modules.list and fails without it (bringup/tests/init.rs the_selftest_of_an_ffs_console_checks_the_ffs_function_and_fails_without_it, seen failing first; SELFTEST_CONSOLE_ONLY runs the check alone). The reviewer's caveat stands: an ffs function linked in both c.1 and c.2 is untested on hardware.

Opened
: 2026-11-19

Needs
: build

Device
: google-walleye

Proof
: CI runs shellcheck on every template lpoco-bringup writes (init, udhcpc.script, selftest.sh) and passes; lpoco-ffs-acm builds for aarch64-unknown-linux-musl in CI; selftest.sh with console = ffs checks the ffs function (usb_f_fs in modules.list) and fails without it

Rank
: 9

About
: bringup-generic-init


<a id="nura-relation"></a>
### How we relate to Nura (formerly postmarketOS): what we use, depend on and owe, and where it is recorded

Project
: linux-phone-oco/docs

Status
: done

Note
: Research nura-relation-how-it-stands, decision 2026-11-19-nura-relation; recorded as landscape nura, upstream nura-pmaports (alpine-aports made Alpine's alone); steps: apk-pages-origin-licence, built-on-nura-line, surya-base-image-named, lpoco-nura-names-one-place, nura-give-back-by-hand

Opened
: 2026-11-19

Proof
: tad q about --subject nura-relation shows the research, the decision and the five items


<a id="apk-pages-origin-licence"></a>
### The lab apk repository's page names each package's origin, licence and source, checked in CI

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: 2026-11-19: both halves met - the check (lab-tools #211, check-apk-origin.sh) and the page (conveyor v1.2.2, PR 22): the live page shows lpoco-health's licence, origin and source tag. The proof named sxmo-utils; it was retired from the pages the same day (sxmo-apk-retired), so the display stands on lpoco-health and on any package that returns.

Opened
: 2026-11-19

Needs
: build

Device
: xiaomi-surya

Proof
: the check fails on an APKBUILD with no license= or origin line and passes on packaging/; the published page shows sxmo-utils with AGPL-3.0-only, its origin and the tag's source link

Rank
: 5

About
: nura-relation


<a id="built-on-nura-line"></a>
### One line in each lab README: built on Nura (formerly postmarketOS), itself based on Alpine Linux

Project
: linux-phone-oco/docs

Status
: dropped

Note
: Research nura-relation-how-it-stands: no README of docs, surya-lab or google-walleye-lab names Nura; Mobian, Ubuntu and Nura itself name their parent in one line where a reader meets them. One line each in docs, surya-lab, lab-tools and device-template (walleye once it runs Nura), linking https://nura.eco/; no credits page. Each repository's owner lands its own line; docs' is orchestration's. Dropped 2026-12-23 (the Top's look): neither lab is built on Nura; walleye's Alpine root comes from osfact.

Opened
: 2026-11-19

Proof
: grep -l 'Nura' README.md finds the line in docs, surya-lab, lab-tools and device-template on origin/main

Rank
: 40

About
: nura-relation


<a id="surya-base-image-named"></a>
### Surya's base image named and kept: the Nura v26.06 image and U-Boot images by name, sha256 and URL, a copy outside surya-audio

Project
: linux-phone-oco/surya-lab

Status
: done

Note
: Done in surya-lab's own base, where the item of the same id carries the proof (read 2026-12-22).

Opened
: 2026-11-19

Proof
: sha256sum of the kept image equals the one recorded in surya-lab on origin/main

About
: nura-relation


<a id="lpoco-nura-names-one-place"></a>
### The Nura names lpoco relies on in one place, and lpoco lab kernel reads the phone's own entry name

Project
: linux-phone-oco/lab-tools

Status
: open

Note
: Research nura-relation-how-it-stands: devlab/src/kernel.rs, outcome.rs and mcp.rs hard-code boot-deploy's pmos.conf, pmos_boot_uuid, /pmOS_init.log and the title postmarketOS (test entries sort before it); guard.rs and fastboot.rs 172.16.42.1 and 18d1:d001. Nura's rename of user-facing strings is announced, not dated (PMCR 0006). Gather them as named constants in one module, and have kernel install take the base entry from the phone (the one LoaderEntryDefault names) rather than pmos.conf, so a renamed entry is said, not misread.

Opened
: 2026-11-19

Proof
: a unit test: with the base entry named nura.conf and the title Nura, kernel install writes a one-try entry from it and the sort test still puts 0-test- first

Rank
: 10

About
: nura-relation


<a id="nura-give-back-by-hand"></a>
### Giving back to Nura, by the author himself: what he may do, what agents may and may not prepare

Project
: linux-phone-oco/docs

Status
: dropped

Note
: Nura forbids contributions fully or in part created by generative AI (source nura-ai-policy); the CoC names using it, the wiki rules name AI-assisted writing. Agents prepare nothing headed to Nura - no draft issue, report, test result text, patch or wiki line, not even for him to send. Agents may keep our own measurements in our own public places (docs, the labs). The author, if he wants: join the Testing Team and test sm7150 merge requests on surya with mrtest; report in his own words what he has seen on surya; write the surya wiki page facts himself. Not a promise: an option he takes or leaves. Dropped 2026-12-23 on the Top's word: the author does not use Nura any more.

Opened
: 2026-11-19

Waits
: the author: every act toward Nura is his own, in his own words

Proof
: the author's word: taken (his own act, recorded as an upstream item to nura-pmaports in state sent) or left (this item closed)

About
: nura-relation


<a id="dt-check-verdict-from-output"></a>
### dt-check: the verdict comes from the schema's output, dtbs runs defconfig, the image bakes dtschema

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: Done 2026-11-19, lab-tools-builder: lab-tools #205 (main), released v0.22.1 (#206). bringup/tests/dt_check.rs, seen failing first: a violation printed with make exit 0 is failed (1) with lines named; make failing with none named is a setup error (2); dtbs on a fresh --out runs defconfig first; an already built dtb is removed so its check reruns (reviewer's catch); yamllint lines count; enabled node checked, disabled not (fake docker, not real dtschema). The container no longer apk-adds: bringup/dt-check/Dockerfile bakes the tools. Not measured: no real container run, and the image is not built or pushed yet - see dt-check-image-published.

Opened
: 2026-11-19

Needs
: build

Device
: google-walleye

Proof
: bringup/tests/dt_check.rs: a fixture whose output carries a schema violation ('.dtb: ... Unevaluated properties are not allowed') while make exits 0 is reported failing with the lines named (fails on main today: 'dt-check: clean'); dtbs on a fresh --out runs make defconfig in O= first (or reports a setup error, never 'checker failed'); the image named by digest contains py3-dt-schema and the build tools (no apk add at run time); a fixture with an enabled pm8998/pm6150 node is checked

Rank
: 1

About
: bringup-steps


<a id="base-distro"></a>
### Which distribution our phones build on, so that we never maintain our own OS

Project
: linux-phone-oco/docs

Status
: done

Note
: Answered. walleye: decisions 2026-11-24-plain-alpine-not-nura and 2026-12-02-walleye-debian-beside-alpine-first-on-a-measure. surya: the author's turn 2026-12-22-234219 and decision 2026-12-22-surya-debian-first-a-clean-replacement. We maintain no distribution: a device layer on plain Debian or Alpine.

Opened
: 2026-11-19


<a id="walleye-rootfs-on-our-layer"></a>
### walleye's first root filesystem: plain Alpine 3.24 userland (no Nura, decision 2026-11-24-plain-alpine-not-nura) with walleye's own kernel and device packages from its lab's apk repository, built by the conveyor, no pmaports fork

Project
: linux-phone-oco/google-walleye-lab

Status
: dropped

Note
: Decision 2026-11-19-base-distro as amended by 2026-11-19-base-distro-any-arm-base: Nura/Alpine by default (it saves walleye the Qualcomm daemons, phone scripts and the boot.img rewrite; one apk lane), but walleye's layer is ours on any base, so the author may set Debian instead. After walleye's own boot images reach a shell, test layer first (walleye-rootfs-test-layer-first). Next: the author's word, then the walleye builder's look-around. Wait cleared 2026-12-23: the base is Debian by the author's word (2026-12-22, 23); walleye's Debian root is in work (google-walleye-lab #2099, #2102). Handed 2026-12-23 to google-walleye-lab's own base: its coordinator files it there if still true. Stale, by walleye's coordinator (#2119): it is the plain-Alpine plan of the apk lane; walleye's Debian root is carried by walleye-debian-root-deb-parts and walleye-debian-root-boots-and-reports in its own base.

Opened
: 2026-11-19

Needs
: build

Device
: google-walleye

Proof
: on walleye, booted from this root filesystem: root-writable and no-failed-units pass, and apk policy names the kernel and device packages from the lab repository

About
: base-distro


<a id="mobian-sm7150-offphone"></a>
### Mobian's SM7150 family measured off the phone: build the surya image from mobian-recipes on the lab machine, flash nothing

Project
: linux-phone-oco/docs

Status
: dropped

Note
: Dropped 2026-12-22: it measured the fallback for staying on Nura, and surya moves to plain Debian instead (decision 2026-12-22-surya-debian-first-a-clean-replacement, on the author's turn 2026-12-22-234219). What it would have told is read: the packages are in staging, kernel 6.18.51 for this chip among them (research surya-on-debian).

Opened
: 2026-11-19

Waits
: surya resumes: it builds surya's image (the SM7150 fallback), a lane the author paused on 2026-11-22 (decision 2026-11-25-docs-own-build-items-the-site-its-checks-go-to)

Needs
: build

Device
: xiaomi-surya

Proof
: a research row about base-distro naming the built image's kernel version, the packages from staging, whether the recipe builds unchanged, and what boots surya would need (U-Boot or not); the phone untouched

About
: base-distro


<a id="base-distro-triggers"></a>
### Re-check what reopens the base question: Alpine's AI policy (council #697/#703)

Project
: linux-phone-oco/docs

Status
: open

Note
: Purpose: we notice in time if Alpine's AI policy reopens which base walleye runs, rechecked at Nura's next release or when council #697 closes. | Since 2026-12-22 no phone of ours moves to or stays on Nura or Mobian, so their two triggers are gone; Alpine's matters for walleye's first base. Before: Decision 2026-11-19-base-distro names them. Next: re-check at Nura's next release (end of 2026) or when #697 closes, whichever is first. 2026-12-23: walleye stays Alpine first until its Debian root reports no worse (decision 2026-12-22-surya-debian-first-a-clean-replacement stands), so Alpine's AI policy still matters for walleye; surya is Debian. Re-check at #697's close.

Opened
: 2026-11-19

Proof
: a dated research row about base-distro with the three readings and their sources; a fired trigger opens a new decision

Rank
: 30

About
: base-distro


<a id="device-facts-as-data"></a>
### Each lab base keeps the facts its device packages use as data - kernel tag and config fragment, boot image addresses, firmware list - so packaging for another base is generated, not rediscovered

Project
: linux-phone-oco/device-template

Status
: open

Note
: Carried by decision 2026-11-19-device-layer-declared-once if the author says yes: the facts live in device.toml [layer] (item layer-table-in-manifest), typed in lpoco-manifest, and every format is generated from them Wait cleared 2026-12-23 (the author's turn: agents do not stall on him): decision base-distro's word is given, Debian (2026-12-22, 23).

Opened
: 2026-11-19

Proof
: surya-lab and google-walleye-lab each answer one query with their kernel tag, config fragment, boot addresses and firmware list, and their APKBUILDs read them

Rank
: 20

About
: base-distro


<a id="shell-past-glue-into-rust"></a>
### docs's shell past glue moves to Rust as each file is touched

Project
: linux-phone-oco/docs

Status
: done

Note
: Closed, not done (2026-11-19): the author reversed it, verbatim - 'i dont think its necessary, too much work.. if we dont rely on it much i say we leave them as is for now'. Existing shell stays as it is, with no migration and no move-when-touched rule. What stays is practice 21: a new script with logic starts in Rust.

Opened
: 2026-11-19

Proof
: a file touched after 2026-11-19 that holds logic (parsing, loops over data, functions) is Rust (rust-script for a single file); a count of shell lines in docs only falls


<a id="shell-past-glue-into-rust"></a>
### lab-tools's shell past glue moves to Rust as each file is touched

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: Closed, not done (2026-11-19): the author reversed it, verbatim - 'i dont think its necessary, too much work.. if we dont rely on it much i say we leave them as is for now'. Existing shell stays as it is, with no migration and no move-when-touched rule. What stays is practice 21: a new script with logic starts in Rust.

Opened
: 2026-11-19

Proof
: a file touched after 2026-11-19 that holds logic (parsing, loops over data, functions) is Rust (rust-script for a single file); a count of shell lines in lab-tools only falls


<a id="test-layer"></a>
### Hardware tests run in a layer with no phone shell; the shell is a later layer tested on its own (the author's proposal, 2026-11-10 and 2026-11-19)

Project
: linux-phone-oco/docs

Status
: done

Note
: Research lead test-layer-research: measured sxmo's cost, recommended the split (decision 2026-11-19-hardware-test-layer), waiting on the author's word. Carries surya-lab shell-free-base. Next: the author's word, then surya-test-layer-entry. Done, found 2026-12-23 in orchestration's pass over unranked items: The author said yes to 2026-11-19-hardware-test-layer (#586, upstreams-lane note); the work is surya-lab's surya-test-layer-entry.

Opened
: 2026-11-19

Proof
: test-layer-quiet


<a id="surya-test-layer-entry"></a>
### surya boots its hardware-test layer: a second boot entry, the same image at multi-user.target, the sxmo entry kept

Project
: linux-phone-oco/surya-lab

Status
: dropped

Note
: Carries surya-lab shell-free-base. First, read only: systemctl get-default; what graphical.target alone pulls in (systemctl list-dependencies graphical.target vs multi-user.target); which suite checks need the user session (pipewire, wireplumber are user services). Then one entry beside the stock one through lpoco's test-kernel route (boot counting, fallback to the sxmo entry): same kernel, dtb and root, systemd.unit=multi-user.target. Boot it once, run the suite: test-layer-quiet passes and the base layer passes as under sxmo (29 of 29 outside known gaps); audio checks that need the session say so, they are not hidden. lpoco-awake stays enabled. No suspend in this item. Handed 2026-12-23 to surya-lab's own base: its coordinator files it there if still true.

Opened
: 2026-11-19

Blocked by
: health-test-layer-quiet

Needs
: phone

Device
: xiaomi-surya

Proof
: test-layer-quiet

About
: test-layer


<a id="surya-test-layer-default"></a>
### The test layer is surya's default boot; the sxmo entry is chosen for shell tests only

Project
: linux-phone-oco/surya-lab

Status
: dropped

Note
: After surya-test-layer-entry passes. The watch's boots land in the test layer (test-layer-quiet passes on every boot report); suspend items (health-suspend-cycle-proof, sleep-standby-current r5, sensors-across-suspend) drop their 'sxmo autosleep stopped first' step and run there. The shell entry stays and is chosen by the shell-stage items. Handed 2026-12-23 to surya-lab's own base: its coordinator files it there if still true (surya's Debian root replaces the sxmo entries).

Opened
: 2026-11-19

Blocked by
: surya-test-layer-entry

Needs
: phone

Device
: xiaomi-surya

Proof
: test-layer-quiet

About
: test-layer


<a id="surya-sxmo-from-nura"></a>
### surya runs Nura's own sxmo-utils again, not sxmo-utils@lab

Project
: linux-phone-oco/surya-lab

Status
: done

Note
: Done: surya-lab PR 356 - sxmo-utils 1.18.1-r4 from Alpine community, no @lab package installed, suite healthy (82 pass).

Opened
: 2026-11-19

Needs
: phone

Device
: xiaomi-surya

Proof
: shell-up

Rank
: 1

About
: test-layer


<a id="sxmo-apk-retired"></a>
### lab-tools stops building sxmo-utils: packaging/sxmo-utils, its CI check and its Pages entry go

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: 2026-11-19, conveyor-builder: conveyor v1.2.2/v1.2.3 (retire: [alpine] retire in the declaration, and a call input for a retirement newer than the release tag), lab-tools #215 (retire line) and #216 (packages workflow_dispatch input retire); run 44466561032 with retire=sxmo-utils: the live page and APKINDEX list lpoco-health only, the sxmo-utils apk and its record answer 404. Left: the retire line in packaging/conveyor.toml stays until sxmo-utils is shipped again, then it must go.

Opened
: 2026-11-19

Blocked by
: surya-sxmo-from-nura

Needs
: build

Device
: xiaomi-surya

Proof
: lab apk repository lists no sxmo-utils (CI check)

Rank
: 1

About
: test-layer


<a id="sxmo-fork-retired"></a>
### Retire the sxmo fork: grenudi/sxmo-utils archived with its history, its three upstream items withdrawn, fork tracking stops

Project
: linux-phone-oco/docs

Status
: open

Note
: Items sxmo-autosuspend-backoff, sxmo-suspend-stop-by-profile, sxmo-surya-sensors-suspend: state withdrawn, carried-in none (SourceHut's terms bar agent-made patches; the author may send his own by hand). fork-tracking-job drops fork-sxmo-utils. Archive (read-only) on GitHub is the author's or orchestration's act; the tag lab-20261118.1 and the topics stay as history. The surya profile is upstream (1fd7822) and is not touched. Archived on GitHub 2026-11-19. When this closes, its owner also removes the [[fork]] grenudi/sxmo-utils entry and its [clones] line from rhizoid.graph.toml, so rhizoid status stops reporting the fork. rhizoid import grenudi/sxmo-utils was dropped 2026-11-23: its push met the archive (403), nothing pushed or recorded; keeping the fork as a cutting needs the author to unarchive it and a fresh go.

Opened
: 2026-11-19

Blocked by
: sxmo-apk-retired

Proof
: tad q carried lists no fork-sxmo-utils item; upstream items withdrawn, carried in none

Rank
: 20

About
: test-layer


<a id="awake-not-a-workaround"></a>
### lpoco-awake is the lab's policy, not a WORKAROUND(sxmo-autosuspend-backoff): the mark and the item's local-ref go

Project
: linux-phone-oco/lab-tools

Status
: open

Note
: Purpose: staying awake on USB reads as the lab's chosen policy, so the workaround list holds only real workarounds and nobody retires the policy as a stopgap. | A lab phone on USB stays awake unless a test asks, in every layer; the bluetooth-not-up gate stays for allow-autosleep runs. Retire the stale devlab-usb-awake declaration with host-check-stale-pieces (surya-lab). Proof: awake-wakelock-held passes; scripts/workarounds no longer lists it.

Opened
: 2026-11-19

Blocked by
: sxmo-fork-retired

Needs
: build

Device
: xiaomi-surya

Proof
: awake-wakelock-held

Rank
: 5

About
: test-layer


<a id="suspend-cycle-stops-services"></a>
### lpoco-health suspend cycle stops the services the manifest names before a suspend and starts them after (sensorspd on surya)

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: 2026-11-19, lab-tools-builder: done (lab-tools #209, main f998e51). [health] suspend_stop (units) -> SUSPEND_STOP; lpoco-health suspend cycle stops the active ones before the alarm is armed, starts them back last-stopped-first after the wake (also after a cut-off cycle, via stopped.json); report has stopped/not_stopped/not_started, not_started fails the run. Proof: health/tests/suspend_cycle.rs (stopped before the suspend, started after, inactive left alone, refused stops nothing, stale started by next) seen failing first. Open: no device declares suspend_stop yet (surya's device.toml needs suspend_stop=[sensorspd] and the test sensors-after-suspend re-said without 'under Sxmo'); unit names unparsed (suspend_quiet likewise); reverse dependents of a stopped unit are not restarted; no phone run.

Opened
: 2026-11-19

Needs
: build

Device
: xiaomi-surya

Proof
: sensors-after-suspend

Rank
: 3

About
: test-layer


<a id="steps-shell-stage-split"></a>
### Bring-up steps: the shell's own sleep goes to the shell stage; a lab step test-layer-boots; standby measured first in the test layer

Project
: linux-phone-oco/docs

Status
: done

Note
: Done 2026-11-19: test-layer-boots added (lab, proof test-layer-quiet); shell stage moved last before the goals and carries shell-autosleep-tamed, real-suspend-under-shell, alarm-wakes-from-sleep, auto-rotate-follows, brightness-follows-light, proximity-blanks-in-call, days-without-reboot (ids kept); the shape check fails on a hardware step that needs a shell step. standby-current needs s2idle-cycle-returns and suspend-way-back hard, its edge on the shell removed (not soft). Lanes: claim the new test-layer-boots; no id changed.

Opened
: 2026-11-19

Needs
: build

Device
: xiaomi-surya

Proof
: tad q bringup-chain: test-layer-boots in stage lab with proof test-layer-quiet; shell-autosleep-tamed in stage shell

Rank
: 1

About
: test-layer


<a id="walleye-rootfs-test-layer-first"></a>
### walleye's first root filesystem is a test layer: no UI package, tty and ssh, lpoco-health

Project
: linux-phone-oco/google-walleye-lab

Status
: done

Note
: Decision 2026-11-19-hardware-test-layer point 5 on walleye-rootfs-on-our-layer (decision 2026-11-19-base-distro): build it with no postmarketos-ui-* package (ui=none or console), sshd from the base, lpoco-health and lpoco-awake; a shell comes later in the shell stage. Its bare init stays for the boot, console and kernel stages. Handed 2026-12-23 to google-walleye-lab's own base: its coordinator files it there if still true. Met in effect (walleye's coordinator, #2119): proven-4's composed root is tty, ssh and lpoco-health with no UI.

Opened
: 2026-11-19

Blocked by
: walleye-rootfs-on-our-layer

Needs
: build

Device
: google-walleye

Proof
: test-layer-quiet

About
: test-layer


<a id="health-test-layer-quiet"></a>
### lpoco-health base check test-layer-quiet, and each report says which layer the phone booted (test or shell)

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: Done 2026-11-19, lab-tools-builder (lab-tools #207, main 451e1fe): base check 95-test-layer.sh (test-layer-quiet); LPOCO_BOOTED (test|shell|unknown: cmdline systemd.unit=multi-user.target, then the shell that runs) reaches the checks and every row carries booted. Test boot + shell process fails and names it; shell boot skips; unknown skips 'not known yet'. Proof: health/tests/test_layer_quiet.rs (seen failing first: no such check) and main.rs unit tests. Not yet on surya: the entry that boots the test layer is surya-test-layer-entry; until then the step reads unknown. Shell names are in the script, not the manifest (no SHELL_PROCS: reviewer found no source for it).

Opened
: 2026-11-19

Needs
: build

Device
: xiaomi-surya

Proof
: test-layer-quiet

Rank
: 2

About
: test-layer


<a id="agnostic-layer"></a>
### A distro-agnostic device layer: each phone's kernel, dtb, firmware, UCM, config and boot glue described once and packaged for any base (apk, deb, rpm, pkg), contributed upstream first

Project
: linux-phone-oco/docs

Status
: in-progress

Note
: Purpose: each phone's hardware support is described once and installs on any base, so Debian on surya and Alpine on walleye share it without copies. | Researched 2026-11-19 (agnostic-layer-how-it-stands); decision 2026-11-19-device-layer-declared-once waits on the author's word; then the items about agnostic-layer, first lpoco-layer-pack's failing test | 2026-12-23 (the Top): the wait on the author's word falls - his direction since says it twice over (Debian on surya, plain Alpine on walleye, shared parts named and not copied: decisions 2026-11-24-plain-alpine-not-nura, 2026-12-23-the-default-is-the-newest-proven-composition), and lpoco layer pack builds and serves both (lpoco-layer-pack, lpoco-layer-pack-device-debs-whole, lab-tools #902). Decision 2026-11-19-device-layer-declared-once is taken. What is really left: layer-apk-via-nfpm (in progress), layer-test-in-lab-tools, layer-install-test-per-distro, layer-archlinux-on-pacman-lane (when asked); done when those are.

Opened
: 2026-11-19

Rank
: 12

About
: base-distro


<a id="layer-table-in-manifest"></a>
### lpoco-manifest declares [layer]: files with kind and /usr destination, dependency tokens, kernel (tree, tag, config fragment, dtbs), boot method, firmware method, early modules; schema projected

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: 2026-11-19, lab-tools-builder: done (lab-tools #212). [layer] typed in manifest/src/layer.rs: name, needs tokens, kernel (tree, tag, config, dtbs), boot method (efi-kernel-install, android-bootimg needs [boot]), firmware method (extract-from-partitions, files), initramfs modules, [[layer.file]] with kind and plain unique /usr destination. Proof: manifest/tests/schema.rs layer tests (seen failing first) and schema_is_current. Next: lpoco-layer-pack, surya-layer-declared, walleye-layer-declared.

Opened
: 2026-11-19

Needs
: build

Device
: xiaomi-surya

Proof
: manifest tests: a fixture with [layer] parses, an unknown [layer] field is refused, device.schema.json equals the types

Rank
: 6

About
: agnostic-layer


<a id="lpoco-layer-pack"></a>
### lpoco layer pack --format apk|deb|rpm|archlinux: an nfpm config from [layer] with the dependency token map, systemd presets, initramfs drop-ins (mkinitfs, initramfs-tools, dracut, mkinitcpio), Nura deviceinfo, /usr/lib/kernel/devicetree

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: 2026-11-19, lab-tools-builder: slice 1 landed (lab-tools #217): lpoco layer pack --format apk|deb|rpm|archlinux writes NAME-config (declared files + /usr/lib/kernel/devicetree) and NAME-boot (not apk: systemd preset, initramfs hook/dracut/mkinitcpio drop-in), nfpm config each, nfpm packs. Proof layer/tests/pack.rs; research test-layer-apk-and-deb.sh passes with real nfpm on a fixture. Slice 2 landed (lab-tools #219): check() refuses efi-kernel-install without [layer.kernel] dtbs, and an initramfs module name that is not one word (not for apk, which writes none); stale() removes a NAME-config/-boot of the same version this run no longer makes. Proof: pack.rs a_layer_that_cannot_be_packed_right_is_refused_before_anything_is_written, a_boot_package_an_earlier_run_left_is_named_when_this_format_makes_none (seen failing first). surya-lab main's real [layer] (PR 364) writes its xiaomi-surya-config nfpm config (no nfpm on this machine, so not packed). Open: preset scriptlet (systemctl preset), per-base dependency token map, kernel package linux-NAME (surya moves [layer.kernel] to an exact commit + config fragment), mkinitfs for apk, Nura deviceinfo, pack() test with a fake nfpm, stale only matches the same version, module-name rule could move to manifest Layer::validate, packing surya's real declaration with real nfpm. Slice 3 landed (lab-tools #221, main 753ae63): layer/tests/pack_run.rs runs the real binary against a stand-in nfpm: packager/target per format, a failing nfpm stops with exit 2 and the config kept, a missing nfpm named (failing case seen failing with the status check removed). 2026-11-19, lab-tools-builder: slice 4 landed (lab-tools #223, main 2d3957b): the -boot package (deb, rpm, archlinux) carries a postinstall that runs systemctl preset for the layer's units, on first install only (deb $2 empty, rpm $1 = 1), also in a chroot (guard: command -v systemctl), and depends on NAME-config so the units are unpacked first; check() refuses a unit name outside letters, digits and _-.@: (it goes into a root script). Proof: layer/tests/pack.rs the_boot_package_applies_its_preset_after_install_and_follows_the_config_package, a_unit_name_that_would_run_as_root_in_the_scriptlet_is_refused, the_preset_runs_on_first_install_only_in_each_format_and_also_in_a_chroot (seen failing first). Open now: per-base dependency token map, kernel package linux-NAME, mkinitfs for apk, Nura deviceinfo, rpm/arch scriptlets not run on a real package manager, pack_run.rs does not assert the written postinstall. 2026-11-19, lab-tools-builder: slice 5 landed (lab-tools #225, main 5225163): the per-base dependency token map is device.toml [layer.names.apk|deb|rpm|archlinux] token = "that format's package name"; the -config package's depends are named through it, the version bound kept, a token not listed keeps its name; the manifest refuses a map for a token layer.needs lacks and a name that is not one word without < > =. Proof: layer/tests/pack.rs a_dependency_token_is_named_per_format_by_the_layers_map_and_kept_when_unmapped, a_name_map_for_a_token_the_layer_does_not_need_is_refused (seen failing first: unknown field names); device.schema.json regenerated. Open now: kernel package linux-NAME, mkinitfs for apk, Nura deviceinfo, rpm/arch scriptlets not run on a real package manager, pack_run.rs does not assert the written postinstall, surya declares no [layer.names] yet. 2026-11-19, lab-tools-builder: slice 6 landed (lab-tools #227, main 681c95d): layer/tests/pack_run.rs the_boot_package_is_packed_with_the_postinstall_the_run_wrote runs the binary with a unit and reads what the stand-in nfpm was given: the postinstall file exists with systemctl preset and the config names it. Caveat: its mutation check was weak (a renamed scripts: key still matched the asserted line), so the test pins the path and body, not the key's name. pack_run no longer open; the rest stands as in slice 5. 2026-11-19, lab-tools-builder: slice 7 landed (lab-tools #229, main 0784c72): lpoco layer pack --kernel-build DIR (a finished build: Image, kernel.release, dtbs/, optional modules/) also packs linux-NAME for arm64: /usr/lib/modules/REL/vmlinuz, declared dtbs under .../REL/dtb/ (the path /usr/lib/kernel/devicetree names), the module tree as an nfpm tree keeping its file modes; a missing Image/dtb, a release that is not one word, a modules/ holding vmlinuz or dtb are refused; a stale linux-NAME is named when no build is given. Proof: layer/tests/pack.rs the_kernel_package_lays_out_what_kernel_install_reads_and_is_arm64, a_kernel_build_that_cannot_be_packed_right_is_refused_and_says_why, the_modules_tree_keeps_its_own_file_modes_and_a_clash_with_the_kernels_files_is_refused, a_kernel_package_an_earlier_run_left_is_stale_when_no_build_is_given_now, pack_run.rs a_kernel_build_given_is_packed_as_linux_name_for_arm64 (seen failing first; review caught the tree mode 0755 bug, fixed). Open now: building the kernel from [layer.kernel] tree and tag (the package takes a finished build), version tied to kernel release, symlinks in modules/, Arch enum for arm64, who runs kernel-install add, nothing run with real nfpm. mkinitfs for apk: built on lab-tools branch builder-layer-mkinitfs (unlanded, orchestration said leave it); review found its .modules file must list module paths relative to /lib/modules/KERNELVERSION/ (not bare names), the scriptlet untested and silent on odd features= lines, no mkinitfs dependency; redo before landing. Nura deviceinfo still open. 2026-11-19, lab-tools-builder: slice 8 landed (lab-tools #231, main 2fb8637): mkinitfs for apk redone from the parked branch: apk gets NAME-boot with /etc/mkinitfs/features.d/NAME.modules as globs mkinitfs matches under /lib/modules/KERNEL (it globs each line, so a bare name matches nothing; depth 1-8, both - and _ spellings), a postinstall adding NAME to features in mkinitfs.conf once (warns, by hand, on a missing conf or no one-line features=), dependency on mkinitfs; README updated. Proof: layer/tests/pack.rs apk_names_its_modules_as_mkinitfs_reads_them_and_turns_the_feature_on_once (globs run against a fake module tree incl. 7-deep, .xz, decoys; scriptlet run on first/middle/alone/prefix/dotted-name/missing cases; seen failing with bare names, with dot unescaped, with depth cap 6). Review caught depth cap, regex dot, README. Not covered: busybox ash run, tab in features, several features= lines (all lines edited), apk upgrade re-trigger. Open now: Nura deviceinfo, kernel from [layer.kernel], symlinks in modules/, Arch enum for arm64, rpm/arch scriptlets on a real package manager, surya declares no [layer.names] yet. 2026-11-19, lab-tools-builder: slice 9 landed (lab-tools #233, main 1653146): --kernel-build refuses a modules/ symlink that is absolute, climbs out of the tree, or has a .. after a name (build/source links would dangle on the phone), and a modules/ that is itself a link; a link inside the tree is kept. Proof: layer/tests/pack.rs a_modules_symlink_that_leaves_the_tree_is_refused_and_one_inside_is_kept (seen failing first), a_link_that_climbs_out_through_another_link_or_a_linked_modules_folder_is_refused (written with the review's fix, not seen failing alone). Review caught the climb-through-another-link hole, a sticky flag and the error path. Open now: Nura deviceinfo, kernel from [layer.kernel], Arch enum for arm64, rpm/arch scriptlets on a real package manager, surya declares no [layer.names] yet. 2026-11-19, lab-tools-builder: slice 10 landed (lab-tools #235, main edd6b0f): Nura's deviceinfo: for apk NAME-config holds /etc/deviceinfo (the override of the device package's file) from [boot] and [device]: codename, arch aarch64, header_version, generate_bootimg, pagesize, flash offsets (0x%08x), kernel_cmdline; a codename or cmdline a shell would run (quote, $, backtick, backslash, newline) is refused before anything is written; a layer without files keeps its needs on the config package. Proof: layer/tests/pack.rs nura_gets_the_phones_deviceinfo_from_boot_and_the_others_do_not, a_cmdline_a_shell_would_run_is_refused_in_the_deviceinfo, a_codename_a_shell_would_run_is_refused_and_the_file_sources_to_what_is_declared (sources the file with sh), a_layer_without_files_still_gets_its_dependencies...; pack_run.rs apk_packs_the_deviceinfo_from_boot_and_deb_does_not (seen failing with the wiring off). Review caught codename injection and lost needs, fixed. Open now: pmaports marks deviceinfo_kernel_cmdline obsolete for /usr/lib/kernel-cmdline.d/*.conf (boot-deploy 0.24 not confirmed to ignore it: write the .d file too), flash_method and dtb not written, no name/manufacturer, kernel from [layer.kernel], Arch enum for arm64, rpm/arch scriptlets on a real package manager, surya declares no [layer.names] yet. 2026-11-19, lab-tools-builder: slice 11 landed (lab-tools #237, main 4d24d96): for apk, NAME-config also carries /usr/lib/kernel-cmdline.d/50-NAME.conf (the [boot] cmdline, one line), written by add_deviceinfo beside /etc/deviceinfo (the deviceinfo key stays: boot-deploy 0.24 not confirmed to ignore it, so a cmdline doubled on the boot image is not ruled out). Proof: layer/tests/pack_run.rs apk_also_writes_the_cmdline_as_a_kernel_cmdline_d_file (seen failing first). Review moved it into add_deviceinfo (no call-order hazard). Not covered: the layer declaring that same path itself (duplicate dst, as for /etc/deviceinfo). Open now: confirm boot-deploy with both, flash_method and dtb not written, kernel from [layer.kernel], Arch enum for arm64, rpm/arch scriptlets on a real package manager, surya declares no [layer.names] yet. 2026-11-19, orchestration: back to open (rank 7) - 11 slices landed today; its ends (kernel from [layer.kernel], Arch arm64, real rpm/arch scriptlets, boot-deploy cmdline check on surya) wait behind attended-step-groups. In-progress items come first in the builder's query. 2026-11-24, lab-tools-builder: the nfpm wait is gone: a real pack of walleye's layer built an .apk and a .deb with nfpm 2.49.0 on the lab (see nfpm-on-the-lab-host for sha256). Still: lpoco-layer is not installed on the host (no release asset). 2026-11-24, lab-tools-builder: proven now. (1) The proof script research/base-distro/2026-11-19-agnostic-layer/test-layer-apk-and-deb.sh passes for surya-lab main 50402b1 with the installed lpoco-layer (result: pass). (2) rpm and archlinux packs of surya built with the real nfpm 2.49.0. (3) lab-tools #404, layer/tests/packages_in_containers.rs (ignored in CI, run by hand with docker and nfpm; 4 pass): a fixture layer (a data file, a unit, android-bootimg) packed by the real nfpm and installed by apt (debian:trixie), dnf (fedora), pacman -U (archlinux) and apk add (alpine:3.24): files stand where declared, the -boot packages' postinstall ran 'systemctl preset test-phone-glue.service' on deb, rpm and archlinux (a stub systemctl logs it). Read: the first Arch run lacked the log only because pacman -Syu upgraded systemd over my stub - the package was right. (4) Arch/rpm arm64: nfpm writes each format's own word (deb arm64, rpm and archlinux aarch64, apk aarch64): test the_kernel_package_carries_arm64_in_each_formats_own_word. Still open: boot-deploy with both deviceinfo and kernel-cmdline.d (boot-deploy is postmarketOS's, not in Alpine's repos: needs a pmOS container), flash_method and dtb in deviceinfo, building the kernel from [layer.kernel] (the package takes a finished build), surya declares no [layer.names] (surya-lab's builder), a real kernel package's scriptlets. The item stays open on those. 2026-11-24, orchestration's word: the Nura part (boot-deploy with deviceinfo and kernel-cmdline.d, flash_method/dtb for Nura) WAITS ON THE AUTHOR'S WORD - the standing rule is that nothing is prepared that is aimed at Nura. Surya's [layer.names] stays with surya-lab (paused). 2026-11-25, orchestration: done, with what was left split as follows. Nura parts: dropped by decision 2026-11-24-plain-alpine-not-nura; the apk boots through kernel-hooks.d (layer-apk-bootimg-trigger), and deviceinfo is gone (layer-apk-drops-deviceinfo). Building the kernel from [layer.kernel]: not wanted; kernels are built once by lpoco bringup's [kernel_builds], and the package takes that finished build. Surya's [layer.names]: surya-lab's, while surya is paused. A real kernel package's scriptlets: moved to layer-real-kernel-scriptlets.

Opened
: 2026-11-19

Blocked by
: layer-table-in-manifest

Needs
: build

Device
: xiaomi-surya

Proof
: docs research/base-distro/2026-11-19-agnostic-layer/test-layer-apk-and-deb.sh passes for surya

Rank
: 7

About
: agnostic-layer


<a id="layer-test-in-lab-tools"></a>
### The failing test test-layer-apk-and-deb.sh moved from docs' research material into lab-tools' suite, run by CI and reported unknown until lpoco-layer-pack lands

Project
: linux-phone-oco/lab-tools

Status
: open

Note
: Purpose: the layer's apk and deb test runs in lab-tools' own CI, so lpoco-layer-pack is held to it and layer-install-test-per-distro builds on it.

Opened
: 2026-11-19

Blocked by
: layer-apk-via-nfpm

Needs
: build

Device
: xiaomi-surya

Proof
: lab-tools CI runs the test on every change; it reads fail before lpoco-layer-pack and pass after

Rank
: 9

About
: agnostic-layer


<a id="surya-layer-declared"></a>
### surya's device layer declared in device.toml [layer]: UCM, pd-mapper modprobe, way-back sysctl, call units and scripts move from [[flash.overlay]]; lab-only overlays stay

Project
: linux-phone-oco/surya-lab

Status
: done

Note
: Done in surya-lab's own base, where the item of the same id carries the proof (read 2026-12-22).

Opened
: 2026-11-19

Proof
: docs research/base-distro/2026-11-19-agnostic-layer/test-layer-apk-and-deb.sh passes against surya-lab; the remaining overlays are lab-only

About
: agnostic-layer


<a id="walleye-layer-declared"></a>
### walleye's device layer declared in device.toml [layer], boot method android-bootimg from [boot]'s addresses

Project
: linux-phone-oco/google-walleye-lab

Status
: done

Note
:  Handed 2026-12-23 to google-walleye-lab's own base (from before the labs had bases): its coordinator files it there if still true. Done: it stands done in google-walleye-lab's own base (walleye's coordinator, #2119).

Opened
: 2026-11-19

Proof
: the same test run against google-walleye-lab passes

About
: agnostic-layer


<a id="layer-apk-via-nfpm"></a>
### The conveyor's apk lane takes an nfpm-made apk (packed unsigned, signed in the signing container); settles nfpm against Alpine 3.24's apk-tools

Project
: linux-phone-oco/lab-tools

Status
: in-progress

Note
: Purpose: our own packages reach Alpine phones from the signed published repository; the layer test, the deb lane and the packaged site wait on it. | 2026-11-25, lab-tools-builder: slice 1 done, lab-tools #441 (main 00b1598): the nfpm apk was left without -rN in .PKGINFO pkgver (file named -r0), so an index made from it named a file apk could not find; the layer now says release 0 to nfpm for apk (APK_RELEASE). Proof: layer/tests/pack.rs an_apk_says_its_release... (seen failing first) and packages_in_containers.rs an_unsigned_nfpm_apk_signed_in_a_container_installs_from_a_signed_repository_without_allow_untrusted (ignored, docker): nfpm packs unsigned; a fresh alpine:3.24 container with the key runs abuild-sign on the apk, apk index, abuild-sign on the index; a second clean 3.24 root trusting only the public key installs by name at 0.1.0-r0 (6/6 container tests pass). OPEN, the conveyor's (linux-package-distribution-oco/conveyor alpine.yml, another owner): it takes an APKBUILD only; it must take a prebuilt unsigned apk, sign it in the signing container, add it to the index and run the page's install line; then the proof 'installs from the published repository' can be run. Not changed here.

Opened
: 2026-11-19

Waits
: the conveyor (linux-package-distribution-oco/conveyor): alpine.yml takes an APKBUILD only; it must take a prebuilt unsigned apk, sign it in the signing container, index it and run the install line; asked of its owner through the Top 2026-11-25

Waits kind
: none

Blocked by
: lpoco-layer-pack

Needs
: build

Device
: xiaomi-surya

Proof
: the layer's apk installs at its version in a clean alpine:3.24 container from the published repository

Rank
: 8

About
: agnostic-layer


<a id="conveyor-deb-lane"></a>
### The conveyor gains a deb lane (the conveyor's owner, linux-package-distribution-oco): nfpm deb, a signed apt repository on pages, an install test

Project
: linux-phone-oco/lab-tools

Status
: open

Note
: Purpose: our debs are published in a signed apt repository, so Debian roots install our packages as Alpine ones do; osfact-deb-publish-kept-and-repository waits on it.

Opened
: 2026-11-19

Blocked by
: layer-apk-via-nfpm

Needs
: build

Device
: xiaomi-surya

Proof
: the layer's deb installs at its version in a clean debian:trixie container from the published repository

Rank
: 15

About
: agnostic-layer


<a id="conveyor-rpm-lane"></a>
### The conveyor gains an rpm lane (the conveyor's owner): nfpm rpm, createrepo_c, rpmsign, an install test - when a device asks for Fedora

Project
: linux-phone-oco/lab-tools

Status
: open

Note
: Purpose: a device on Fedora gets our packages from a signed rpm repository; nothing needs it until a device asks for Fedora.

Opened
: 2026-11-19

Waits
: a device asks for this format (decision 2026-11-19-device-layer-declared-once: rpm and arch only on demand)

Waits kind
: none

Device
: xiaomi-surya

Proof
: the layer's rpm installs at its version in a clean fedora container from the published repository

Rank
: 40

About
: agnostic-layer


<a id="layer-archlinux-on-pacman-lane"></a>
### The conveyor's pacman lane takes nfpm-made archlinux packages (repo-add) - when a device asks for Arch

Project
: linux-phone-oco/lab-tools

Status
: open

Note
: Purpose: a device on Arch gets our packages from our pacman repository; nothing needs it until a device asks for Arch.

Opened
: 2026-11-19

Waits
: a device asks for this format (decision 2026-11-19-device-layer-declared-once: rpm and arch only on demand)

Waits kind
: none

Device
: xiaomi-surya

Proof
: the layer's package installs with pacman in a clean archlinux:arm container from the published repository

Rank
: 40

About
: agnostic-layer


<a id="bootimg-trigger-per-base"></a>
### walleye's boot.img rewrite on kernel upgrade, one script with a trigger per base: kernel-install plugin (Fedora, Arch, Debian with systemd-boot), qcom-phone-utils on Debian, boot-deploy via deviceinfo on Nura

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: 2026-11-23, lab-tools-builder: landed lab-tools #335 (main e328e3c): lpoco layer pack adds, for an android-bootimg layer, one script /usr/libexec/NAME-bootimg (dtb appended, header from [boot], mkbootimg) and the base's trigger: kernel-install plugin 95-NAME-bootimg.install (deb, rpm), libalpm hook (archlinux), none on apk (boot-deploy reads /etc/deviceinfo). Proof: layer/tests/bootimg.rs (11, seen failing first) and layer/tests/bootimg_containers.rs (ignored; docker): Fedora through the real kernel-install add, Arch through a real pacman -U, each boot.img accepted by lpoco-bringup image check with the dtb appended. Found in the container: Arch mkbootimg needs python (added to depends); kernel-install keeps only files it knows, so the plugin writes boot.img into the entry dir after 90-loaderentry. Open: Debian is run by hand with kernel-install's arguments, not through a linux-image install (its postinst runs /etc/kernel/postinst.d; the bridge is systemd-boot's) - prove it or use qcom-phone-utils; Nura boot-deploy untested; no nfpm package built yet (lab has no nfpm).
2026-11-23, lab-tools-builder: landed lab-tools #339 (main eba9fca): Debian now proved through a real dpkg -i of a one-file linux-image whose postinst runs /etc/kernel/postinst.d (systemd-boot's bridge to kernel-install; bootctl stubbed, no ESP). Seen failing first: 'no initrd for 6.1.0-walleye' - Debian's 55-initrd links initrd.img-VERSION and the plugin only knew initrd; it now also takes initrd.img-VERSION in the entry and staging area. Plugin runs twice per install on Debian (initramfs-tools post-update hook passes the initrd, zz-systemd-boot does not); the second finds it in the entry. Container tests are ignored by CI (run by hand, LPOCO_BRINGUP). Debian bridge done. Open: Nura boot-deploy untested; no nfpm package built (lab has no nfpm); an ESP layout other than /boot/MACHINE-ID unproved. 2026-11-24, lab-tools-builder: the nfpm wait is gone: nfpm 2.49.0 packed walleye's -boot deb (hook + libexec script, Depends mkbootimg, sha256 in nfpm-on-the-lab-host). Open: Nura boot-deploy untested; an install of that real .deb in a container (the proof test) not run. 2026-11-24, lab-tools-builder: the container proof now installs the REAL nfpm packages (lab-tools #404, layer/tests/bootimg_containers.rs, ignored in CI, run by hand with LPOCO_BRINGUP): Fedora (dnf install of the rpm, then kernel-install add), Debian (apt install of the deb, then a linux-image dpkg -i whose postinst runs /etc/kernel/postinst.d) and Arch (pacman -U of the package, then a kernel package install) each leave a boot.img that lpoco bringup image check accepts with the dtb appended; 3 pass. The rpm's and deb's dependency on mkbootimg resolves in the base. Open: Nura (apk) boot-deploy untested - boot-deploy is postmarketOS's and is not in Alpine's repos, so it needs a pmOS container; an ESP layout other than /boot/MACHINE-ID unproved. 2026-11-24, orchestration's word: the Nura (apk) boot-deploy part WAITS ON THE AUTHOR'S WORD - nothing is prepared that is aimed at Nura. 2026-11-25, orchestration: done. Fedora, Debian and Arch were proved by #404. The apk part was carried by layer-apk-bootimg-trigger on plain Alpine (lab-tools #425/#427, 0.49.4), per decision 2026-11-24-plain-alpine-not-nura, so no Nura boot-deploy is wanted.

Opened
: 2026-11-19

Needs
: build

Device
: xiaomi-surya

Proof
: in a container per base, installing a new kernel package leaves a boot.img that lpoco bringup image check accepts with the dtb appended

Rank
: 11

About
: agnostic-layer


<a id="layer-export-makefile"></a>
### lpoco layer export: a source tarball with the layer's tree and an Asahi-style Makefile (install, install-alpine, install-debian, install-fedora, install-arch) for a distribution's own packager

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: 2026-11-24, lab-tools-builder: done, lab-tools #419 (released v0.49.2, #420). lpoco layer export --manifest FILE --out DIR [--pkg-version V] writes NAME-VERSION.tar.gz: files/common/PATH and files/<debian|fedora|arch|alpine>/PATH and a Makefile with install and install-debian|fedora|arch|alpine (each depends on install, installs with the packages' modes under $(DESTDIR)); the same bytes every time (sorted names, root owner, SOURCE_DATE_EPOCH or the layer's last commit; gzip -n). Proof layer/tests/export.rs (5, seen failing first): make install yields exactly the config package's files (path and mode), each install-TARGET exactly its format's package file list, no /etc/deviceinfo anywhere, the tarball is byte-equal across two runs, a destination a Makefile would misread is refused. NOTE on the proof text: 'make install yields the deb's file list' holds for install-debian (install is the common part: the deb's config package; the boot package's files are the format's extras). A package's post-install (systemctl preset, initramfs rebuild) is the packager's to run (said in the Makefile). Nothing aimed at Nura: install-alpine adds only the apk's generic extras; the Nura deviceinfo is not exported (waits on the author's word). Not run: a real distribution's source packager (rpmbuild/debuild/makepkg) on the tarball.

Opened
: 2026-11-19

Needs
: build

Device
: xiaomi-surya

Proof
: make install DESTDIR=x from the tarball yields the deb's file list

Rank
: 13

About
: agnostic-layer


<a id="upstream-policies-measured"></a>
### The AI-assisted contribution policy of each upstream of the layer, read at source: alsa-ucm-conf, linux-firmware, systemd, U-Boot, feedbackd-device-themes, DebianOnMobile (qcom-phone-utils, droid-juicer), Arch/ALARM

Project
: linux-phone-oco/docs

Status
: open

Note
: Purpose: we know at source whether each upstream of the device layer takes AI-assisted contributions, before any of our patches is offered there.

Opened
: 2026-11-19

Proof
: each upstream row in docs names its policy with a source; the upstream-first table in the material has no 'not known yet'

Rank
: 20

About
: agnostic-layer


<a id="bringup-step-layer-packaged"></a>
### A generic bring-up step device-layer-packaged (stage upkeep, helper lpoco layer pack, the format an argument) for orchestration to add to the catalogue

Project
: linux-phone-oco/docs

Status
: open

Note
: Purpose: packaging a device layer is a bring-up step in the catalogue, so each lab's step list shows whether its layer is packaged and by which helper.

Opened
: 2026-11-19

Proof
: tad q bringup-chain lists device-layer-packaged, unknown for surya and walleye until claimed

Rank
: 30

About
: agnostic-layer


<a id="firmware-extract-declared"></a>
### [layer.firmware] extract-from-partitions packed as a droid-juicer entry (deb, rpm, archlinux) and an msm-firmware-loader config (apk), never the OEM-signed blobs themselves

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: null 2026-11-24, lab-tools-builder: done for deb, rpm and archlinux, lab-tools #417 (released, #418). Looked around first: droid-juicer (Mobian, gitlab.com/mobian1/droid-juicer; Fedora packages it as rust-droid-juicer) reads /usr/share/droid-juicer/configs/<DT compatible>.toml, one [juicer] section whose firmware array names partition, origin folder, destination under the firmware dir and files (name, rename), plus folders and partdump (not used here). [layer.firmware] gains compatible and [[layer.firmware.source]] (partition, origin, destination, files = [{name, rename?}]); the manifest refuses anything that would break that TOML or leave its folders (plain words and relative paths only), sources without compatible, and any [[layer.file]] under /usr/lib/firmware (vendor firmware is never packaged). lpoco layer pack writes the entry into NAME-config for deb, rpm and archlinux and makes droid-juicer a dependency (token map applies); the real nfpm deb of the fixture holds the entry and 'Depends: droid-juicer'. Proof manifest/tests/schema.rs (2), layer/tests/pack.rs deb_rpm_and_archlinux_get_the_extractors_entry..., no_package_holds_an_oem_firmware_file, apk_gets_no_extractor_entry... (seen failing first). WAITING ON THE AUTHOR'S WORD (nothing is prepared aimed at Nura): apk, the msm-firmware-loader config - pack prints a line saying so and writes none. Open elsewhere: surya's own [layer.firmware.source] list is surya-lab's builder's (paused; it needs the file names read from the phone's vendor partitions). Not tried: droid-juicer itself reading the entry (it is not in Debian trixie or the lab's images).

Opened
: 2026-11-19

Needs
: build

Device
: xiaomi-surya

Proof
: the test's packages hold the extractor's entry for surya and no file under /lib/firmware signed by the OEM

Rank
: 12

About
: agnostic-layer


<a id="dt-check-image-published"></a>
### dt-check's baked image built on the lab and run for real (publishing waits on the author's registry)

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: Local half done 2026-11-19: baked image built on the lab, real run proven (clean on enabled pm8998/pm6150 watchdog nodes; bogus-prop named, 3 violations, exit 1; binding clean); pin lpoco-dt-check@sha256:632e25f8b283316564bbe54d2a9d80be74276870361ec4f506d334a39e7bd1d2 (local id, lab only). Not done: publishing, on the author naming a registry (ghcr.io/linux-phone-oco or none).

Opened
: 2026-11-19

Needs
: build

Device
: google-walleye

Proof
: a real dt-check dtbs run with the pushed image names a bogus property's violation and exits 1

Rank
: 1

About
: bringup-steps


<a id="layer-install-test-per-distro"></a>
### CI installs each phone's packages into a clean container of every enabled distribution, then runs the health suite

Project
: linux-phone-oco/lab-tools

Status
: open

Note
: Purpose: a phone's packages are known to install and pass the health suite on every enabled distribution before any phone gets them, as the author agreed. | The author, with his yes to decision 2026-11-19-device-layer-declared-once ('ok, sounds good'), on how it stays organized (through the Top Coordinator, 2026-11-19): CI per change builds each phone's packages in every enabled format and installs them into a clean container of that distribution; the phone's health suite runs after installing from each repository.

Opened
: 2026-11-19

Blocked by
: layer-test-in-lab-tools

Needs
: build

Device
: xiaomi-surya

Proof
: per change, CI packs each declared phone's layer in every enabled format, installs it into a clean container of that distribution (alpine, debian, ...), and checks every declared file is in place; the phone's health suite runs after installing from each published repository. Grows from test-layer-apk-and-deb.sh. Fails while a format's install leaves a declared file out

Rank
: 9

About
: agnostic-layer


<a id="site-packaged-and-upstream"></a>
### The site shows, per phone, which distributions it is packaged for and which layer pieces are already upstream

Project
: linux-phone-oco/docs

Status
: open

Note
: The author's second part of 'how it stays organized' (with his yes to decision 2026-11-19-device-layer-declared-once): the site and the steps view show per phone which distributions it is packaged for and which layer pieces are already upstream, derived from the data. 2026-11-26, orchestration: a builder found nothing to derive it from (lab-tools-builder run, nothing landed): no layer is published in any format yet, docs has no table of where a layer is published, and upstream_items does not mark which layer piece a row is. Blocked by layer-apk-via-nfpm, the first publishing (an apk in the conveyor's Alpine repository); when it lands orchestration adds the published-in table and the layer-piece mark with a feed from the bases (schema, records, queries are orchestration's: AGENTS.md), then the builder builds the view.

Opened
: 2026-11-19

Blocked by
: layer-apk-via-nfpm

Device
: xiaomi-surya

Proof
: the steps view (or its own view) shows per phone a row of the formats/repositories its layer is published in and, per layer piece (kernel, dtb, firmware, UCM, udev, boot glue), whether it is upstream (from upstream_items) - derived from the data, a make verify check that every declared phone appears

Rank
: 30

About
: agnostic-layer


<a id="conveyor-site-origin-licence"></a>
### The conveyor's published page lists each package's licence, origin and source link

Project
: linux-phone-oco/docs

Status
: done

Note
: 2026-11-19, conveyor-builder: conveyor PR 22 (v1.2.2): each package on the apk page has its licence (index L:), project url, origin (the APKBUILD's '# Origin:' line) and exact source (source= as abuild expands it, plus the APKBUILD folder at the release tag), derived, kept per package in origins/NAME.json; tests/alpine/run.sh proves it. Seen on https://linux-phone-oco.github.io/lab-tools/ for lpoco-health (MIT OR Apache-2.0, tag lpoco-health-v0.24.0). The sxmo-utils proof is moot: it left the pages (sxmo-apk-retired).

Opened
: 2026-11-19

Needs
: build

Device
: xiaomi-surya

Proof
: the published lab-tools page shows sxmo-utils with AGPL-3.0-only, its '# Origin:' line and the tag's source link

About
: nura-relation


<a id="lpoco-health-suspend-trace-hook"></a>
### lpoco-health suspend cycle: pre/post hooks or a --trace option (dyndbg, irq trace), so probes need no wrapper

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: Taken over from surya-lab's queue (the lanes waker nudged surya over a lab-tools build item; coordinator, 2026-11-19). surya's sleep/bt-trace.sh is the stopgap probe that wraps the cycle to trace Bluetooth across suspend; it is removed once this exists. Fits beside suspend_stop (lab-tools #209). 2026-11-24, lab-tools-builder: done on the host side, lab-tools #406 (released v0.48.11, #405): lpoco-health suspend cycle --trace. The manifest's [health] suspend_trace_dyndbg (dynamic_debug queries, the tool adds +p/-p) and suspend_trace_irq (irq numbers) become env SUSPEND_TRACE_DYNDBG/SUSPEND_TRACE_IRQ (devlab test, schema regenerated); with --trace the sites go on before the suspend (tracing_on, irq_handler_entry enable + filter 'irq == N || ...', control '+p'), after the wake the trace and a 150-line dmesg tail are kept as var/lib/lpoco-health/suspend/cycle.trace and cycle.dmesg and counted in the report ('trace': irq_events, files, problems), and tracing_on, the event's enable and filter are written back as they were found (a dynamic_debug site is switched off with -p: one already on at boot is off afterwards). trace.json records what is on, written first or nothing is switched on; a cut-off cycle's sites are put right by the next cycle. Without --trace nothing is touched; --trace with nothing declared, a query that carries its own flag, or a tracefs that cannot be switched on refuses the cycle (exit 2, nothing suspended). Proof health/tests/suspend_cycle.rs (8 new, a made-up phone; seen failing first) - the programmer review found: the stop must restore not clear, a failed record write must stop, collection errors must be reported: all fixed. NOT tried on a phone (surya is paused): the first real --trace cycle is surya's; surya-lab's builder declares suspend_trace_dyndbg = ['file drivers/bluetooth/hci_qca.c', 'file drivers/tty/serial/qcom_geni_serial.c'] and suspend_trace_irq = [157] in device.toml and removes sleep/bt-trace.sh then.

Opened
: 2026-11-19

Needs
: build

Device
: xiaomi-surya

Proof
: health/tests/suspend_cycle.rs from fixtures: a cycle run with --trace (or a declared [health] suspend_trace / pre and post hooks) enables the given dynamic_debug sites and irq tracepoints before suspend, collects their output after resume into the run's report, and restores them; without the option nothing is changed

Rank
: 8

About
: health-reports-pieces


<a id="lpoco-attended"></a>
### lpoco attended: a Rust library so a lane's attended procedure is a short entry file of named steps that reads like a script

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: 2026-11-19, lab-tools-builder: proof re-run on lab-tools main 10ab8d3 (cargo test -p lpoco-attended: all pass; dry run and real run against a stand-in devlab, failing check names its step, prompt-and-wait, log with step output). Closed as the library. Former open parts now have their own item or need hardware: unattended runner = bringup-step-runner; LAVA export = attended-export; step time limit, --from, prompt files exist. Not done: no run on a real phone (builders never touch one).

Opened
: 2026-11-19

Needs
: build

Device
: xiaomi-surya

Proof
: lab-tools tests: a sequence file with steps, a stopping check, a prompt-and-wait point and a log runs in --dry-run and for real against a stand-in phone; a failing check stops the run and names the step

Rank
: 1

About
: bringup-steps


<a id="attended-step-library"></a>
### lpoco-attended library steps boot_once, wait_for_usb, back_to_known_good, read_dmesg - keyed to bring-up steps, values from device.toml

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: 2026-11-19, lab-tools-builder: first three library steps landed (lab-tools #250: dmesg_clean, check_probe, wait_for_phone; tested on a stand-in via examples/library.rs). Open: boot_once and back_to_known_good through lpoco lab kernel try / the kept kernel, wait_for_usb, read_dmesg; their values from a device.toml [attended] table (known-good entry, usb id) in the manifest crate, schema regenerated; surya-lab lab/attended to use them; fit procedures/NAME.rs (decision 2026-11-19-procedures-one-shape). 2026-11-19, lab-tools-builder: read_dmesg(text) and wait_for_usb(vendor:product, tries, every) landed (lab-tools #251, main fb2e94d): the host's sysfs USB folder is read through the contract's LPOCO_ATTENDED_SYSFS_USB (listed in --help), an empty dmesg text and a malformed id are refused before the phone is reached, an unreadable folder is named. Proof: attended/tests/attended.rs read_dmesg_needs_the_line_in_the_log_and_names_what_was_missing, wait_for_usb_passes_when_the_id_is_on_the_bus..., wait_for_usb_sees_a_device_that_arrives_late_refuses_a_bad_id_and_names_an_unreadable_folder (the example did not yet know the steps, so it failed to compile first; review caught the undeclared env var, the empty text, error-text asserts that matched the step's own line, no retry or id tests). Open now: boot_once and back_to_known_good (through lpoco lab kernel try / the kept kernel, never around it; values from the manifest's [device]/[boot]/kernel entries and the USB ids devlab finds the phone by, a new field only for what no table has: orchestration, decision device-layer-declared-once), keying to bring-up ids, surya-lab lab/attended to use the steps, procedures/NAME.rs shape. Not covered: dry run of the two new steps, interface entries in the fake bus. 2026-11-19, lab-tools-builder: boot_once(name) and back_to_known_good() landed (lab-tools #253, main bc1dedf): boot_once goes through devlab kernel try NAME (devlab waits, measures and refuses an entry with no try left) and refuses a name devlab would not take (+, capitals, empty) before reaching devlab; back_to_known_good reboots the phone as root into its default (set -e, so a reboot not scheduled fails the step); a dry run reaches neither. New crate-private devlab() beside Phone. Proof: attended/tests/attended.rs boot_once_asks_devlab_for_one_try_of_the_named_kernel_and_names_a_refusal, boot_once_refuses_a_name_devlab_would_not_take_before_reaching_it, back_to_known_good_reboots_the_phone_into_its_default_and_a_dry_run_does_not, a_reboot_that_was_not_scheduled_fails_the_step_and_a_dry_boot_once_reaches_nothing (the example did not know the steps, so it failed to compile first; the stand-in fakes systemd-run, systemctl, reboot, shutdown, poweroff, sync so no test can reboot the host). Review caught the reboot script's exit status, the host-reboot risk in tests, the missing boot_once dry case, the dropped devlab output. Open now: the kernel name is a parameter; per orchestration's order (decision 2026-11-19-procedure-values-from-the-named-device) both steps move to kernel entries / kept kernel from device.toml under attended-device-values (rank 2, next); keying to bring-up ids; surya-lab lab/attended to use the steps; procedures/NAME.rs shape; not covered: back_to_known_good on a real phone, a try on a phone. 2026-11-19, lab-tools-builder: wait_for_usb keyed to bring-up step gadget-enumerates (lab-tools #255, main ecc4e01); proof attended/tests/attended.rs wait_for_usb_is_keyed_to_the_bring_up_step_gadget_enumerates (seen failing first: the dry log named no step). Review: the step proves vendor:product only, not the serial half of the id, said in its doc; the other steps are left unkeyed on purpose (no docs step matches: read_dmesg, check_probe, wait_for_phone are generic; boot_once/back_to_known_good are moves, not proofs). Open now: serial in wait_for_usb (with attended-device-values), surya-lab lab/attended to use the steps, procedures/NAME.rs shape, not covered: back_to_known_good and a try on a real phone. 2026-11-19, orchestration: done - the seven steps are in lpoco-attended (v0.29.3 and lab-tools #255). What stayed open moves to its own item: the USB serial and the kernel names from device.toml go to attended-device-values; procedures/NAME.rs to attended-scaffold; surya-lab's use of the library to surya's move item. Marked done so the builder's query takes attended-device-values next.

Opened
: 2026-11-19

Needs
: build

Device
: xiaomi-surya

Proof
: lab-tools attended tests: each step against a stand-in phone reads its values from a fixture device.toml (no device value in the library), names its bring-up step id, runs in --dry-run without touching anything; surya-lab lab/attended uses them in place of its inline copies

Rank
: 1

About
: bringup-steps


<a id="kernel-try-cmdline"></a>
### lpoco lab kernel try --cmdline: boot an entry once with an extra or replaced kernel command line

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: 2026-11-19, lab-tools-builder: landed (lab-tools #272, main 7b894fb). lpoco-lab kernel try NAME --cmdline ARGS writes pmos-NAME-cl+1-0.conf (the installed kernel's entry, options followed by ARGS, bless masked, one try); ARGS go to the phone as a file read into an env var and appended by awk, never into a shell string; refused when empty, with a newline, no options line to extend, or the kernel not installed; --dtb with --cmdline refused (try one, then the other). The + refusal says why (systemd-boot's try counter; label free, e.g. calls4); names ending -cl or -dt are refused (they clash with a try entry); kernel remove takes the -cl and -dt entries and dtbs-NAME-dt (review catch: it left them and kept the modules). Proof: devlab/src/kernel.rs tests a_cmdline_try_extends_the_options_once_and_never_blesses, a_cmdline_try_of_an_entry_without_options_or_an_absent_kernel_is_refused, a_cmdline_of_more_than_one_line_or_none_is_refused_and_a_plus_in_a_name_says_why, removing_a_kernel_takes_its_try_entries_... (seen failing first). Open: outcome::judge compares the booted initrd name with the NAME-cl/NAME-dt name when LoaderEntrySelected is empty, so a try that did boot reads as not chosen; run once on the phone's busybox awk (tested with gawk); no run on a phone yet. Available when the release PR (v0.32.1+) is merged and the host prepared.

Opened
: 2026-11-19

Needs
: build

Device
: xiaomi-surya

Proof
: lab-tools devlab tests: kernel try NAME --cmdline ARGS writes a one-boot entry whose command line carries ARGS, refused when ARGS holds a newline or the entry has none to extend; the next boot is stock

Rank
: 4

About
: bringup-steps


<a id="attended-scaffold"></a>
### lpoco attended new|run|check: scaffold, run and dry-run a device repo's procedures/NAME.rs

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: 2026-11-19, lab-tools-builder: landed (lab-tools #268, main 02aaa7a): lpoco-attended binary (attended/src/bin/lpoco-attended): new NAME writes procedures/NAME.rs for the repo's device.toml codename (the repo's procedures/steps crate in the cargo block when present; refuses an existing file, a link, a bad name, a codename that is not one safe word; mode 0755), run NAME passes --dry-run/--log/--device/--until/--part through and returns the procedure's exit code, check dry-runs every procedure (own scratch logs, --device handed on) and names each failure, exit 1. Proof: attended/tests/scaffold.rs (9; seen failing first as no binary; new+real rust-script dry run unchanged; stand-in rust-script for the rest). Review (programmer) caught codename/lib-path injection into the file, check ignoring --device, check/run disagreeing on what a procedure is, a write through a dangling link, predictable log names: all fixed with tests. Open: the binary is not yet in the release packaging (check packaging lists), unknown extra arguments are dropped silently, exit 2 is both the tool's error and the lib's, --lib beside a steps crate on the git tag gives two copies of the crate. Next for the lane: surya-lab and google-walleye-lab move their procedures over; attended-lift.

Opened
: 2026-11-19

Needs
: build

Device
: google-walleye

Proof
: lab-tools tests: in a fixture device repo, attended new NAME writes procedures/NAME.rs that runs in --dry-run unchanged; with procedures/steps present it is in the cargo block; run NAME passes --dry-run/--log through; check dry-runs every procedure against the stand-in phone and names the failing one

Rank
: 4

About
: bringup-steps


<a id="chip-layer"></a>
### The chip layer: knowledge of a part, for any product, upstream first; docs keeps a thin row per part number that links up

Project
: linux-phone-oco/docs

Status
: in-progress

Note
: Research chip-layer-open-homes, decision 2026-11-19-chip-knowledge-upstream-first-docs-indexes-by-part. Done here: the chips table (chips-table). Open: lpoco-chip-check, lpoco-chip-series-check, chip-series-in-fork-linux, chip-boards-claimed-by-bases; each lab's chips written as it brings one up (walleye: ti-drv2624, ti-tas2557 first).

Opened
: 2026-11-19

Proof
: test-chip-record

Rank
: 30

About
: bringup-steps


<a id="chips-table"></a>
### The chips table: one row per part number, about the part whatever product carries it, linking up to its homes (ikb chip, tad q chips)

Project
: linux-phone-oco/docs

Status
: done

Note
: 2026-11-19, research-chip-layer: declared in tables.toml (chips; a chip is a subject: decisions, research, backlog, summaries and session logs may be about it; chips joins the unique ids), records/chip.sql, queries/chips.sql, bin/test-chip-record.sh in make verify. First rows: ti-tas2557, ti-drv2624.

Opened
: 2026-11-19

Proof
: test-chip-record

About
: chip-layer


<a id="lpoco-chip-check"></a>
### lpoco chip check: a library step that tells a chip is present and bound on any board, from its chips row (identify) and the board's device.toml

Project
: linux-phone-oco/lab-tools

Status
: open

Note
: Purpose: any board checks that its chips are present and bound by one library step, in place of walleye-only shell such as amp-present.sh. | Decision 2026-11-19-chip-knowledge-upstream-first-docs-indexes-by-part (3) and 2026-11-19-procedures-chain-small-device-agnostic-steps: one Step type for lpoco-attended and the runner. Board values (bus, address) from device.toml, chip values (driver name, id register and value) from docs' chips row; reading only, never writing the chip. Today the same check lives as walleye-only shell in google-walleye-lab tests/health/base/amp-present.sh.

Opened
: 2026-11-19

Proof
: lab-tools unit test on a stand-in sysfs and i2c; then walleye's amp-present.sh rewritten as library calls gives the same verdicts (amp-present-0x4c/0x4d, haptics-chip-present)

Rank
: 20

About
: chip-layer


<a id="lpoco-chip-series-check"></a>
### lpoco chip series-check: a chip's series is binding, driver, dts apart, each passing checkpatch --strict and dt_binding_check, authors kept

Project
: linux-phone-oco/lab-tools

Status
: open

Note
: Purpose: a chip's series is checked in the order upstream reads before anything is sent; chip-series-in-fork-linux waits on it. | Decision 2026-11-19-chip-knowledge-upstream-first-docs-indexes-by-part (1): the order upstream reads (docs.kernel.org devicetree/bindings/submitting-patches). Runs on a topic branch of fork-linux; checks only, sends nothing.

Opened
: 2026-11-19

Proof
: fails today on porthole's DRV2624 (0018 has no binding) and passes on Boiano's TAS2557 v3 shape (dt-bindings 1/2, driver 2/2); a lab-tools test on two fixture series

Rank
: 30

About
: chip-layer


<a id="chip-series-in-fork-linux"></a>
### Each chip a topic branch in fork-linux: ti-drv2624 (binding new, porthole's driver, board dts apart), ti-tas2557 (Boiano's v3 as on the list)

Project
: linux-phone-oco/docs

Status
: open

Note
: Purpose: walleye's haptics and amplifier chips go upstream as clean series with their authors kept, checked by lpoco-chip-series-check before anything is sent. | For the upstreams lane. DRV2624: write the YAML binding (ti,drv2624: the LRA properties porthole's driver reads), keep porthole's driver with Giuseppe Maggio's authorship, our changes as commits on top, then a dts patch per board (taimen, walleye). TAS2557: carry Boiano's v3 unchanged and test it on walleye; a reply on the list is the author's, in his name. Nothing is sent by an agent.

Opened
: 2026-11-19

Blocked by
: lpoco-chip-series-check

Proof
: lpoco chip series-check passes on topic/chip-ti-drv2624; the chips rows' homes name the branches

Rank
: 30

About
: chip-layer


<a id="chip-boards-claimed-by-bases"></a>
### Device bases claim the chips they carry (part, bus, address, read back or not); docs pulls the claims into the chips' boards

Project
: linux-phone-oco/docs

Status
: open

Note
: Purpose: each chip's row shows which boards carry it, from the device bases' own claims, once a second lab writes chips. | Only once a second lab writes chips (decision 2026-11-19-chip-knowledge-upstream-first-docs-indexes-by-part rejected a join table until then); the shape follows feed-device-parts and feed-device-steps.

Opened
: 2026-11-19

Proof
: a feed test like test-feed-device-steps: a base's claim shows on its chip, an unclaimed board stays a claim

Rank
: 30

About
: chip-layer


<a id="attended-device-values"></a>
### lpoco-attended loads the named device's device.toml: steps read keys, a missing key fails the dry run, devlab gets --device

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: 2026-11-19, lab-tools-builder: slice 1 landed (lab-tools #260, main dfc90aa): procedure(name, device) finds the device's device.toml (--device FILE, else from the folder upwards), loads it with lpoco-manifest, refuses a missing or invalid one or another phone's codename before any step or the log (exit 2, also in a dry run), and every devlab call is handed --device PATH (phone sh/root, kernel try) so two phones on the bench are never mixed up. Proof: attended/tests/attended.rs devlab_is_handed_the_manifest_named_by_the_flag_not_the_one_the_folder_finds, the_manifest_is_found_from_a_folder_below_it_and_a_relative_flag_is_made_absolute, a_procedure_for_another_device_is_refused_before_any_step_even_in_a_dry_run, no_device_manifest_or_a_wrong_one_is_named_before_any_step, a_refusal_comes_before_the_log... (written with the change, failing before). Review fixed: log opened before the check, current_dir error hidden, weak tests. Only schema and codename are checked: devlab still judges [connection]. Open: steps reading keys (wait_for_usb id and serial, boot_once/back_to_known_good kernel names from kernel entries and the kept kernel; no table holds the usb vendor:product yet, add it under [boot.gadget] or [device]), a missing key failing the dry run naming it, surya-lab and walleye consts moving into device.toml. Next in orchestration's order: attended-physical-steps, then attended-scaffold.
 2026-11-19, lab-tools-builder: slice 2 landed (lab-tools #264, main): [[host.gadget]] usb_id = "vendor:product" in device.toml (four hex digits each, checked and lowercased when the manifest is read, schema regenerated; the table devlab/host already use for the phone's gadget serial); steps::wait_for_gadget(tries, every) reads the first usb_id from the loaded device.toml, and a device without one ends the run with exit 2 naming the key, the file and the step, in a dry run too (the manifest is kept in the attended Config; declared() is the one place a step asks for a key). Proof: attended/tests/attended.rs wait_for_gadget_looks_for_the_usb_id_the_device_declares_not_one_the_procedure_carries, a_device_without_the_usb_id_fails_the_dry_run_naming_the_key_and_touches_nothing, the_first_gadget_that_declares_a_usb_id_is_the_one_waited_for; manifest/tests/usb_id.rs (seen failing first). Review: error names the gadget serial, README line added. Known: a step reads its key when it is built, so in a real run steps before it have already run (dry-run first, or put key-reading steps first); usb_id is a String checked in two places (manifest parse, wait_for_usb): a UsbId newtype in lpoco-manifest with a schema pattern would make it one; no table holds the boot kernel names or the kept kernel yet (boot_once/back_to_known_good still take names from the file); surya-lab and walleye consts have not moved into device.toml. Next: attended-physical-steps. 2026-11-19, lab-tools-builder: slice 3 landed (lab-tools #267, main 1938597): device.toml [kernels] (test = kernel entry names, kept = the kernel kept as default, listed in test; names lowercase/digits/-, one rule: lpoco_manifest::is_kernel_name; schema regenerated). steps::boot_once(name) takes only a name the device lists under [kernels] test, back_to_known_good() needs the [kernels] table and names the kept kernel (or stock) in its step; a missing table or an unlisted name ends the run with exit 2 naming the key, the file and the step, in a dry run too (a name devlab would refuse is still the step's own refusal). Proof: manifest/tests/kernels.rs; attended/tests/attended.rs boot_once_takes_only_a_kernel_the_device_declares_and_names_the_key_when_it_does_not, back_to_known_good_needs_the_kernels_table_and_names_the_kept_kernel_it_returns_to, a_name_devlab_would_refuse_is_named_as_such_even_when_the_device_declares_no_kernels (the manifest ones seen failing first; the attended ones written before the code, not run alone). Closed with the lab-tools part only: surya-lab's and walleye's consts moving into their device.toml (and declaring [kernels]) are their lanes' item, not this one; any procedure that calls these two steps now fails until its device declares [kernels]. Not done: [kernels] kept is declared, not checked against the phone; devlab/src/kernel.rs valid_name still carries its own copy of the rule (devlab could call is_kernel_name).

Opened
: 2026-11-19

Needs
: build

Device
: xiaomi-surya

Proof
: lab-tools attended tests with two fixture device repos: procedure(name, device) loads the named one's device.toml; wait_for_usb() and check_probe read their keys from it; --dry-run with a key missing fails naming the key and touches nothing; phone() runs devlab with that device's --device even when run from the other repo

Rank
: 2

About
: bringup-steps


<a id="attended-lift"></a>
### lpoco attended lift: every device repo's procedures/steps beside the library, near-duplicates flagged by body

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: 2026-11-19, lab-tools-builder: lab-tools #282 (main): lpoco attended lift --repos DIR,DIR [--library DIR] --format csv (kind,step,places): bodies compared as comment-free token runs with the fn name left out; use-library, lift (same body in 2+ repos), lift-differing (a name in 3+ repos whose bodies differ), listed. Proof: attended/tests/lift.rs, 7 tests (renamed pair, library, single listed, 3 differing vs 2, literals/raw strings lose no step, two agree + one differs, unreadable file stops naming it), seen failing first; programmer review fixed char-literal/raw-string tokenizing, unbalanced braces now an error, name pass before body pass. Open: --repos is explicit (device-template's repo list is not read yet); patrol's round and the 'lift STEP' items are not wired; release PR left for land --release.

Opened
: 2026-11-19

Needs
: build

Device
: google-walleye

Proof
: lab-tools attended tests with two fixture device repos and the library: a step copied into both (renamed) is flagged as one pair with both places; a step the library already has is flagged as 'use the library'; a step in one repo only is listed, not flagged; three differing copies are flagged, two differing are listed

Rank
: 9

About
: bringup-steps


<a id="attended-export"></a>
### lpoco attended export: a procedure's checks as a LAVA test definition others' labs can run

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: Landed lab-tools #442 (main 4653bd2). Export is the check scripts only; a follow-up could make checks state expectations as data.

Opened
: 2026-11-19

Needs
: build

Device
: google-walleye

Proof
: lab-tools attended tests: export of a fixture procedure writes a LAVA test definition whose run steps are its checks, with the device's values filled from device.toml; it validates against LAVA's schema

About
: bringup-steps


<a id="attended-physical-steps"></a>
### lpoco-attended: physical steps (press_power, hold_button, unplug_usb, replug_usb, touch, swipe, look_for, listen_for, confirm) over a Bench trait, the person backend only

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: 2026-11-19, lab-tools-builder: landed (lab-tools #265, main 3b36880): attended::bench (Act, ActKind, Bench, bench()) and steps press_power, hold_button, unplug_usb, replug_usb, touch, swipe, look_for, listen_for, confirm; ask_author is confirm. The person backend prints the act and what to check and files the answer; a bench that claims an act does it, the person the rest; a dry run ends each line with (by DOER); a real run says 'by BENCH' only for a bench (a person's lines are as before); --until FIRST_PROMPT stops only at an act a person does. Proof: attended/tests/attended.rs each_physical_act_goes_through_the_person..., a_physical_act_the_person_says_did_not_go_stops..., a_dry_run_lists_the_doer_of_each_act_and_asks_no_one, a_bench_that_claims_an_act_does_it_instead_of_the_person_and_only_that_act, a_run_stopped_at_the_first_prompt_passes_an_act_a_bench_does..., the_log_says_who_did_each_act_and_a_plain_ask_keeps_its_old_lines (failing first as missing API). Review fixed: weak until test, changed ask output, lock held over claims. Known: the doer is taken when the step is built (a bench put on the bench later does not do it, documented); a bench's do_act must check act.check itself; no rig backend, no read of lab.toml yet. Next: attended-scaffold.

Opened
: 2026-11-19

Needs
: build

Device
: google-walleye

Proof
: lab-tools attended tests: each physical step through the person backend prints its act and what to check and records the answer; --dry-run lists the doer of each act (person); a stand-in Bench that claims unplug_usb is called instead of the person for that act only; ask_author still compiles and maps to confirm

Rank
: 3

About
: bringup-steps


<a id="kernel-try-usb-timeline"></a>
### lpoco lab kernel try (and any reboot it waits on) reports the host's USB timeline for the phone: frozen, re-enumerating or absent

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: 2026-11-19, lab-tools-builder: landed lab-tools #291, released v0.35.1. devlab/src/usb_timeline.rs reads the host's journalctl -k --utc -o short-iso (from an hour before the try, times passed as arguments) for the [[host.gadget]] usb_id and serial and says frozen / re-enumerating (settle 60 s) / absent (no event, or gone and not back; a log with no kernel line is 'not known yet'); try_and_report's ten-minute bail prints it. Proof: devlab test kernel_try_reports_usb_timeline (the 14:25-14:48 night fixture; seen failing first) and four more (port-keyed matching, 60/61 s boundary, empty log). Review (programmer) fixed: window too late for a freeze that never left the bus, events matched across ports, an empty log read as absent. Open: not run on the real lab with a real hang; the later attended step read_usb_timeline; one shared kernel-log scanner with lpoco-host gadgets_seen (two parsers now); a device with no serial line is accepted.

Opened
: 2026-11-19

Needs
: build

Device
: xiaomi-surya

Proof
: lab-tools devlab test kernel-try-reports-usb-timeline: fed the host journal excerpt of 2026-11-19 14:25-14:48 (surya-lab research 2026-11-19-calls4-hang-was-the-reboot-out-of-calls-plus), it says 'frozen: device N connected since T, no re-enumeration'; a normal boot's two enumerations 12 s apart read as re-enumerating; no events read as absent

Rank
: 7

About
: bringup-steps


<a id="host-clones-fresh"></a>
### lpoco host keeps the shared clones fresh: a user timer fast-forwards each clean main checkout under ~/Projects to origin/main

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: 2026-11-19, orchestration: live. lab-tools #289 (v0.35.0); lab.toml [clones] declared (grenudi/lab-machine), lpoco-host-clones.timer enabled by prepare, first run 21:14 fast-forwarded clean clones and named snapall (diverged). Its first run also moved the author's own repositories under ~/Projects: folders narrowed to the commons parents; the filter is host-clones-commons-only (rank 1).

Opened
: 2026-11-19

Needs
: build

Device
: xiaomi-surya

Proof
: lab-tools host tests: lab.toml declares [clones] (folders, every); plan lists the user timer; the job fetches and fast-forwards a clone that is clean and on main, leaves a dirty, detached or diverged one alone and names it; after prepare, clones-check reports none behind

Rank
: 1

About
: agent-folder


<a id="attended-binary-shipped"></a>
### lpoco-attended's binary ships with the lpoco family and reaches the lab by lab.toml; a stray argument is refused, not dropped

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: 2026-11-19, lab-tools-builder: landed (lab-tools #274, main 6640337). lpoco-attended is in host FAMILY (lpoco host plan installs it from lpoco-attended-vX like its siblings; the plan test asserts it); lpoco attended refuses a third word (run NAME extra) with exit 2 naming it. Proof: attended/tests/scaffold.rs a_stray_argument_is_refused_naming_it_and_nothing_runs (seen failing first), host/tests/plan.rs. Differs from the item's proof: an unknown flag (--bogus) was already refused by argenv, exit 1 not 2, naming it (test a_flag_that_is_not_declared_is_refused...); left at 1. Left for orchestration: pin lpoco-attended in lab.toml and prepare the host after the release (both keeper leases free). check NAME still ignores NAME.

Opened
: 2026-11-19

Needs
: build

Device
: xiaomi-surya

Proof
: lab-tools: the release builds and attaches the lpoco-attended binary like its siblings; attended tests: lpoco-attended run NAME --bogus exits 2 naming the argument; then lpoco-host plan from lab.toml lists lpoco-attended at the release

Rank
: 5

About
: bringup-steps


<a id="manifest-attended-keys"></a>
### lpoco-manifest gives homes to the attended keys: [connection] port, [tools] adb/fastboot, [health] battery floor, [boot] device_wait/back_wait, [images.NAME], [procedures.NAME]

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: 2026-11-19, lab-tools-builder: landed lab-tools #270 (main df874ae), released as v0.32.0 (tags lpoco-manifest-v0.32.0, lpoco-attended-v0.32.0). [connection] shell_port/shell_address, [tools] adb/fastboot, [health] battery_floor_mv + battery_source (fastboot-getvar; the two go together), [boot] device_wait/back_wait, [images] dir + [images.NAME] path/sha256, [procedures.NAME] numbers and words; lpoco-attended dev("a.b") and proc("key") (NAME = procedure name as lowercase words joined by -) give a Val (.int/.float/.text); a missing or wrong-kind key ends the run exit 2 naming it - found by --dry-run only when read outside a step closure. Proof: manifest/tests/attended_keys.rs (6), attended/tests/attended.rs a_procedure_reads_the_devices_keys_and_its_own_values_by_name, a_missing_key_fails_the_dry_run_naming_it_before_any_step; device.schema.json regenerated. Review fixed: dotted procedure keys refused, empty procedure name stops, one name rule (is_kernel_name). Known: a misspelt key directly under [images] is refused but the error does not name it (flatten); a misspelt [images.X] table is taken as an image named X; inf/nan, empty tool paths and battery_floor_mv = 0 parse. Open: no per-image sha256 check against the file yet; no device repo declares the keys yet (walleye/surya moves).

Opened
: 2026-11-19

Needs
: build

Device
: google-walleye

Proof
: lab-tools manifest tests: a device.toml with every key of walleye's list (note walleye-to-orchestration-manifest-keys.md) passes lpoco-manifest check and a misspelt one is refused; device.schema.json regenerated; lpoco-attended reads dev("health.battery_floor_mv") and proc("window") from it, and a procedure's --dry-run fails naming a missing [procedures.NAME] key

Rank
: 3

About
: bringup-steps


<a id="kernel-try-heartbeat"></a>
### A test kernel's own hook writes breadcrumbs to the ESP from the first second: initramfs start, then uptime and the last kernel lines every 10 s

Project
: linux-phone-oco/lab-tools

Status
: in-progress

Note
: Purpose: a test kernel that hangs or loses its start still leaves on the ESP how far it got, so the keeper's try says where it stopped. | 2026-11-23, lab-tools-builder: host side landed (lab-tools #370): the try hook writes 'initramfs start, uptime' to test-boot.stage before any sleep, then every 10 s uptime and the last kernel lines until PID 1 is systemd; the ESP is mounted per write, never held; it leaves when the root is gone; lpoco-lab kernel log reads the stage file. Proof: devlab/src/kernel.rs the_hook_writes_its_stage_line_before_it_sleeps_and_beats_until_systemd_runs, the_hook_leaves_quietly_when_the_initramfs_root_is_gone, the_hook_saves_the_log_and_reboots_when_systemd_never_runs (seen failing first; host sh, not busybox ash). Open: one keeper try of a held-initramfs kernel leaves the heartbeat on the ESP (surya lane, phone); hook never run under busybox sh; no release PR existed.

Opened
: 2026-11-19

Waits
: a keeper try on surya (its lane resumed 2026-12-22); the host side has landed (lab-tools #370)

Waits kind
: none

Needs
: build

Device
: xiaomi-surya

Proof
: lab-tools devlab test (surya's test-boot-heartbeat): the try hook's text writes the stage line before any sleep and appends a heartbeat every 10 s until PID 1 is systemd; then one keeper try of a kernel whose initramfs is held leaves the heartbeat on the ESP, read by lpoco lab kernel log

Rank
: 8

About
: bringup-steps


<a id="attended-ready-on-host"></a>
### lpoco-attended check --host: a procedure is ready only when the lab's installed lpoco/devlab read its device.toml and run its dry run

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: 2026-11-19, lab-tools-builder: landed (lab-tools #276, main): lpoco attended check --host also runs the installed devlab (LPOCO_ATTENDED_DEVLAB) on the repo's device.toml: --version, then --device FILE keeper status (read-only), each cut after 30 s; a failure prints 'host: FAILED' naming the binary, its version and its refusal, exit 1. Proof: attended/tests/scaffold.rs check_host_fails_naming_an_installed_devlab_that_cannot_read_the_manifest (stand-in 0.24.0 refusing [kernels]), check_host_passes_..._calls_it_once, check_without_host_never_calls_the_installed_devlab, check_host_fails_for_a_devlab_that_is_missing_or_has_no_version (seen failing first as unknown flag --host). Review (programmer) caught no time limit, empty version, stale usage/README: fixed. Not covered: the procedures' own dry run still uses the linked library (only the devlab call is host-real); lpoco itself is not probed; no test of the 30 s cut. Not yet in a release (release PR left). Orchestration still prepares the host when a release changes the manifest.

Opened
: 2026-11-19

Needs
: build

Device
: xiaomi-surya

Proof
: lab-tools attended tests: check --host with a stand-in installed devlab older than the manifest (one that refuses [kernels]) fails naming the binary, its version and the refusal; with a matching one it passes; the procedure's dry run calls the installed devlab --device PATH (a read-only command) once

Rank
: 4

About
: bringup-steps


<a id="release-host-binaries"></a>
### Release CI attaches the host family's x86_64 binaries with sha256; lpoco host prepare downloads and checks them, cargo only as a fallback

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: 2026-11-19, lab-tools-builder: proof met, read back from GitHub: assets.yml ran green after each release (latest run 44590547416); every lpoco-*-v0.34.1 release (lpoco, lpoco-lab, lpoco-bringup, lpoco-health, lpoco-host, lpoco-tone, lpoco-attended) carries NAME-x86_64-unknown-linux-gnu + .sha256; host tests landed in #278. Left open, not blocking: integrity only (hash beside binary, no attestation), no post-install --version check, glibc of ubuntu-latest vs older hosts. lpoco-manifest release has no asset (not in the proof's list).

Opened
: 2026-11-19

Needs
: build

Device
: xiaomi-surya

Proof
: lab-tools: a release attaches lpoco, lpoco-lab, lpoco-bringup, lpoco-health, lpoco-host, lpoco-tone, lpoco-attended (x86_64-unknown-linux-gnu) each with a .sha256; host tests: prepare with a stand-in release installs from the asset after checking the sha, refuses a wrong sha, and falls back to cargo install when no asset fits

Rank
: 1

About
: bringup-steps


<a id="host-follows-releases"></a>
### lpoco host follow: a user timer installs a new release in a lease-free window, checks every device.toml, steps back on failure, and lands the lab.toml pin

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: 2026-11-19, orchestration: decision 2026-11-19-host-follows-releases (b). Declared in lab.toml ([follow] every, window), prepared once by hand; the pin bump lands through land as lab-host-follow. Same user-unit machinery as host-clones-fresh - build them together if it is simpler. 2026-11-19, lab-tools-builder: slice 3 landed (lab-tools #296, main 6f95357): the follow and clones user services read the lab they were prepared from: a lab.toml not at the default place (made absolute at load, so a relative --lab no longer reaches a unit) is passed as --lab "PATH", quoted for systemd (backslash, quote, newline, % as %%, $ as $$); the default path writes the unit as before. Proof: host/tests/follow.rs the_service_reads_the_lab_it_was_prepared_from_when_that_is_not_the_default_one (seen failing first) and a_relative_lab_path_reaches_the_units_absolute_and_escaped_for_both_services (seen failing first, covers clones too). Review caught the relative path, the clones service, the default written twice: fixed. Not covered: no systemd run on a live unit, a raw tab in the path is not escaped. Open now: [follow] window, journal of previous programs for a kill mid-install, lease not held during install, rate limit of every, cargo fallback. 2026-11-19, lab-tools-builder: slice 4 landed (lab-tools #298, main 6b76614): the programs a follow replaces are kept in ~/.cache/lpoco-host/follow/journal (each program or NAME.absent, TARGET the release; synced, moved into place whole) before the first is touched; the next follow now puts them back when the pin is not yet the target, drops the journal when it is (the pin had landed), errors with the rm -r hint on a journal without TARGET, and keeps the journal when a restore fails. Proof: host/tests/follow.rs the_programs_to_step_back_to_are_kept_on_disk_during_an_install_and_gone_after_it, a_follow_killed_mid_install_is_stepped_back_by_the_next_run_before_it_does_anything_else, a_follow_killed_after_its_pin_landed_keeps_the_new_programs_and_drops_the_journal, a_journal_that_is_not_whole_is_an_error_and_changes_nothing (the journal tests seen failing first). Review caught the landed-pin undo, a journal read by the new binary's names, swallowed restore errors, a post-install error leaving new programs, no fsync: fixed. Not covered: prepare now does not read the journal, Judged::of failure after install and land_pin failure with a failing restore have no test, no checksum on the journal. Open now: [follow] window, lease not held during install, rate limit of every, cargo fallback. Orchestration moved the builder to attended-step-groups for the next run. 2026-11-19, orchestration: back to open, rank 6 - it works on the lab (follows 0.34.1, 0.35.0, 0.36.0, 0.37.0 by itself, one lock with prepare, a journal for a kill mid-install). Its ends wait: [follow] window, lease held during install, rate limit of every, cargo fallback. In-progress items come first in the builder's query, so leaving it in progress kept taking runs ahead of rank 2. 2026-11-21, orchestration: next end, ahead of the rest - follow refuses whenever the host check holds a 'not measured' line (a share of a phone that is not attached, a tool whose pin is not known yet), and treats it as failing; practice 12: not measured is not known yet, never failing. Seen 2026-11-20/21: 0.39.1 to 0.41.0 waited, and walleye's stage 1 needed 0.41.0 installed by hand. follow must judge only FAIL lines. Also seen: a keeper lease left held 70+ min with no keeper running blocked follow until it lapsed. 2026-11-21, lab-tools-builder: the FAIL-lines end landed (lab-tools #319, release v0.41.1 on main 34cbddd): follow judges a host's check by its FAIL lines (shapes 'LABEL: FAIL, why' and 'FAIL why'); an exit 1 with only ': not measured, ' lines and no FAIL line passes (older hosts exited so), any other exit or a signal fails, and a waiting follow names the FAIL lines instead of the last three lines printed. Proof: host/tests/follow.rs a_check_that_only_has_not_measured_lines_does_not_hold_a_release_back, a_new_host_that_only_could_not_measure_is_kept, a_fail_line_is_what_a_waiting_follow_names_not_the_last_lines_printed (seen failing first), a_check_that_errors_is_a_failure_whatever_it_printed, and six unit tests of follow::judge_check. Review caught a bare FAIL substring failing an ok line with FAIL in a path: anchored. Not covered: the current host already exits 0 on not measured, so the fix matters for the installed baseline of an older release. Open now: [follow] window, lease held during install, rate limit of every, cargo fallback. 2026-11-21, orchestration: another end - follow said 'up to date: lpoco 0.41.1 is the newest' while the installed tools were 0.41.0 (a prepare had not run after the pin moved): it compares lab.toml's pin with the newest release, not the installed --version. It should judge what is installed against the newest, and install when they differ. Installed 0.41.1 by hand meanwhile. 2026-11-21, lab-tools-builder: the [follow] window end landed (lab-tools #321, release v0.42.0): [follow] window = "HH:MM-HH:MM" (local time, may cross midnight, start included, end excluded, validated when lab.toml is read); outside it follow now says waits and changes nothing, after a killed follow is stepped back and the up-to-date check; LPOCO_CLOCK sets the time for tests, else date +%H:%M. Proof: host/tests/follow.rs outside_its_window_follow_waits_and_changes_nothing, inside_its_window_follow_installs_and_a_window_across_midnight_counts, a_window_that_is_not_two_clock_times_is_refused_where_lab_toml_is_read (seen failing first), a_killed_follow_is_stepped_back_at_any_hour_and_an_up_to_date_host_stays_quiet_outside_the_window, the_edges_of_a_window_and_a_clock_that_is_not_a_time, unit tests of follow::parse_window. Review (programmer): no correctness bug; left: Follow.window stays a string parsed twice (a typed Window would parse once), a window shorter than every can be missed by the timer, a run begun inside the window may finish after it, plan does not list the window, the date fallback is untested. Open now: lease held during install, rate limit of every, cargo fallback. 2026-11-21, lab-tools-builder: parked, not landed (orchestration asked for keeper-release-hardening first): the installed-vs-newest end is built on branch lab-tools-builder/follow-judges-installed of lab-tools (commit e9d3004; pushed): follow compares the installed lpoco --version with max(pin, newest release) and on drift installs the pinned release, checks it, lands no pin (journal TARGET '<ver>-reinstall' so a kill is stepped back). Tests host/tests/follow.rs programs_older_than_the_pinned_newest_release_are_installed_and_the_pin_stays, drifted_programs_are_only_announced_without_now_and_a_failing_check_puts_them_back (first seen failing). No programmer review yet, no kill-mid-drift-install test. Open: that branch to review and land; lease held during install, rate limit of every, cargo fallback. 2026-11-21, lab-tools-builder: the installed-vs-newest end landed (lab-tools #326, release v0.42.2 on main b106588; replaces the 'parked' line above): follow compares the installed lpoco --version with the pin when no newer release exists; an older install is reinstalled at the pin, judged by the same before/after check and plan, no pin landed (journal TARGET '<ver>-reinstall' so a kill steps back); it says 'lpoco OLD -> PIN' and 'programs of OLD are back' on a step-back; an installed version it cannot read says 'not judged' beside 'up to date'. Proof: host/tests/follow.rs programs_older_than_the_pinned_newest_release_are_installed_and_the_pin_stays (seen failing first), drifted_programs_are_only_announced_without_now_and_a_failing_check_puts_them_back, a_reinstall_killed_mid_install_is_stepped_back_not_taken_for_a_landed_pin, drifted_programs_wait_outside_the_window_and_for_a_keeper_and_change_nothing, an_installed_version_that_cannot_be_read_is_said_not_judged_instead_of_up_to_date_alone. Review (programmer) fixed: wrong banner and step-back text, silent up-to-date on an unreadable version. Not covered: only lpoco is read, so an older other family program under a current lpoco is not noticed; a pin ahead of the newest release with no asset retries every timer run; a release newer AND drift has no test; no live systemd run. Open now: lease held during install, rate limit of every, cargo fallback.
 2026-11-23, lab-tools-builder: the lease-held-during-install end landed (lab-tools #333, release v0.44.1 on main 6354914): follow now holds every phone's keeper lease (holder lpoco-host-follow) from before the first program is touched until it ends, however it ends; a keeper that asks meanwhile is refused by devlab keeper take. The lease is made whole beside its place and moved in (never seen half made), a live lease is never taken whoever its holder reads as, a lapsed or a killed follow's own leftover is moved aside and taken, a real error (state folder unusable) fails instead of waiting; the old 'keeper came during the install' recheck is gone (it would see its own lease). Proof: host/tests/follow.rs every_phones_lease_is_held_by_the_follow_while_it_installs_and_given_back_after, a_failing_check_gives_the_leases_back_too, a_lease_a_killed_follow_left_does_not_hold_the_next_follow_back (first two seen failing first) and unit tests follow::lease_tests (live lease on the second phone gives back the first, empty holder is live, leftover, lapsed, unusable). Review (programmer) fixed: half-made window, live lease deleted on an empty read, error shown as a wait, leftover blocking its own retry. Not fixed: the lease is not renewed, so a follow longer than 90 min (land_pin waiting on CI) could lose it to a keeper; Drop checks holder then removes in two steps; devlab keeper.rs and host repeat the lease protocol with nothing tying them (a shared crate or a cross-program test); a killed follow's lease stays until the next follow or its lapse; no test that a keeper's take mid-install is refused by the real devlab. Open now: rate limit of every, cargo fallback, those.

Opened
: 2026-11-19

Needs
: build

Device
: xiaomi-surya

Proof
: lab-tools host tests with stand-ins: a newer release and both leases free install it, run check, and write the pin bump; a held lease waits; a failing check restores the previous binaries and reports; a release needing root is not applied and is reported

Rank
: 2

About
: bringup-steps


<a id="device-toml-checked-against-host"></a>
### Device repos' CI checks device.toml with the manifest version lab.toml pins, so a file the host cannot read cannot land

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: 2026-11-19, lab-tools-builder: done. lab-tools: lpoco-lab manifest check (#287, 0.34.2). device-template #36 (orchestration's word: no token, no lab.toml pin): job device-toml runs bin/check-device-toml.sh, which takes the newest lpoco-lab release whose asset is attached (one still uploading is skipped for the one before), checks its sha256, runs manifest check on device.toml; tests/ci/check-device-toml.sh proves it on a stand-in release (older reader refuses [kernels] naming key and release; newer passes; unattached newest skipped; wrong sha refused); green on main against lpoco-lab 0.35.0. The pin-based variant of the proof (lab.toml 0.24.0 vs 0.32.1) is superseded by that word. Left to the lanes: copy bin/check-device-toml.sh, tests/ci/check-device-toml.sh and the device-toml job into surya-lab and google-walleye-lab.

Opened
: 2026-11-19

Needs
: build

Device
: xiaomi-surya

Proof
: device-template CI step (copied to surya-lab and google-walleye-lab): with lab.toml pinning 0.24.0, a device.toml with [kernels] fails naming the key and the pinned version; with 0.32.1 it passes

Rank
: 5

About
: bringup-steps


<a id="attended-prompt-file"></a>
### lpoco-attended's person backend writes each pending prompt to a file and takes the answer from an answer file it polls

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: 2026-11-19, lab-tools-builder: lab-tools #284 (main): the person backend files each pending prompt at DIR/DEVICE/prompt (0600, dir 0700; id, step, do, check, waits-until, state) and polls DIR/DEVICE/answer (first line the answer; optional 'by: NAME' and 'for: ID'); the terminal answers too, whichever first; the log says 'by: terminal' or 'file, written by NAME|user UID'. DIR = LPOCO_ATTENDED_PROMPT_DIR or ~/.cache/lpoco-attended. --answer-limit/LPOCO_ATTENDED_ANSWER_LIMIT SECONDS: with no limit an ended stdin is nobody answering (as before); with one the wait goes on for the file, and past it the prompt file says timed out and the step fails. Proof: attended/tests/prompt_file.rs, 8 tests (seen failing first); programmer review fixed: a half-written answer (no final newline) waits, an answer 'for:' another prompt is dropped, an unfiled prompt with input ended fails at once, timeout is a typed outcome, a tty's typed-ahead lines are drained. Open: a crash leaves the prompt file 'waiting' until the next prompt (no drop guard); a keeper must pass --answer-limit (or the env) to use the file with no terminal; the rig backend answering the same file is later.

Opened
: 2026-11-19

Needs
: build

Device
: google-walleye

Proof
: lab-tools attended tests: a look_for step writes ~/.cache/lpoco-attended/DEVICE/prompt (the act, what to check, the step, the time it waits until; mode 0600) and polls ~/.cache/lpoco-attended/DEVICE/answer; an answer written while it waits is taken and logged with who wrote it; the terminal still answers too, whichever comes first; on the timeout the prompt file says timed out and the step fails as now; both files are removed when the step ends

Rank
: 2

About
: bringup-steps


<a id="attended-run-from-step"></a>
### lpoco-attended run --from STEP (and --until STEP needs a matching start), so a resumed run does not repeat risky steps

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: 2026-11-19, lab-tools-builder: lab-tools #285 (main): run --from STEP (also on the procedure itself): earlier steps are said 'skipped (before --from)' and logged 'skip', never run; an unknown name exits 2 listing the steps met (log gets a FAIL line); a dry run shows the skips; a stop at --until FIRST_PROMPT names 'resume with [--part P] --from NAME' (or says no --from resumes when the name repeats), and counts only steps that ran. Proof: attended/tests/attended.rs from_* tests (4, seen failing first). The --until STEP half of the title is not built: only --until FIRST_PROMPT exists. Review fixes: repeated names, --part in the hint, a FAIL note, skipped steps not counted.

Opened
: 2026-11-19

Needs
: build

Device
: xiaomi-surya

Proof
: lab-tools attended tests: run --from 'step name' skips earlier steps (logged as skipped) and starts there; an unknown name exits 2 listing the names; --dry-run shows what --from would skip; the log of a run that ended at --until names the --from that resumes it

Rank
: 3

About
: bringup-steps


<a id="attended-skip-when-in-state"></a>
### lpoco-attended install and boot steps skip when the phone is already in that state (the test kernel running, the image in place)

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: 2026-11-19, lab-tools-builder: lab-tools #286 (main): boot_once asks the phone 'uname -r' first and, when the running kernel is the named one, says 'already running', logs 'skip' and asks devlab for no try; back_to_known_good does the same when the device's kept kernel runs (a stock default cannot be told by name, so it reboots as before). A probe that fails means do the work. Match is exact: release = version, '-', then the kernel's whole name (6.1.0-pmicwdt); programmer review found a looser match could skip a needed boot (name 'wdt' on 6.1.0-pmic-wdt) and it was made exact (a miss costs one reboot). Proof: attended/tests/attended.rs (3 new) + steps.rs unit test, seen failing first. Open: no run on a real phone; the failed probe is not logged; a try kernel with an -rc or + release suffix is never recognised.

Opened
: 2026-11-19

Needs
: build

Device
: xiaomi-surya

Proof
: lab-tools attended tests on a stand-in: boot_once of the test kernel when uname -r already names it is skipped and logged 'already running'; back_to_known_good when the kept kernel runs is skipped; any other kernel still boots

Rank
: 4

About
: bringup-steps


<a id="briefs-start-in-a-worktree"></a>
### Every brief's start runs in a fresh worktree at origin/main: phone-keeper makes it first, surya-coordinator and coordinator stop starting in the shared clone

Project
: linux-phone-oco/docs

Status
: done

Note
: 2026-11-19, orchestration: phone-keeper.md puts the worktree first and runs the start queries in it; surya-coordinator.md and coordinator.md start in a fresh worktree at origin/main with the command given; no brief's start line runs in a shared clone path (grep). The second half of the proof (patrol-counts-shared-clone-reads reads 0 over a day) is that item's.

Opened
: 2026-11-19

Proof
: grep of ideal-agent-linux-phone-oco/*.md: no start line runs in a shared clone path; patrol-counts-shared-clone-reads reads 0 first picking queries in a shared clone over the next day

About
: agent-folder


<a id="patrol-counts-shared-clone-reads"></a>
### Patrol counts, each round, the role sessions that read a shared clone: first picking query there, a brief read from the docs clone's disk

Project
: linux-phone-oco/docs

Status
: open

Note
: Decision 2026-11-19-roles-read-origin-main-not-shared-clones, part 3. The measure of research stale-clones-where-roles-read, repeated from the transcripts (jq over the session's tool calls): 5 of 253 picking queries and 200 of 333 brief reads on 2026-11-18/19. It shows whether the start fix and the guard hold. patrol.md is orchestration's.

Opened
: 2026-11-19

Proof
: a patrol round's log names both counts with the window read

Rank
: 30

About
: agent-folder


<a id="shared-clones-back-on-main"></a>
### Put surya-lab and google-walleye-lab's shared clones back on main and remove the worktree folders nested inside them

Project
: linux-phone-oco/docs

Status
: done

Note
: 2026-11-19, orchestration: every commons clone under ~/Projects that was clean on main is fast-forwarded (docs 25, lab-tools 7, lab-agent 215 behind, and five others). surya-lab (detached) and google-walleye-lab (on build/tad-0.7.1) had no commits of their own; main was held by two clean leftover worktrees (surya-lab-hw-wt from 11-18, wt-walleye-builder-lab from 11-17, 203 and 542 behind) - detached them, put both clones on main, fast-forwarded. Left: snapall (one local commit, diverged; not linux-phone-oco). ideal-agent 0.3.63's guard now refuses reads in a clone behind origin/main; the clones timer (lab-tools host-clones-fresh) keeps them moving.

Opened
: 2026-11-19

Proof
: scripts/clones-check: neither lane clone named

About
: agent-folder


<a id="host-clones-commons-only"></a>
### lpoco host clones moves only commons clones (an AGENTS.md at the top), never the author's own repositories

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: 2026-11-19, lab-tools-builder: landed (lab-tools #295): freshen returns NotCommons for a clone without AGENTS.md at its top; the line reads 'NAME: not a commons place, left'; README updated. Proof: host/tests/clones.rs a_clone_without_an_agents_md_is_not_a_commons_place_and_is_left_where_it_is (seen failing first), the older fixtures now carry an AGENTS.md. Next: orchestration moves lab.toml folders back to ["~/Projects"].

Opened
: 2026-11-19

Needs
: build

Device
: xiaomi-surya

Proof
: lab-tools host test: under a declared folder holding a clean main clone with AGENTS.md and one without, clones now fast-forwards the first and names the second 'not a commons place, left'

Rank
: 1

About
: agent-folder


<a id="attended-step-groups"></a>
### lpoco-attended: named step groups (one line, logged as one, nestable) with their own way back; library groups phone_ready and leave_known_good

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: 2026-11-19, lab-tools-builder: landed (lab-tools #300). group(name, items), Group::way_back, run_group; steps logged GROUP > STEP, --dry-run nested, --from names a group or a step; library groups steps::phone_ready(kernel) and steps::leave_known_good() read [kernels] from device.toml. Proof: attended/tests/groups.rs (8 tests; the way-back arming and the panic path seen failing first). Review caught: a panicking step and the exit-2 paths skipped the way backs - fixed. Open: walleye procedures still repeat their own gate/boot/shell steps (their coordinator's item: swap in phone_ready/leave_known_good; the device's gate stays its own step before the group); a finished group still owes its way back after a later leave_known_good (phone_ready's way back then reboots again on a stock default); lpoco attended lift does not yet see groups; a way back that itself fails has no test.

Opened
: 2026-11-19

Needs
: build

Device
: google-walleye

Proof
: lab-tools attended tests: a procedure of two groups and a step runs them in order with each group's steps logged under its name; --dry-run lists them nested; a failing step inside a group runs that group's way back once, after the step, and the run stops; --from names a group; phone_ready and leave_known_good read their values from device.toml

Rank
: 2

About
: bringup-steps


<a id="weigh-built-against-shelf"></a>
### Weigh what we built against off-the-shelf tools: Renovate/Dependabot moving lpoco-attended pins in device repos, the lift check, git-rhizoid; drop what does not pay for itself

Project
: linux-phone-oco/docs

Status
: open

Note
: 2026-11-19, orchestration: from the author's question on one procedures repo with per-device forks, branches or submodules (answered by the library-and-pin model; his words: "ye, looks sane. i was just asking"), relayed by the Top Coordinator. Low rank, after lab-tools attended-step-groups. Today the lpoco-attended pins in surya-lab and google-walleye-lab procedures are moved by hand; Renovate's regex manager (source renovate-regex-manager) or Dependabot could open those bumps; lpoco attended lift (lab-tools) finds copied steps; git-rhizoid is planned for the device-layer graph.

Opened
: 2026-11-19

Needs
: research

Device
: xiaomi-surya

Proof
: a research row with sources and a decision naming, for each of the three, keep / replace with the shelf tool / drop, with what it costs to run and to keep; a backlog row for each change it chooses

Rank
: 9

About
: agent-folder


<a id="bringup-graph-page"></a>
### A page draws the bring-up graph from the database: goal on the left, needs to the right, coloured by a device's status, click to read and fold

Project
: linux-phone-oco/docs

Status
: done

Note
: 2026-11-19, docs-graph-builder: landed in #706 (page, tabs per device, bringup.json, test) and #707 (folded by stage, search, open-only, 1500-step fixture, measurements in research dagre-lays-out-the-bring-up-graph-in-0-13-s-at). Deployed at https://linux-phone-oco.github.io/docs/tables/graph.html (#xiaomi-surya, #google-walleye, #generic); screenshot looked at: goal on the left, needs to the right, done/partial/failing/open/unknown coloured, no overlap. Next if wanted: ELK or a web worker for a full view past 500 nodes (dagre is 9.5 s at 944 nodes).
2026-11-19, engine-embed-builder: moved into the face. The graph is the Graph tab of the bring-up steps page (face/lens.toml, a tab of kind embed; ocoeco-engine #65 and #66, decision 2026-11-19-views-that-need-javascript-may-ship-it there): en/linux-phones/steps.html#graph, devices at #xiaomi-surya, #google-walleye, #generic; face/graph/graph.js and bringup.json (render-pages.sh writes it) reach the engine through bin/face-data; /tables/graph.html redirects to the tab. Added for the author: full screen for the graph region and a button that hides and shows the details panel (kept per viewer, never reopened by a click on a step). Session log row 2026-11-19-bringup-graph-in-the-face.
Seen on the deployed page (https://linux-phone-oco.github.io/docs/en/linux-phones/steps.html#graph), light and dark, 1280 wide and phone width: Table is the default tab and reads without JavaScript (the Graph tab says it needs it); #graph, #google-walleye etc. open the Graph tab on that device; the old /tables/graph.html (with or without a #device) lands on the tab; full screen (the browser's, or the window where the app's web view refuses it) and the details toggle work, a click on a step with the panel hidden selects and folds it and leaves the panel hidden. Fixed after looking: the legend's group swatch border vanished in dark.

Opened
: 2026-11-19

Needs
: build

Device
: xiaomi-surya

Proof
: make verify: bin/test-bringup-pages.sh also checks docs/graph/bringup.json has every step and edge of the rows and each device's status; the deployed page /tables/graph.html draws daily-usable-phone with its needs to the right (a screenshot looked at)

Rank
: 1

About
: bringup-steps


<a id="attended-lift-sees-groups"></a>
### lpoco attended lift lists step groups beside steps, so a group copied across device repos is flagged like a step

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: 2026-11-23, lab-tools-builder: landed (lab-tools #366, read back from main): lpoco attended lift reads a pub fn whose return type is Group (by any path) as a group; equal group bodies in two repos are kind lift-group (they were lift), one the library has is use-library; crate/self/super/lpoco_attended :: prefixes no longer make copies differ. Proof: attended/tests/lift.rs a_group_copied_and_renamed_into_two_repos_is_one_flagged_pair_with_both_places and a_group_the_library_already_has_is_flagged_use_the_library (seen failing first), plus review's cases (GroupKind and Fn()->Group parameter are not groups; module paths stay different). Limits: a group differing in 3 repos stays lift-differing; lpoco_attended::group(..) vs group(..) in a body still differ. Release not yet cut when this was written.

Opened
: 2026-11-19

Needs
: build

Device
: google-walleye

Proof
: lab-tools attended tests: two fixture repos with the same group under different names are flagged as one pair; a group the library has is flagged 'use the library'

Rank
: 4

About
: bringup-steps


<a id="attended-way-back-settled"></a>
### A finished group's way back is settled once leave_known_good has put the phone back, not left owed

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: 2026-11-19, lab-tools-builder: landed (lab-tools #302, main 1d3616c): Group::settling(); leave_known_good is one. Once a settling group has passed, the way backs owed by groups no longer open are settled (by group identity, not depth); open ancestors' stay owed; a failing step in it settles nothing. Dry run says '(settles the way backs of finished groups)'. Proof: attended/tests/groups.rs a_settling_group_that_finished_leaves_the_way_backs_of_finished_groups_settled, a_settling_group_nested_deeper_settles_the_finished_groups_but_not_the_open_one_around_it, a_settling_group_that_failed_settles_nothing, phone_ready_and_leave_known_good_are_groups... (settling shown); first three seen failing (no settling()). Review caught the depth bug (settler nested deeper than the finished group): fixed with ids. Not covered: real leave_known_good against a phone (stand-in never goes down), --from with a settling group, a settling group with its own way back.

Opened
: 2026-11-19

Needs
: build

Device
: google-walleye

Proof
: lab-tools attended tests: phone_ready then leave_known_good then a failing step - the failure runs no way back of phone_ready (already settled); without leave_known_good it still runs

Rank
: 3

About
: bringup-steps


<a id="phone-declared-transport"></a>
### lpoco lab and lpoco-attended reach the phone by its declared transport (ssh, telnet, adb) and login (password, none); boot_once by fastboot boot where the device boots so

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: Done 2026-11-23: slices 1-5 landed; the host-side proof (manifest transport.rs and kernels.rs, devlab transport.rs, attended boot_once tests) passes on lab-tools main v0.44.8, cargo test --workspace. What only a real phone shows moved to transport-real-phone-run.

Opened
: 2026-11-19

Needs
: build

Device
: google-walleye

Proof
: lab-tools tests: a fixture device.toml with transport = telnet, login = none runs phone sh over telnet to the shell address and port, suite latest says not applicable with no password asked; adb runs through adb -s SERIAL shell; ssh unchanged; boot_once on a fastboot-boot device calls fastboot boot and waits for the gadget usb_id; the manifest refuses an unknown transport

Rank
: 2

About
: bringup-steps


<a id="attended-eof-is-no-answer"></a>
### lpoco-attended: EOF on stdin is no answer; with no terminal a prompt waits on its answer file up to a default limit (300 s)

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: 2026-11-20, lab-tools-builder: landed lab-tools #306 (released 0.38.1, #307): with no terminal (stdin not a tty) a prompt waits on its answer file 300 s by default; --answer-limit and LPOCO_ATTENDED_ANSWER_LIMIT override; stderr says 'no terminal, waiting on the answer file'. Proof: attended/tests/prompt_file.rs with_no_terminal_a_prompt_waits_on_its_answer_file_by_default_and_says_so (seen failing first). Not covered: a real tty.

Opened
: 2026-11-19

Needs
: build

Device
: google-walleye

Proof
: lab-tools attended tests: run with stdin at EOF (non-interactive) - a look_for waits on DIR/DEVICE/answer, takes an answer written after 2 s, and times out only after the limit (default 300 s, --answer-limit and LPOCO_ATTENDED_ANSWER_LIMIT still override); with a terminal, the terminal and the file both answer as now; EOF is logged as 'no terminal, waiting on the answer file', never as an answer

Rank
: 1

About
: bringup-steps


<a id="upstream-item-file-under-upstream"></a>
### Name upstream/DESTINATION/ITEM/ where sessions start, and have upstream-item refuse a --file outside upstream/

Project
: linux-phone-oco/docs

Status
: in-progress

Note
: Purpose: a prepared series always lives in upstream/DESTINATION/ITEM/, so no series is sent from or lost in research or elsewhere. | Part done 2026-11-20 (orchestration): ideal-agent-linux-phone-oco/README.md, read by every role at start, now says a prepared series, cover letter and send notes live in upstream/DESTINATION/ITEM/ (--file auto) and research keeps only the material. Left: records/upstream-item.sql refusing a --file outside upstream/, and AGENTS.md's recording line - both ship from ideal-knowledge-base, sent to its owner by orchestration.

Opened
: 2026-11-20

Proof
: an upstream-item with --file research/x is refused; AGENTS.md and the builder brief name upstream/DESTINATION/ITEM/

Rank
: 30

About
: upstream-forks


<a id="connection-login-key"></a>
### [connection] login = key with an identity path: ssh by that key for phone, test, health and suite; not applicable only for none

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: Landed lab-tools #316, released v0.40.0. Proof: devlab/tests/transport.rs (a_key_phone_is_reached_by_ssh_dash_i..., a_missing_or_world_readable_identity..., root_over_a_key...), manifest/tests/transport.rs; all green in CI. Follow-up idea: Login::Key { identity } enum. Real run waits on the walleye lane's key.

Opened
: 2026-11-20

Needs
: build

Device
: google-walleye

Proof
: lab-tools tests: device.toml [connection] transport = ssh, login = key, identity = PATH runs phone sh, suite, health and test over ssh -i PATH -o IdentitiesOnly=yes with no password asked; a missing or world-readable identity file is refused naming the path; login = none still says not applicable; the manifest refuses login = key without identity

Rank
: 1

About
: bringup-steps


<a id="boot-once-pre-boot-gates"></a>
### boot_once runs declared pre-boot gates (commands that must exit 0) before fastboot boot

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: Landed lab-tools #317, released v0.41.0. Proof: attended/tests/attended.rs (pre_boot_gates_run_in_order..., a_failing_pre_boot_gate_boots_nothing..., the_dry_run_lists_the_pre_boot_gates...), manifest/tests/transport.rs. Follow-ups: parse gates once into a Gate type; a per-gate timeout; lpoco lab kernel try ignores pre_boot.

Opened
: 2026-11-20

Needs
: build

Device
: google-walleye

Proof
: lab-tools tests: [kernels] (or [procedures.NAME]) pre_boot = ["CMD", ...] - boot_once runs each in order before fastboot boot, as argv not a shell string, and boots nothing when one exits non-zero, naming it and its output; the dry run lists the gates; with no pre_boot nothing changes

Rank
: 2

About
: bringup-steps


<a id="walleye-install-steps-lift"></a>
### Lift walleye's proven install steps into the library: read_slot, adb_write_partition (allow-listed other slot, read back by sha256), mount_is_readonly

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: Landed in lab-tools PR 446 (attended/src/install.rs): read_slot, mount_is_readonly, adb_write_partition, tested on a stand-in phone with captured text (attended tests/install.rs). The allow-list is an argument the procedure reads from its device.toml; no manifest key. Next: walleye's procedure calls the library steps instead of its own plumbing; release of lpoco-attended follows release-plz.

Opened
: 2026-11-20

Needs
: build

Device
: google-walleye

Proof
: lab-tools attended tests: read_slot, mount_is_readonly and adb_write_partition each tested on a fake adb; adb_write_partition refuses a partition outside the allow-list and the active slot, and fails when the read-back sha256 differs

About
: bringup-steps


<a id="keeper-release-from-anywhere"></a>
### lpoco lab keeper release NAME finds the lease by its name from any folder, so a keeper that removed its worktree still releases

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: 2026-11-21, orchestration: the sign from the walleye coordinator - three keeper runs reported 'lease released' while status still said kept by walleye-keeper; one held the 0.41.0 install over an hour. Cause seen in a keeper transcript: release ran from ~/Projects/linux-phone-oco (no device.toml) after the worktree was removed; it exits 1 ('no device.toml here or above'), but the keeper's chained command went on. walleye's keepers now read the status back (google-walleye-lab PR 680). 2026-11-21, lab-tools-builder: landed (lab-tools #323, release v0.42.0 on main 3edb88d): lpoco lab keeper release NAME is answered before any device.toml is looked for: it scans ~/.local/state/devlab/*/keeper.lease and gives back every lease NAME holds, naming the codenames; a name that holds none exits non-zero naming the leases held (or that none is held); another keeper's lease is never touched. Proof: devlab/tests/keeper_release.rs a_keeper_whose_worktree_is_gone_gives_its_lease_back_by_name_from_any_folder and an_unknown_name_exits_non_zero_naming_the_leases_held_and_changes_nothing (seen failing first); the unit test now goes through release_named_at. Not covered: no second programmer review (RAM short, orchestration).

Opened
: 2026-11-21

Needs
: build

Device
: google-walleye

Proof
: lab-tools devlab tests: a lease taken from a fixture device repo is released by keeper release NAME run from an unrelated folder (the device found through lab.toml's devices or the lease's own record), status then reads free; an unknown NAME exits non-zero naming the leases held

Rank
: 2

About
: bringup-steps


<a id="keeper-release-hardening"></a>
### keeper release: a rerun with no lease is a no-op, and release cannot remove a lease another keeper took meanwhile

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: 2026-11-21, orchestration: from the programmer review of lab-tools #323 (released without one): medium - releasing twice now fails (was Ok 'nobody held the lease'); medium - check-then-remove with no lock lets a take slip in and its live lease be deleted when a lapsed lease is released late; low - mid-write blank holder, lapsed leases called held, a partial failure losing the report, an unreadable state root read as nothing held, --device silently ignored for release (say it in the help). Matching was found exact. 2026-11-21, lab-tools-builder: landed (lab-tools #324, release v0.42.1 on main 9249e2c): keeper release with no lease held anywhere exits 0 ('nobody held a lease', also the second release); it fails (exit 1, stderr) only when others hold leases, naming 'code: holder' with a lapsed one marked; each lease is renamed to a unique tombstone before its holder is read for good, so a take that slips in keeps its lease (restored); a prefix name releases nothing; a blank holder is skipped; a partial failure says 'released: ...; failed: ...'; an unreadable state root or holder is an error; help says release ignores --device. Proof: devlab/tests/keeper_release.rs (six seen failing on the old code; the prefix one already held) and the keeper unit test a_keeper_that_takes_the_lapsed_lease_while_it_is_released_keeps_it. Programmer review: fixed a half-made lease deleted after the rename, a blank holder listed as 'code: ', an unreadable holder read as nobody, tombstone-left wording, the root-run of the chmod test. Not closed: while a lease is moved aside a third keeper may take the path (restore then fails, error names the tombstone); a crash between rename and removal leaves a tombstone nothing sweeps; a real close needs flock or compare-and-delete.

Opened
: 2026-11-21

Needs
: build

Device
: google-walleye

Proof
: lab-tools devlab tests: release NAME when no lease is held anywhere exits 0 ('nobody held a lease'), and errors only when other keepers hold leases (exit 1, on stderr, listing code: holder, lapsed ones marked lapsed); release renames the lease dir to a unique tombstone before reading its holder, so a take between read and remove keeps its lease (a test interleaves them); a prefix name (walleye vs walleye-keeper) releases nothing; a blank holder (mid-write) is skipped; a failed removal reports what was released and what failed

Rank
: 1

About
: bringup-steps


<a id="briefs-follow-the-structure-map"></a>
### Role briefs follow the structure map: worktrees only by branch, run output to AGENT_BUILD, ROLE/WHAT branches, a keeper started for one named item

Project
: linux-phone-oco/docs

Status
: done

Note
: Landed by orchestration 2026-11-23: every brief makes its worktrees in ~/.local/share/agent-worktrees/REPO/NAME; README points to MAP.md (clones only, AGENT_BUILD, ROLE/WHAT branches, lasting keeper acting only on an open go); phone-keeper names topic/wip/int kernel branches and upstream/LIST/ITEM. The keeper's verdict line waits on ikb's go record and ready --for keeper.

Opened
: 2026-11-23

About
: self-explaining-structure


<a id="old-branches-cleared"></a>
### Old branches cleared: auto-delete head branches on, merged branches deleted, the others kept as archive/NAME tags

Project
: linux-phone-oco/docs

Status
: done

Note
: Done 2026-11-23 on the author's go ('Yes, both'): of 68 branches on GitHub, 11 deleted (PR merged at the tip, checked), 48 archived as tags then deleted, 9 kept (oco-data x5, 3 open PRs, walleye-wdt-pon-bites-procedure named by an open item). Auto-delete on in all five. The first count of 2,138 was unpruned remote-tracking names (research structure-review-what-is, corrected).

Opened
: 2026-11-23

About
: self-explaining-structure


<a id="kernel-assemble-from-topics"></a>
### lpoco-bringup kernel assemble: the record checks of a phone's kernel list, then rhizoid assemble builds int/DEVICE/LIST

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: Landed in lab-tools #330: lpoco-bringup kernel assemble (record checks, then rhizoid assemble --json; a conflict report printed, exit 1) and kernel publish (pushes the int/ tag and ends rhizoid's worktree --done --force only when an [images.X] kernel_tag names it); kernel_tag added to the manifest. Proof: bringup/tests/kernel.rs (7 tests, seen failing first) with a throwaway repo and stub tad/rhizoid. Not yet seen against a real rhizoid. rhizoid still not a host tool: lpoco-host installs only scripts and the lpoco family, not a cargo-built binary.

Opened
: 2026-11-23

Needs
: build

Proof
: lab-tools bringup tests: a throwaway kernel repo and a topics.toml - a topic with no upstream-item row or a disagreeing FROMLIST subject is refused before rhizoid runs; a clean list calls rhizoid assemble, and its int/ tag is pushed once an image names it

Rank
: 1

About
: self-explaining-structure


<a id="lab-machine-root-clones-only"></a>
### ~/Projects/linux-phone-oco holds clones only: worktrees, run logs and upstream-queue moved out with pointers; the kernel clone moved in

Project
: linux-phone-oco/docs

Status
: in-progress

Note
: Purpose: ~/Projects/linux-phone-oco shows only clones, so everything else has one named home that sessions find. | Root cleared 2026-11-23 by the steward: it holds the eight clones only. Left: the kernel clone's move in one walleye builder change with its 155 paths (decision 2026-11-23-structure-lab-machine-homes); lab.toml [clones] names linux (orchestration). Which clone is a fork, and of what, is git-rhizoid's graph, not [clones] (decision 2026-11-23-structure-git-flows-run-on-rhizoid).

Opened
: 2026-11-23

Rank
: 30

About
: self-explaining-structure


<a id="follow-installs-only"></a>
### lpoco-host follow installs what lab.toml's pin names; rhizoid bumps the pin

Project
: linux-phone-oco/lab-tools

Status
: dropped

Note
: Dropped 2026-11-23 by orchestration: git-rhizoid decision 2026-11-23-every-pin-one-pushed-mover keeps lpoco-host-follow as the one mover of lab.toml's lpoco pin (docs #786); rhizoid bump moves only pins with no other mover, so follow keeps bumping and installing.

Opened
: 2026-11-23

Waits
: git-rhizoid's pin bump of lab.toml

About
: host-follows-releases


<a id="tone-recording-out-of-the-tree"></a>
### --weird.wav out of lab-tools' top, and a test that keeps lpoco tone from writing into the working folder

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: Landed in lab-tools #444 (read back from main: 0 .wav tracked). --weird.wav and tone/a.wav taken out (Takes-out trailers); tone tests: a refused command line leaves its working folder empty, and no .wav may sit in the crate or repository top (seen failing on a.wav first).

Opened
: 2026-11-23

Needs
: build

Proof
: lab-tools tone tests: the argument tests leave the working folder unchanged; no .wav tracked at the top

About
: self-explaining-structure


<a id="structure-review"></a>
### Structure review: every repository, folder, branch and brief self-explaining

Project
: linux-phone-oco/docs

Status
: done

Note
: Done 2026-11-23. Decisions 2026-11-23-structure-* (nine, five amended by the roles), MAP.md, a README and map in every repository, branches and the lab machine's root cleared, ideal-agent 0.3.65 holding the homes, rhizoid v0.2.0 checked for the kernel flow. All six roles confirmed the map (walleye, surya, orchestration, upstreams, ideal-agent, ikb). Follow-on work is on each owner's queue: briefs-follow-the-structure-map, kernel-assemble-from-topics, lab-machine-root-clones-only (docs); surya-kernel-split-into-topics (surya-lab); idealkb's docs-pages-rendered-in-ci, go-as-a-record, material-and-file-have-a-home.

Opened
: 2026-11-23

About
: self-explaining-structure


<a id="host-installs-cargo-tool-at-pin"></a>
### lpoco-host installs a release binary of another project at its pin (rhizoid), checked by its sha256

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: Landed in lab-tools #331, released v0.44.0: [tools.NAME] with repository, tag, asset installs a release binary only when its .sha256 matches, stamps the tag, never builds (host/tests/release_tool.rs, 7 tests, seen failing first). Left: lab.toml's [tools.rhizoid] repository git-rhizoid/rhizoid tag v0.2.2 asset rhizoid-x86_64-unknown-linux-gnu in lab-machine (orchestration lands it), then the first real run (rhizoid assemble --reproduces).

Opened
: 2026-11-23

Needs
: build

Proof
: lab-tools host tests: a [tools.rhizoid] with repository, tag and asset installs a stand-in release binary whose sha256 matches and refuses one that does not

Rank
: 1

About
: self-explaining-structure


<a id="graph-records-the-forks"></a>
### rhizoid.graph.toml records the kernel and sxmo-utils forks, with rhizoid v0.3.1 on the host

Project
: linux-phone-oco/docs

Status
: done

Note
: Landed by orchestration 2026-11-23 with rhizoid 0.3.1 (sha256 checked; lab.toml pinned at v0.3.1, host install when both leases are free): [[integration]] for grenudi/linux, [clones] for sxmo-utils and the kernel clone (surya-audio/linux until its move), and import grenudi/linux --patches integration recorded tracking = torvalds/linux - graph only, nothing pushed. rhizoid status reads it: 4 topics on v7.3, current; topic/ufs-match-android and topic/walleye-drv2624 only in the lab clone (walleye builder's to push); sxmo-utils 4 behind upstream. sxmo-utils' import pushes a branch: waits on the author's go.

Opened
: 2026-11-23

Waits
: rhizoid v0.3.1 released (the rhizoid lane)

About
: self-explaining-structure


<a id="attended-pin-is-one-pin"></a>
### A lab's lpoco-attended is one pin: procedures' headers and the CI install follow the steps crate; bump's gate is the dry run

Project
: linux-phone-oco/docs

Status
: open

Note
: Seen 2026-11-23: rhizoid bump moved walleye-tries' Cargo tag 0.41.0 -> 0.44.3 and its gate (cargo check) passed, but 13 procedures' headers and check.yml's cargo install still named 0.41.0, so each procedure linked two lpoco-attended copies and panicked (google-walleye-lab #790, fixed in the same PR; surya's attended-session.rs likewise). Decided with the rhizoid lane (its decision 2026-11-23-every-pin-one-pushed-mover, points 5 and 6): each lab's procedures take lpoco-attended from the lab's steps crate (walleye tools/walleye-tries, surya procedures/steps) by path, re-exported, so its Cargo tag is the lab's one pin; CI runs the CLI that crate builds. The graph gate becomes the dry run of the bumped version - cargo run --manifest-path <steps>/Cargo.toml -- check ..., never the host's CLI - with Cargo.lock in also; rhizoid status then shows no second copy. Then in the graph: moved_by on the three job-moved edges, [[pins]] for lab.toml [tools] and the steps crates, and the rhizoid-bump timer enabled. The labs' procedure changes are each lane's builder item. Seen again 2026-11-24: the host's hand-installed lpoco-attended 0.44.3 (in no lab.toml pin, so neither follow nor host check sees it) refused walleye main's device.toml ([images.z21.recipe]); the walleye keeper cargo-installed 0.45.4 by hand (old kept as ~/.local/bin/lpoco-attended.before-0.45.4). Under this item a keeper runs its lab's steps crate's CLI, and the host's ~/.local/bin/lpoco-attended is retired.

Opened
: 2026-11-23

Waits
: surya-lab's procedures/steps CLI is the one left (surya resumed 2026-12-22); walleye's part landed (google-walleye-lab #1034, bin/attended)

Waits kind
: none

Needs
: build

Rank
: 2

About
: self-explaining-structure


<a id="attended-releases-when-it-changes"></a>
### lpoco-attended gets a release tag only when it changes, so the labs' pin moves only for a real change

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: Landed in lab-tools #342 (0f44973). Open follow-ups: the pinned lpoco-manifest tag in attended/Cargo.toml has no check for falling behind the manifest; the lab host no longer installs lpoco-attended (README says so).

Opened
: 2026-11-23

Needs
: build

Proof
: lab-tools release tests: a release PR after a change outside attended/ leaves lpoco-attended's version and tag as they were; a change inside attended/ moves it; lpoco attended still runs

Rank
: 1

About
: self-explaining-structure


<a id="kernel-assemble-reproduces-and-names"></a>
### lpoco bringup kernel assemble passes --reproduces through and takes the branch names a lab's list really uses

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: 2026-11-23, lab-tools-builder: landed lab-tools #351 (main 5fa1e78), read back. kernel assemble --reproduces COMMIT passes to rhizoid and prints 'reproduces COMMIT: equal' or 'differs in PATHS'; asked and not reported ends 2; empty value refused. archive/NAME branches of a frozen list are checked by their commits' subjects (name carries no item); an archive branch with no commit over the base is refused. Proof: bringup/tests/kernel.rs (16 tests, new ones seen failing first), stand-in rhizoid. Not pinned: the stand-in's JSON shape against rhizoid's real output. Release PR left for land --release.

Opened
: 2026-11-23

Needs
: build

Proof
: lab-tools bringup tests: a list naming an archive/ITEM branch with an upstream-item row is assembled; --reproduces is passed to the stand-in rhizoid and its equal/differs verdict printed

Rank
: 2

About
: self-explaining-structure


<a id="host-declares-tool-timers"></a>
### lpoco host prepares the user timers a declared tool ships (rhizoid-bump), from lab.toml, never by hand

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: 2026-11-23, lab-tools-builder: landed (lab-tools #353, main e686109): [tools.NAME] timers, env_file, env on a release pin; prepare writes the tag's packaging/systemd units as user units, the env file mode 600, enables the timer, restarts a changed installed one; plan names a differing unit and never prints env values. Proof: host/tests/tool_timers.rs (8 tests, seen failing first). Open: units fetched with no hash check; prepare needs the network when timers are declared; unknown keys in a release pin are ignored; enable checked by the wants link only; lab.toml of the lab not yet declaring [tools.rhizoid] timers (orchestration's by-hand units stay until it does); idealkb-update-pins and tad-update-pins timers come the same way, not declared.

Opened
: 2026-11-23

Needs
: build

Proof
: lab-tools host tests: a declared tool timer is written from the release tag's packaging/systemd units, its env file mode 600, and plan reports a hand-changed unit

Rank
: 3

About
: self-explaining-structure


<a id="manifest-releases-when-it-changes"></a>
### lpoco-manifest is tagged only when manifest/ changes, so lpoco-attended's manifest pin can have an edge

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: Landed in lab-tools #344 (d89c9cc, read back from main): lpoco-manifest is outside version_group lpoco; proof a_release_moves_lpoco_manifest_only_when_manifest_changed (fixture release-plz both ways, seen failing first). lpoco runs 'manifest' at its own version. Next: orchestration adds the graph edge for attended/Cargo.toml's lpoco-manifest tag, moved by rhizoid-bump.

Opened
: 2026-11-23

Needs
: build

Proof
: lab-tools release tests: a change outside manifest/ leaves lpoco-manifest's version and tag; a change in manifest/ tags it and moves the whole family together; lpoco NAME still runs every program

Rank
: 1

About
: self-explaining-structure


<a id="host-installs-moved-tool-pins"></a>
### lpoco host follow installs any declared tool whose lab.toml pin moved (rhizoid), not only the lpoco family

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: 2026-11-23, lab-tools-builder: landed (lab-tools #348): with the family current, follow installs an installed [tools.NAME] whose stamp (or an unstamped one on PATH) is not its pin, under every phone's lease, judged by the host's check (the moved tool's own FAIL line not held against the baseline), put back with its stamp on a failure; no pin landed. Proof host/tests/follow_tools.rs (8 tests: installed, held lease, said without now, current, failing check steps back, honest-host baseline found by review, never-installed left to prepare, unstamped). Open: a follow killed after install and before its check keeps the new tool (no journal); a family follow and a tool follow do not share one pass; a symlinked binary is restored as a file.

Opened
: 2026-11-23

Needs
: build

Proof
: lab-tools host tests: with a stand-in release, a [tools.rhizoid] pin newer than the installed binary is installed by follow when both leases are free and left when a lease is held

Rank
: 1

About
: self-explaining-structure


<a id="graph-checked-by-the-pinned-rhizoid"></a>
### docs' CI parses rhizoid.graph.toml with the rhizoid lab.toml pins, so a graph the host cannot read cannot land

Project
: linux-phone-oco/docs

Status
: done

Note
: Done 2026-11-23 (decision 2026-11-23-graph-checked-at-land-by-the-hosts-rhizoid): docs' make land-check reads rhizoid.graph.toml with the host's rhizoid (no rhizoid or <0.3.9 fails and says which); lab-machine bin/land runs a repository's land-check on the branch it merges (tests/land-check.sh: missing tool, failing tool, pass, LAND_CHECK=0; seen failing first), tools.land at 98567bc, host rhizoid 0.3.9. This landing is the first that ran it.

Opened
: 2026-11-23

About
: self-explaining-structure


<a id="transport-real-phone-run"></a>
### Run the declared transports on a real phone and close the small transport gaps

Project
: linux-phone-oco/lab-tools

Status
: open

Note
: Purpose: the declared transports are shown to work on a real phone, since their small gaps cannot be seen without one. | Split from phone-declared-transport 2026-11-23: its host-side proof passes on lab-tools main v0.44.8 (cargo test --workspace, all ok). Left: reboot bootloader on busybox/Android per transport, telnet root = sh, Phone::at ignores addr for telnet/adb, adb serial from [fastboot] may differ from adb's; none of it is shown without a real phone.

Opened
: 2026-11-23

Device
: google-walleye

Proof
: a walleye telnet/adb run: phone sh reaches the shell, reboot bootloader is honoured, Phone::at uses the declared addr, adb serial matches adb's

Rank
: 12

About
: phone-declared-transport


<a id="linux-to-bootloader-by-restart2"></a>
### From a phone's Linux to its bootloader by reboot(2) RESTART2 'bootloader', not busybox 'reboot bootloader'

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: Walleye lane 2026-11-23: busybox 'reboot bootloader' drops the argument (busybox signals init, init calls reboot(RB_AUTOBOOT); google-walleye-lab research walleye-reboot-reason-bootloader-read, PR 784). A static reboot(2) LINUX_REBOOT_CMD_RESTART2 'bootloader' binary (google-walleye-lab tools/walleye-reboot, PR 809) pushed to /tmp reached the bootloader in rerun 7 (PR 814); the 'fastboot reboot' after it left the phone in fastboot 240 s, cause not known. Wherever lpoco lab takes a phone from Linux to fastboot over its transport, use such a helper (lift walleye's into lab-tools, built for the phone's arch) or the device's declared command, never 'reboot bootloader'. Read walleye's code and research first; its real-phone proof is walleye-transport-real-phone-run. 2026-11-23, lab-tools-builder: slice 1 landed (lab-tools #358, main 3b47618): device.toml [boot.to_bootloader] (tool = an [images.NAME] with sha256, to = a plain file under /tmp/ or /run/, run = to + plain args; refused otherwise) and lpoco-ffs-acm's second bin restart2 (walleye-reboot lifted: argenv, allow-list 'bootloader', sync then reboot(2) RESTART2). Proof: manifest/tests/to_bootloader.rs, ffs-acm/tests/restart2.rs (seen failing first; review caught a dryrun test that could not fail and an unconfined 'to', fixed). Open now (the item's proof): the attended step into_fastboot (attended/src/steps.rs) still sends 'reboot bootloader'; it must read [boot.to_bootloader], check the helper's sha256, devlab phone put it, run it as root, and with none declared refuse (never busybox reboot). Waits for the lpoco-manifest release containing #358 and the pin bump of lpoco-attended by its mover (rhizoid bump), no hand edit. Tests for it are drafted (attended/tests/attended.rs: fake devlab 'phone put' case, declare_fastboot_boot declares the helper, three tests); the draft diff sits only in the builder's AGENT_BUILD, so rewrite from this note. Also open: build restart2 static for each phone's arch (aarch64-unknown-linux-musl) and declare its [images] in surya/walleye device.toml. 2026-11-23, lab-tools-builder: slice 2 landed (lab-tools #361; pin lpoco-manifest 0.45.0 by rhizoid bump, #360): attended into_fastboot reads [boot.to_bootloader], checks the helper's sha256, devlab phone put, runs 'chmod 755 TO && RUN' as root; with none declared it refuses naming the table, never busybox reboot. Proof: attended/tests/attended.rs a_phone_not_in_fastboot_gets_the_declared_helper_and_runs_it_as_root_never_busybox_reboot, ..._with_no_helper_declared_is_not_rebooted_and_the_step_names_the_table, a_helper_whose_checksum_is_not_the_declared_one_is_never_pushed (seen failing first). Review notes, not done: a dry run does not show that a device with no helper will refuse; no test for phone put failing. Open now: lpoco-attended release containing #361 and each lab's pin bump by its mover; build restart2 static for aarch64-unknown-linux-musl and declare [images.restart2] + [boot.to_bootloader] in surya and walleye device.toml; the real-phone proof is walleye-transport-real-phone-run. Done for lab-tools 2026-12-23: restart2 is released as a static aarch64 binary (lab-tools #867, lpoco-ffs-acm 0.62.10) beside lpoco-attended's #361; what is left - each lab's pin and its [boot.to_bootloader] - is each lab's own item.

Opened
: 2026-11-23

Needs
: build

Proof
: lab-tools tests: the Linux-to-bootloader step sends the RESTART2 helper, not 'reboot bootloader', over a stand-in transport; the helper's argument is 'bootloader'

Rank
: 3

About
: self-explaining-structure


<a id="attended-on-manifest-0-44-5"></a>
### lpoco-attended's tests fail against lpoco-manifest 0.44.5: the first timer bump was gated out

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: Not transient (corrected by orchestration the same day, after the 13:00 run failed the same way): reproduced with systemd-run in the rhizoid-bump unit's environment - 18 attended tests panic 'rust-script is on the lab machine: NotFound', since rust-script lives in ~/.cargo/bin and the unit's PATH lacks it (cargo is /usr/bin/cargo). Fixed on the lab: ~/.config/rhizoid/bump.env carries a PATH with ~/.cargo/bin (an EnvironmentFile PATH overrides the unit's Environment=PATH, checked); lab.toml's [tools.rhizoid] env carries the same once lpoco-host 0.46 is installed. The builder's interactive runs had the user's PATH, so they passed. No lab-tools code change.

Opened
: 2026-11-23

Needs
: build

Proof
: lab-tools: cargo test --manifest-path attended/Cargo.toml passes with attended/Cargo.toml at lpoco-manifest-v0.44.5, in a fresh worktree

Rank
: 1

About
: self-explaining-structure


<a id="host-only-tools-skip-the-lease-window"></a>
### A declared tool that never drives a phone (rhizoid) installs without waiting for both phone leases

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: 2026-11-23, lab-tools-builder: landed (lab-tools #355, main edf3f31): follow_tools takes no lease and waits for no keeper; the family path keeps the lease window. Proof: host/tests/follow_tools.rs a_keepers_lease_does_not_hold_back_a_tool_that_never_drives_a_phone and a_tool_pin_newer_than_the_installed_binary_is_installed_and_stamped_without_taking_a_lease (seen failing first); family waits still covered by follow.rs. Review: moved_tools drops OLD_NAMES (devlab, tone) so a script tool of that name cannot install lease-free. Open: Script arm of manifest validation does not refuse family/old names (lib.rs ~1236); [follow] window still applies to tools.

Opened
: 2026-11-23

Needs
: build

Proof
: lab-tools host tests: with a lease held, follow installs a moved [tools.rhizoid] pin and leaves a moved family pin waiting

Rank
: 1

About
: self-explaining-structure


<a id="attended-check-names-its-source"></a>
### An attended check names its source, and the dry run refuses one that names none or a missing file

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: Landed #364 (main 124ec72), breaking: check() is refused by the dry run; use check_from. Awaiting lpoco-attended release; labs then name their sources in their own items.

Opened
: 2026-11-23

Needs
: build

Proof
: lab-tools attended tests: a check with no source, and one naming a missing file, fail the dry run with exit 1 naming the check; a check naming an existing captured-text file passes; a fixture that is not captured text is refused

Rank
: 1

About
: self-explaining-structure


<a id="image-recipes-with-a-cache"></a>
### Research: procedures name an image recipe, and ensure RECIPE builds it or takes it from a cache keyed by its inputs, on any machine

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: Done 2026-11-23: decision 2026-11-23-image-recipes-on-nix-fixed-output-paths (research image-recipes-how-it-stands). First slice image-recipe-ensure-z21; then image-avb-footer-in-rust, image-recipe-kernel-from-int-tag, image-ensure-in-attended, image-cache-across-machines, image-recipe-surya.

Opened
: 2026-11-23

Needs
: research

Proof
: a walleye image rebuilt from a recipe equals its device.toml sha256, and a second ensure serves it from the cache

About
: self-explaining-structure


<a id="image-recipe-ensure-z21"></a>
### lpoco bringup ensure: an image by its sha256 from the Nix store or a file:// cache, else built from its recipe as a fixed-output derivation (first: z21)

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: Landed in lab-tools #368 (main 59102ba), read back from main. Proof: bringup/tests/ensure.rs, and z21 measured on the lab (built from z20 + dtb in the sandbox = bdc0a891, then in the store, then from the cache). Open: the z21 recipe row in google-walleye-lab (walleye's), release of the next lpoco version (release PR not yet open), the default source (release tag from GitHub) is not run, CI has no nix so it does not prove this, avbtool until image-avb-footer-in-rust, ensure in attended (image-ensure-in-attended).

Opened
: 2026-11-23

Needs
: build

Proof
: z21 rebuilt by lpoco bringup ensure from its recipe on an empty store equals device.toml [images.z21] sha256 (bdc0a891...); a second ensure serves it from the cache without building (the builder is not run)

Rank
: 1

About
: self-explaining-structure


<a id="image-avb-footer-in-rust"></a>
### lpoco-bringup writes the AVB hash footer itself (algorithm NONE, the control's salt and properties), so no Python avbtool in the recipe sandbox

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: 2026-11-23, lab-tools-builder: landed (lab-tools #377). bringup/src/avb.rs reads and writes algorithm NONE footers; swap, bisect verify and ensure.nix no longer run avbtool. Proof: tests/avb_native.rs holds the bytes to avbtool 1.4.0 (default and sha512/rollback/do_not_use_ab/props footers); tests/avb_hostile.rs (review: three panics on truncated vbmeta now errors); on the lab, lpoco-bringup image swap z20 --dtb z21.dtb with an empty PATH gives bdc0a89179d2... = z21. Limits: sha256 and sha512 only; the release string is copied from the control (untested against a non-1.4.0 control); the lab's build scripts still call avbtool.

Opened
: 2026-11-23

Needs
: build

Proof
: lpoco bringup image swap z20 --dtb z21.dtb gives z21's sha256 with no avbtool on PATH; the footer bytes equal avbtool's

Rank
: 3

About
: self-explaining-structure


<a id="image-recipe-kernel-from-int-tag"></a>
### A recipe's kernel built from an int/ tag in the Nix sandbox with a pinned clang, reproducible

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: 2026-11-23, lab-tools-builder: landed (lab-tools #373, main b3a0273): [kernel_builds.NAME] in device.toml (tag, rev, epoch, configs/patches by sha256, targets, output, sha256) and bringup/src/kernel.nix; image ensure NAME builds it, and a recipe's kernel part that nothing holds is made by the row declaring its sha256. Measured on the lab: walleye Image.gz from int/walleye/ufs-off/v7.3/1 + build/walleye.config (5424de9b...) = eccad8d3626b30382a8ff7c20f99adc4d1f8545ba7e897304d61e9c16937b7f8 in two separate sandbox builds (nix-build --check itself not run: the second build equal to the first is the same claim); image k1 = z20 + that kernel + z21's dtb, sha256 ba3f77ae...19c2, built by ensure from nothing and served from the store the second time. Needed on the way: unwrapped clang for the target (the wrapper cannot cross-compile), LD_LIBRARY_PATH for openssl (extract-cert), -Wno-unused-command-line-argument. Proof: bringup/tests/ensure_kernel.rs (stand-in tree; recipe fallback test seen failing with the fallback off), manifest/tests/schema.rs. Open: walleye's own device.toml does not declare [kernel_builds] yet and the dtbs (the lab's dts as a patch, topic/walleye-fuel-gauge-rfc commits) are not built here: only Image.gz; the kernel is the sandbox's clang 21.1.8, not the hand builds' 23.1.5, so it is a new kernel, not z21's; not run without Nix's sandbox. Review (programmer) found no injection; fixed repo/tag/- validation, name and sha collisions, clock literal, hash-mismatch assertion.

Opened
: 2026-11-23

Needs
: build

Proof
: nix-build --check of the kernel derivation gives the same Image.gz, and an image made from it declares its sha256 and is served by ensure

Rank
: 1

About
: self-explaining-structure


<a id="image-ensure-in-attended"></a>
### lpoco-attended boots [images.NAME] through ensure: a procedure names an image and its recipe, not a file on one host

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: Landed in lab-tools #375 (main 96a0e9d), read back from main. lpoco-bringup image ensure NAME --dry-run (store, cache, seed or build; changes nothing; refused by other image verbs) and lpoco-attended boot_once: an [images.NAME] with a recipe and no file is ensured and the store path booted, sha256 checked; the dry run's step line says where from and ends (exit 2) when ensure cannot say. Proof: bringup/tests/ensure.rs a_dry_run_says_where_the_image_would_come_from_and_puts_nothing_in_the_store, dry_run_is_refused_by_every_verb_but_ensure; attended/tests/attended.rs an_image_with_a_recipe_and_no_file_is_ensured_before_the_boot_and_a_dry_run_says_where_from (seen failing first), a_dry_run_ends_when_ensure_cannot_say_and_a_run_ends_when_ensure_gives_no_path. The attended test uses a stand-in lpoco-bringup: not measured on walleye with the real cache. Open: plan checks the cache with nix path-info, ensure with nix copy (a listed but unservable entry is planned as cache); plan of a [kernel_builds] name says build without looking at store/cache/seed; Build verdict does not check a recipe's kernel/dtb/ramdisk inputs; the release of the next lpoco version; walleye's procedures declaring the z21 recipe row (walleye's).

Opened
: 2026-11-23

Blocked by
: image-recipe-ensure-z21

Needs
: build

Proof
: a dry run of a walleye fastboot procedure on a checkout with no build/images gets z21 by ensure (from the cache) with its sha256 equal, and says so

Rank
: 2

About
: self-explaining-structure


<a id="image-cache-across-machines"></a>
### The lab's image cache reachable from a second machine, and ensure using it there

Project
: linux-phone-oco/lab-tools

Status
: open

Note
: Purpose: a second machine uses the lab's built images without rebuilding them; it waits on the author's choice of that machine. | The cache is a Nix file:// directory on the lab host; content-addressed paths need no signing key (measured: an untrusted user restored z21 from an unsigned file:// cache). From another machine: nix copy --from ssh://LAB (or harmonia over HTTP should it be needed). trusted-substituters in nix.conf is the host keeper's change and optional. Waits on the author: which second machine, and whether the lab host's store is opened to it over ssh. (decision 2026-11-23-image-recipes-on-nix-fixed-output-paths; research image-recipes-how-it-stands)

Opened
: 2026-11-23

Waits
: until there are two or more labs (the author, 2026-11-24: turn-2026-11-24-image-cache-waits-two-labs)

Waits kind
: money

Blocked by
: image-recipe-ensure-z21

Proof
: on a second machine with Nix and no images, lpoco bringup ensure z21 takes it from the lab's cache and its sha256 equals device.toml's

Rank
: 40

About
: self-explaining-structure


<a id="image-recipe-surya"></a>
### Surya's images named by sha256 and recipe: its declared images become [images.NAME] rows that ensure serves

Project
: linux-phone-oco/lab-tools

Status
: dropped

Note
: The second device. surya-lab declares no [images.*] rows: its images are sha256 values in procedure tables with paths outside the repository (device.toml 226-236: calls4_image_sha256 and others), and its Nura base image (sha256 202298d9...) has one copy only (device.toml line 3). Imported into the cache by sha256 they get a second copy and a name; those built by our scripts get recipes in the same schema. Host side only, surya paused. Next after image-recipe-ensure-z21. (decision 2026-11-23-image-recipes-on-nix-fixed-output-paths; research image-recipes-how-it-stands) Wait cleared 2026-12-23: surya's lane resumed 2026-12-22; still blocked by image-recipe-ensure-z21. Dropped 2026-12-23 by orchestration (the Top asked whether it is still wanted): surya's images now come from osfact, whose image set names each image by sha256 (image-set.json), and the one old image worth a second copy, the stock one, is surya-lab's own item surya-stock-image-second-copy; the Nura procedure images it named are of the system being replaced (decision 2026-12-22-surya-debian-first-a-clean-replacement).

Opened
: 2026-11-23

Blocked by
: image-recipe-ensure-z21

Needs
: build

Proof
: one surya-lab image declared by sha256 is an [images.NAME] row with a recipe, rebuilt by lpoco bringup ensure equal to its sha256, and a second ensure serves it from the cache

About
: self-explaining-structure


<a id="walleye-declares-its-kernel-build"></a>
### walleye's device.toml declares [kernel_builds] and its image recipes name that kernel

Project
: linux-phone-oco/lab-tools

Status
: dropped

Note
: Follows image-recipe-kernel-from-int-tag (done). Needs the lab's dts and Makefile lines as a patch by sha256 (and the fuel-gauge commits in the tag: ufs-on, or the topic added to the ufs-off list) so the dtbs build too; the declared sha256s for Image.gz and each dtb; then one real image of the lab's recipes from it. A walleye-lab item: its builder, in google-walleye-lab's own base. Moved 2026-12-23 to google-walleye-lab's own base, where its note says it belongs (the Top's word); walleye's coordinator files it there.

Opened
: 2026-11-23

Proof
: a walleye image declared by recipe from int/walleye/ufs-off/v7.3/1 is built by lpoco bringup image ensure equal to its sha256 on a checkout with no build/images

About
: self-explaining-structure


<a id="nfpm-on-the-lab-host"></a>
### nfpm on the lab host as a declared tool at its pin, so layer packing and the boot.img trigger are proven on real packages

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: nfpm v2.49.0 is on the lab host (lab-machine [tools.nfpm], archive form of lab-tools #382; lpoco host check: nfpm ok). Left: a real lpoco layer pack of walleye's layer building .apk/.deb with it; then lpoco-layer-pack and bootimg-trigger-per-base drop their waits. 2026-11-24, lab-tools-builder: done. A real lpoco-layer pack of google-walleye-lab main (ac8fe50) with nfpm 2.49.0 on the lab built google-walleye-config-0.1.0-r0.apk sha256 d47559b6f55084c87c43f3845a670f7cffbd7e1000a686e4a17e866ed0789a1c (holds /etc/deviceinfo and /usr/lib/kernel-cmdline.d/50-google-walleye.conf, read with tar) and google-walleye-boot_0.1.0_all.deb sha256 4c5c63beeffba4a02b4fa00043dc5b5b6c64166fe7ef5baf2747ec9106ec46ea (control: Depends mkbootimg; data: /usr/libexec/google-walleye-bootimg 0755 and /usr/lib/kernel/install.d/95-google-walleye-bootimg.install 0755, read with ar and tar), in AGENT_BUILD/nfpm-walleye/{apk,deb} with their nfpm.yaml and SHA256SUMS. The first stop: 'lpoco layer pack' finds no lpoco-layer on the host - lpoco-layer is not in the host's FAMILY and its release has git_release_enable = false, so no asset exists and follow/prepare never install it; I ran the binary built from lab-tools origin/main (v0.48.7, cargo build -p lpoco-layer --release in a worktree) directly, nothing installed. Open: lpoco-layer is not carried to the host (decide: add it to FAMILY and release its asset, or keep it a build-time tool). walleye declares no unit, so the deb has no postinstall and no -config deb (files only for apk); rpm and archlinux not packed.

Opened
: 2026-11-23

Needs
: build

Proof
: lpoco host check lists nfpm ok at its pin; lpoco layer pack builds a real .apk/.deb on the lab

Rank
: 4

About
: self-explaining-structure


<a id="follow-never-locks-itself-out"></a>
### lpoco host follow never locks itself out: a failing check it alone can fix does not stop it, and it asks GitHub with the token

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: 2026-11-23, lab-tools-builder: (a) done, lab-tools #386: check fails when follow's last success is older than 3 x every. 2026-11-24, lab-tools-builder: (b) done, lab-tools #388 (main 4d44c37): follow reads GitHub with gh auth token when GITHUB_TOKEN is unset (github.com only, no refresh). Open: (2) family member whose tag is gone, mixed-version message; narrow judge_check_without to pinned/found; tests for lookalike URLs and no-token asset fetches; a gh timeout; 2026-11-24, lab-tools-builder: (c) done, lab-tools #390 (main abfba81): a 401 for the token gh gave is retried anonymous (a GITHUB_TOKEN given is never dropped); proof host/tests/follow.rs a_401_for_the_token_gh_gave_is_retried_anonymous_and_a_given_token_is_not (seen failing first). Review: the 401 is matched in the error text of fetch_with (a typed error would hold it), no note says the retry fired, run_curl writes the header line twice. Open: family member whose tag is gone, mixed-version message; narrow judge_check_without; lookalike-URL and no-token asset-fetch tests; a gh timeout. 2026-11-24, lab-tools-builder: (d) done, lab-tools #392 (main dae9b67): gh auth token gets 10 seconds then follow asks anonymous, also when a helper keeps gh's pipe open (the reviewer reproduced that hang); proof host/tests/follow.rs a_gh_that_hangs_is_given_up_on_and_follow_goes_on_anonymous (seen failing first; its first version missed the helper case, rewritten with a sleeping helper). Open now: family member whose tag is gone, mixed-version message; narrow judge_check_without; lookalike-URL and no-token asset-fetch tests. 2026-11-24, lab-tools-builder: (e) all four done, lab-tools #396 (released v0.48.7, #397): (a) a family member whose release asset is gone (and whose cargo build fails) is reported 'skipped' and the rest installs, with the mixed-version line; its name reaches the new host's judge so the step-back does not undo it (found by the programmer review, test a_skipped_member_that_the_new_check_names_off_its_pin_does_not_step_the_install_back, seen failing first); (b) judge_check_without ignores only 'tool T: FAIL, pinned P found F' with F not 'not found'; (c) lookalike-URL test and (d) asset-fetch-no-token tests (mutation-checked: without the api-host filter they fail). Left, small: install_release_archive's gone asset still aborts the family; 'gone' also covers any failed cargo fallback (cargo cannot say a missing tag from another failure); no note says the 401 retry fired; a typed 401 error.

Opened
: 2026-11-23

Needs
: build

Proof
: lab-tools host tests: follow with only a moved tool pin failing still installs; a family release follows when the check fails only on family members behind; check fails when lpoco is behind its pin or follow's last success is stale; release reads use gh auth or a conditional request, not the token file

Rank
: 1

About
: self-explaining-structure


<a id="deps-bump-releases-its-crate"></a>
### A rhizoid deps bump releases the crate it moves (lpoco-attended carries lpoco-manifest 0.47.0)

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: 2026-11-24, lab-tools-builder: done, lab-tools #394: release_commits also takes chore(deps) (never chore: release or chore(PKG): release); proof lpoco/tests/release_family.rs release_plz_ignores_its_own_release_commits (deps and lookalike cases, seen failing first). Release PR #395 landed: tag lpoco-attended-v0.45.3 read back from the repository, its Cargo.toml names lpoco-manifest-v0.47.0 (family 0.48.6).

Opened
: 2026-11-24

Needs
: build

Proof
: release_plz_ignores_its_own_release_commits

Rank
: 1

About
: lpoco-attended


<a id="land-reruns-a-stuck-check"></a>
### land re-runs once a check stuck in_progress past its usual time with its job's log ended

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: 2026-11-24, lab-tools-builder: done, grenudi/lab-machine #117 (bin/land): a check in_progress past 3 x the median of the last 20 successful runs (one gh run list call; LAND_STUCK_AFTER overrides) whose job log has ended gets one gh run rerun of its run, said in a line; a second stall refuses; a running log waits. Proof tests/land-stuck.sh (4 cases, seen failing first). Not proved on GitHub: whether it accepts a re-run of a run still in progress (the hand re-run worked; if refused land says so and stops). lab.toml [tools.land] rev still to move (orchestration). tests/land-push.sh fails on main before this.

Opened
: 2026-11-24

Needs
: build

Proof
: land-reruns-a-stuck-check

Rank
: 2


<a id="lpoco-layer-on-the-host"></a>
### lpoco-layer is delivered like the rest of the lpoco family: a release asset, in host FAMILY, installed by follow

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: nfpm-on-the-lab-host's real pack (2026-11-24) stopped: lpoco layer pack found no lpoco-layer on the host - it is in version_group lpoco but has git_release_enable=false and is not in lpoco-host's FAMILY, so no asset and follow never installs it; the dispatcher's 'lpoco layer' then fails. Decided (orchestration): deliver it as the family's other lab-side programs are (git_release_enable=true, its asset built in the release workflow, added to FAMILY). Rejected: keep it build-time only (the dispatcher names it, so the host must have it at the family version); a separate pin (the family is one version by design). Test first: the release-family test lists lpoco-layer's asset, and host follow's FAMILY includes it. 2026-11-24, lab-tools-builder: landed lab-tools #398 (main), released v0.48.8 (#399): host FAMILY, release-plz git_release_enable and assets.yml carry lpoco-layer; tests lpoco/tests/release_family.rs every_program_the_host_installs_is_released_and_its_asset_attached and host/tests/follow.rs follow_installs_lpoco_layer_with_the_rest_of_the_family (seen failing first). Read back: release lpoco-layer-v0.48.8 holds lpoco-layer-x86_64-unknown-linux-gnu and its .sha256; the asset verifies and prints 'lpoco-layer 0.48.8'. STOP, read: the host's follow at 06:05 tried 0.48.7 -> 0.48.8 and stepped back: 'lpoco-host 0.48.8 check failed: tool lpoco-layer: FAIL, pinned 0.48.8 found not found'. The running follow is 0.48.7, whose FAMILY has no lpoco-layer, so install_family never installs it, and the new host's check (FAMILY with it) fails on it: every later try fails the same way (a deadlock for a family member that is newly added). Not patched past: lpoco-layer is not installed by hand. Ways out: (1) one hand step by the lab's owner, lpoco host prepare now or placing the verified asset in ~/.local/bin, then follow passes; (2) a follow that ignores a family member 'not found' in the new check (prepare brings it in) - only helps from the version after it is installed, so it needs (1) anyway; (3) the new host installs what its own FAMILY adds before it is judged. 2026-11-24, lab-tools-builder: done. The host is on 0.48.9 with lpoco-layer 0.48.9 installed (orchestration's hand step); 'lpoco layer pack' ran from the INSTALLED binary on google-walleye-lab main f782d05: google-walleye-config-0.1.0-r0.apk sha256 d7dae0222e3d4989fa52a35d4188fc14aaf203f51a837e4f135a940e1657f333 and google-walleye-boot_0.1.0_all.deb sha256 0b2c6dde0a89abb037bf53f72bc6d3b7c30d82e2640360c33f6b7da9f1fcfa19 (AGENT_BUILD/nfpm-walleye-installed). Their file trees are identical to the first pack made with the main-built binary (apk d47559b6..., deb 4c5c63be...; walleye's device.toml unchanged between ac8fe50 and f782d05); the sums differ only by the timestamps nfpm stamps in. Lesson (orchestration): a hand step on the host installs the whole family through the lab.toml pin (pin to the release, clones, prepare now), never one program: the new follow refused while lpoco-host was pinned 0.48.7 with 0.48.9 found.

Opened
: 2026-11-24

Needs
: build

Proof
: lpoco/tests/release_family.rs + host/tests/follow.rs: lpoco-layer asset released and followed

Rank
: 3


<a id="follow-installs-a-new-family-member"></a>
### follow installs what the new host's FAMILY adds before the new host judges it

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: 2026-11-24 06:05: follow 0.48.7 -> 0.48.8 stepped back: 'tool lpoco-layer: FAIL, pinned 0.48.8 found not found'. The running follow's FAMILY lacked lpoco-layer (added in #398), so it never installed it while the new host's check named it: a deadlock for every newly added family member, each timer round. Unstuck once by hand (orchestration, both leases free): lpoco-host 0.48.8 from its checked asset, then prepare now. Fix: follow takes the member list from the new lpoco-host (e.g. 'lpoco-host family' printing FAMILY) and installs each before the check. Test first in host/tests/follow.rs: a release adding a member installs it and passes. Rejected: ignoring a not-found member in the check (hides a real missing tool). 2026-11-24, lab-tools-builder: done in code, lab-tools #400 (released v0.48.9, #401): lpoco-host has a verb 'family' (FAMILY, one name a line, answered before lab.toml is read); follow asks the just-installed host for it, installs the members its own FAMILY lacks (name guard is_member_name, family_plan) before the host is judged, and a step back removes them. Proof host/tests/follow.rs a_release_that_adds_a_family_member_installs_it_before_the_new_host_judges, a_family_answer_that_is_not..., a_member_the_new_host_added_is_taken_away_again_when_the_install_steps_back (seen failing first), help.rs family_names_the_programs..., lib.rs member_name_tests. Not journaled on disk: a follow killed mid-install leaves one extra program (the next follow reinstalls it). NOT YET WORKING ON THE HOST: the running follow is still 0.48.7 (no such code), 06:38 round: 'lpoco-host 0.48.9 check failed: tool lpoco-layer: FAIL, pinned 0.48.9 found 0.48.7' - the fix only acts once a follow that has it runs; needs one more hand step (lpoco-host 0.48.9 from its checked asset, or lpoco-layer 0.48.9).

Opened
: 2026-11-24

Needs
: build

Proof
: host/tests/follow.rs: a release that adds a family member installs it and follows

Rank
: 1


<a id="layer-pack-reproducible"></a>
### lpoco layer pack is reproducible: the same layer at the same commit gives the same package bytes

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: 2026-11-24: two packs of walleye's layer (first d47559b6.../4c5c63be..., then from the installed lpoco-layer 0.48.9 d7dae022.../0b2c6dde...) had identical file trees but different sums, only by nfpm's timestamps. Fix: lpoco layer pack sets nfpm's mtime from SOURCE_DATE_EPOCH, taken from the layer's commit time when unset. Test first: two packs of one fixture layer give equal sha256 for apk and deb. 2026-11-24, lab-tools-builder: done, lab-tools #402 (released v0.48.10, #403): lpoco layer pack gives nfpm SOURCE_DATE_EPOCH: the given one (whole seconds, a number nfpm can hold: a larger one is refused, nfpm would silently stamp now), else the time of the last commit that touched the layer's folder (git log -1 -- .; the programmer review found HEAD of the whole repository would move the bytes), else none and a 'not reproducible' line. Proof layer/tests/reproducible.rs (6 CI tests with a stand-in nfpm, seen failing first; the pathspec mutation fails the subfolder test) and the real-nfpm test two_packs_of_one_layer_give_equal_sha256_for_apk_and_deb (ignored in CI, run by hand: passes, failed before). On the lab with the installed lpoco-layer 0.48.10 (follow installed it by itself): two packs of walleye main f782d05, 3 s apart, equal: apk google-walleye-config-0.1.0-r0.apk 0c2445011ba9fedce0b8df3c1c27d13867e6e275959a59d59d54cb9108b346b9, deb google-walleye-boot_0.1.0_all.deb 903fdabed1bbc151289f2a9a2b05f9709c482f67c11ceb17c353cc27e9bab3ba. Note: uncommitted changes in the layer pack under the commit's time (said in the --help of the input).

Opened
: 2026-11-24

Needs
: build

Proof
: layer/tests: two packs of one layer give equal sha256

Rank
: 6


<a id="follow-reads-releases-without-the-api"></a>
### follow finds and fetches releases without GitHub's REST API: git ls-remote for tags, releases/download URLs for assets

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: 2026-11-24: the lab stuck at 0.48.11 - follow's round got 'cannot fetch ...releases (HTTP 403)'. gh on the lab is logged in only through GH_TOKEN in interactive shells; the follow unit has none, so it asks api.github.com anonymously and the lab's address is rate limited. Decided (orchestration): follow takes the newest family tag from git ls-remote --tags (git over https, not the REST rate limit) and fetches each asset and its .sha256 from https://github.com/OWNER/REPO/releases/download/TAG/NAME, checking the sum; the API stays only as a fallback. Rejected: conditional requests (GitHub counts a 304 free only for authorized requests - check the doc and name it); giving the unit the lab's token (Top: it stays out of follow); a stored gh login (the author's hand, and still one token for everything). Test first in host/tests/follow.rs with a faked git and http: a newer tag is found and installed with no API call; a bad sum refuses. 2026-11-24, lab-tools-builder: done, lab-tools #413 (released v0.48.14, #414, assets attached): follow takes the newest family tag from 'git ls-remote --tags --refs URL refs/tags/lpoco-v*' (URL: LPOCO_TAGS, default https://github.com/linux-phone-oco/lab-tools unless LPOCO_RELEASES is given; GIT_TERMINAL_PROMPT=0, bounded 30 s, highest by number: follow.rs newest_family_tag); assets and their .sha256 were already fetched from github.com/.../releases/download/TAG/NAME (the default release base); a git that cannot say falls back to the releases list, said in a line. Proof host/tests/follow.rs a_newer_tag_from_git_installs_with_no_api_call (curl log has no api.github.com), a_tag_whose_asset_sum_is_wrong_is_refused_and_the_old_programs_stay, when_git_cannot_say_the_releases_list_is_the_fallback_and_is_said (seen failing first); follow.rs tags_tests. The test found a bug of mine: the early return skipped creating ~/.cache/lpoco-host/follow (fixed). Checked live from this machine without credentials: git ls-remote works, an asset download answers 200. The conditional-request idea was not tried (orchestration: GitHub counts a 304 free only for authorized requests; I did not check the doc). This release cannot reach the lab through its running follow (0.48.11: no tags path): the hand step through the pin, then the lab follows by git.

Opened
: 2026-11-24

Needs
: build

Proof
: host/tests/follow.rs: follow installs a newer release with no REST API call

Rank
: 1


<a id="layer-apk-bootimg-trigger"></a>
### The layer's apk rewrites boot.img by an apk trigger running the same NAME-bootimg script as the deb/rpm/arch hooks (plain Alpine, no boot-deploy)

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: 2026-11-24, lab-tools-builder: landed lab-tools #425 and #427, released as 0.49.4 (#426), read back from main. The apk -boot package carries /usr/libexec/NAME-bootimg and /etc/kernel-hooks.d/95-NAME-bootimg (depends android-tools-mkbootimg, kernel-hooks, kmod, mkinitfs). Not an apk trigger: nfpm 2.49 writes none (its schema has triggers for deb only), so Alpine's own kernel-hooks package runs the hook. Found in the container: kernel-hooks' trigger runs BEFORE kmod's and mkinitfs's, so neither modules.dep nor /boot/initramfs-FLAVOR exists then; the hook runs depmod and mkinitfs -o TMP itself for the image and mkinitfs's trigger makes the initramfs after (twice the mkinitfs work per kernel install). The script got --dtbs DIR (Alpine: /boot/dtbs-FLAVOR). Proof: layer/tests/bootimg_containers.rs alpine_apk_add_of_a_kernel_leaves_a_boot_img_with_the_dtb_appended (real linux-lts, seen failing first, ignored in CI) and layer/tests/bootimg.rs (hook run with stand-ins, --dtbs, deps). Open: the apk NAME-config still writes Nura's /etc/deviceinfo (the hook reads none) - drop it or keep it is a decision; a missing device tree fails the kernel's apk add (as deb/rpm do), non-phone flavours would fail; a removed kernel leaves its NAME-FLAVOR.img.

Opened
: 2026-11-24

Needs
: build

Proof
: layer/tests/bootimg_containers.rs: Alpine apk add leaves a checked boot.img

Rank
: 2


<a id="layer-firmware-rule-plain-alpine"></a>
### The layer's apk carries our own firmware rule: an OpenRC service making the phone's partition blobs visible to the kernel loader (no msm-firmware-loader)

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: 2026-11-24, lab-tools-builder: landed lab-tools #429, released as 0.50.0 (#428), read back from main. The apk gets NAME-firmware: /etc/NAME-firmware/sources, /usr/libexec/NAME-firmware and an OpenRC service (need dev, before modules hwdrivers; depends openrc; added to sysinit on install) that mounts each declared partition read-only under /run/NAME-firmware; the package holds the links /lib/firmware/DEST/LINK -> /run/... (a new symlink item kind), because the programmer review found the root is still read-only when the service runs, so the script could not make links. A partition that does not mount or a file it lacks is named and fails the service after the rest. No vendor file is packaged. Manifest word now refuses . and ... Proof: layer/tests/firmware_service.rs (6, seen failing first) and firmware_containers.rs (ignored: real ext4 on a loop device, real rc-service, alpine:3.24; passes). Open: unverified on a booted phone (ordering before hwdrivers, root read-only at sysinit is read from Alpine's sources, the container root is read-write); no stop() and no rc-update del on package removal; stale links after a file leaves the manifest; leaked loop devices on the lab host from earlier failed runs of the container test (5, detach needs root).

Opened
: 2026-11-24

Needs
: build

Proof
: layer/tests: the firmware service exposes declared files from a fake partition

Rank
: 3


<a id="retire-host-attended"></a>
### Retire the host's ~/.local/bin/lpoco-attended once no lane calls it bare

Project
: linux-phone-oco/docs

Status
: open

Note
: Purpose: only each lab's own pinned lpoco-attended is used, so no run picks up the host's stale bare binary. | Walleye runs its own CLI (google-walleye-lab #1034). Surya still documents bare 'lpoco-attended run attended-session' and is paused; it gets walleye's bin/attended shape when it resumes. Then remove the binary and its .before-0.45.4 copy with both leases free.

Opened
: 2026-11-24

Waits
: surya runs its own lpoco-attended CLI (surya resumed 2026-12-22, its procedures run on lpoco-attended 0.47.46)

Waits kind
: none

Rank
: 20

About
: attended-pin-is-one-pin


<a id="image-ensure-rebuild"></a>
### image ensure --rebuild NAME: build the recipe in the sandbox, ignoring store/cache/seed; fail unless it equals the declared sha256

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: 2026-11-24, lab-tools-builder: landed lab-tools #423 (main af62f27), released as lpoco-bringup 0.49.3 (#424, db8aa97), read back from main. image ensure NAME --rebuild builds the recipe as a plain derivation (nix-build, no substituters, then --check so the builder runs again even where the output is in the store) and fails unless it equals the declared sha256, naming the image and both. Proof: bringup/tests/ensure.rs a_rebuild_fails_a_declared_sha256_the_recipe_does_not_make_though_plain_ensure_passes_it (seen failing first), rebuild_is_refused_with_dry_run_and_by_every_verb_but_ensure, a_rebuild_names_a_kernel_build_as_not_its_kind. Open: the control and parts are served as for ensure, not rebuilt (an input wrong but sha-consistent passes); a [kernel_builds] name is refused; the labs' CI calling it per touched image is each lane's builder item.

Opened
: 2026-11-24

Needs
: build

Rank
: 1

About
: image-ensure-in-attended


<a id="image-rebuild-proves-inputs"></a>
### image ensure --rebuild also rebuilds each input that has its own recipe; a seed-only input is named as unproved

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: 2026-11-25, lab-tools-builder: done, lab-tools #437 (main 42aa8a1): --rebuild first proves each input (control, kernel, dtb, ramdisk) that is an image with a recipe, once per run (also across --changed-since), stops on an input that leads back to the image, prefers the recipe image when two share a sha256; a seed input is said 'not proved, it has no recipe (a seed)', a [kernel_builds] kernel 'not proved, made by [kernel_builds.N]'. Proof: bringup/tests/ensure.rs a_rebuild_proves_an_input_that_has_a_recipe_and_names_a_seed_input_as_not_proved (seen failing first), a_rebuild_whose_input_leads_back_to_the_image_stops_and_says_so (not seen failing: it would have overflowed the stack). Open: a rebuilt kernel/dtb/ramdisk image is proved but the outer build still takes the part by its sha from store/cache/seed; no test has a part that is an image with a recipe.

Opened
: 2026-11-24

Needs
: build

Rank
: 4

About
: image-ensure-in-attended


<a id="layer-apk-drops-deviceinfo"></a>
### The apk NAME-config carries no /etc/deviceinfo nor boot-deploy's cmdline file: on plain Alpine nothing reads them

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: 2026-11-24, lab-tools-builder: landed lab-tools #430, released as 0.51.0 (#431), read back from main. add_deviceinfo, deviceinfo() and the call in lpoco-layer pack are gone: the apk packs no /etc/deviceinfo and no /usr/lib/kernel-cmdline.d file. The config package used to exist for the deviceinfo it held, so a layer of dependencies only lost its needs: the config package is now made whenever there are files or needs. Proof: layer/tests/pack_run.rs no_format_packs_a_deviceinfo_or_a_cmdline_file_from_boot and pack.rs a_layer_without_files_still_gets_its_dependencies_on_a_config_package (seen failing first); packages_in_containers alpine_installs_the_apk_packages now asserts no /etc/deviceinfo (passes). Not reviewed by the programmer subagent (a removal).

Opened
: 2026-11-24

Needs
: build

Rank
: 3

About
: layer-apk-bootimg-trigger


<a id="host-detach-stale-loop-devices"></a>
### Detach five stale loop devices on the lab host: sudo losetup -d /dev/loop0 /dev/loop1 /dev/loop2 /dev/loop3 /dev/loop4

Project
: linux-phone-oco/docs

Status
: done

Note
: Left 2026-11-24 by the lab-tools builder's early failed alpine:3.24 container runs (layer-firmware-rule-plain-alpine, lab-tools #429): losetup -a shows /dev/loop0..loop4 each backed by a deleted /p.img. Detaching needs root, which is typed by the author (no standing root grant). Before: losetup -a lists exactly those five on (/p.img); after, losetup -a lists none of them. Harmless meanwhile, apart from holding five loop slots. Done 2026-12-23: the lab host rebooted since; losetup -a lists no loop device, so nothing is left to detach and no root command remains.

Opened
: 2026-11-24

About
: layer-firmware-rule-plain-alpine


<a id="image-rebuild-changed-since"></a>
### image ensure --rebuild --changed-since REV: rebuild only images whose sha256 or recipe differ from REV; pass when none do

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: 2026-11-25, lab-tools-builder: landed lab-tools #434 (released in lpoco-bringup 0.51.1, #433, read back from main): image ensure --rebuild --changed-since REV (no NAME) reads device.toml at git REV, rebuilds each image with a recipe whose sha256, recipe or control chain differ (or that REV lacked), passes saying so when none do; an unreadable or unparsable REV is refused. Proof: bringup/tests/rebuild_changed_since.rs (5, first four seen failing: flag not declared) and ensure::tests (2; the control case written with the review's fix, not seen failing alone). Not covered: the all-rebuilt happy path (needs nix+avbtool+control; ensure.rs covers --rebuild itself). Open: each lab's make land-check calls it (lane builders). Pre-existing: bringup/tests/shellcheck.rs fails on hosts without shellcheck.

Opened
: 2026-11-24

Needs
: build

Rank
: 1

About
: image-ensure-in-attended


<a id="host-tool-pinned-sha256"></a>
### lpoco-host takes a release archive by a sha256 pinned in lab.toml and a member path inside it, so the host can carry shellcheck

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: Seen 2026-11-25 by the lab-tools builder (image-rebuild-changed-since, #434): bringup/tests/shellcheck.rs fails on the lab host, which has no shellcheck. koalaman/shellcheck v0.11.0 ships shellcheck-v0.11.0.linux.x86_64.tar.xz with no checksums file and its binary at shellcheck-v0.11.0/shellcheck, while [tools.NAME] today needs ASSET.sha256 or a checksums file, and a member with no '/'. Test first: a [tools.shellcheck] with sha256 = and member = 'shellcheck-v0.11.0/shellcheck' installs and checks; a wrong sha256 is refused. Then orchestration adds [tools.shellcheck] to lab.toml.

Opened
: 2026-11-25

Needs
: build

Rank
: 3

About
: lpoco-layer-on-the-host


<a id="layer-real-kernel-scriptlets"></a>
### The -boot packages proved against a real distro kernel package's scriptlets, not a one-file stand-in, on each base

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: 2026-11-25, lab-tools-builder: lab-tools #439 (main 00da6e8): layer/tests/bootimg_containers.rs fedora_kernel_core_scriptlets_..., debian_linux_image_amd64_scriptlets_..., arch_linux_package_hooks_... install the distro's own kernel-core, linux-image-amd64 and linux after the layer's package; lpoco bringup image check accepts each boot.img (all pass; Alpine linux-lts was already real). Only the phone's dtb is put in place by a 50- helper (x86_64 kernels ship none). Negative control: helper not executable, fedora test fails. Arch: the real mkinitcpio hook makes the initramfs. Still not covered: a real arm64 kernel package (needs qemu-user or an arm64 host).

Opened
: 2026-11-25

Needs
: build

Rank
: 5

About
: lpoco-layer-pack


<a id="named-connections"></a>
### A connection per system a phone boots: [connections.NAME] in lpoco-manifest, devlab --connection, a procedure step on a named connection

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: Landed lab-tools #448, released #449: lpoco-manifest 0.50.0, lpoco-lab 0.53.3, lpoco-attended 0.46.0. walleye-install-steps-from-library can now adapt: install steps take a Phone (read_slot(phone_on("android"))).

Opened
: 2026-11-26

Needs
: build

Device
: google-walleye

Proof
: lab-tools tests: a device.toml with [connections.android] transport = adb parses (an unknown key in it is refused) and its schema carries it; devlab phone root --connection android runs adb shell su -c on a fake adb; read_slot and adb_write_partition on a named connection reach the fake adb, and on a connection that does not answer fail naming it

Rank
: 1

About
: bringup-steps


<a id="adb-connection-user-root"></a>
### An adb connection with user = root runs adb root itself before its first command, and waits for the device to come back

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: Landed in lab-tools #456 (read back from main 1bcf0c2): adb root + wait-for-device (30 s bound) once per Phone for user = root; refusal named; user = shell unchanged. Proof: devlab/tests/transport.rs, 4 new tests. Release PR comes from release-plz; the stand-in's refusal wording is from the item note, not captured phone text.

Opened
: 2026-11-26

Needs
: build

Device
: google-walleye

Proof
: lab-tools tests on a fake adb: a connection transport = adb, user = root runs adb -s SERIAL root, then wait-for-device, once per Phone, then adb shell CMD without su; a phone whose adbd cannot run as root (adb root says so) fails naming it; user = shell is unchanged

About
: named-connections


<a id="attended-reads-connections"></a>
### lpoco-attended's manifest pin moves to lpoco-manifest 0.50.0, so attended reads [connections]; released as attended 0.46.1

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: Released: lpoco-attended 0.46.1 (lab-tools #450, #451) pins lpoco-manifest-v0.50.0, read back with git show of the tag. Proof: attended test check_host_reads_a_device_toml_with_a_named_connection, seen failing at 0.49.1 first. Sign kept: tests of named connections ran against the checkout's manifest, not the released pin.

Opened
: 2026-11-26

Needs
: build

Device
: google-walleye

Proof
: lab-tools attended test: bin/attended check --host on a device.toml with [connections.android] transport = adb, user = root passes; lpoco-attended's released Cargo.toml pins lpoco-manifest-v0.50.0 or newer (git show of the tag)

Rank
: 1

About
: named-connections


<a id="declared-way-back"></a>
### [kernels] way_back and back_on in lpoco-manifest; back_to_known_good runs the declared way back and waits for back_on

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: Done 2026-11-26: lpoco-manifest 0.51.0 (#452, #453) and lpoco-attended 0.46.2 (#454, #455): back_to_known_good runs [kernels] way_back as argv in the device folder, then waits on back_on's connection; without way_back it still reboots; leave_known_good asks nothing more after a way_back. Pin moved with the change (orchestration's go). Proof: attended tests a_declared_way_back_runs_its_commands_in_order_as_argv_then_waits_on_the_back_on_connection, a_way_back_command_that_fails_..., a_dry_run_lists_the_way_back_...; manifest tests in transport.rs.

Opened
: 2026-11-26

Needs
: build

Device
: google-walleye

Proof
: lab-tools tests: a device.toml with [kernels] boot = fastboot, way_back = [...], back_on = "android" parses and its schema carries both; boot = fastboot without way_back is refused at check; back_to_known_good on a stand-in runs each way_back argv in the device folder in order (one exiting non-zero fails the step naming it), then waits until the back_on connection answers; with no way_back it still runs systemctl reboot over the root shell; a back_on that names no declared connection is refused

Rank
: 1

About
: bringup-steps


<a id="attended-way-back-on-signal"></a>
### lpoco-attended runs the owed way backs when a run is ended by a signal (SIGINT, SIGTERM, SIGHUP), as on a failure

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: landed lab-tools#458, released lpoco-attended 0.46.3 (#459); proof: attended/tests/groups.rs sigint/sigterm/sighup/second-signal/retry tests

Opened
: 2026-11-26

Needs
: build

Device
: google-walleye

Proof
: lab-tools test: a run on a stand-in that gets SIGINT (and SIGTERM) mid-step runs the way backs owed by the open and finished groups, in the same order as on a failure, reports the run as stopped by that signal and exits non-zero; a second signal during the way back does not cut it short

Rank
: 1

About
: attended-step-groups


<a id="attended-collect-tail-wait-bounded"></a>
### lpoco-attended's collect waits for its tail within a bound, so a signal or a silent phone cannot hold a run forever

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: Done in lab-tools#460: --tail-limit / LPOCO_ATTENDED_TAIL_LIMIT (default 30 s); proof groups.rs a_call_whose_output_never_ends_fails_its_step_after_the_tail_bound_and_the_way_backs_run, seen failing first.

Opened
: 2026-11-26

Needs
: build

Device
: google-walleye

Proof
: lab-tools test: collect on a stand-in that never sends its tail fails after the bound, naming the step, and the owed way backs run

About
: attended-step-groups


<a id="attended-way-back-third-signal"></a>
### A third signal during a wedged way back ends lpoco-attended, naming the way back left unfinished

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: Landed lab-tools#462 (exit 3, names the way back left; test a_third_signal_during_a_way_back_that_hangs...). Released with the next lpoco-attended release PR.

Opened
: 2026-11-26

Needs
: build

Device
: google-walleye

Proof
: lab-tools test: a stand-in way back that hangs, given three SIGINTs, exits non-zero and names the unfinished way back

About
: attended-step-groups


<a id="host-stray-attended"></a>
### lpoco host check names an lpoco binary on the host that no lab.toml pin holds, and the stray lpoco-attended 0.45.4 is taken off

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: Landed lab-tools#464 (298e0d3 on main): check fails on and names a family-named program in ~/.local/bin no pin holds, plan lists its rm, prepare now removes it. Proof: host/tests/plan.rs stray tests. Release PR pending (release-plz); the host follows it, then the stray lpoco-attended goes at the next prepare now.

Opened
: 2026-11-26

Needs
: build

Device
: google-walleye

Proof
: lab-tools test: lpoco host check on a stand-in prefix holding an unpinned lpoco-attended reports it as a stray by name; plan lists its removal

About
: attended-pin-is-one-pin


<a id="recipe-static-binary-part"></a>
### image ensure builds a part from its recipe: a static aarch64 binary from a crate at a git rev, by sha256, in the Nix sandbox

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: Landed in lab-tools #466 (read back from main 6dfce7b): [part_builds], part.nix, ensure/--rebuild, proof bringup/tests/ensure_part.rs. Next: walleye declares [part_builds.walleye-reboot] and measures its sha256 by --rebuild on the real crate (deps, LTO, panic=abort unmeasured), then retires both build scripts.

Opened
: 2026-11-26

Needs
: build

Device
: google-walleye

Proof
: lab-tools test: ensure on a stand-in crate with a part recipe builds a static aarch64 binary whose sha256 matches the declared one, takes it from the store on a second run without building, and fails naming the part when the sha differs

About
: image-recipe-ensure-z21


<a id="part-ramdisk-packs-parts"></a>
### Decide whether the ramdisk that packs part binaries is itself a recipe, and prove --rebuild on walleye-reboot's real crate

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: Decided: the ramdisk is not a recipe until busybox and gen_init_cpio are (decision 2026-11-27-the-ramdisk-is-not-a-recipe-until-its-inputs-are). Proved: real walleye-reboot builds static aarch64, --rebuild equal (research part-real-crate-walleye-reboot-builds). Follow-ups: part-busybox-recipe, walleye-adopts-part-builds.

Opened
: 2026-11-27

Needs
: build

Device
: google-walleye

About
: image-recipe-ensure-z21


<a id="part-busybox-recipe"></a>
### Build walleye's static busybox (build-busybox.sh) as a [part_builds] recipe, and pin gen_init_cpio, so the ramdisk can become a recipe

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: Done in lab-tools#470 (proof: a_part_of_a_nixpkgs_program_is_its_static_aarch64_build_held_to_its_sha256_and_proved_by_a_rebuild in bringup/tests/ensure_part.rs, seen failing first on the placeholder sha, then passing; --rebuild equal). busybox = [part_builds.busybox] nixpkgs = busybox, 1.37.0 musl. gen_init_cpio pin split to part-gen-init-cpio-pin.

Opened
: 2026-11-27

Needs
: build

Device
: google-walleye

About
: image-recipe-ensure-z21


<a id="walleye-adopts-part-builds"></a>
### walleye declares [part_builds.walleye-reboot] and [part_builds.walleye-nfc-up], retiring build-reboot-bin.sh and build-nfc-up-bin.sh

Project
: linux-phone-oco/lab-tools

Status
: dropped

Note
: Moved to google-walleye-lab's base (walleye's own work, its builder; decision 2026-11-25-docs-own-build-items-the-site-its-checks-go-to keeps walleye rows out of the lab-tools lane). Carried there: declare [part_builds.walleye-reboot] (sha 8f141f1b2973fd8fa1eaa433f55c26ca60538395c12407cb39c24c721ecf17f8, research part-real-crate-walleye-reboot-builds) and walleye-nfc-up, retire build-reboot-bin.sh and build-nfc-up-bin.sh; the rev holds the crate and its Cargo.lock.

Opened
: 2026-11-27

Needs
: build

Device
: google-walleye

About
: image-recipe-ensure-z21


<a id="part-gen-init-cpio-pin"></a>
### Pin gen_init_cpio apart from a kernel tree, as a part or a recipe, so the ramdisk can become a recipe

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: Form decided: no pin; the roof's writer replaces gen_init_cpio, which stays the test oracle. Next: walleye-ramdisk-by-roof-writer.

Opened
: 2026-11-27

Needs
: build

Device
: google-walleye

About
: image-recipe-ensure-z21


<a id="walleye-ramdisk-by-roof-writer"></a>
### walleye's build-initramfs.sh packs with lpoco bringup initramfs build instead of gen_init_cpio, then the ramdisk becomes a recipe

Project
: linux-phone-oco/lab-tools

Status
: dropped

Note
: Moved to google-walleye-lab's base: walleye's own work (its build-initramfs.sh packs with lpoco bringup initramfs build instead of gen_init_cpio; the image sha changes once, gzip bytes differ; then the ramdisk becomes a recipe). The builder brief now sends such follow-ups to the lane's coordinator.

Opened
: 2026-11-27

Needs
: build

Device
: google-walleye

About
: image-recipe-ensure-z21


<a id="image-factory-any-distro-any-phone"></a>
### Research: os-factory (osfact) - how lab-tools builds a device's rolling image with a factory that depends on neither the distro nor the device (any device, phones first), and where it lives

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: Answered 2026-11-27 by research-osfact: decision 2026-11-27-osfact-own-rust-in-lab-tools, research osfact-image-builders-landscape, osfact-what-we-have, osfact-how-it-stands; backlog osfact-device-declaration .. osfact-extract-to-own-repo; the failing test lab-tools osfact/tests/walleye_two_distros.rs and the boundary test osfact/tests/boundary.rs (lab-tools#473).

Opened
: 2026-11-27

Needs
: research

Device
: google-walleye

Proof
: a failing lab-tools test: the same google-walleye device declaration packs an installable walleye image for Alpine and for one other distro, each with its install command; and the boundary: osfact builds and its tests run with no lpoco crate in its dependency tree. Plus a decision with what was rejected (home included) and backlog rows

Rank
: 1

About
: agnostic-layer


<a id="osfact-device-declaration"></a>
### osfact: the device-neutral tables ([layer], [boot], new [install]) typed in osfact, lpoco-manifest taking them from it

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: Done in lab-tools #635, released as osfact 0.19.0 (#636): [layer] and [boot] typed in osfact (one Boot, with the lab's keys), lpoco-manifest re-exports them, [[install.step]] typed (osfact::declaration::InstallStep, refused by osfact check when neither/both write+to and activate), check reads [layer] and [boot] too. Proof: osfact/tests/boundary.rs, device_tables.rs, manifest schema test, and the three labs' device.toml (device-template, google-walleye-lab, surya-lab at origin/main) read by lpoco-lab manifest check. Left: google-walleye-lab's device.toml still lacks [[install.step]] (the walleye lane's).

Opened
: 2026-11-27

Blocked by
: osfact-walleye-alpine-skeleton

Needs
: build

Device
: google-walleye

Proof
: osfact/tests/boundary.rs passes with the types in osfact; lpoco-manifest's schema test and every device.toml of the labs still read

Rank
: 12

About
: image-factory-any-distro-any-phone


<a id="osfact-distro-profile"></a>
### osfact: the distro profile, data not code - alpine and debian profiles

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: Found already built on main (lab-tools 93ce501): distro.rs, distro.schema.json, distributions/alpine, fixtures distros/alpine.toml and debian.toml. Proof read back: tests/no_names_in_source.rs (no distro or device name in osfact/src) and tests/rootfs_apk.rs a_profile_whose_format_osfact_does_not_know_is_refused_naming_it both pass (cargo test -p osfact, 2026-12-01).

Opened
: 2026-11-27

Blocked by
: osfact-device-declaration

Needs
: build

Device
: google-walleye

Proof
: a test reads the two fixture profiles and refuses an unknown format; a test finds no distro name in osfact/src

Rank
: 13

About
: image-factory-any-distro-any-phone


<a id="osfact-root-apk"></a>
### osfact: the apk root tree, rootless - walleye-rootfs generalised

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: Done without a change: the Alpine half was built by #478 (rootfs now: apk --root --initdb rootless, ext4 by mke2fs -d, built twice, equal), #579 (package scripts run under qemu-user in a user namespace), #481 (pack now joins it) and #590/#601/#619 (parts and a repository of ours composed into the one apk transaction). Checked 2026-12-02 on lab-tools dd0aa8a9: rootfs_apk (ID=alpine, P:alpine-base, built twice equal) and pack_walleye (aarch64 busybox, boot.img, install.toml) both pass with --ignored. The proof as worded named a layer package google-walleye-config, which the parts model replaced (no such package in osfact); the Debian half keeps it in tests/walleye_two_distros.rs (osfact-root-deb). Next, a walleye-lab change: walleye-rootfs calls osfact pack with walleye's declaration and an Alpine distribution - the walleye coordinator records it.

Opened
: 2026-11-27

Blocked by
: osfact-distro-profile

Needs
: build

Device
: google-walleye

Proof
: the Alpine half of osfact/tests/walleye_two_distros.rs up to rootfs.img: ID=alpine, P:google-walleye-config in the apk database; the same sha256 built twice

Rank
: 15

About
: image-factory-any-distro-any-phone


<a id="osfact-root-deb"></a>
### osfact: the deb root tree, rootless, by mmdebstrap --mode=unshare

Project
: linux-phone-oco/lab-tools

Status
: in-progress

Note
: Purpose: osfact builds Debian roots rootless and the same twice, for every phone; osfact-walleye-two-distros waits on it. | Native and foreign (aarch64 on x86_64) real builds proven on CI (lab-tools #705, #707, job osfact-deb): the emulator is Debian's qemu-user .deb, pinned (1:10.0.13+ds-0+deb13u1), unpacked by ar x + data.tar.xz, now only usr/bin/qemu-aarch64 (lab-tools #709, Fetch.only; one file of a tar.gz is refused); mmdebstrap runs with --skip=check/qemu for a foreign root; two arm64 builds the same bytes. Earlier: openssh-server's postinst makes random ssh host keys (distro made_at_first_boot removes them; the lab's first boot must prove sshd-keygen.service makes them); debugfs cat does not follow /etc/os-release's link. Left: (1) walleye's pack with distributions/debian (the item's proof, walleye_two_distros.rs Debian half): needs walleye's device layer and kernel as .deb parts (google-walleye-config), a walleye-lane item; (3) pin durability: deb.debian.org's pool keeps the current revision only, so the first qemu security update makes the pin a 404 - take snapshot.debian.org URLs or accept the churn; (4) keyring by package, our own deb repository, the firmware unit check on the booted Debian root.

Opened
: 2026-11-27

Waits
: closing only: walleye's pack with distributions/debian needs walleye's device layer and kernel as .deb parts (the walleye lane); osfact's own pieces moved to osfact-deb-pins-keyring-repository

Waits kind
: none

Blocked by
: osfact-distro-profile

Needs
: build

Device
: google-walleye

Proof
: osfact pack of walleye's declaration with distributions/debian builds a root whose /etc/os-release says ID=debian, whose dpkg status lists each composed part's packages under the distribution's [names.packages], and whose usr/share/osfact/composition names its parts; the same sha256 built twice

Rank
: 13

About
: image-factory-any-distro-any-phone


<a id="osfact-boot-and-pack"></a>
### osfact: boot artifact by boot format and the layer's per-format packing moved in from lpoco-bringup and lpoco-layer

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: Closed 2026-12-02 with no code change: on lab-tools main dd0aa8a9, bringup/tests/pack_v0.rs (3 passed), all lpoco-layer tests (pack 36, pack_run 6, export 5, reproducible 6, bootimg 15, firmware_service 6; container tests ignored by design) and osfact/tests/boundary.rs (1 passed) pass. Boot half: lab-tools #639; layer half: osfact-layer-packing-seam.

Opened
: 2026-11-27

Blocked by
: osfact-layer-packing-seam

Needs
: build

Device
: google-walleye

Proof
: bringup/tests/pack_v0.rs and layer/tests pass against osfact's code; osfact/tests/boundary.rs passes

Rank
: 14

About
: image-factory-any-distro-any-phone


<a id="osfact-walleye-two-distros"></a>
### osfact pack now and install.toml: one walleye declaration, an installable Alpine and Debian image each with its install command

Project
: linux-phone-oco/lab-tools

Status
: open

Note
: Purpose: walleye gets an installable Alpine and Debian image from one declaration, each with its install command; osfact-ensure-fixed-output builds on it. | Decision steps 1-3. The command osfact pack now (file system by mke2fs -d under fakeroot, built twice; boot.img; install.toml with each output's sha256; the line install: osfact install now OUT ...) and osfact install now (the plan's steps by transport; android-dd and fastboot first). Then remove the #[ignore] of the two tests if the CI runner can carry their tools, else keep them run by the lab host. Release osfact-v0.1.0 (release = false off).

Opened
: 2026-11-27

Blocked by
: osfact-root-apk,osfact-root-deb,osfact-boot-and-pack

Needs
: build

Device
: google-walleye

Proof
: lab-tools osfact/tests/walleye_two_distros.rs: both tests pass with --ignored on the lab host

Rank
: 14

About
: image-factory-any-distro-any-phone


<a id="osfact-ensure-fixed-output"></a>
### lpoco bringup ensure names an osfact image by sha256: an osfact build as a Nix fixed-output derivation

Project
: linux-phone-oco/lab-tools

Status
: open

Note
: Purpose: the labs' rootfs images come from osfact by recipe and are named by their sha256, so an image is what its name says on any machine. | Decision step 4: images stay named by what they are (2026-11-23-image-recipes-on-nix-fixed-output-paths). An [images.NAME] recipe kind osfact = { profile, parts } that ensure builds in the sandbox; the labs' rootfs images ([images.alpine-rootfs-vN]) then come from it.

Opened
: 2026-11-27

Blocked by
: osfact-walleye-two-distros

Needs
: build

Device
: google-walleye

Proof
: a bringup/tests/ensure test: an osfact recipe's image is refused by Nix when its sha256 differs, taken from the cache when it is there

Rank
: 18

About
: image-factory-any-distro-any-phone


<a id="osfact-extract-to-own-repo"></a>
### osfact leaves lab-tools for grenudi/os-factory, history kept

Project
: linux-phone-oco/lab-tools

Status
: open

Note
: Purpose: osfact stands as its own project once a user outside linux-phone-oco or a non-phone device uses it, with lab-tools depending on it by tag. | Decision step 5; condition written in lab-tools osfact/docs/README.md. Waits on the condition, not on work: a user outside linux-phone-oco builds an image with it, or it serves a device that is not a phone, or the author says so. Then git filter-repo --path osfact/, its own CI and release, lab-tools depends on it by tag.

Opened
: 2026-11-27

Waits
: a second user outside linux-phone-oco, a device that is not a phone, or the author's word

Waits kind
: direction

Proof
: lab-tools builds against osfact by tag from grenudi/os-factory; osfact's tests pass there

Rank
: 40

About
: image-factory-any-distro-any-phone


<a id="attended-pin-manifest-0-53"></a>
### lpoco-attended's manifest pin moves to 0.53.0 with its fixtures, so rhizoid's bump passes (lab-tools #472)

Project
: linux-phone-oco/lab-tools

Status
: dropped

Note
: rhizoid's bump lab-tools #472 (rhizoid/bump/lpoco-manifest-0.53.0, opened 2026-11-27) fails build, test, lint: attended's scaffold test check_dry_runs_every_procedure_and_names_the_one_that_fails, 15 passed 1 failed. As with 0.51.0, the builder moves attended's manifest pin itself in the same change as its fixtures and code, then closes #472 as carried. Dropped 2026-11-28: carried by rhizoid's own bumps - lab-tools #479 (0.54.0), #486 (0.55.0), #490 (0.56.0), each green; #472 closed. Nothing left to do by hand.

Opened
: 2026-11-27

Needs
: build

Device
: google-walleye

Proof
: lab-tools CI green with lpoco-attended pinned to lpoco-manifest-v0.53.0, scaffold tests included; #472 closed as carried

Rank
: 11

About
: attended-pin-is-one-pin


<a id="osfact-walleye-alpine-skeleton"></a>
### osfact's walking skeleton: walleye's rolling image for Alpine, built by osfact from what is proven, installable by one command that boots it from RAM

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: Slice 1 landed (lab-tools #475): osfact install now --dry-run reads install.toml into enums, lists fastboot -s $SERIAL boot IMG then the way back, refuses a flash or a plan with no boot step; tests/no_names_in_source.rs fails on any distro or device name in src/ (Top Coordinator's seam request); boundary green. Still to do, in order: osfact-boot-adapter, osfact-root-tree-apk, osfact-pack-alpine-walleye; then the pack command prints sha256 and writes install.toml, and walleye queues the keeper run. apk.static, mmdebstrap not installed on the lab host (not known yet where walleye-rootfs gets apk). Done 2026-11-28: proven on the phone - walleye's run 4 (google-walleye-lab #1392, osfact 0.3.0, walleye's real parts) booted from RAM by its one command, pushed, checked and entered the root (/sbin/init), touch present, and the way back returned Android slot b with nothing flashed (walleye decision 2026-11-28-walleye-osfact-skeleton-proven-parts-grow-it). Runs 1-3 found and fixed: the receiver under busybox job control (#501), device-side output and check_wait (#506), busybox's applet links (#511). Every later osfact row grows this one image.

Opened
: 2026-11-28

Needs
: build

Device
: google-walleye

Proof
: lab-tools: osfact builds walleye's Alpine image from the proven inputs on the lab, prints its sha256 and install.toml; the install command's dry run lists fastboot boot of that image and the way back, and refuses a flash; boundary.rs still passes. On the phone (walleye's keeper, an unattended RAM boot under the standing go, walleye-osfact-image-installs; the author's look follows as walleye-osfact-image-witnessed): the image boots from RAM, the health checks of the proven parts pass, and the way back returns to Android. And every file it reads (its declaration, the alpine profile, the parts, install.toml) is deserialized into typed osfact structs that refuse unknown fields (session log 2026-11-28-author-osfact-data-intelligible); a misspelled field fails naming the file and field.

Rank
: 1

About
: agnostic-layer


<a id="osfact-typed-data-and-check"></a>
### osfact's data is intelligible: typed structs, a JSON Schema generated from them and pinned in each file, and osfact check for relations

Project
: linux-phone-oco/lab-tools

Status
: in-progress

Note
: Purpose: a mistake in a device or part file is refused by osfact check against its schema before a pack, not found in a failed build or on the phone. | Slice 1 landed (lab-tools #527); slice 2 landed (#533): check --device refuses what pack refuses (device.arch, boot.back_wait, boot.partition_size with avb_footer, a missing or malformed [boot]) through one function, relations::packable, that pack calls too. Left: (1) walleye's device.toml pins the schema in its #:schema line (its lane's change) and an unknown [device]/[install] key marked an error in lpoco-manifest's schema built from osfact's types without its reader refusing them; (2) a file kind for the parts; (3) osfact check before every pack build and in CI; (4) argenv cannot say required per subcommand, so pack and rootfs refuse a missing --device/--distro/--parts in main.rs: ask argenv for it. Seen: attended's test a_call_that_outlasts_the_limit_is_cut_and_fails_its_step_naming_the_limit (2 s call limit) failed once in CI under load, passed on re-run: a timing test to widen.

Opened
: 2026-11-28

Blocked by
: alpine-test-root-runs-its-services

Needs
: build

Device
: google-walleye

Proof
: lab-tools test: a misspelled field in each kind of file fails deserialization naming file and field; a dangling reference (a part, a kernel list or a package that does not exist; a sha256 that does not match) fails osfact check naming file and field; the generated schema of each file kind is byte-equal to the published one (a check in CI), and walleye's files pin it in their #:schema line

Rank
: 10

About
: agnostic-layer


<a id="osfact-boot-adapter"></a>
### osfact: the device adapter for the boot format - android-bootimg (header v0, appended dtb, AVB footer) moved from lpoco-bringup into osfact behind a boot-format interface, read from the declaration's [boot]

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: landed in lab-tools #476: osfact::boot (BootFormat, format(), Boot from a declaration's [boot]), android_bootimg, avb, fdt moved from lpoco-bringup; bringup/image.rs adapts the manifest's Boot. Proof: osfact/tests/boot_format.rs; workspace 1036 tests green. Follow-ups (not done): bringup calls the free functions, not the trait; manifest::Boot and osfact::boot::Boot declare the same [boot] fields twice (one should embed the other); manifest now pulls osfact's deps for os_word.

Opened
: 2026-11-28

Needs
: build

Device
: google-walleye

Rank
: 2

About
: agnostic-layer


<a id="osfact-root-tree-apk"></a>
### osfact: the package-format interface and its apk adapter - a rootless root tree from a distro profile (apk --root --initdb --usermode), mke2fs -d under fakeroot, built twice and compared

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: Landed lab-tools #478 (8ba573f): osfact rootfs now, a rootless apk root tree and ext4 image, built twice and compared. Proof osfact/tests/rootfs_apk.rs: dry run, refused format, ignored real build (ext4, ID=alpine, equal twice, sha256 = the file's) - passed 2026-11-28. Pins are the v3.24 files on x86_64.

Opened
: 2026-11-28

Needs
: build

Device
: google-walleye

Rank
: 3

About
: agnostic-layer


<a id="osfact-pack-alpine-walleye"></a>
### osfact pack now: the three stages joined for walleye's Alpine image, printing its sha256 and writing install.toml for install now

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: Landed lab-tools #481 (de4e928): osfact pack now. Proof tests/pack_walleye.rs the_walleye_declaration_packs_an_installable_alpine_image passed on a real run (aarch64 busybox, boot.img 32 MiB with AVBf, install.toml sha256s). Open for the skeleton: how the root image reaches the phone from a fastboot boot (initramfs of the tree, or a flash step) - osfact-walleye-alpine-skeleton and walleye's keeper; walleye's device.toml needs [device] arch = aarch64.

Opened
: 2026-11-28

Blocked by
: osfact-boot-adapter,osfact-root-tree-apk

Needs
: build

Device
: google-walleye

Proof
: the_walleye_declaration_packs_an_installable_alpine_image The packed image's root tree is aarch64: its /bin/busybox (or /sbin/apk) reads as an AArch64 ELF, checked in the test.

Rank
: 4

About
: agnostic-layer


<a id="attended-ask-author-direct"></a>
### lpoco-attended's ask_author reaches the author directly: a push to his phone, and his reply written to the run's answer file

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: Done 2026-12-23. Built and landed (lab-tools #523), proved against a stand-in server; delivery to the author's phone is shown by his daily use of the notify file (mode 600, since 2026-11-28). The reply path is proved against a real ntfy server (2.26.0, served on the lab machine, its own topics, never his): research attended-reply-path-on-a-real-ntfy-server - one publish with its button parsed as POST 'ID ok' to the reply topic, a reply for another id ignored, the prompt's own reply the answer, by: ntfy, exit 0. Run by the builder with the tests' stand-in phone, not by a keeper: no phone is part of it. Not measured: a tap of the button in the phone's app (the first real ask of a keeper's run shows it). Follow-ups not filed: clear the phone's notice when a prompt ends; the button needs an open reply topic.

Opened
: 2026-11-28

Needs
: build

Device
: google-walleye

Proof
: lab-tools test with a stand-in ntfy server: a filed prompt is published once with its step, to-do, to-check and limit; a reply for that prompt id becomes the answer and the run goes on, naming ntfy as who answered; a reply for another id is ignored; with no notify file the run starts, says so, and waits on the answer file as today. Then live: the author's phone shows the prompt and his reply reaches the run (walleye's keeper, witnessed).

Rank
: 9

About
: attended-step-groups


<a id="osfact-pins-per-arch"></a>
### osfact: a profile pin names its machine kind (apk-tools-static differs per host arch), and a pinned revision the mirror dropped fails with its URL

Project
: linux-phone-oco/lab-tools

Status
: open

Note
: From the review of #478: pins are one sha256 per name and version, valid only on the host they were taken on (x86_64); a mirror keeps only the current revision, so a -r1 move 404s. Add arch to [[pin]] and Profile::pinned(name, host_arch); today an aarch64 host fails closed on the sha256.

Opened
: 2026-11-28

Needs
: build

Device
: google-walleye

Rank
: 18

About
: agnostic-layer


<a id="osfact-root-to-ram"></a>
### osfact install: after the fastboot boot, the root image is pushed compressed into RAM over the device's transport and entered - nothing flashed

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: Landed lab-tools #482 (d7e57a7): osfact install now boots, pushes compressed with the sha256 checked on the device, enters by chroot, takes the way back on a failure; host tests on a stand-in and loopback sockets pass. Not yet run on a phone: walleye's keeper, witnessed, with a plan from osfact-pack-writes-the-ram-root-plan.

Opened
: 2026-11-28

Needs
: build

Device
: google-walleye

Proof
: lab-tools test on a stand-in device connection: osfact install now runs boot, push (compressed, sha256 checked on the far side), enter, in that order from install.toml; a sha256 mismatch or a lost connection runs the way back and fails naming the step; the dry run lists every step and refuses a flash. Then the skeleton's phone run: walleye's keeper, an unattended RAM boot under the standing go (walleye-osfact-image-installs), then the author's look (walleye-osfact-image-witnessed).

Rank
: 4

About
: agnostic-layer


<a id="manifest-device-arch"></a>
### lpoco-manifest reads what osfact reads from a device.toml: [device] arch and the [install] tables (connection, root, way_back), in its schema

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: Done 2026-11-28: lab-tools #484, released lpoco-lab-v0.54.2 / lpoco-manifest-v0.55.0 (#485). Proof: manifest/tests/install_tables.rs. Follow-ups: [device] serial_env is not in the manifest yet; osfact-device-declaration replaces the opaque step.

Opened
: 2026-11-28

Needs
: build

Device
: google-walleye

Proof
: lab-tools test: a device.toml with [device] arch = "aarch64" and [install.connection], [install.root], [install.way_back] as osfact's fixture has them passes lpoco-lab manifest check, and the generated schema names them; arch = "arm65" or a misspelled install key fails naming the field; boundary.rs still passes; the release's lpoco-lab reads google-walleye-lab's branch coordinator/device-arch once walleye adds the install tables

Rank
: 6

About
: agnostic-layer


<a id="osfact-pack-writes-the-ram-root-plan"></a>
### osfact pack: the install.toml it writes carries the connection, the push and the enter steps from the device's declaration

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: Landed lab-tools #483 (a55be76), read back from main. Proof: tests/pack_walleye.rs, the plan equals walleye-root-in-ram.toml value for value; the ignored real build passed (root.tar.gz untars, plan boot/push/enter). Not released yet (osfact is unreleased). In walleye's lane: its modem-boot procedure takes osfact's push instead of its own, and its device.toml gains the three tables (walleye coordinator records it).

Opened
: 2026-11-28

Needs
: build

Device
: google-walleye

Proof
: lab-tools test: pack of the walleye fixture writes an install.toml that install::read accepts with boot, push, enter in order, the root image's sha256 that of the compressed file

Rank
: 5

About
: agnostic-layer


<a id="osfact-install-way-back-confirmed-and-quoted"></a>
### osfact install: the way back is confirmed to have worked, and plan values are quoted in every shell line

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: Landed in lab-tools #492 (a602016), read back from main: tests on the stand-in prove the bound, the retry and kill, and every quoted line; programmer review applied. Not yet seen on a phone (keeper, witnessed).

Opened
: 2026-11-28

Needs
: build

Device
: google-walleye

Proof
: lab-tools tests on the stand-in: a way back whose back_on never answers fails after the bound naming it, and one that answers passes; a plan value with a space, a quote, a semicolon or $(...) reaches the device as one literal argument and runs nothing

Rank
: 8

About
: agnostic-layer


<a id="manifest-device-serial-env"></a>
### lpoco-manifest reads [device] serial_env from osfact's type, so walleye's device.toml can name the variable that holds its serial

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: Landed in lab-tools #487 (read back from main 68e40ab): osfact::declaration::Identity holds [device] codename, arch, serial_env; pack and lpoco-manifest share it; proof tests in manifest/tests/install_tables.rs and osfact/tests/pack_walleye.rs pass. Left: the manifest release PR, then walleye's device.toml may carry serial_env.

Opened
: 2026-11-28

Needs
: build

Device
: google-walleye

Proof
: lab-tools test: a device.toml with [device] serial_env = "WALLEYE_SERIAL" passes lpoco-lab manifest check and the schema names it; a test lists every key osfact pack reads from a declaration and checks lpoco-manifest accepts each one

Rank
: 7

About
: agnostic-layer


<a id="osfact-way-back-fastboot-and-walleye-back-on"></a>
### osfact: a fastboot way back is confirmed too, and walleye's device.toml declares back_on

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: Done in lab-tools #711: a boot-only declaration may carry [install.way_back] with only back_on; pack writes it and the fastboot way back is confirmed (tests in osfact/tests/pack_walleye.rs; command/root_command there refused). Walleye's half was already done.

Opened
: 2026-11-28

Needs
: build

Device
: google-walleye

Proof
: lab-tools test: a boot-only plan without back_on is refused at read, or its fastboot way back is confirmed; pack of walleye's declaration with back_on passes

Rank
: 10

About
: agnostic-layer


<a id="osfact-first-release"></a>
### osfact's first release, osfact-v0.1.0: release-plz releases it with a prebuilt binary asset and sha256, so walleye's keeper installs a pinned osfact

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: Done 2026-11-28: lab-tools #496 landed; osfact-v0.1.0 released with osfact-x86_64 and osfact-x86_64.sha256 (hash matches; pack on walleye's device.toml at main and osfact install now --dry-run list boot, push, enter, way back). Next: orchestration adds the rhizoid osfact edge; walleye's coordinator adds the install script.

Opened
: 2026-11-28

Needs
: build

Device
: google-walleye

Proof
: the osfact-v0.1.0 release exists on GitHub with osfact-x86_64 and its sha256, the binary's sha256 matches, and that binary's osfact install now --dry-run on walleye's device.toml at main lists boot, push, enter and the way back

Rank
: 1

About
: agnostic-layer


<a id="osfact-pack-trusts-the-profile-keys"></a>
### osfact pack builds for real on a clean host: the distro profile's signing keys come with it, not from the host's /etc/apk/keys

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: Done 2026-11-28 (lab-tools #498, released osfact-v0.1.1 via #499). Cause was not missing keys: the profile's pinned alpine-keys already supplies them, never the host's. A relative --out made apk's --keys-dir relative, and apk reads it after entering the root, so every index was UNTRUSTED. rootfs and pack now make --out absolute at the edge. Proof: a dry-run test with a relative --out (seen failing first), and a real rootfs build from a clean host (no /etc/apk) with a relative --out: built twice equal. A wrong key sha256 is refused by the existing pin check naming file and both sums. Walleye: use osfact-v0.1.1, or pass an absolute --out.

Opened
: 2026-11-28

Needs
: build

Device
: google-walleye

Proof
: lab-tools test that runs the release binary's pack now on walleye's fixture declaration and alpine.toml in a clean environment with no /etc/apk/keys and an empty HOME (e.g. a fresh container or an unshared mount), producing the image and install.toml; a profile key with a wrong sha256 fails naming it

Rank
: 1

About
: agnostic-layer


<a id="osfact-receiver-job-control"></a>
### osfact install's push receiver starts as its own line with </dev/null, so busybox telnet job control does not stop it; the stand-in shell gets a tty

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: Landed by lab-tools #501 (fix(osfact): the push receiver starts with its input closed); released as osfact-v0.1.2 (release #505, tag e5e80f8 holds the fix; assets osfact-x86_64 + .sha256). Proof: pty job-control tests in osfact/tests/install_live.rs, old line seen stopped first. Open for the keeper's phone run only: whether busybox nc -l keeps receiving at stdin EOF.

Opened
: 2026-11-28

Blocked by
: release-family-version-group-skipped-members

Needs
: build

Device
: google-walleye

Proof
: lab-tools test: a stand-in shell on a pty with job control (busybox sh -i or an equivalent) receives the push and the sha256 matches; the same test with the old receiver line fails (seen failing first); osfact released

Rank
: 2

About
: agnostic-layer


<a id="release-family-version-group-skipped-members"></a>
### main's CI is red after release #499: lpoco, lpoco-health, lpoco-tone and lpoco-ffs-acm stayed 0.54.5 while the rest went to 0.54.6

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: Fixed by lab-tools #503 (decision 2026-11-28-every-family-member-includes-osfact); proof: release_family test a_release_moves_lpoco_manifest_only_when_manifest_changed, main cargo test green; #501 can land.

Opened
: 2026-11-28

Needs
: build

Device
: google-walleye

Proof
: lab-tools test: a release PR that changes one family member bumps every member of the version_group (release_family.rs); main's cargo test --workspace green

Rank
: 1

About
: agnostic-layer


<a id="osfact-enter-observable"></a>
### osfact install's device-side steps keep their output in the run's files, enter says what it runs, and the enter check's wait is a declared key

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: Landed in lab-tools #506, released as osfact 0.2.0 and lpoco-manifest 0.56.5 (tags osfact-v0.2.0, lpoco-manifest-v0.56.5). Proof: osfact/tests/install_live.rs (log, never-holding check, check_wait, dry run, slow root) and manifest/tests/install_tables.rs passed. Next: lpoco-attended's manifest pin moves to 0.56.5 by the pin mover (bump PR not yet open when this was written; #507 is for 0.56.4, older); walleye's next phone run reads install.log beside install.toml.

Opened
: 2026-11-28

Needs
: build

Device
: google-walleye

Proof
: lab-tools test on the stand-in pty shell: enter writes every sent line and answer to the run's log; a check that never passes fails naming the step, the wait and the log file; check_wait = 120 in a declaration reaches the plan and the wait; the dry run prints enter's device commands; lpoco-lab manifest check accepts check_wait

Rank
: 1

About
: agnostic-layer


<a id="osfact-root-applies-package-scripts"></a>
### osfact's cross-arch root build does what the packages' install scripts would: busybox's applet links first, so the root has /sbin/init

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: Done: lab-tools #511, released as osfact-v0.3.0 (#512). The profile's [[link_list]] names a list a package ships and its target (busybox-paths -> /bin/busybox, what busybox's post-install runs as busybox --install -s); required_paths = [sbin/init] fails the build naming the path. Proof: tests/root_links.rs (304 applets linked, existing paths kept, absolute/dotdot/escaping-link refused, missing /sbin/init refused) and the ignored real build (/sbin/init is a symlink to /bin/busybox in the ext4 image). Survey of the other scripts: alpine-baselayout (shadow group and owners already come from the apk database), openrc post-install (no-op on a fresh root), openssh post-upgrade (not run on install) need nothing; busybox's klogd user is not needed to boot. Runlevels are empty: which services start at first boot is the profile's choice, not done here. Walleye's lane: google-walleye-lab's own profile needs the same [[link_list]] and required_paths.

Opened
: 2026-11-28

Needs
: build

Device
: google-walleye

Proof
: lab-tools test: pack's root for the alpine profile has /sbin/init as busybox's link and every applet the package lists; a root without /sbin/init fails pack naming it; the ignored real build passes on this host; released

Rank
: 1

About
: agnostic-layer


<a id="osfact-enter-binds"></a>
### osfact install's enter binds the kernel's filesystems into the root (proc, sys, dev; declared in [install.root]), so services such as ModemManager, dbus and udev can run in it

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: Landed in lab-tools #515, released in #514 (osfact 0.4.0): [install.root] binds = proc, sys, dev, dev-pts, run mounted after unpack and before the chroot, in order; a failing mount stops the step naming it; the dry run lists them; manifest schema regenerated. Proof: osfact/tests/install_binds.rs. Walleye's lane adds binds to its device.toml; packages and firmware are its data.

Opened
: 2026-11-28

Needs
: build

Device
: google-walleye

Proof
: lab-tools test on the stand-in pty shell: a declaration with binds = proc, sys, dev sends each mount before the chroot in that order, quoted, logged in install.log, and a failing mount stops the step naming it; the dry run lists them; lpoco-lab manifest check accepts the key; released

Rank
: 1

About
: agnostic-layer


<a id="osfact-tables-one-reader"></a>
### lpoco-manifest's reader keeps osfact's tables unread (osfact alone checks them), so a new osfact key needs no manifest, attended or lab release

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: Landed lab-tools #518, released #519: lpoco-manifest 0.56.8, osfact 0.4.1, lpoco-lab 0.54.12. Proof: manifest/tests/install_tables.rs (a later osfact key read; schema still names osfact keys), osfact/tests/declaration_check.rs, devlab/tests/manifest_check.rs (misspelled osfact key refused through osfact), boundary.rs passes. Left to orchestration: rhizoid bump moves attended's lpoco-manifest pin (now v0.56.7) to v0.56.8.

Opened
: 2026-11-28

Needs
: build

Device
: google-walleye

Proof
: lab-tools tests: (1) lpoco-manifest's reader reads a device.toml whose [install.root] has a key osfact adds after this release (a fixture key) without error; (2) lpoco-lab manifest check on the same file with that key misspelled fails naming it, through osfact; (3) the generated schema still names osfact's install keys; (4) boundary.rs passes (osfact depends on no lpoco crate)

Rank
: 1

About
: agnostic-layer


<a id="osfact-cmdline-by-part"></a>
### osfact composes the kernel command line from declared pieces, each owned by a part, into the one image, and logs each piece's owner in install.toml

Project
: linux-phone-oco/lab-tools

Status
: dropped

Note
: Asked by walleye 2026-11-28 (google-walleye-lab #1405: the osfact display image packs, boot.img a0e69654, but takes device.toml's one cmdline; the lit display image needed iommu.passthrough=1 - walleye decision 2026-11-19-walleye-display-iommu-reading - while the modem's IPA path runs without it). The goal is one rolling image with every proven part (the author's goal; decision 2026-11-27-osfact-own-rust-in-lab-tools), so not one image per part: [boot] keeps the base cmdline and each part may declare its own pieces (e.g. a display part: iommu.passthrough=1); pack composes base + every included part's pieces into the one image, refuses two pieces that set the same key to different values naming both owners, and writes each piece with its owner into install.toml and the log. Pieces are osfact's keys, read by osfact alone (decision 2026-11-28-osfact-s-tables-in-device-toml-are-read-and). Whether the modem works with iommu.passthrough=1 is a phone question for walleye's keeper, not this item's. Dropped 2026-11-28 before it landed: its one case is gone - the author ruled out iommu.passthrough (walleye decision 2026-11-28-walleye-iommu-stays-on-per-device-fix: the SMMU stays on, the display gets msm8998's upstream per-device answer in the dts or driver, not the cmdline). No part needs a cmdline piece now; build it when one does. The stopped builder's unfinished edits are kept, unpushed, as a WIP commit on branch builder/osfact-cmdline-by-part in the lab's worktree ~/.local/share/agent-worktrees/lab-tools/builder/osfact-cmdline-by-part.

Opened
: 2026-11-28

Needs
: build

Device
: google-walleye

Proof
: lab-tools tests: a declaration with base cmdline and a part piece packs one boot.img whose header cmdline is base + piece, install.toml lists each piece with its owner; two parts setting one key differently fail pack naming both; a piece over the header's cmdline budget fails naming it; released

Rank
: 1

About
: agnostic-layer


<a id="attended-notify-token-optional"></a>
### lpoco-attended's notify file takes no token line: token is optional, as its CLI says and ntfy.sh's public topics need

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: Landed lab-tools #525, released lpoco-attended 0.46.16 (#526): token optional (absent or empty = no Authorization header); proved by two stand-in tests. With it, every test spawn goes through tests/common::quiet (notify file pinned to nowhere) and a sentinel-HOME test proves a quiet run never reaches ~/.config/lpoco-attended/notify. Next: orchestration bumps walleye to 0.46.16, then the author's file may go back.

Opened
: 2026-11-28

Needs
: build

Device
: google-walleye

Proof
: lab-tools test: a notify file with server, topic and reply_topic and no token line is read, and a prompt publishes to the stand-in server with no Authorization header; an empty token: line behaves the same; a file readable by others is still refused; released

Rank
: 1

About
: attended-step-groups


<a id="land-reruns-a-completed-stuck-run"></a>
### land re-runs a stuck check whose run is already completed, without the cancel GitHub refuses

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: Landed: grenudi/lab-machine#161. bin/land rerun_stuck re-runs a completed run directly, cancels first only when not completed; tests/land-stuck.sh cases 8-9 (seen failing, then passing). Live once lab.toml's pin moves and lpoco-host prepare has run; the first live stall confirms GitHub accepts the direct re-run.

Opened
: 2026-11-28

Needs
: build

Device
: google-walleye

Proof
: grenudi/lab-machine tests/land-stuck.sh gains a case: a run completed success with one check still IN_PROGRESS is re-run directly (no gh run cancel) and land merges; a run not completed is still cancelled then re-run; a second stall still refuses

Rank
: 1

About
: land-reruns-a-stuck-check


<a id="bump-prs-land-in-the-release-chain"></a>
### A lab-tools release's bump PRs in the labs land by themselves on green checks, the newer bump closing the older

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: Built, lab-tools #531 (lpoco host releases: a user timer lands the waiting release PR with land --release; proof host/tests/releases.rs, seen failing first). Found: the labs' bump PRs already land without a session (rhizoid-bump.timer hourly, bump now --land, newer closing older; walleye bumps merged 4-5 min after opening); the turn that remained was the lab-tools release PR (release-plz's PR gets no checks, land --release needed; #530 waited 2 h). Left: lab-machine's lab.toml declares [releases] repos=[~/Projects/linux-phone-oco/lab-tools] every=5min, then lpoco host prepare now, once lpoco carries #531's release (lab-machine's owner); rhizoid-bump runs hourly, so a bump can wait up to 1 h after a release: make its timer faster (rhizoid/lab-machine). Done when a day shows zero session turns on release and bump PRs. Done 2026-11-28 by orchestration: lab-tools #531 released in #532 (lpoco-host 0.55.0); lab-machine's lab.toml pins lpoco 0.55.0 and declares [releases] repos = [~/Projects/linux-phone-oco/lab-tools], every = 5min; lpoco host prepare now enabled lpoco-host-releases.timer, whose first run said 'lab-tools: no release PR'. Left: the labs' bump PRs still open only on rhizoid-bump's hourly timer after a release - not shortened here.

Opened
: 2026-11-28

Needs
: build

Device
: google-walleye

Proof
: lab-tools test of the release chain (or its workflow's dry run): a release opens the labs' bump PRs and each is landed after its checks pass with no session; an older open bump is closed when a newer one opens; measured after: zero session turns on bump PRs over a day

Rank
: 2

About
: agent-folder


<a id="flow-hand-off-on-the-report"></a>
### The coordinators' briefs: start the next step in the turn a report is read back; archive after; wait on a turn's end with notify_when_idle, never on the waker

Project
: linux-phone-oco/docs

Status
: done

Note
: Decision 2026-11-28-a-hand-off-starts-on-the-report. Orchestration's (it owns the briefs in ideal-agent-linux-phone-oco/): the walleye coordinator's and orchestration's own lane steps, and the launchers' end (report as the last act, then end the turn at once). The method itself goes to ideal-agent (orchestrate-agents). Done 2026-11-28 by orchestration: decision 2026-11-28-a-hand-off-starts-on-the-report-amended-the amends the original (notify_when_idle is refused for these app sessions, so the launcher's report is the signal); walleye-coordinator.md and orchestration.md gain 'Hand-off on the report', builder.md an End line, phone-keeper.md's report line ends the turn at once; feature-research.md already ends on the report. The method part for ideal-agent (orchestrate-agents) is still to send upstream.

Opened
: 2026-11-28

Proof
: Measured from the launchers' run history over a day after it lands: median gap between one launcher's end and the next start under 5 min, none over 15 min outside author waits, no lane restarted by the lanes waker

About
: agent-folder


<a id="flow-gap-measured-daily"></a>
### The flow's gaps are measured every day: each lane's idle minutes and each gap over 15 min with its cause, from the launchers' run history

Project
: linux-phone-oco/docs

Status
: done

Note
: The 2026-11-18 patrol sign (keeper hand-off gap) exists but the patrol has been disabled since 2026-11-19. Either re-enable the patrol with this sign or give the lanes waker's end line the lane's idle minutes. Also split a coordinator turn-around (~10 min median, 18 gaps) into reading, recording and starting - not known yet. Done 2026-11-28 by orchestration, the second way: the lanes waker (scheduled task lanes-waker, hourly) now ends each run with 'idle: walleye N min, lab-tools M min' read off the session list it already has; its run summaries (list_task_runs) are the day's gap record. Not done here: each gap's cause, and the split of a coordinator's turn-around into reading, recording and starting - not known yet; the patrol stays disabled.

Opened
: 2026-11-28

Proof
: A daily line to the Top Coordinator for a day of runs gives span, idle minutes, gaps over 15 min with what ended each (report, waker, author); it matches research/agent-folder/2026-11-28/flow-gaps.md when run on that day

About
: agent-folder


<a id="attended-call-limit-test-flaky"></a>
### lpoco-attended's 2 s call-limit test does not fail under CI load: the timing is asserted with margin or a fake clock

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: Cause read from CI (runs 46483303205, 46484273125, failing every time, not only under load): the 45 s bound counted rust-script's compile of the example, which outlasts it on a runner. The test now times the 600 s hang from the second its stand-in wrote (lab-tools #603). Not run 100 times under stress-ng; watch CI.

Opened
: 2026-11-28

Needs
: build

Device
: google-walleye

Proof
: the test passes 100 runs under stress-ng (or the CI-like load), and still fails when the limit is broken

About
: attended-step-groups


<a id="ready-gates-a-repeated-stop"></a>
### docs' ready query holds a phone item whose last two runs stopped at the same step until a look-wider research row newer than the stop exists, and says why

Project
: linux-phone-oco/docs

Status
: open

Note
: Purpose: a phone item that stopped twice at the same step is not run a third time before someone looks wider, as the author asked of agents. | The first instance of ideal-agent's a-repeated-stop-gates-the-next-run (the author's turn, session log 2026-11-28-author-agents-look-around-unprompted). Orchestration's (queries/ are orchestration's: AGENTS.md); it reads the lanes' run records (test_runs / the device bases' runs) for the last two stops of an item at the same step, and a research row about that item or step newer than the last stop; tad q ready --for keeper lists such an item as not ready with 'two stops at STEP: research the stop first (look-around-first, At a stop)'. After the current walleye cut.

Opened
: 2026-11-28

Waits
: orchestration builds it (queries/ are orchestration's, not a builder's), after ideal-agent's a-repeated-stop-gates-the-next-run (the Top's order 2026-11-28)

Waits kind
: none

Needs
: build

Device
: google-walleye

Proof
: a fixture: an item with two runs stopped at the same step is not ready with that reason; a research row about it, dated after the last stop, makes it ready; a single stop does not gate

Rank
: 4

About
: self-explaining-structure


<a id="osfact-image-self-reboot-window"></a>
### osfact and lpoco-attended: an image declares its init's self-reboot window, and a run whose step bounds pass it is refused before the phone is touched

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: Both halves landed: manifest (lab-tools #537) and attended (#541: Step::within; boot_once opens the image's window with device_wait, bounded steps add to it, another reboot ends it; refused naming the steps, a dry run before the phone is touched, a real run at the step that would pass it; tested 170+5+20 vs 180). Left: the lpoco-attended release read back, then walleye's lane: self_reboot_window = 180 on [images.osfact-display-nfc] in device.toml and .within() on its procedure's steps (lab.timed), proof = its display+nfc procedure dry-run refused. Not a lab-tools row; walleye coordinator records it. Done 2026-11-29 on walleye's proof (google-walleye-lab #1502): boot_wait = 10 beside self_reboot_window = 180 on osfact-display-nfc, the osfact procedure's steps bounded with within/check_from_within (170 s of 180); the real dry run passes and boot_wait 100 is refused at check 13. Left as its own item: the bounds are declared, not enforced at run time (attended-bounds-enforced-at-run-time).

Opened
: 2026-11-28

Needs
: build

Device
: google-walleye

Proof
: a lab-tools test: a plan with an image window of 180 s and step bounds summing past it is refused naming the steps; one inside it passes; walleye's osfact display+nfc procedure (device_wait 170 s plus its NFC steps) is refused by it

Rank
: 1

About
: test-layer


<a id="osfact-enter-by-switch-root"></a>
### osfact install enters the pushed root by switch_root into its own init; the run reads it over ssh on the gadget's network

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: Built in lab-tools #543 and #566 (osfact 0.8.0: the declaration and pack write switch-root plans, checked at /sbin/init). Proven on walleye 2026-11-30 (google-walleye-lab #1528): the image's ramdisk handed PID 1 to switch_root, the root's sshd took the lab's test key at 41 s, and /sbin/init was checked over ssh with no oops. Left as follow-ups: osfact-way-back-after-success, osfact-install-from-android.

Opened
: 2026-11-28

Blocked by
: osfact-pack-writes-switch-root-plans

Needs
: build

Device
: google-walleye

Proof
: an osfact test with a stand-in device: a switch-root plan pushes, checks the sha256, hands over, and its check answers over the declared ssh connection; a plan without a root connection is refused naming it

Rank
: 2

About
: osfact-root-to-ram


<a id="alpine-test-root-runs-its-services"></a>
### The Alpine test root osfact packs boots with OpenRC: usb0 address and DHCP, sshd, udev, udev-trigger, dbus, ModemManager, rmtfs, pd-mapper, tqftpserv, neard

Project
: linux-phone-oco/lab-tools

Status
: in-progress

Note
: Purpose: an Alpine root osfact packs starts the services a phone needs - network, ssh, modem - by OpenRC, so walleye's Alpine root works from osfact alone. | Part 1 landed (lab-tools #553): a profile's [[enable]] links services into runlevels; the fixture profile installs and enables udev, udev-trigger, udev-settle, udev-postmount, dbus, sshd, modemmanager, rmtfs, tqftpserv (real root built twice, same bytes, links read with debugfs). Remaining, own items: alpine-pd-mapper-packaged, alpine-neard-packaged, alpine-test-root-usb0-network; then walleye's own profile takes the same [[enable]] (its lane) and the on-phone rc-status proof.

Opened
: 2026-11-28

Waits
: walleye's own profile taking [[enable]] and its on-phone rc-status proof

Waits kind
: none

Blocked by
: alpine-test-root-usb0-network,alpine-neard-packaged

Device
: google-walleye

Proof
: osfact pack's root lists each service in its default runlevel (a pack test); then on walleye, rc-status shows them started over ssh

Rank
: 12

About
: test-layer


<a id="kernel-work-organised-like-the-kernel-world"></a>
### Research: how the kernel world organises kernel work into one complete tested kernel, compared with ours - where our kernel work lives, one rolling walleye kernel, the upstream path

Project
: linux-phone-oco/docs

Status
: done

Note
: Done 2026-11-29 (research-kernel-org): research walleye-kernel-work-what-is-2026-11-29 and kernel-world-organises-one-tested-kernel, decision 2026-11-29-walleye-kernel-work-in-topics-one-proven-list (amends 2026-11-23-structure-kernel-topics-and-integration). Backlog: lab-tools kernel-proven-list-gate; google-walleye-lab walleye-board-topic, walleye-parts-into-topics, walleye-carried-series-by-message-id, walleye-proven-list. Failing test: google-walleye-lab tests/health/base/kernel-from-proven-list.sh.

Opened
: 2026-11-29

Needs
: research

Device
: google-walleye

Proof
: a decision with rejected alternatives, backlog rows, and a failing test: the rolling walleye list assembles every proven topic into one kernel tag and boot-tests it, refusing a list whose topics conflict

Rank
: 1

About
: self-explaining-structure


<a id="attended-window-bounds-fit-the-image"></a>
### lpoco-attended's self-reboot window fits real procedures: a boot wait per image below its window, and a bounded check_from

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: Done 2026-11-29: lpoco-manifest 0.58.0 (#549: [images.NAME] boot_wait, refused at read when 0 or past self_reboot_window) and lpoco-attended 0.46.22 (#551: boot_once waits the image's boot_wait, else device_wait; check_from_within bounds a check). Proof: tests an_images_own_boot_wait_replaces_the_devices_in_the_window_and_a_bounded_check_counts, an_images_boot_wait_is_the_wait_for_its_gadget, manifest/tests/self_reboot_window.rs; released and read back from main. Left for walleye's lane: declare boot_wait in google-walleye-lab device.toml and use check_from_within in its procedure.

Opened
: 2026-11-29

Needs
: build

Device
: google-walleye

Proof
: lab-tools tests: an image with boot_wait = 60 and self_reboot_window = 180 lets a procedure with a 30 s check pass the dry run, and one whose bounds sum past 180 is refused naming the steps; check_from with a bound counts it; released

Rank
: 2

About
: attended-step-groups


<a id="kernel-proven-list-gate"></a>
### lpoco bringup kernel propose: a topic change enters a device's proven list only when the list assembles, builds (dtbs_check, W=1) and the keeper's boot passes every proven part's health check; else refused naming topics and check

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: Landed lab-tools #547 (feat(bringup): kernel propose). Proof: bringup/tests/propose.rs, 8 tests: conflict names both topics, build error named, failing or stale health keeps the list at N (tag N+1 deleted, worktree ended), good topic tagged N+1 known-good with test_run and tested_commit and named in [images]. Not built here: queueing the boot for the keeper and producing the health csv (check,result,run,tag) - walleye lane, google-walleye-lab walleye-proven-list. Not yet released (release PR left).

Opened
: 2026-11-29

Needs
: build

Device
: google-walleye

Proof
: its selftest: two fake topics editing the same board-dts line are refused naming both, a topic that breaks the build is refused naming the error, a fake failing health result keeps the list at N, a good topic is tagged N+1 with state known-good and the run id

Rank
: 1

About
: self-explaining-structure


<a id="lore-research-relevant-work"></a>
### Research lore.kernel.org read-only for work relevant to us (msm8998, walleye/taimen/wahoo, s6e3fa5, PMI8998 fuel gauge, nxp-nci, IPA/modem, arm-smmu msm8998-mdss, our topics' files): who works on it, which series to try by b4 shazam instead of writing our own

Project
: linux-phone-oco/docs

Status
: done

Note
: Done: research lore-relevant-work-2026-11-29 (material research/upstream-forks/2026-11-29/lore-relevant-work.md). The try proposals go to the walleye lane.

Opened
: 2026-11-29

Waits
: the author's one-agent-at-a-time slot, given by the Top Coordinator after the running walleye builder

About
: upstream-forks


<a id="lore-tracking-design"></a>
### Design regular read-only lore tracking (no mail account): lei or lore Atom/query URLs for our searches and our sent series' message-ids, new threads and replies into upstream items (ikb upstream-state), try-patch items proposed; cadence and report to the Top Coordinator, who creates the scheduled task

Project
: linux-phone-oco/docs

Status
: done

Note
: Designed: research lore-tracking-design-2026-11-29. Carried out by lore-watch-list (upstreams), lore-upstream-thread-record (orchestration), lore-watch-reader (lab-tools), and the ideal-agent rule and skill step (sent to orchestration for ideal-agent); the Top Coordinator creates the daily task.

Opened
: 2026-11-29

Waits
: the same slot

Blocked by
: lore-research-relevant-work

About
: upstream-forks


<a id="lore-watch-list"></a>
### upstream/lore-watch.toml: the watched lore searches (about, query, lane) seeded from lore-relevant-work-2026-11-29, dfn: lines for each topic's files, and the message-ids of sent and carried series on their items

Project
: linux-phone-oco/docs

Status
: open

Note
: Purpose: the lore searches and message-ids we watch are written down in one file, so lore-watch-reader knows what to fetch. | Upstreams lane. Design: research lore-tracking-design-2026-11-29.

Opened
: 2026-11-29

Rank
: 30

About
: upstream-forks


<a id="lore-upstream-thread-record"></a>
### A record and table upstream-thread (msgid key, list, title, author, date, about, kind, link, look, why) and a ready clause: a kernel or bring-up item is not ready while its subject has a thread newer than its last look

Project
: linux-phone-oco/docs

Status
: open

Note
: Purpose: no kernel or bring-up item is started while an upstream thread on its subject is unread; lore-watch-reader writes into this record. | For orchestration (schema, records/, queries/). Design: research lore-tracking-design-2026-11-29. Until it lands, the tracking writes ikb research rows 'lore: TITLE'.

Opened
: 2026-11-29

Waits
: orchestration builds it with ready-gates-a-repeated-stop (same shape: a ready clause read off the data; schema, records/ and queries/ are orchestration's), after ideal-agent's a-repeated-stop-gates-the-next-run

Waits kind
: none

Rank
: 5

About
: upstream-forks


<a id="lore-watch-reader"></a>
### lpoco upstream watch: read docs upstream/lore-watch.toml and the items' message-ids, fetch lore Atom feeds since the last run, print new entries as JSON for ikb (Rust, no Python, no shell parsing)

Project
: linux-phone-oco/lab-tools

Status
: open

Note
: Purpose: new lore messages on the patches we watch reach the base each day through a tool, not through an agent browsing with its own web tools. | Design: docs research lore-tracking-design-2026-11-29. Until built, the daily run is an agent with its own web tools.

Opened
: 2026-11-29

Blocked by
: lore-upstream-thread-record

Needs
: build

Device
: google-walleye

Rank
: 6

About
: upstream-forks


<a id="attended-bounds-enforced-at-run-time"></a>
### lpoco-attended enforces a step's declared bound at run time: a shell call inside a bounded step is cut at the step's bound, not its own 60 s

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: Landed lab-tools #559, released lpoco-attended v0.46.24 (#560). Proof: tests/groups.rs a_call_in_a_bounded_step_is_cut_at_the_steps_bound_naming_it_and_the_way_backs_run (3 s bound, 40 s call) and an_unbounded_step_keeps_its_calls_unlimited. Not covered, by design: host commands (run_argv, ensure_image), the boot wait and a step that returns Ok after overrunning.

Opened
: 2026-11-29

Needs
: build

Device
: google-walleye

Proof
: lab-tools test on the stand-in: a step bounded at 20 s whose shell call would take 40 s fails at about 20 s naming its bound, and the way back runs; an unbounded step keeps today's timeouts; released

Rank
: 5

About
: attended-step-groups


<a id="alpine-pd-mapper-packaged"></a>
### pd-mapper packaged for Alpine (aports, upstream first) with its OpenRC script, enabled in the test root profile

Project
: linux-phone-oco/lab-tools

Status
: dropped

Note
: Not in Alpine v3.24 main/community aarch64 (checked 2026-11-29 on APKINDEX). walleye builds it static from pinned sources today (research walleye-pd-mapper-static-from-source); contribute an aports APKBUILD upstream. Packaged in our own apk repository through the conveyor (lpoco layer pack, decision 2026-11-24-plain-alpine-not-nura); sending an APKBUILD to Alpine's aports is the author's word, not this item's. Dropped 2026-11-29 (the Top's check, read back): the userspace pd-mapper is not needed - decision 2026-11-24-plain-alpine-not-nura says pd-mapper is the kernel's (CONFIG_QCOM_PD_MAPPER, in-kernel since 6.12), google-walleye-lab build/walleye.config sets CONFIG_QCOM_PD_MAPPER=y, and its CI check fails any fragment that loses it (item walleye-kernel-pd-mapper, done). The test root installs no pd-mapper.

Opened
: 2026-11-29

Needs
: build

Device
: google-walleye

Proof
: apk search finds pd-mapper in a repo (or the build item's own pinned source) and osfact's root lists its service in default

Rank
: 6

About
: test-layer


<a id="alpine-neard-packaged"></a>
### neard packaged for Alpine (aports) with its OpenRC script, enabled in the test root profile

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: Part 1: lab-tools #561, #563 (neard 0.20 + OpenRC script packaged, signed, delivered on Pages). Part 2: lab-tools #619 (osfact 0.18.0): osfact's [[repository]] with its key; the test profile installs neard and neard-openrc and enables default/neard, and the ignored real build holds neard - the proof. The shared Alpine distribution file taking the repository is osfact-distribution-uses-our-repository.

Opened
: 2026-11-29

Blocked by
: osfact-own-apk-repository

Needs
: build

Device
: google-walleye

Proof
: neard in a repo and osfact's root lists its service in default

Rank
: 7

About
: test-layer


<a id="alpine-test-root-usb0-network"></a>
### The test root brings usb0 up with an address and DHCP by its own OpenRC networking

Project
: linux-phone-oco/lab-tools

Status
: in-progress

Note
: Purpose: a packed Alpine root is reachable over the USB cable by its own networking, so the lab can ssh in; alpine-test-root-runs-its-services waits on it. | Host part landed (lab-tools #555): osfact's profile has a [[file]] table; the Alpine fixture profile writes /etc/network/interfaces (usb0 172.16.43.1/24, networking in boot) and a dnsmasq lease of 172.16.43.2 (no router, no DNS, runs as root: no install script adds its user), dnsmasq in default. Left: (1) walleye's own profile in google-walleye-lab takes the same [[file]]/[[enable]] entries, its coordinator's; (2) the on-phone proof, ssh over USB, for the keeper; (3) the ignored live build rootfs_apk should assert etc/network/interfaces, and the profile's [[file]] paths be checked at read (review of #555, not done).

Opened
: 2026-11-29

Waits
: walleye's own profile taking the same [[file]]/[[enable]] entries, then its keeper's on-phone ssh-over-USB proof (host part landed, lab-tools #555)

Waits kind
: none

Device
: google-walleye

Proof
: a pack test lists /etc/network/interfaces (or dhcpcd) for usb0 and its service in a runlevel; then ssh over USB on walleye

Rank
: 12

About
: test-layer


<a id="osfact-file-paths-checked"></a>
### osfact checks a profile's [[file]] paths when it reads the profile, and rootfs_apk asserts the files it wrote (etc/network/interfaces first)

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: Done: lab-tools #629, released as osfact 0.18.3 (#630). Proof: tests/file_paths.rs (seen failing first), ignored real build asserts etc/network/interfaces. Left: compose's Files.by_path compares repeats as strings, not components.

Opened
: 2026-11-29

Needs
: build

Device
: google-walleye

Proof
: lab-tools tests: a [[file]] path that is absolute-outside, escapes with .., or repeats is refused at read naming it; the ignored real build asserts etc/network/interfaces with its content

Rank
: 8

About
: agnostic-layer


<a id="attended-bounds-cover-host-commands"></a>
### A bounded step's deadline also cuts its host commands (run_argv, ensure_image) and the boot wait, with a typed call-limit error

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: Landed in lab-tools #633, released as lpoco-attended 0.47.9 (#634). host_call holds gates, image ensure and devlab calls to the step's deadline; retry waits (the boot wait) end at the bound; CallError is the typed kind. Not covered: a binary-level test of run_argv/ensure_image and of a way back past a bound (unit tests cover host_call and retry).

Opened
: 2026-11-29

Needs
: build

Device
: google-walleye

Proof
: lab-tools tests on the stand-in: a bounded step whose host command would outlast the bound is cut at the bound naming it; the boot wait inside a bounded step uses the time left; the error is a typed call-limit kind; released

Rank
: 9

About
: attended-step-groups


<a id="osfact-own-apk-repository"></a>
### osfact: a profile names one more apk repository of ours with its public key, and the test root installs neard from it and enables it in default

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: Landed lab-tools #619 (osfact [[repository]] url+key_name+key: apk -X, key in work/keys copy, refused at read when key missing/cut, http, path name; never over a trusted key). tests/own_repository.rs; the test profile lists neard, neard-openrc and enables default/neard; ignored real build passed holding neard (61 s). Not done: the shared distributions/alpine/distribution.toml still says unpackaged=[neard] - item osfact-distribution-uses-our-repository.

Opened
: 2026-11-30

Needs
: build

Device
: google-walleye

Proof
: lab-tools tests: a profile's extra repository is passed to apk as -X with its key in the keys dir, a missing key refuses naming it; the profile lists neard and enables etc/runlevels/default/neard (services.rs, with neard-openrc's init-script path captured from the published apk); the ignored real build holds neard

Rank
: 2

About
: test-layer


<a id="osfact-design-review-for-the-author"></a>
### Research: a design review of osfact written for the author - is it what we aimed for, and what to change - with a plain-language explainer and diagrams

Project
: linux-phone-oco/docs

Status
: done

Note
: Done 2026-11-30 by research-osfact-review: explainer research/agnostic-layer/2026-11-30/osfact-explained.md (link in research osfact-design-review, lab-tools); verdict: the engine meets the aim, the description not yet; decision 2026-11-30-osfact-parts-are-declared-units-profile-is-the-distro (a recommendation for the author's word); change rows in lab-tools: osfact-part-unit (the part-as-unit item), osfact-profile-is-only-the-distro, osfact-services-and-names-neutral, osfact-install-scripts-under-qemu, osfact-ramdisk-from-parts; osfact-root-deb and osfact-walleye-two-distros are the neutrality proof - for orchestration to rank up.

Opened
: 2026-11-30

Needs
: research

Device
: google-walleye

Proof
: a research row with the explainer's link and the verdict; a decision (with what was rejected) on what osfact changes, if anything; backlog rows for the changes, and the part-as-unit item's shape

Rank
: 1

About
: agnostic-layer


<a id="osfact-part-unit"></a>
### osfact: the part - one proven part = one declared unit (kernel topics, early modules, firmware, packages, services, files, health checks, proving run, needs) and image.toml = device + distro + parts

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: Landed lab-tools #590 (osfact: part, tree, compose, init, check of parts trees, schema part, --parts is --built, parts/qcom/modem-userland). Proof tests/parts.rs passes: walleye's core, display, modem and lab/usb-access with the shared alpine compose to today's profile (packages, links, files equal as sets); two parts setting one value differ -> refused naming both; unknown need and loop refused. NOT measured: a real root build from the composed profile equal file for file to today's (the profile it reads is equal; the ignored build test was not run). nfc is refused by design until neard is packaged (distro unpackaged = neard). Follow-ups: osfact-part-variants-and-repeated-device, osfact-part-checks-against-bases.

Opened
: 2026-11-30

Blocked by
: osfact-part-unit-design-note

Needs
: build

Device
: google-walleye

Proof
: lab-tools osfact tests: walleye's image packs from its parts (board, display, nfc, modem, lab-usb-access) and one shared alpine.toml, its root tree file-for-file equal to today's profile build; two parts setting one value differently fail naming both; a part naming an unknown part fails

Rank
: 1

About
: agnostic-layer


<a id="osfact-profile-is-only-the-distro"></a>
### osfact: the distro profile holds only the distro; walleye's profile split into its parts and the lab's part (usb0, dnsmasq, sshd)

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: Landed lab-tools #601: osfact/distributions/alpine/distribution.toml is the one Alpine (base set, base services, pins, qemu emulator; packages' own scripts run, no hand link_list). distro::only_the_distro refuses a [[file]] or [[enable]] in a distribution (osfact check, pack, compose), compose refuses a base package a part wants, each naming it. Proof tests/distribution_only.rs (7 tests, seen failing first): walleye's usb0/modem profile refused, walleye packs (dry run) with the shared Alpine. NOT built: the neutral-name map (item osfact-services-and-names-neutral). Lane follow-up, not a lab-tools row: google-walleye-lab retires rootfs/osfact-alpine.toml and packs with this file (walleye-profile-drops-script-glue).

Opened
: 2026-11-30

Blocked by
: osfact-part-unit

Needs
: build

Device
: google-walleye

Proof
: a lab-tools test refuses a profile carrying a device or lab value (an address, a device package, a service link); walleye packs with the shared alpine.toml

Rank
: 3

About
: agnostic-layer


<a id="osfact-services-and-names-neutral"></a>
### osfact: services enabled by name through an init adapter (openrc, systemd) and packages by neutral name through the profile's map

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: Landed lab-tools #607 (197b288): osfact/src/initsys.rs (openrc: runlevel link + -openrc package; systemd: one preset file etc/systemd/system-preset/50-osfact.preset), [names.packages]/[names.services] in the distribution; proof osfact/tests/services_by_init.rs (modem part in Alpine = links, in Debian fixture = preset, qrtr -> qrtr-tools). Not built as a real Debian root: that waits for the deb adapter (osfact-root-deb); osfact/distributions/debian is not written yet. Left: a mapped name is not yet checked against the distribution's index (osfact-part-checks-against-bases); unpackaged and the base-set check still test the neutral name, not the mapped one.

Opened
: 2026-11-30

Blocked by
: osfact-part-unit

Needs
: build

Device
: google-walleye

Proof
: lab-tools test: one modem part enables its services in an Alpine root (runlevel links) and in a Debian root (systemd preset), its packages resolved per profile

Rank
: 4

About
: agnostic-layer


<a id="osfact-install-scripts-under-qemu"></a>
### osfact: try the packages' own install scripts under qemu-user in the build's namespace, against today's hand glue

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: Done 2026-11-30: the scripts ran rootless under qemu-user in a user namespace with its own binfmt_misc on the lab host (research osfact-install-scripts-under-qemu, compared with today's hand-glued root); decision 2026-11-30-osfact-runs-package-scripts-under-qemu-user-in-a-user-namespace; build item osfact-scripts-in-user-namespace with failing test lab-tools osfact/tests/root_scripts.rs; then walleye-profile-drops-script-glue.

Opened
: 2026-11-30

Needs
: research

Device
: google-walleye

Proof
: a comparison of the two roots of walleye's Alpine image recorded as research, and a decision

Rank
: 1

About
: agnostic-layer


<a id="osfact-ramdisk-from-parts"></a>
### osfact: the ramdisk generated from the listed parts' early modules, not hand-made per part combination

Project
: linux-phone-oco/lab-tools

Status
: in-progress

Note
: Purpose: an image's ramdisk follows from the parts it holds, so adding a part to walleye needs no new hand-made ramdisk. | lab-tools part landed (#609, main 91d2553): a part's [ramdisk] (modules, file, link), compose joins them, osfact ramdisk now --release writes ramdisk.spec and early-modules.list; proof osfact/tests/ramdisk_from_parts.rs (core+display parts = the hand display ramdisk's spec and list, from captures). Left, walleye's lane: add [ramdisk] to its parts, display-load reads /early-modules.list (hand one: /display-modules.list), build the images from the generated spec, retire build/initramfs-osfact-display, -nfc, -display-nfc; after the next osfact release.

Opened
: 2026-11-30

Waits
: closing only: walleye adopts it in its base (its parts' [ramdisk], display-load reads /early-modules.list, build from the generated spec, the hand ramdisks retired) on the osfact release after lab-tools #609

Waits kind
: none

Blocked by
: osfact-part-unit

Needs
: build

Device
: google-walleye

Proof
: walleye's display and NFC images pack from one generated ramdisk whose module list is the parts' union; the hand ramdisks retired

Rank
: 5

About
: agnostic-layer


<a id="osfact-part-unit-design-note"></a>
### osfact: the design note before any code - domain words, what makes a distribution, how parts fit what exists, worked examples, canon principles

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: Decision 2026-11-30-osfact-parts-are-declared-units-profile-is-the-distro points 1-2, accepted by the author on a condition: the design note osfact-part-unit-design-note comes first, and this item builds on it (key names follow its words). The part type with its generated schema and osfact check; osfact pack --image IMAGE.toml merging parts NixOS-style: lists add, a single value set two ways refused naming both parts, needs pulled once. A qcom-modem-userland part shared by Qualcomm phones is the first shared one.
Decision 2026-11-30-osfact-parts-are-declared-units-profile-is-the-distro points 1-2, accepted by the author on a condition: the design note osfact-part-unit-design-note comes first, and this item builds on it (key names follow its words). The part type with its generated schema and osfact check; osfact pack --image IMAGE.toml merging parts NixOS-style: lists add, a single value set two ways refused naming both parts, needs pulled once. A qcom-modem-userland part shared by Qualcomm phones is the first shared one.
The author's condition on decision 2026-11-30-osfact-parts-are-declared-units-profile-is-the-distro (his turn 2026-11-30-author-approves-osfact-parts-on-a-condition): the design is first researched and set down, taking the best of the world's experience, so that it fits cleanly and explains itself. A short design note in lab-tools (osfact/DESIGN.md is the suggestion; its home is the steward's to confirm), landed, and reviewed by the canon (programmer and steward subagents) before it lands. It (1) defines the domain words once - device, board, part, distribution, profile, image, package, service, firmware, file, health check - each with what it means, what it is not, and what NixOS, Yocto/OE, postmarketOS, Debian and mkosi call the same thing, and records each word choice in docs' vocabulary (practice 23); (2) says what makes a distribution - package format and names, init and service model, filesystem layout, users, kernel and boot conventions - and where each lives in osfact; (3) shows how it fits what exists - device.toml and its [layer], the kernel topics and proven list, the health suite, lpoco-layer packaging, procedures - so nothing is said twice; (4) gives worked examples: walleye's modem and NFC as parts, and the same parts mapped to Alpine and to Debian; (5) names the canon principles it follows. It starts from the explainer research/agnostic-layer/2026-11-30/osfact-explained.md and may amend the decision's points; osfact-part-unit and the remaining osfact rows build on it. A research lead holds it. (6) The author's question (2026-11-30), to be answered with evidence: where the source of truth for parts lives. He rejects a new configuration language (Nix-style DSL; also Nickel, Dhall, CUE, Pkl, KCL). He asks whether an image's declaration could be a plain Rust program that uses osfact as a library - typed parts, enums for closed sets, references to other parts checked by the compiler, no stringly links - with osfact itself emitting TOML for tools that need to read it (as argenv declares once and derives the rest). Weigh against today's TOML read into Rust types with generated schemas and osfact check; examples to look at: build.zig, cargo xtask and build.rs, setup.py's move to pyproject.toml (why code config hurt static readers), Cargo.toml. Say what each costs contributors of other devices and distros, and choose. (7) The author's follow-up (2026-11-30): if the declaration is a Rust program, give it a known shape - convention over configuration. osfact init generates the program from a template with conventional files (for example one per part, one for the distribution, one for the image; the names are the research's to choose, not his), and osfact checks during development or at compile time that the program keeps that shape: it is built from osfact's types and functions, without much logic tangled around them. A helping hint, not a sandbox - the program stays ordinary Rust - so that every image program reads alike and anyone who knows the default shape can read another's. Look at: cargo's conventional layout (src/main.rs, src/bin, tests, examples found by place), Rails and Phoenix generators, file-based routing (Next.js), Bevy plugins, cargo-generate templates, custom lints (dylint, clippy) and proc-macros or build.rs as the place for the shape check. (8) The author's follow-up (2026-11-30): a distribution defined once and built for every supported device - images as distribution x device - with no copying between files. Someone defines their own distribution (a CachyOS-like one, say) as one value, and osfact makes an image of it for each device that has parts, only the device parts differing; variants (another desktop, a lab build) derive from it instead of being copied. Compare how far plain data goes (Yocto's DISTRO and MACHINE kept apart and combined at build; postmarketOS devices x user interfaces; NixOS modules and one flake with many hosts; mkosi profiles; includes and merging in TOML) with what a Rust declaration adds (functions, parameters, loops over devices, a distribution as a type others import as a library), and say which needs the program and which plain data already covers.

Landed: lab-tools osfact/docs/design.md, PR linux-phone-oco/lab-tools#584 (main 9b48950), with the programmer and steward reviews recorded on the PR (comment 7278924544). Research osfact-part-unit-design; decision 2026-11-30-osfact-declarations-stay-data-distribution-x-device (proposed: binds once the author reads the note and chooses its §9, the word 'part'); vocabulary: concept rows osfact-* (15). osfact-part-unit waits on the author's reading.

Opened
: 2026-11-30

Needs
: research

Device
: google-walleye

Proof
: the note on lab-tools' main covers points 1-5, with the programmer and steward reviews recorded on its pull request; each domain word has its vocabulary row in docs

About
: agnostic-layer


<a id="osfact-pack-writes-switch-root-plans"></a>
### osfact: the device declaration takes the switch-root enter and pack writes switch-root plans, checked at /sbin/init

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: Done: lab-tools #566, released as osfact 0.8.0 (#567). The declaration reads [install.root] how, [install.root_connection], way_back root_command; pack writes the switch-root plan; refused naming the key: no root_connection, root_command or check, a chroot declaration with the switch-root keys, a check that names the old root path. Next: walleye's phone run, which closes osfact-enter-by-switch-root.

Opened
: 2026-11-30

Needs
: build

Device
: google-walleye

Proof
: lab-tools osfact tests: a device declaration with how = switch-root, [install.root_connection] and root_command reads and packs into a switch-root plan whose check is /sbin/init, and that plan runs on the stand-in; a chroot declaration packs as today; a switch-root declaration without root_connection is refused naming it

Rank
: 1

About
: osfact-root-to-ram


<a id="release-public-once-its-assets-serve"></a>
### A lab-tools release is public only once its assets serve, so a bump never fetches a 404

Project
: linux-phone-oco/lab-tools

Status
: open

Note
: Seen 2026-11-30: rhizoid-bump moved walleye to lpoco-bringup 0.55.10 (google-walleye-lab #1525) as soon as the release was listed, and the lab's land-check stopped with curl Error 22, a 404 on the asset not yet uploaded; on a rerun minutes later it served and the walleye coordinator landed it. The sign is a gap between the release being listed and its binary being attached. Look around first: release-plz's own options (a draft release published by the upload job, or the upload in the same job before publishing) against rhizoid taking a release only once its named asset is attached (that half is grenudi/rhizoid's, nothing upstream without the author's word).

Opened
: 2026-11-30

Proof
: a lab-tools release workflow test or run: the release turns public (not draft) only after its binary asset is attached; a bump run right after a release finds the asset

Rank
: 12

About
: agent-folder


<a id="osfact-way-back-after-success"></a>
### osfact install runs the declared way back after a successful install when the plan asks, so a test run leaves the phone where it started

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: Landed lab-tools #570: plan field [install] after = stay (default) | way-back; proof tests in osfact/tests/install_run.rs (way-back runs over the root connection and back_on confirms; stay says the root stays). Released by the next release PR.

Opened
: 2026-11-30

Needs
: build

Device
: google-walleye

Proof
: lab-tools osfact tests on the stand-in: a plan that asks for the way back after success runs it over the root connection and confirms back_on; a plan that stays leaves the root running and says so in its report

Rank
: 1

About
: osfact-root-to-ram


<a id="osfact-install-from-android"></a>
### osfact install starts from a phone in Android: it brings the phone to fastboot first (adb reboot bootloader) instead of stopping at step 1

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: Landed lab-tools #587 (read back from main): [install.from_android] (probe, reboot, fastboot argv naming {serial}, wait) in device.toml, carried by pack into the plan; run reaches fastboot before step 1, stops naming the bound. Proof: osfact/tests/install_from_android.rs (9 tests, from a device.toml, stand-in). Not yet released (release PR waits). The real phone run is walleye's keeper's: google-walleye-lab's device.toml still needs the [install.from_android] table (walleye coordinator records it in its own base).

Opened
: 2026-11-30

Needs
: build

Device
: google-walleye

Proof
: lab-tools osfact tests on the stand-in: a run whose device answers adb reboots it to the bootloader and goes on once fastboot answers; one that never reaches fastboot within the bound stops naming it

Rank
: 2

About
: osfact-root-to-ram


<a id="osfact-pack-declares-after"></a>
### osfact's device declaration takes [install] after and pack writes it into the plan

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: Done in lab-tools #572 (osfact 0.10.0): [install] after = stay | way-back is read, packed into the plan and in the declaration schema; proof: osfact/tests/pack_walleye.rs after tests from a device.toml, install_run.rs refusal. after = way-back needs a way back via shell (a boot-only plan is refused at read: found by the programmer review). The walleye lane may now declare after in its device.toml.

Opened
: 2026-11-30

Needs
: build

Device
: google-walleye

Proof
: lab-tools osfact tests from a device.toml: [install] after = "way-back" reads and packs into a plan with after = way-back; no after packs as stay; an unknown value is refused naming the field

Rank
: 1

About
: osfact-root-to-ram


<a id="osfact-check-form-is-said"></a>
### osfact's declared check says its form: a list of words run as one command, or one shell line run by sh -c

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: Landed lab-tools #625; proof: osfact tests install_run (device.toml -> pack -> stand-in, && runs as written; non-line refused at read). Walleye device.toml checks keep working unchanged.

Opened
: 2026-11-30

Needs
: build

Device
: google-walleye

Proof
: lab-tools osfact tests from a device.toml: a check in the chosen form with && runs as written on the stand-in; a check that does not fit the form is refused at read naming it

Rank
: 6

About
: osfact-root-to-ram


<a id="osfact-scripts-in-user-namespace"></a>
### osfact runs the packages' install scripts: the package tool as root of a user namespace with its own binfmt_misc and the profile's pinned static qemu-user

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: Landed in lab-tools #579 (release PR follows by release-plz). Proof: cargo test -p osfact --test root_scripts -- --ignored passes on the lab host (built twice, equal; messagebus, dnsmasq, klogd, group shadow 42, setuid helper 4750 root:messagebus, /sbin/init, empty machine-id); stays #[ignore] like the repo's other real builds (network, Linux>=6.7). Next: walleye-profile-drops-script-glue (walleye's profile needs [[emulator]], else a foreign arch is refused). Not known yet: CI runners' apparmor_restrict_unprivileged_userns; host F-flag fallback for kernels <6.7 not built; only aarch64 has a binary header.

Opened
: 2026-11-30

Needs
: build

Device
: google-walleye

Proof
: lab-tools osfact/tests/root_scripts.rs (cargo test -p osfact --test root_scripts -- --ignored) passes, un-ignored

Rank
: 1

About
: agnostic-layer


<a id="walleye-profile-drops-script-glue"></a>
### walleye's Alpine profile drops the glue that copied install scripts: [[link_list]] and dnsmasq's user=root; repacked root has messagebus and dbus runs

Project
: linux-phone-oco/lab-tools

Status
: dropped

Note
: Swept against main 2026-12-02 (orchestration): [[link_list]] is gone from walleye's root; user=root remains in google-walleye-lab parts/lab/usb-access.toml (dnsmasq). The change and its phone proof are the walleye lane's (its builder and keeper), not a lab-tools builder's.

Decision 2026-11-30-osfact-runs-package-scripts-under-qemu-user-in-a-user-namespace point 5, in google-walleye-lab rootfs/osfact-alpine.toml (or the parts it is split into by osfact-part-unit), after osfact-scripts-in-user-namespace is released; the pack and the phone run are the walleye keeper's. Moved 2026-12-23 to google-walleye-lab's own base (the Top's word); walleye's coordinator files it there if its own row does not stand already.

Opened
: 2026-11-30

Waits
: the walleye lane: its own row in google-walleye-lab

Blocked by
: osfact-scripts-in-user-namespace

Needs
: build

Device
: google-walleye

Proof
: on walleye's switched root: getent passwd messagebus answers and rc-service dbus status says started (google-walleye-lab #1534)

About
: agnostic-layer


<a id="osfact-scripts-on-ci-and-older-hosts"></a>
### osfact's script-running build measured on CI runners, and a host-binfmt way for kernels before 6.7

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: Measured 2026-11-30 (lab-tools #603, runs 46480338350, 46481360444, 46483303205): GitHub's ubuntu-24.04 runner (kernel 7.0.0-1020-azure) has subordinate ids, newuidmap and debugfs but refuses unshare until kernel.apparmor_restrict_unprivileged_userns=0 (sudo sysctl), and its mke2fs 1.47.0 refuses a tar for -d, so CI builds e2fsprogs 1.47.2 (checksummed). The CI job 'osfact-scripts' runs root_scripts un-ignored and passes (34 s). The host-binfmt fallback for kernels before 6.7 is not built: no host we use needs it (kernel 6.7+ on the lab and the runner); build it when one does.

Opened
: 2026-11-30

Needs
: build

Device
: google-walleye

Proof
: a lab-tools CI job runs root_scripts un-ignored and passes, or the run's measured refusal is recorded with the way chosen; on a host without per-namespace binfmt_misc, a build either uses the host's registered binfmt or is refused naming what is missing

Rank
: 4

About
: agnostic-layer


<a id="part-word-renames"></a>
### "part" keeps one meaning: [part_builds] to [static_builds], recipe parts to inputs, attended --part to --stage, 85-parts.sh to 85-components.sh

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: Landed lab-tools #597 (2026-11-30): static_builds, [boot.hooks] inputs, attended --stage (stage(), unknown_stage()), 85-components.sh; old words refused naming the new. Labs to rename on their next pin: surya-lab procedures/attended-session.rs (part, unknown_part, --part); walleye's procedures and health runs. Phones holding 85-parts.sh: devlab suite migration removes it.

Opened
: 2026-11-30

Blocked by
: osfact-part-unit

Needs
: build

Device
: google-walleye

Proof
: lab-tools tests and checks pass under the new names; a grep of lab-tools for part_builds, --part and 85-parts finds none; each old name is refused naming the new one

Rank
: 2

About
: agnostic-layer


<a id="osfact-part-variants-and-repeated-device"></a>
### osfact: variants/ (parts, without) of a distribution and --device repeated for one image per device

Project
: linux-phone-oco/lab-tools

Status
: open

Note
: Purpose: one distribution serves several devices and variants without copies, writing one image per device in a single pack. | Design section 7, left out of osfact-part-unit (its item words do not name them). A variant adds parts or leaves out the distribution's own; without of a part another kept part needs is refused; pack with several --device writes OUT/DISTRIBUTION@DEVICE/.

Opened
: 2026-11-30

Proof
: lab-tools osfact tests: a variant adding lab/usb-access equals the lab image; without of a needed part is refused naming both; two --device give two folders

Rank
: 30

About
: agnostic-layer


<a id="osfact-part-checks-against-bases"></a>
### osfact check: a device part named by its component id, topics in the device's kernel list, health ids in the suite, proven run exists

Project
: linux-phone-oco/lab-tools

Status
: open

Note
: Purpose: a device part naming a component, topic, health check or proven run that does not exist is refused by osfact check before it is packed. | Design sections 3 and 9, left out of osfact-part-unit because they read other bases: docs' component list, the lab's kernel/topics.toml, health/suite/checks, test_results. Give osfact check these as files or lists it is handed (no docs dependency in osfact).

Opened
: 2026-11-30

Proof
: lab-tools osfact tests: a part naming a topic outside the list, an unknown health id, a component the device lacks are each refused naming it

Rank
: 30

About
: agnostic-layer


<a id="osfact-parts-root-measured-equal"></a>
### osfact: walleye's root built from its composed parts measured equal, file for file, to today's profile build

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: Measured equal: osfact/tests/parts_root.rs (lab-tools #594, ignored real build, 111 s on the lab host) builds the root from walleye's composed parts and from today's profile and finds 2044 entries (listing and content sums) equal. Both profiles were given the emulator, its pin and per_machine of fixtures alpine.toml, since neither captured profile has them: without per_machine the builds differ in /etc/machine-id only. Not proven from parts: that glue, which walleye-profile-drops-script-glue still carries.

Opened
: 2026-11-30

Needs
: build

Device
: google-walleye

Proof
: the ignored real-build test, comparing the root from walleye's composed parts with today's profile build, passes on the lab host, with its run recorded

Rank
: 1

About
: agnostic-layer


<a id="surya-attended-part-to-stage"></a>
### surya-lab's procedures say stage, not part, on its next lpoco-attended bump

Project
: linux-phone-oco/surya-lab

Status
: done

Note
: lab-tools part-word-renames (lab-tools #597, 2026-11-30): lpoco-attended's --part is --stage (part() is stage(), unknown_part is unknown_stage) and the old words are refused. surya-lab's procedures/attended-session.rs uses part(), unknown_part and --part, so the bump that moves surya's attended pin past #597 renames them in the same change. surya is paused by the author; this waits with it. Done: surya-lab #512 moved attended-session.rs to stage() and unknown_stage on the new runner, and CI now compiles the entry files (read on main 2026-12-23: no part() left).

Opened
: 2026-11-30

Proof
: surya-lab's procedures build against the bumped lpoco-attended, and a grep of procedures/ for part( and --part finds none

About
: agnostic-layer


<a id="release-prs-run-checks"></a>
### lab-tools' release PRs run the checks, then a ruleset requires build-test-lint, commit kinds and osfact foreign root

Project
: linux-phone-oco/lab-tools

Status
: dropped

Note
: Dropped 2026-11-30 by the author: the project has one person, he checks CI green himself and never merges by the GitHub button, so a required-check rule has no use yet; not on the radar until someone else can merge. Was: The author said yes in principle (relayed by the Top Coordinator, 2026-11-30) to requiring the new check "osfact builds a foreign root (scripts in a user namespace)" (lab-tools #603). Snag: release-plz opens its release PRs as github-actions with GITHUB_TOKEN (e.g. #602), which triggers no workflows, so any required check would block every release PR; lab-tools' main has no branch protection today, and land already refuses failing checks. First: release PRs run the checks - release-plz opens its PR with a GitHub App token or a fine-grained token scoped to lab-tools contents and pull requests (never the lab's own admin token, which stays in its mode-600 file and out of CI secrets); creating the App or token and its secret is the author's. Then a ruleset requiring the three checks, written ready; turning it on stays the author's. Not urgent.

Opened
: 2026-11-30

Waits
: the author: a GitHub App or fine-grained token for release-plz, and turning the ruleset on

Proof
: a release PR opened by release-plz shows the three checks run and pass; the ruleset requiring them is on lab-tools' main and a release PR still lands with land --release

Rank
: 20

About
: agent-folder


<a id="osfact-commons-readme-refused"></a>
### osfact 0.16.0 refuses lab-tools' own parts/README.md as a commons part; a parts folder's README is read as its map, not a part

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: Landed lab-tools #613 (osfact tree skips a folder's README.md; tests in osfact/tests/parts.rs failed before, pass after; read back from main 031d1fc). osfact release is the conveyor's release PR. Follow-up for google-walleye-lab: drop the copy-without-README step in tests/host/osfact-pack-env.sh once osfact releases (walleye coordinator records).

Opened
: 2026-11-30

Needs
: build

Device
: google-walleye

Proof
: osfact pack --commons on lab-tools' parts/ at its tag (README.md in place) passes; a test fails on 0.16.0 and passes after; google-walleye-lab's tests/host/osfact-pack-env.sh can drop its copy-without-README step

Rank
: 1


<a id="osfact-machine-id-absent-for-openrc"></a>
### osfact's Alpine (OpenRC) root leaves /etc/machine-id absent, not empty, so dbus-uuidgen --ensure makes it on first boot; empty stays for systemd distributions

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: Landed lab-tools #617, released osfact 0.17.0 (#618): the distribution's per_machine_form (empty by default, absent for alpine); proof: osfact/tests/rootfs_units.rs (settle_per_machine both forms, defaults), rootfs_apk dry run, and CI's real build root_scripts asserts /etc/machine-id absent. The walleye part (dbus starts on the repacked root, google-walleye-lab walleye-root-messagebus-user) is that lane's: it pins osfact 0.17.0 and repacks.

Opened
: 2026-11-30

Needs
: build

Device
: google-walleye

Proof
: a packed Alpine root has no /etc/machine-id and packs twice equal; a systemd distribution's root keeps it empty; on walleye, dbus starts (google-walleye-lab walleye-root-messagebus-user)

Rank
: 1


<a id="osfact-distribution-uses-our-repository"></a>
### osfact: the shared Alpine distribution takes our repository, so the nfc part's neard installs

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: Landed in lab-tools #623: distributions/alpine/distribution.toml has our [[repository]] and no unpackaged neard; the nfc part composes with neard and neard-openrc (osfact/tests/parts.rs, key pinned to packaging/alpine/*.rsa.pub). Left: walleye pack and phone run are walleye's keeper's.

Opened
: 2026-11-30

Needs
: build

Device
: google-walleye

Proof
: lab-tools test: check of walleye's parts with distributions/alpine/distribution.toml passes with the nfc part (neard no longer unpackaged); distribution_only still passes; pack of walleye lists neard and neard-openrc

Rank
: 1

About
: alpine-neard-packaged


<a id="osfact-repeated-paths-by-components"></a>
### osfact compose finds a path repeated across parts by its components, not its string

Project
: linux-phone-oco/lab-tools

Status
: open

Note
: Left by lab-tools #629: Files.by_path compares repeated paths as strings, so /etc//x and /etc/x, or a trailing slash, pass as two files. Next: compare normalized components and refuse the repeat at compose.

Opened
: 2026-12-01

Needs
: build

Device
: google-walleye

Proof
: a compose test where two parts write /etc/x and /etc//x is refused

Rank
: 17

About
: osfact-file-paths-checked


<a id="initramfs-build-refuses-entry-before-folder"></a>
### initramfs build refuses a spec entry listed before its folder, and the generated init writes a failed insmod's errno to /dev/kmsg

Project
: linux-phone-oco/lab-tools

Status
: open

Note
: Purpose: a ramdisk spec mistake is refused on the host and a failed insmod says why, so no phone boot is spent finding it. | From walleye (google-walleye-lab #1653, item walleye-nfc-init-insmod-errno, 2026-12-01): ramdisk.spec made /lib/modules after its children, the kernel's cpio unpack skipped the five NFC module files, insmod got ENOENT and init printed only 'failed' (bringup/src/init.sh). Keeper run 15 (#1649) spent a phone boot on it. Walleye now checks its own spec on the host (procedures/steps ramdisk_spec).

Opened
: 2026-12-01

Proof
: a spec with a file before its parent folder is refused with both named; the generated init's failed insmod line carries the errno in dmesg; tests for both

Rank
: 12


<a id="attended-bounds-binary-tests"></a>
### lpoco-attended's bounds tested at the binary: run_argv and ensure_image cut at a bound, a way back not held to it

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: Done in lab-tools #751, released as lpoco-attended 0.47.29 (#752), read back from main. attended/tests/attended.rs runs examples/library.rs against the stand-ins: a bounded boot's pre_boot gate and its image ensure are cut at the bound naming it and nothing is booted; a bounded way_back command is cut; a way back owed by a cut step runs past that bound. The first two failed first: a boot dropped its bound (decision 2026-12-03-a-boot-step-keeps-the-bound-it-is-given-as-its). Not tested: that the cut command's process is gone (the typed 'the call was cut' is what is asserted).

Opened
: 2026-12-01

Needs
: build

Device
: google-walleye

Proof
: an lpoco-attended binary test of a bounded step whose host command outlasts the bound

About
: attended-bounds-cover-host-commands


<a id="osfact-layer-packing-seam"></a>
### osfact: how lpoco-layer's package formats move in without breaking osfact's seam (no distro name in src/)

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: Closed by orchestration 2026-12-02: its proof (layer/tests pass against osfact's code; no_names_in_source and boundary pass) holds on main (lab-tools #641-#687, checked by the builder of #699). The layer/tests copies stay on purpose. The one real leftover, the systemd firmware unit's ordering on a booted root, moved to osfact-root-deb, the row that boots a systemd root.

Opened
: 2026-12-01

Needs
: build

Device
: google-walleye

Proof
: layer/tests pass against osfact's code; osfact/tests/no_names_in_source.rs and boundary.rs pass

Rank
: 6

About
: image-factory-any-distro-any-phone


<a id="bringup-on-the-composed-base"></a>
### Bring-up on the composed base: each walleye bring-up adds one part to the last proven composition, plus an on-phone check suite silent when well

Project
: linux-phone-oco/docs

Status
: done

Note
: Done 2026-12-01: decision 2026-12-01-bringup-on-the-composed-base (6 points, with what was rejected), research bringup-on-the-composed-base-how-it-stands (material research/bringup/2026-12-01/), test composed-base; lab-tools rows osfact-image-says-its-composition, health-watch-notifies-a-change, health-openrc-after-boot, attended-ask-on-the-device-screen (docs #1135, #1136); walleye's failing check tests/health/base/composed-base.sh with its selftest and rows walleye-composed-base-root-login, -health-in-root, -watch-run, walleye-modem-on-composed-base, walleye-charger-fg-checks-on-the-base, walleye-ufs-topic-on-the-board, walleye-ufs-on-the-base-stage-go; proven list re-ranked behind the touch composed run; U-d5's try dropped (google-walleye-lab #1689, #1690).

Opened
: 2026-12-01

Needs
: research

Device
: google-walleye

Proof
: a decision recorded, backlog filed for walleye and lab-tools, and a failing test that names the composed-base check

Rank
: 1

About
: bringup


<a id="osfact-image-says-its-composition"></a>
### osfact pack writes the image's composition into the root: /usr/share/osfact/composition, a line 'kernel TAG' and one 'part NAME RUN|unproven' per composed part

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: Landed: lab-tools #669. osfact pack writes usr/share/osfact/composition into the root (kernel TAG from [layer.kernel] tag, part NAME RUN|unproven in composed order); proof osfact/tests/composition.rs (7 tests; walleye's check script as fixture passes with one unproven part, fails with two). Left: lift the check into health/suite/checks/base/ (generic composed-base, test row composed-base), and walleye's real pack run (walleye lane).

Opened
: 2026-12-01

Needs
: build

Device
: google-walleye

Proof
: osfact tests: an image packed from parts with and without proving runs writes the file with one line per part, sorted as composed, and the kernel tag; the composed-base check run on the packed root's file (with a -proven-N release) passes with one unproven part and fails with two

Rank
: 1

About
: bringup


<a id="health-watch-notifies-a-change"></a>
### lpoco-lab watch publishes a change of the phone's health (a regression, or well again) through the notify file lpoco-attended uses; nothing when well

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: Landed in lab-tools #679 (732ef8a): watch publishes one ntfy message on a regression (naming the failing checks) and one on well again, keyed by the failing checks, not the run stamp; proof tests on fake reports pass. Not yet run on a real phone.

Opened
: 2026-12-01

Needs
: build

Device
: google-walleye

Proof
: watch tests on fake reports: well then well publishes nothing; well then a failing baseline check publishes one message naming it; the same failure again publishes nothing; well again publishes one; no notify file: the journal line only, said once at start

Rank
: 4

About
: bringup


<a id="health-openrc-after-boot"></a>
### lpoco-health runs once after boot under OpenRC (an -openrc service or local.d script in the package), as lpoco-health.timer does under systemd

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: Landed lab-tools #676: lpoco-health after-boot (waits LPOCO_HEALTH_SETTLE, 120, then runs once), health/suite/lpoco-health.initd, the -openrc subpackage; proofs health/tests/after_boot.rs and osfact/tests/packaged_health_openrc.rs. Not run on OpenRC itself: whether rc-status shows crashed after the run is unchecked; takes effect on the next lpoco-health release.

Opened
: 2026-12-01

Needs
: build

Device
: google-walleye

Proof
: the Alpine package holds the OpenRC script; a packed Alpine root with it enabled lists it in default; a host test of the script waits its settle time (shortened by an environment value) and runs the runner once

Rank
: 3

About
: bringup


<a id="attended-ask-on-the-device-screen"></a>
### lpoco-attended step: ask a person on the device's own screen (its tty), one step at a time, judge each by a condition with a bound, show pass or fail on the screen

Project
: linux-phone-oco/lab-tools

Status
: open

Note
: Purpose: guided tests like walleye's touch test ask a person on the phone's own screen through one shared step any lab can use. | Decision 2026-12-01-bringup-on-the-composed-base (point 4). Lifted from walleye-touch-guided-test (google-walleye-lab) once its run passes on the phone (2026-11-19-procedures-chain-small-device-agnostic-steps: a lane's step moves to the library when proven and a second use comes). The tty and connection come from device.toml; ask_author by ntfy stays for 'the run is ready'.

Opened
: 2026-12-01

Waits
: google-walleye-lab walleye-touch-composed-guided-run passing

Waits kind
: none

Device
: google-walleye

Proof
: lpoco-attended tests: the step writes each ask to a fake tty in order, passes a step whose condition holds within its bound, fails and shows it when the bound passes, and its dry run names every ask

Rank
: 30

About
: bringup


<a id="bringup-steps-done-on-the-base"></a>
### A bring-up step names its topic, and is done only when that topic is on the proven list and its check passes on the composed base

Project
: linux-phone-oco/docs

Status
: done

Note
: Landed in docs #1149: step record takes --topic; done of a topic needs proven/N on [lists.proven] (bin/test-steps-contract.sh). Left, walleye's: its coordinator re-judges every done step against the base and files the walleye row; a claim with no --topic is not held to the rule.

Opened
: 2026-12-01

Needs
: build

Device
: google-walleye

Proof
: a records test: step-status done with proven_on an image name is refused; with proven/N whose list holds the step's topic it is taken

Rank
: 5

About
: bringup-steps


<a id="health-lift-composed-base-check"></a>
### lpoco-health: the composed-base check lifted into health/suite/checks/base/ from walleye's tests/health/base/composed-base.sh

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: Landed in lab-tools #672: health/suite/checks/base/96-composed-base.sh, [health] composed_kernel_mark -> COMPOSED_KERNEL_MARK; proof health/tests/composed_base.rs (one unproven passes, two fail) and osfact/tests/composition.rs now run the suite check. Left for walleye's lane: [health] composed_kernel_mark = "-proven-" in its device.toml and dropping tests/health/base/composed-base.sh (until then the check skips on walleye).

Opened
: 2026-12-01

Needs
: build

Device
: google-walleye

Proof
: a health suite test runs it on osfact's composition file: passes with one unproven part, fails with two

Rank
: 2

About
: bringup


<a id="osfact-tests-share-paths"></a>
### osfact's tests take the manifest dir and the shared Alpine distribution from one helper, tests/common/mod.rs

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: Landed in lab-tools #699: osfact/tests/common/mod.rs has manifest(), alpine_file(), distribution_file(NAME); 16 test files use it, local manifest() copies gone. schema.rs keeps its table of every distribution file; fixtures() copies and other env! uses stay (a possible sweep).

Opened
: 2026-12-01

Needs
: build

Device
: google-walleye

Proof
: no osfact test spells distributions/alpine/distribution.toml or defines manifest() outside tests/common/mod.rs; cargo test -p osfact passes

Rank
: 20

About
: osfact-layer-packing-seam


<a id="notify-one-copy"></a>
### One notify writer in lab-tools: devlab publishes through lpoco-attended's notify code, its copy in devlab/src/notify.rs removed

Project
: linux-phone-oco/lab-tools

Status
: dropped

Note
: Dropped 2026-12-02 by orchestration: decision 2026-12-02-devlab-keeps-its-publish-only-notify-copy. Built on branch builder/notify-one-copy (lab-tools a734ba0, not landed).

Opened
: 2026-12-01

Needs
: build

Device
: google-walleye

Proof
: devlab has no notify.rs of its own; the watch's notify tests (lab-tools #679) and attended's notify tests pass

Rank
: 21

About
: health-watch-notifies-a-change


<a id="step-done-names-its-topic"></a>
### A done claim of a kernel bring-up step without --topic is refused, once walleye's steps all name theirs

Project
: linux-phone-oco/docs

Status
: open

Note
: Left by docs #1149: the composed-base rule holds only when a claim names --topic; a done claim without it passes. Once walleye has re-judged its done steps and named each step's topic (its own row), make --topic required for a done claim of a step that has a kernel part, so the rule cannot be stepped around. Waits on walleye's re-judge.

Opened
: 2026-12-01

Waits
: walleye's re-judge of its done steps with topics named (google-walleye-lab)

Waits kind
: none

Needs
: build

Device
: google-walleye

Proof
: bin/test-steps-contract.sh: a done claim of a kernel step without --topic is refused

Rank
: 7

About
: bringup-steps


<a id="console-readable-on-any-device"></a>
### A readable console on any device osfact composes: its scale chosen from the device's own data, with what the ecosystem has

Project
: linux-phone-oco/docs

Status
: done

Note
: Answered: decision 2026-12-01-console-scale-from-the-panels-own-size-at-boot (research console-readable-inside, console-readable-landscape; hand-over console-readable-on-any-device-how-it-stands). Failing test: lab-tools health check console-readable (#689). Next: lab-tools console-scale-step, then osfact-part-console-readable; walleye walleye-console-readable-read-today and walleye-console-readable-composed (google-walleye-lab #1720).

Opened
: 2026-12-01

Needs
: research

Device
: google-walleye

Proof
: a decision recorded, rows filed for lab-tools and walleye, and a failing test that a composed walleye root's console has at least a stated physical glyph height

Rank
: 8

About
: agnostic-layer


<a id="console-scale-step"></a>
### The console-scale step: at boot, the console font from the panel's own physical size in DRM (phoc's rule), set with kbd and Terminus on every VT

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: Landed in lab-tools #691: lpoco-ffs-acm's console-scale bin (rule.rs phoc's rule, fbdev.rs FBIOGET_VSCREENINFO, argenv cli); host tests ffs-acm/tests/console_scale.rs seen failing first, then passing; real run on this host's monitor read 530x300 mm 1920x1080 -> scale 1. Left: the osfact part console/readable that carries it (osfact-part-console-readable), then console-readable on walleye's composed root (walleye keeper).

Opened
: 2026-12-01

Needs
: build

Device
: google-walleye

Proof
: host tests, failing first: 62x110 mm at 1080x1920 gives scale 3 and setfont -d ter-v24n; 0x0 mm and 160x90 give scale 1 and ter-v16n; a 4x dense panel gives ter-v32n doubled; then console-readable passes on walleye's composed root

Rank
: 1

About
: console-readable-on-any-device


<a id="osfact-part-console-readable"></a>
### The commons osfact part console/readable: kbd, font-terminus, libdrm-tests and the console-scale step with its service, for any distribution

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: Landed lab-tools #693: parts/console/readable.toml (kbd, font-terminus, libdrm-tests, lpoco-console-scale; service; health console-readable), packaging/console-scale (APKBUILD, OpenRC script, conveyor.toml), a manual Packages job on lpoco-ffs-acm-v tags; osfact/tests/console_readable.rs and osfact check pass. Left: deliver the apk (item lpoco-console-scale-delivered) and walleye's own compose + health run (walleye lane).

Opened
: 2026-12-01

Blocked by
: console-scale-step

Needs
: build

Device
: google-walleye

Proof
: osfact check passes on the commons tree; osfact's parts test composes walleye with console/readable (packages and service in the resolved image); then the health check console-readable passes on walleye's composed root

Rank
: 2

About
: console-readable-on-any-device


<a id="kmscon-auto-size-from-physical-size"></a>
### Propose to kmscon: its automatic font size from the connector's physical size (phoc's rule), so our console part can move to kmscon

Project
: linux-phone-oco/docs

Status
: open

Note
: kmscon 10.1.2 terminal_get_auto_font_size sizes by pixels only (18 px, 1.0 mm on walleye) and removed its dpi option (#360). Decision 2026-12-01-console-scale-from-the-panels-own-size-at-boot names kmscon the later home. Only with the author's word: an issue or patch at github.com/kmscon/kmscon; then the part moves when Alpine carries kmscon in main. 2026-12-23: not waiting on the author - he posted the issue (kmscon/kmscon#650) and the reply of 2026-12-03 (upstream/kmscon/kmscon-auto-size-from-physical-size/REPLY-DRAFT.md); next is ours: read #650 for the maintainer's answer and, as asked there, prepare the PR as finished, tested text; only its posting is his.

Opened
: 2026-12-01

Proof
: the proposal recorded as an upstream item with its reply; console-readable passes on walleye with kmscon in place of the step

Rank
: 20

About
: console-readable-on-any-device


<a id="docs-release-prs-land-by-timer"></a>
### docs' release PRs land by the release timer, as lab-tools' do

Project
: linux-phone-oco/docs

Status
: done

Note
: docs' release PR 0.21.0 (#768) sat open from 2026-11-23 to 2026-12-01 and blocked walleye's re-judge (google-walleye-lab #1728) until orchestration landed it by hand. The 5-minute release timer lands only lab-tools' release PRs. Add docs (release-please) to it in lab-machine's lab.toml / bin/land. Also open and stale: ikb bump PRs #838 and #865 ('this base changed a followed file') and dependabot #557. Seen 2026-12-09 (orchestration, read only): #211 is in (lab.toml [releases] names docs) and lpoco-host-releases.timer runs every 5 minutes, but every run since the journal starts (2026-12-08 01:17) says 'docs: left alone (detached)' - the shared clone ~/Projects/linux-phone-oco/docs is not on main. Its reflog: on main until 2026-12-02 12:46, then on build/tad-0.7.1, then build/tad-0.8.0 (2026-12-07 02:30, tad-engine's tad-update-pins job committing 'build: tad 0.8.0', #1286) and left detached at origin/main 4e4cc61 (2026-12-07 06:23). So release 0.22.0 (#1205, opened 2026-12-02) sat until orchestration ran land --release by hand on 2026-12-09. The class: a pin job that works in a shared clone leaves it off main, and the releases and clones timers then skip it. Next: tad-update-pins works in its own worktree (tad-engine's owner), and the clone is put back on main by its keeper. 2026-12-09: the Top put the clone back on main (f8fff88); the timer's next run (12:39) said 'docs: no release PR'. Routed to tad-engine: its backlog update-pins-in-its-own-worktree (creation-guidelines/tad-engine #103). 2026-12-09: tad-engine's side landed - creation-guidelines/tad-engine #104 (14d7bbf, decision 2026-12-09-update-pins-in-a-worktree-of-its-own): bin/update-pins.sh only fetches in a follower's shared clone and bumps in build/tad-VERSION under the worktree home, removed when its turn ends; tad/tests/update_pins.rs holds that the clone stays on its branch and clean. Proof seen 2026-12-13 (lab-tools-builder, read only): release PR #1334 (chore(main): release 0.23.0) was opened 2026-12-12T22:20:57Z and merged 22:30:50Z, 9 min 53 s later; the lab host's journal of lpoco-host-releases.service says at 23:30:53 local 'docs: release PR #1334 (release-please--branches--main) landed', and the next run 'docs: no release PR'. No hand run. Done.

Opened
: 2026-12-01

Needs
: build

Device
: google-walleye

Proof
: a docs release PR opened on main is landed by the timer within 10 minutes

Rank
: 3

About
: agent-folder


<a id="lpoco-console-scale-delivered"></a>
### Deliver the lpoco-console-scale apk: a real pkgver and sha512 in packaging/console-scale/APKBUILD, then a manual Packages run on the lpoco-ffs-acm-v tag

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: Delivered 2026-12-01: lab-tools #695 (pkgver 0.59.13, sha512 of the tag's archive), Packages run 46757941825 on lpoco-ffs-acm-v0.59.13; the signed index (alpine/v3.24/lab-tools/aarch64) lists lpoco-console-scale and -openrc at 0.59.13-r0. The recipe lags main: a later release needs its own pkgver/sum bump and a manual run.

Opened
: 2026-12-01

Needs
: build

Device
: google-walleye

Proof
: apk search lpoco-console-scale in the signed repository lists it with its -openrc subpackage

Rank
: 1

About
: console-readable-on-any-device


<a id="device-layer-pin-bumped-by-rhizoid"></a>
### A lab's device-layer pin moves by itself after each docs release: rhizoid bump handles the graph's [[layer]] edge

Project
: linux-phone-oco/docs

Status
: open

Note
: Seen 2026-12-01: google-walleye-lab and surya-lab pin docs' device layer at 0.18.0 (devicebase.toml version) while docs released 0.21.0; walleye's proven-list re-judge sat blocked two turns on it (walleye-device-layer-to-docs-0-21-0), and the last bump was a hand run of ideal-knowledge-base's bin/follow.sh. docs' rhizoid.graph.toml already declares the edge ([[layer]] pin = devicebase.toml, owner docs, part device-layer/tables.toml, followers surya-lab, google-walleye-lab, device-template). But the hourly rhizoid-bump bumps only kind tool and kind slice pins: its run of 2026-12-01 20:15 lists pins 1-15, none of kind layer, and rhizoid status reports the layer pins as current at 0.18.0 although 0.21.0 exists (it compares the marked part to the pinned release, not to the latest). So the fix is rhizoid's (git-rhizoid/rhizoid): status says a layer pin is behind its owner's latest release, and bump opens the pin-moving PR for a [[layer]] edge (lay the marked part as rhizoid follow does, set devicebase.toml version), landed by the follower's checks like a tool bump. Routed to the rhizoid coordinator by the Top. Also seen in the same run: docs' own idealkb slice is behind (0.27.0; bump PRs docs #838 and #865 open), and walleye's osfact pin is refused for copies of its tag in 7 files.

Opened
: 2026-12-01

Waits
: git-rhizoid/rhizoid: rhizoid bump and status for kind layer (its coordinator's work)

Waits kind
: none

Needs
: build

Device
: google-walleye

Proof
: after a docs release, rhizoid-bump opens a PR in each [[layer]] follower moving devicebase.toml's version, and status says behind until it lands

Rank
: 4

About
: agent-folder


<a id="lab-tools-apks-follow-releases"></a>
### lab-tools' apks follow its releases by themselves: pkgver and sha512 set and the Packages job run on each release tag, no hand bump

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: Landed in lab-tools #697 (e8f6eb2): Packages takes the lpoco-ffs-acm-v tag on a Release run's commit; test lpoco/tests/packages_follow_release.rs runs the tag step in a tagged repository. Proof's last part (signed index lists console-scale at the new version) is seen at the next family release; the conveyor already sets pkgver and runs abuild checksum per tag.

Opened
: 2026-12-01

Needs
: build

Device
: google-walleye

Proof
: after a lpoco-ffs-acm release with no hand step, the signed index lists lpoco-console-scale at that release's version

Rank
: 5

About
: lpoco-console-scale-delivered


<a id="lpoco-health-apk-in-our-repository"></a>
### lpoco-health and lpoco-health-openrc are apks in our repository, following releases like console-scale, for a root to carry its own health suite

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: The apks were already in the signed index (lpoco-health and lpoco-health-openrc 0.59.16, read 2026-12-02, built from packaging/alpine); the part half landed in lab-tools #701: the commons part health/suite (parts/health/suite.toml), test osfact/tests/health_suite.rs. Left, walleye's: google-walleye-lab row walleye-composed-base-health-in-root names the part health/suite in its profile.

Opened
: 2026-12-02

Needs
: build

Device
: google-walleye

Proof
: the signed index alpine/v3.24/lab-tools/aarch64 lists lpoco-health and lpoco-health-openrc at the release's version; osfact check passes for a profile naming the health part

Rank
: 1

About
: bringup-on-the-composed-base


<a id="osfact-deb-pins-keyring-repository"></a>
### osfact's Debian roots: pins that last, the keyring as a package, and our own deb repository

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: Done in lab-tools #713 (2026-12-02): [[pin]] kept = URL (mirror first, kept copy second, the failure names every URL); the keyring is the pinned debian-archive-keyring .deb, its etc/apt/trusted.gpg.d the mmdebstrap --keyring dir (CI osfact-deb passed with no host keyring); a deb [[repository]] (suite, components, .asc key) is an extra source line and its key a file in that dir. Proof: osfact/tests/deb_pins_keyring_repository.rs. Left: osfact-deb-publish-kept-and-repository.

Opened
: 2026-12-02

Needs
: build

Device
: google-walleye

Proof
: CI osfact-deb: a pinned .deb fetched from our kept copy when the pool moved; the keyring taken from its package; a part naming one of our .deb packages composes into the root

Rank
: 11

About
: osfact-root-deb


<a id="lpoco-awake-openrc"></a>
### lpoco-awake has an OpenRC form: a script in lpoco-health-openrc, a commons part carrying it, and 93-awake.sh asking rc-service when systemctl is absent

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: Landed lab-tools #715 (main 5e5807a2): lpoco-awake.initd (supervise-daemon), part health/awake, alpine [names.packages] lpoco-awake=lpoco-health, service_state in lib.sh, 93-awake.sh asks rc-service. Proof: health/tests/awake_openrc_check.rs, osfact/tests/packaged_awake_openrc.rs. Reaches the phone with the next lpoco-health release.

Opened
: 2026-12-02

Needs
: build

Device
: google-walleye

Proof
: lab-tools tests: the -openrc package holds the lpoco-awake script; 93-awake.sh on a host without systemctl reads rc-service; osfact check passes for a profile naming the part

Rank
: 1

About
: bringup-on-the-composed-base


<a id="osfact-deb-publish-kept-and-repository"></a>
### Publish our deb repository and the kept copy of the pinned debs, and make our key reach the finished root

Project
: linux-phone-oco/lab-tools

Status
: open

Note
: Purpose: a finished Debian root installs our packages from our signed repository, and the pinned debs it is built from stay fetchable. | Orchestration, 2026-12-02: the place and the signing key are not new asks of the author - our apk repository is already signed and published by the conveyor (linux-package-distribution-oco: signing container, pages). A signed deb repository is the conveyor's deb lane (row conveyor-deb-lane); this row waits on it. The kept pin copies go where the conveyor publishes.

Split from osfact-deb-pins-keyring-repository (lab-tools #713). (1) Upload the pinned debs (qemu-user, debian-archive-keyring) where kept = points (decide the place: pages of lab-tools or a release). (2) Publish a signed deb repository as alpine/v3.24/lab-tools is for apk (needs a signing key: a secret, the author's call). (3) Known limit from review: our key sits in the --keyring dir, visible to apt only while mmdebstrap runs (mmdebstrap(1) --keyring); the finished root lists our repository but may not trust it - add [signed-by=/etc/apt/keyrings/NAME] to the source line and copy the key into the root, proved on CI. (4) The keyring's pool component is the first listed repository: name it if a profile orders them otherwise.

Opened
: 2026-12-02

Blocked by
: conveyor-deb-lane

Needs
: build

Device
: google-walleye

Proof
: a root built with the pool's qemu-user .deb gone still builds from the kept copy; our repository's index is served signed and a part's package installs from it; apt in the built root trusts our repository

Rank
: 16

About
: osfact-root-deb


<a id="debian-as-walleye-base"></a>
### Debian as walleye's second supported base beside Alpine, and whether it should become the first: the trade-offs measured on our phones

Project
: linux-phone-oco/docs

Status
: done

Note
: Done 2026-12-02: research debian-as-walleye-base-measured, decision 2026-12-02-walleye-debian-beside-alpine-first-on-a-measure (Debian beside Alpine now; first when its root reports on walleye no worse than Alpine's), the Debian rows re-ranked (lab-tools: lpoco-health-and-ours-as-deb 11, osfact-check-sees-a-distribution-gap 12, osfact-root-deb 13, osfact-walleye-two-distros 14, conveyor-deb-lane 15, osfact-deb-publish-kept-and-repository 16; walleye: walleye-usb-access-base-neutral 13, walleye-debian-root-deb-parts 14, walleye-debian-root-boots-and-reports 23), and the failing test google-walleye-lab tests/host/osfact-debian-profile.sh (#1774).

Opened
: 2026-12-02

Needs
: research

Device
: google-walleye

Proof
: a decision recorded with what was rejected, the named rows re-ranked, and a failing test

Rank
: 2

About
: base-distro


<a id="lpoco-health-and-ours-as-deb"></a>
### lpoco-health, lpoco-console-scale and neard packed as .deb for trixie arm64 by nfpm, beside their apks, each with its systemd unit (console-scale gains one)

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: Landed lab-tools #719: packaging/deb nfpm configs, systemd units for console-scale and neard, osfact/tests/packaged_deb.rs (real half: pack for amd64 + install each in clean debian:trixie, units and ExecStart paths listed, neard libs resolve). Not run: arm64 pack (needs cross-built binaries and an arm64 neard build). Gaps: Debian has no font-terminus (console-terminus), so console/readable cannot install on Debian until osfact's debian names map it; neard has no -dev/-doc split.

Opened
: 2026-12-02

Needs
: build

Device
: google-walleye

Proof
: a lab-tools test: each .deb installs with dpkg -i in a clean debian:trixie container and lists its unit (lpoco-health.service and .timer, lpoco-awake.service, lpoco-console-scale.service, neard.service); osfact composes health/suite, health/awake and console/readable for distributions/debian with no OpenRC file

Rank
: 11

About
: osfact-root-deb


<a id="osfact-check-sees-a-distribution-gap"></a>
### osfact check refuses a composition a distribution cannot build: a part's [[file]] only another init reads (etc/conf.d, etc/init.d, etc/runlevels under systemd), and a package the distribution's index and --built do not hold

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: Done 2026-12-03. File half: lab-tools #753 (osfact 0.35.0), decision 2026-12-03-an-init-s-read-paths-are-the-folders-it-alone. Package half: lab-tools #755, osfact check --distro FILE --index FILES; proof osfact/tests/index_holds.rs neard_is_refused_in_trixie_when_its_indexes_are_given (reads trixie's main and non-free-firmware arm64 indexes from the archive: neard alone refused, qrtr-tools and the distribution's own packages held; ignored locally, passed 2026-12-03 on the lab host and in CI's osfact-deb job) and seven tests on whole captured indexes. Decision 2026-12-03-check-reads-the-indexes-it-is-given (given, never fetched; the proof's '--built' is our repository's index as one more file). For the walleye lane, in its own base: its lab's osfact check with distributions/debian can now be given trixie's indexes and ours; lab/usb-access (etc/conf.d/dnsmasq) is still the lane's to make neutral.

Opened
: 2026-12-02

Needs
: build

Device
: google-walleye

Proof
: lab-tools osfact test init_reads.rs the_debian_gap_is_refused_naming_the_file_only_openrc_reads passes un-ignored (osfact check of walleye's lab/usb-access with distributions/debian refuses etc/conf.d/dnsmasq naming openrc and systemd), and a test that a neutral name the distribution's index does not hold (neard in trixie) is refused when the index is given

Rank
: 13

About
: osfact-root-deb


<a id="typed-system-relations"></a>
### Research: the relations between systems (init, package manager, distribution, device) as typed data in osfact, asked by tests instead of re-derived from strings in shell

Project
: linux-phone-oco/docs

Status
: done

Note
: Done 2026-12-02: research typed-system-relations-osfact-is-the-model, decision 2026-12-02-system-relations-are-osfact-s-typed-model; lab-tools items osfact-check-sees-a-distribution-gap (first relation, failing test #717), osfact-file-names-its-reader, osfact-composition-as-data, osfact-verify-root. Shell refactor order in the research material, section 5.

Opened
: 2026-12-02

Needs
: research

Device
: google-walleye

Proof
: lab-tools osfact test the_debian_gap_is_refused_naming_the_file_only_openrc_reads: osfact check of walleye's fixture parts with distributions/debian refuses etc/conf.d/dnsmasq of lab/usb-access, naming the init that reads it

About
: agnostic-layer


<a id="osfact-model-askable"></a>
### osfact can be asked its model: a composition's files, services and their wiring per init, by a command (JSON) and as a documented library use for tests

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: Opened 2026-12-02 from research agents-route-around-the-model and decision 2026-12-02-ask-the-model-raise-the-gap (grenudi/ideal-agent): walleye's osfact-alpine/debian-profile.sh re-read parts' TOML with grep and sed because no command answers what a composition writes; osfact's lib (part, tree, compose, initsys) is public but nothing tells a test it may use it. Next: a command such as osfact show --device --distro --with (JSON) over compose, and the README's map saying how a test depends on osfact at the pinned tag.

Opened
: 2026-12-02

Needs
: build

Device
: google-walleye

Proof
: a lab-tools test asks a composition of walleye's parts for its files and services and gets osfact's own answer

Rank
: 11

About
: osfact-typed-data-and-check


<a id="osfact-check-knows-init-files"></a>
### osfact check knows which files each init reads (OpenRC's etc/conf.d, init.d, runlevels; systemd's units, presets) and refuses a part composed for one init that writes a file only another reads

Project
: linux-phone-oco/lab-tools

Status
: open

Note
: Purpose: osfact refuses a file only another init reads, so walleye's regex test can ask osfact instead (walleye-profile-tests-ask-osfact waits on it). | Opened 2026-12-02 from research agents-route-around-the-model and decision 2026-12-02-ask-the-model-raise-the-gap (grenudi/ideal-agent): the relation 'a file only OpenRC reads' lives today as a regex in walleye's tests/host/osfact-debian-profile.sh; it belongs in the init adapter (initsys), beside the wiring it already models.

Opened
: 2026-12-02

Proof
: osfact check refuses parts/lab/usb-access.toml composed with the Debian distribution, naming etc/conf.d/dnsmasq and the init that reads it

Rank
: 20

About
: osfact-typed-data-and-check


<a id="walleye-profile-tests-ask-osfact"></a>
### walleye's osfact profile tests (alpine, debian) become one Rust test that asks osfact's model instead of re-reading parts' text

Project
: linux-phone-oco/google-walleye-lab

Status
: dropped

Note
: Opened 2026-12-02 from research agents-route-around-the-model and decision 2026-12-02-ask-the-model-raise-the-gap (grenudi/ideal-agent). Rust first where osfact's model applies; waits on osfact being askable. Handed 2026-12-23 to google-walleye-lab's own base: its coordinator files it there if still true. Filed in google-walleye-lab's base (#2119, rank 13).

Opened
: 2026-12-02

Blocked by
: osfact-model-askable,osfact-check-knows-init-files

Proof
: the Rust test fails today at usb-access's etc/conf.d/dnsmasq through osfact check, and tests/host/osfact-*-profile.sh are gone

About
: osfact-typed-data-and-check


<a id="briefs-and-decisions-say-tests-are-rust"></a>
### The lanes' briefs and decisions stop reading as a shell carve-out: walleye-builder's line names tests and shell logic as surya-builder's does; 'shell for readings' and tests/host as the scripts' home amended to phone-side readings and glue

Project
: linux-phone-oco/docs

Status
: open

Note
: Purpose: builders read the briefs and decisions as meant - tests and logic in Rust, shell only for phone-side readings and glue - not as a shell carve-out. | Opened 2026-12-02 from research agents-route-around-the-model and decision 2026-12-02-ask-the-model-raise-the-gap (grenudi/ideal-agent): surya-builder's brief says 'no new Python or shell logic' (3 logic scripts since 2026-11-19), walleye-builder's 'any program in Rust' (109). Decisions 2026-11-17-health-checks-shell-and-rust ('shell for readings') and 2026-11-18-workarounds-read-as-one (point 4) were read as a carve-out. Orchestration's to decide and land.

Opened
: 2026-12-02

Proof
: ideal-agent-linux-phone-oco/builder.md's walleye line says no new shell logic, tests included; an amending decision on main

Rank
: 20

About
: rust-with-argenv


<a id="walleye-shell-logic-to-rust"></a>
### Refactor all of walleye's logic-in-shell scripts (tests/host, tests/ci, build/, bin/) into the proper form, after the typed-relations decision; no new one added (CI: ideal-agent shell-logic --since the base)

Project
: linux-phone-oco/google-walleye-lab

Status
: dropped

Note
: Opened 2026-12-02 from research agents-route-around-the-model (grenudi/ideal-agent); made a full refactor the same day. The author, 2026-12-02 (relayed by the Top Coordinator): "after that que a refactor of all the shell cruft they made into proper way to do what they did". Starts after that research's decision, and follows it; osfact's tests first (walleye-profile-tests-ask-osfact). Shell stays only for readings on the phone (decision 2026-11-17-health-checks-shell-and-rust), marked '# shell-logic: phone-side'; everything else with logic is refactored in the form that decision sets, not a gradual move. Walleye's AGENTS.md examples (sh tests/host/*.sh) are rewritten with the scripts. Handed 2026-12-23 to google-walleye-lab's own base: its coordinator files it there if still true. Filed in google-walleye-lab's base (#2119, rank 13).

Opened
: 2026-12-02

Waits
: the decision of research 'Typed relations between systems' (session local_67a86827-ef22-4f7e-9e8a-72bde9e16a04): how osfact exposes its model for tests

Blocked by
: walleye-profile-tests-ask-osfact

Proof
: ideal-agent shell-logic in walleye: every .sh with logic is phone-side (199 of 222 carried logic on 2026-12-02), and --since origin/main passes in CI

About
: rust-with-argenv


<a id="lab-tools-shell-logic-to-rust"></a>
### Refactor all of lab-tools' logic-in-shell scripts into the proper form, after the typed-relations decision; no new one added (CI: ideal-agent shell-logic --since the base)

Project
: linux-phone-oco/lab-tools

Status
: open

Note
: Opened 2026-12-02 from research agents-route-around-the-model (grenudi/ideal-agent); made a full refactor the same day. The author, 2026-12-02 (relayed by the Top Coordinator): "after that que a refactor of all the shell cruft they made into proper way to do what they did". Starts after that research's decision, and follows it. Shell stays only for readings on the phone (decision 2026-11-17-health-checks-shell-and-rust), marked '# shell-logic: phone-side'; everything else with logic is refactored in the form that decision sets, not a gradual move.

Opened
: 2026-12-02

Waits
: the decision of research 'Typed relations between systems' (session local_67a86827-ef22-4f7e-9e8a-72bde9e16a04): how osfact exposes its model for tests

Waits kind
: none

Proof
: ideal-agent shell-logic in lab-tools: every .sh with logic is phone-side (24 of 30 carried logic on 2026-12-02), and --since origin/main passes in CI

Rank
: 30

About
: rust-with-argenv


<a id="docs-shell-logic-to-rust"></a>
### Refactor all of docs' logic-in-shell scripts into the proper form, after the typed-relations decision; no new one added (CI: ideal-agent shell-logic --since the base)

Project
: linux-phone-oco/docs

Status
: open

Note
: Opened 2026-12-02 from research agents-route-around-the-model (grenudi/ideal-agent). The author, 2026-12-02 (relayed by the Top Coordinator): "after that que a refactor of all the shell cruft they made into proper way to do what they did". Starts after that research's decision, and follows it. Shell stays only for readings on the phone (decision 2026-11-17-health-checks-shell-and-rust), marked '# shell-logic: phone-side'; everything else with logic is refactored in the form that decision sets, not a gradual move.

Opened
: 2026-12-02

Blocked by
: docs-record-tests-form

Proof
: ideal-agent shell-logic in docs: no .sh with logic left that is not phone-side (34 of 36 carried logic on 2026-12-02), and --since origin/main passes in CI

Rank
: 19

About
: rust-with-argenv


<a id="osfact-file-names-its-reader"></a>
### osfact: a part's [[file]] names the program that reads it (reads_by, a neutral package), and check refuses a file whose reader the distribution does not install

Project
: linux-phone-oco/lab-tools

Status
: in-progress

Note
: Purpose: a part's file that the distribution installs no reader for is refused by check, not placed silently in a root where nothing reads it. | The first piece is on main, for the programs that set an interface's address: lab-tools #858 (main fa69d1de), released as osfact 0.53.0. Decision 2026-12-23-a-part-says-an-address-the-distribution-who-sets-it. It settles the first case without a reads_by word: a part that says an address places no file.
Proof 2026-12-23, offline on the lab machine: a real Debian root with the part, verify --root says networkd is enabled and its wait-online unit masked; walleye's present device.toml and parts compose on Alpine unchanged.
Left: reads_by for files of any other program. Look first whether a second case has come; walleye's osfact-debian-profile.sh step 5 can ask osfact once walleye takes this release.
Looked 2026-12-23 on main of lab-tools (c626e13b), google-walleye-lab and surya-lab: no second case has come. Every [[file]] a part places has its reader in that part's own packages or in lpoco-health's package: etc/dnsmasq.conf beside packages = [dnsmasq], etc/lpoco-health/health.env and the device checks, root/.ssh/authorized_keys, surya's usr/lib/sysctl.d. The proof still names etc/network/interfaces, which no part places since #858: write a new proof when a case comes.

Opened
: 2026-12-02

Blocked by
: osfact-check-sees-a-distribution-gap

Needs
: build

Device
: google-walleye

Proof
: lab-tools osfact test: lab/usb-access with reads_by = "ifupdown" on etc/network/interfaces composes with a distribution that maps ifupdown and is refused, naming file and reader, when the reader is neither in the parts' packages nor the distribution's base

Rank
: 16

About
: typed-system-relations


<a id="osfact-composition-as-data"></a>
### osfact compose --format json: the resolved composition of device + distribution + parts as data, its schema generated from the types, so tests ask osfact instead of reading parts' TOML

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: Done 2026-12-03, lab-tools #743 (main 90bf820f): osfact compose --device F --distro F [--commons D] [--with PARTS] --format json prints the composition - parts in composed order with each one's packages and services in the distribution's names, every service with its link or preset line, every file with mode and text, ramdisk, kernel asks, health ids; schema osfact/schema/composition.schema.json (osfact schema --kind composition), library osfact::composition::of. Proof: osfact/tests/composition_as_data.rs (11 tests: pinned walleye alpine and debian, schema validation, runs, no kernel tag). Not in the answer: a file's reader - not typed yet; osfact-check-sees-a-distribution-gap and osfact-file-names-its-reader add their field. Debian's pinned parts are core, display, modem only (lab/usb-access and nfc compose there though Debian cannot build them).

Opened
: 2026-12-02

Needs
: build

Device
: google-walleye

Proof
: lab-tools osfact test: compose --format json of walleye's fixture with alpine and with debian equals a pinned expected file, and validates against the published schema (byte-equal to the generated one, as the other kinds)

Rank
: 10

About
: typed-system-relations


<a id="osfact-verify-root"></a>
### osfact verify --root DIR|TARBALL: a built root checked against its composition - packages in the format's database, services switched on in the init's own shape, files present, os-release - printing pass|fail lines

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: Done 2026-12-03, lab-tools #745 (main 8c2723ca): osfact verify --root DIR|TARBALL (--composition FILE | --device F --distro F [--commons D] [--with PARTS]) prints one pass|fail TEST COMPONENT detail line per thing the composition names - root-os-release (ID= the distribution's name), root-package (apk lib/apk/db/installed P:NAME; dpkg var/lib/dpkg/status, Status install ok installed - each pkgformat adapter reads its own, our own stanza reader), root-service (OpenRC: the runlevel link, its target, the init script in the root; systemd: the preset line, the unit in the root's unit path, and systemctl --root is-enabled when the host has it), root-file (present, text the composition's) - status 2 on any fail; links followed inside the root; library osfact::verify::root and root_tree::RootTree. Proof: osfact/tests/verify_root.rs (15 tests) on two captured roots: walleye's kept proven/2 Alpine root slimmed (38 answers pass on the whole root.tar.gz too, 0.26 s) and a debian:trixie container with the Debian composition's packages. Not said: boot, a service starting, a file's mode or owner, preset order across files, sbin/init, the messagebus user, ifup (osfact-file-names-its-reader). NOT KNOWN YET: verify on a Debian root osfact itself built (the lab host has no mmdebstrap). Found: osfact leaves a Debian root's etc/machine-id empty, which machine-id(5) says is not a first boot, so 50-osfact.preset alone switches nothing on - a unit runs only because its package's script enabled it; verify fails a unit that is disabled in such a root. Next: the walleye lane replaces steps (3)-(6) of tests/host/osfact-debian-profile.sh and the root checks of osfact-alpine-profile.sh with one verify call (its coordinator's row).

Opened
: 2026-12-02

Blocked by
: osfact-composition-as-data

Needs
: build

Device
: google-walleye

Proof
: lab-tools osfact test: verify of a fixture root (dpkg status and preset, apk installed and runlevel links) passes, and fails naming the item when a package entry, a wiring or a file is taken away

Rank
: 12

About
: typed-system-relations


<a id="docs-tools-record"></a>
### A record of each tool: what it models (things, relations) and how to ask it - a 'tools' table, its ikb record and query

Project
: linux-phone-oco/docs

Status
: done

Note
: Built: tools table, ikb tool, tad q tools, bin/test-tool-record.sh in make verify (seen failing first), AGENTS.md row. Next: osfact-tools-record, lab-tools-tools-records.

Opened
: 2026-12-02

Needs
: build

Proof
: a docs canon test: ikb tool --project linux-phone-oco/lab-tools --id osfact ... records a row in the tools table (id, project, models, ask, owner, about), a row missing models or ask is refused, and tad q tools --project linux-phone-oco/lab-tools returns it; AGENTS.md's 'linux-phone's own' table names tad q tools

Rank
: 10

About
: typed-system-relations


<a id="osfact-tools-record"></a>
### osfact's record: what it models and how to ask it

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: Recorded: tad q tools --project linux-phone-oco/lab-tools returns osfact (models, ask at osfact-v0.30.2). compose --format json and verify --root to be added to its ask by their own items.

Opened
: 2026-12-02

Blocked by
: docs-tools-record

Needs
: build

Proof
: tad q tools --project linux-phone-oco/lab-tools returns osfact with its models and each ask that exists at its pinned tag (the crate, osfact check; compose --format json and verify --root added by their own items when they land)

Rank
: 10

About
: typed-system-relations


<a id="lab-tools-tools-records"></a>
### Record lab-tools' other tools: what each models and how to ask it

Project
: linux-phone-oco/lab-tools

Status
: open

Note
: Purpose: agents ask each lab-tools tool what it models instead of reading its code, and a tool with nothing to ask shows as a gap for its owner (practice 26). | After osfact's: lpoco, lpoco-attended, devlab, health, manifest, layer, bringup, host, tone, ffs-acm (the workspace members). Each its things and relations and its asking surface (library, command with structured output); a tool with nothing to ask says so - a gap for its owner (practice 26).

Opened
: 2026-12-02

Blocked by
: osfact-tools-record,tools-table-is-the-catalogue-of-owners

Needs
: build

Rank
: 17

About
: typed-system-relations


<a id="docs-record-tests-form"></a>
### The form of a data base's record tests: run by tad/idealkb from data, a Rust test crate beside docs, or other

Project
: linux-phone-oco/docs

Status
: open

Note
: Docs has no Rust home for its record tests, so each builder copies bin/test-*.sh (12 today; docs #1204's test-tool-record.sh is the latest, recorded in ideal-agent#140). Decide the form for a data base's record tests, weighing: (a) a record test that tad/idealkb runs itself from data (a fixture of records and the rows or refusals expected), (b) a Rust test crate beside docs, (c) other. Where tad's or idealkb's side is touched, decide with its owner (session ikb-cli, local_2017aeff-897f-45ae-a575-ab25bc35cbac). Ends in a decision (with what was rejected), a failing test in the chosen form, and the 12 scripts' move on the backlog. After it, docs' proof texts name the form, not "a docs canon test". docs-shell-logic-to-rust is blocked by it.

Opened
: 2026-12-02

Needs
: research

Proof
: a decision with its rejected forms, and one docs record test (test-tool-record's) failing first in the chosen form

Rank
: 18

About
: rust-with-argenv


<a id="ours-as-deb-arm64"></a>
### lpoco-health, console-scale and neard .deb built for arm64 (cross-built binaries, neard built for arm64), each installing in an arm64 trixie root

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: Landed lab-tools #725 (436e818b): osfact/tests/packaged_deb.rs each_deb_installs_in_an_arm64_trixie_under_qemu and CI job osfact-deb-arm64 (qemu-user, nfpm 2.49.0 by sha256), passed on the PR in 9m20s; checks each binary's ELF machine is AArch64. Not yet taken: walleye's pack consuming these through osfact --built (walleye lane).

Opened
: 2026-12-02

Needs
: build

Device
: google-walleye

Proof
: a lab-tools CI job packs the three .deb for arm64 from cross-built binaries and an arm64 neard build, and packaged_deb.rs's install check passes on them in an arm64 trixie container (qemu-user)

Rank
: 11

About
: osfact-root-deb


<a id="osfact-device-proven-composition"></a>
### A device's proven composition as osfact data: its declaration lists each image's parts, each with the run that proved it on that device, commons parts included

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: Landed lab-tools #727 (491c8b22): device.toml [[composition]] distribution + [[composition.part]] name, run; osfact::declaration::Composition, compose::image_declared, pack::compose_image reads it; lpoco-manifest keeps the table unread; schemas regenerated. Proof osfact/tests/device_proven_composition.rs (failing first). Open after it: a distribution typo drops its table silently - check --device should refuse a composition naming no known distribution (follow-up for lab-tools).

Opened
: 2026-12-02

Needs
: build

Device
: google-walleye

Proof
: an osfact test, failing first: walleye's fixture device declares an image whose parts include the commons health/suite with run 26 and console/readable with run 29; compose of that image gives each part its run, a part with no run is 'unproven', and a part the declaration names that no tree holds is refused

Rank
: 10

About
: typed-system-relations


<a id="lpoco-lab-suite-health-watch-take-a-connection"></a>
### lpoco lab suite, health and watch take a connection name (--connection), as lpoco lab phone does, so walleye's root runs read [connections.root]

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: Landed: lab-tools #731 (ace2ead6). suite (all actions), health and watch declare --connection; main.rs already applied Device::on globally, so the change is the declaration. Proof: devlab/tests/transport.rs suite_health_and_watch_reach_the_phone_by_the_named_connection and an_unknown_connection_name_is_refused_naming_the_declared_ones (seen failing first). walleye-composed-base-root-login can go on.

Opened
: 2026-12-02

Needs
: build

Device
: google-walleye

Proof
: a devlab test: lpoco lab suite, health and watch with --connection root read [connections.root] (ssh, key login) of a fixture device.toml, and an unknown connection name is refused naming the declared ones

Rank
: 10

About
: bringup-on-the-composed-base


<a id="osfact-composition-unknown-distribution-refused"></a>
### osfact check --device refuses a [[composition]] whose distribution no distributions/ tree holds, naming the known ones

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: Done in lab-tools #761, read back from main: osfact/tests/composition_distribution_known.rs passes - a fixture device.toml with [[composition]] distribution = "debain" fails osfact check --device naming debain and alpine, archlinux, debian, fedora. Known = the distributions osfact carries (distro::carried(), from the folder) and the one --distro gives (decision 2026-12-03, about typed-system-relations). Left open, not filed: pack and compose still drop a mistyped table silently when check is not run first.

Opened
: 2026-12-02

Needs
: build

Device
: google-walleye

Proof
: an osfact test: a fixture device.toml with [[composition]] distribution = "debain" fails osfact check --device naming debain and the known distributions

Rank
: 14

About
: typed-system-relations


<a id="attended-ask-outlasts-boot-fallback"></a>
### An attended step's ask never races the boot image's 3-minute fallback: a person's answer is waited for, not cut by the phone restarting itself

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: Done 2026-12-03: lab-tools #737 (lpoco-manifest 0.63.0, [images.NAME] self_reboot_hold) and #741 (lpoco-attended 0.47.27, released by #742). A step that asks a person inside the booted image's self_reboot_window first sends the image's hold; with none declared the run is refused at the dry run - the ask belongs before the boot. Proof: attended/tests/ask_in_window.rs (7 tests; an answer one second past the window, on the init's rule scaled to 5 s, still draws). Decision 2026-12-02-a-person-is-never-asked-inside-a-running-self-reboot-window; research attended-ask-races-the-image-s-own-reboot. The 180 s is the image's init, not devlab's watch. Left for walleye's lane when it takes the pin: declare self_reboot_hold = touch /tmp/hold on its images that have it, or move touch-guided's ask before the boot; pmic.rs's hand-sent hold can go.

Opened
: 2026-12-02

Needs
: build

Device
: google-walleye

Proof
: an lpoco-attended test, failing first: an attended step whose answer comes after the boot fallback's window (simulated clock) still draws its test - by the ok asked before the boot, by a window following the step's declared timeout, or by the fallback paused while the ask is open, as decided

Rank
: 9

About
: bringup-steps


<a id="tools-table-is-the-catalogue-of-owners"></a>
### The tools table is the checked catalogue of owners: each ask a command whose answer a check runs, no version in a row

Project
: linux-phone-oco/docs

Status
: open

Note
: Purpose: anyone finds who owns what and asks it by a checked command, with no stale versions in the rows; lab-tools-tools-records waits on it. | From grenudi/one-research row tools-table-is-the-catalogue-of-owners (decision 2026-12-02-one-is-the-join-among-owners). The tools table (docs #1204, #1207) is where each owner says what it owns; today its models and ask are prose and the osfact row carries a stale version (osfact-v0.30.2; latest osfact-v0.31.1). Make ask a command with a declared answer that a check runs; take every version out of the rows (asked of the release or rhizoid's graph). Before lab-tools-tools-records, so the other tools are recorded in the checked form. The check's form follows docs-record-tests-form if it lands first.

Opened
: 2026-12-02

Needs
: build

Device
: google-walleye

Proof
: a docs check refuses a tools row whose ask command does not run or whose answer does not match its declared shape, and no tools row holds a version

Rank
: 15

About
: typed-system-relations


<a id="one-service-declared-once"></a>
### A service declared once in osfact and rendered for each init: no unit and init script written side by side

Project
: linux-phone-oco/lab-tools

Status
: open

Note
: From grenudi/one-research row one-service-declared-once. A service - what runs, when, what it needs - is declared once in osfact and rendered for each init, instead of a unit and an init script written side by side (packaging/console-scale has both today; walleye runs 26 and 27 failed both awake checks on OpenRC). osfact's init adapter already switches a neutral service on per init. Read first: NixOS modular services, finix/sixos, s6-rc's compiled database, Debian's utrans. Offering it upstream needs the author's word.

Opened
: 2026-12-02

Needs
: build

Device
: google-walleye

Proof
: osfact check passes lpoco-awake, lpoco-health and console-scale on both an OpenRC and a systemd composition from one declaration each, and on systemd the rendered unit passes systemd-analyze verify

Rank
: 20

About
: typed-system-relations


<a id="device-facts-as-rows"></a>
### A device's hardware facts as rows the tools ask: devicetree, the udev export, what was measured on the device

Project
: linux-phone-oco/lab-tools

Status
: open

Note
: Purpose: tools ask a device's measured hardware facts as rows, instead of each reading devicetree and udev by itself. | From grenudi/one-research row device-facts-as-rows: a device's hardware facts (the panel's 62x110 mm, which driver bound which node) as rows the tools ask, read on the device. Later: nothing can join such rows to osfact's composition until tad joins another owner's answer (one-research row tad-joins-another-owners-answer, the tad-engine builder's). Precedents: Barrelfish's SKB, osquery table specs, dt-schema, Nura's deviceinfo_schema.toml; a contribution to Nura is the author's word (question nura-deviceinfo-contribution).

Opened
: 2026-12-02

Waits
: tad-engine: tad joins another owner's answer (grenudi/one-research row tad-joins-another-owners-answer)

Waits kind
: none

Proof
: a query answers 'what is the panel's size on walleye' and 'which driver bound which node' from rows read on the device, not from a script

Rank
: 40

About
: typed-system-relations


<a id="osfact-pack-pins-package-versions"></a>
### osfact pack pins the version of every package it installs, so a proven root packs byte-equal from the same inputs later

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: Done 2026-12-03, lab-tools #748 (main 805396b1, read back): a root says the version of every package it holds in usr/share/osfact/packages (kept as OUT/packages), and osfact pack now --pins FILE installs exactly those or stops naming what differs. Proof: osfact's tests/pack_pins_versions.rs, seen failing first; its real pack (ignored, run on the lab host twice): the pinned pack's rootfs.img, root.tar.gz and packages have the first pack's sha256, a moved musl pin stops the pack. The versions are in a file beside the composition, not in it (decision 2026-12-03-a-root-says-its-packages-versions-and-a-pack-is-pinned-to-them). For walleye: every root gains that file, so a proven root's hash changes once; keep OUT/packages with a proven root's inputs and repack with --pins. proven/2's own versions are not recorded anywhere but its kept root (its lib/apk/db/installed), and our repository no longer holds lpoco-health 0.59.28 (item lab-tools-apk-repository-keeps-released-versions). Left: osfact-deb-pack-installs-pinned-versions.

Opened
: 2026-12-03

Needs
: build

Device
: google-walleye

Proof
: osfact's own test, failing first: a pack whose index gains a newer release of a part's package still installs the pinned version and is byte-equal to the earlier pack; the pinned versions are written into the root's composition

Rank
: 12

About
: osfact-boot-and-pack


<a id="osfact-systemd-root-first-boot-applies-presets"></a>
### osfact's systemd root boots as a first boot, so its preset switches its services on

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: Done by lab-tools #757 (main 3d97f9ab), decision 2026-12-03-osfact-switches-its-composed-units-on-at-build on research debian-first-boot-preset-switches-on-more-than-ours. The build applies the image's preset to the units the composition names and no other (systemctl --root TREE preset --preset-mode=enable-only UNIT...), then asks each to be on (is-enabled) and stops when one is not; the machine id stays empty. The host's systemctl is asked for before the install; an init osfact has no adapter for is refused when the profile is read. Proof: osfact tests/verify_root.rs, the_build_switches_on_the_composed_units_and_no_other_in_a_root_past_its_first_boot (failing first: the adapter had no such step) and tests/rootfs_deb.rs, a_dry_run_applies_the_images_preset_to_its_units_after_writing_it; osfact verify --root passes rmtfs as "systemctl says enabled". Not known yet: the step on a Debian root osfact built from a composition - item osfact-deb-root-with-services-built-and-verified-on-ci.

Opened
: 2026-12-03

Needs
: build

Device
: google-walleye

Proof
: osfact's own test, failing first: a Debian root osfact builds has etc/machine-id absent or 'uninitialized' (or its services enabled at build, as decided), and osfact verify --root passes each composed service as enabled

Rank
: 13

About
: typed-system-relations


<a id="osfact-distribution-names-its-os-release-id"></a>
### A distribution names its os-release ID when it differs from its directory name (Arch's is arch)

Project
: linux-phone-oco/lab-tools

Status
: open

Note
: Left by lab-tools #745: osfact verify takes the distribution's directory name for the os-release ID it expects. Arch Linux's ID is "arch", not archlinux; a distribution whose name differs from its ID needs a field (e.g. os_release_id in the distribution's table), defaulting to the name. Needed when an Arch root is first built.

Opened
: 2026-12-03

Proof
: an osfact test: verify of a root whose os-release says ID=arch passes against distributions/archlinux declaring that ID, and fails when the ID differs

Rank
: 40

About
: typed-system-relations


<a id="kernel-propose-records-a-booted-tag"></a>
### lpoco bringup kernel propose records an existing tag that kernel assemble made and a keeper already booted, with that run's results

Project
: linux-phone-oco/lab-tools

Status
: open

Note
: From walleye's builder 2026-12-03 (google-walleye-lab #1825, decision 2026-12-03-walleye-a-tag-booted-before-its-record-is-written-known-good-by-hand): propose refuses an existing recipe and wants results naming its own N+1, so proven/1's and proven/2's entries were written by hand. Raised by walleye's coordinator.

Opened
: 2026-12-03

Proof
: lpoco-bringup's own test, failing first: a recipe whose tag exists and whose run passed is marked known-good by propose with that run (no new N+1, no refusal); the entry equals the hand-written one walleye landed in google-walleye-lab #1825

Rank
: 20

About
: bringup-on-the-composed-base


<a id="kernel-assemble-same-tree-no-new-tag"></a>
### lpoco bringup kernel assemble makes no new proven tag when the assembled tree equals the newest tag's (a known-good mark is not a new recipe)

Project
: linux-phone-oco/lab-tools

Status
: open

Note
: From walleye's builder 2026-12-03 (google-walleye-lab #1825): with topic/walleye-pm-wakelocks marked known-good, assemble proven made /3 with tree 4946cfc5c857, equal to /2's - the state change counted as a new recipe. The builder ended it with rhizoid assemble --done and deleted the local tag; nothing pushed (origin has no /3). Raised by walleye's coordinator.

Opened
: 2026-12-03

Proof
: lpoco-bringup's own test, failing first: after a part of the newest tag is marked known-good, assemble proven makes no new tag and says the newest tag holds the tree; a changed part still makes N+1

Rank
: 20

About
: bringup-on-the-composed-base


<a id="device-toml-schema-line-moved-by-rhizoid"></a>
### A device.toml's '#:schema' lpoco-lab line is moved by rhizoid with the lpoco-lab pin, not by hand in feature PRs

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: Done 2026-12-13: no rhizoid code needed - an ordinary line pin moves it (git-rhizoid/rhizoid#91 adds the recipe test; rhizoid stays v0.3.21). docs' rhizoid.graph.toml now carries the lpoco-lab [[tool]] edge with pin device.toml and the '#:schema' line; rhizoid bump lists google-walleye-lab's at 0.60.5, current. surya-lab joins followers once its device.toml carries a '#:schema' line.

Opened
: 2026-12-03

Needs
: build

Device
: google-walleye

Proof
: rhizoid's recipe test, failing first: a lpoco-lab bump moves the '#:schema' line of google-walleye-lab's device.toml in the same chore(deps) PR

Rank
: 3

About
: bringup-on-the-composed-base


<a id="osfact-deb-pack-installs-pinned-versions"></a>
### A Debian root is pinned by the date it was packed at, testing's packages too, so it can be packed again

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: Done: lab-tools #847, main 84c5d4db, read back 2026-12-23: the merged tree is the branch's. CI's job osfact-deb passed on it: Debian's own emulator, the real snapshot addresses and an amd64 root, each root built twice equal, one packed again from its kept files with no network (4 tests, 672 s).
PROOF, on the lab machine 2026-12-23, from empty folders, the snapshot's files of 20261218T000000Z served from a local address: rootfs.img of the shipped set (109 packages) is 192567e0c11ab842148b8a9ca82299d54db9f4504d4f994e08f194253e2e419f, of the same with four packages of forky (125) 4a891df5cce7409331ead8272107e09c1e254e10aa35c5f79fccfa0d67743bfb. Its builder packed each twice and once more from the kept files with the server stopped, all equal; an independent reviewer got the same sums, the forky set again from kept files. A tampered index, InRelease and package file were each refused.
Snapshot states no limit on use, and others report being slowed: what was fetched is kept and not asked for twice. Our own debs come from our repository, not from snapshot; it must publish Packages.xz.
No Debian root has started anywhere yet.
THE TRIAL'S FILES: ~/lab-material/debian/trial-20261218/ on the lab machine (131 MB, SHA256SUMS), fetched 2026-12-23 on the author's yes. WHY: surya's first Debian root and its virtual start are to be made from them, offline. END: removed once surya's own root has kept files of its own, unless a root made from them is proven on a phone; then they are that root's kept packages.

Opened
: 2026-12-03

Needs
: build

Device
: google-walleye

Proof
: osfact's own test, failing first: a Debian root packed with --pins from an earlier pack's OUT/packages has the earlier pack's sha256 while the archive holds newer versions

Rank
: 2

About
: osfact-boot-and-pack


<a id="kernel-assemble-record-check-reads-every-base"></a>
### lpoco bringup kernel assemble/propose's record check finds a list's carried topics' upstream-item rows in every base they live in (docs and the device's lab), or names one home

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: Done in lab-tools #759 (decision 2026-12-03-a-carried-topic-s-upstream-item-row-lives-where): --records / LPOCO_RECORDS takes DOCS:LAB as in PATH, tad q carried runs in each base and the items are joined; a topic with a row in no base is still refused (exit 1); an item two bases carry, or a base named twice, ends 2 naming them. Proof: bringup/tests/kernel.rs a_list_whose_rows_are_split_between_docs_and_the_lab_base_passes_the_record_check and a_topic_with_a_row_in_neither_base_is_still_refused, seen failing first; on the real bases at main, list ufs-off-upstream-tries is refused with docs alone (4 topics with lab rows) and passes with docs:google-walleye-lab. Next, walleye's own: its assemble/propose commands pass --records DOCS:LAB once the lpoco-bringup release holding #759 is pinned.

Opened
: 2026-12-03

Needs
: build

Device
: google-walleye

Proof
: lpoco-bringup's own test, failing first: a list whose topics' rows are split between docs (OURS) and a lab base (FROMLIST) passes the record check; a topic with no row in either is still refused

Rank
: 9

About
: bringup-on-the-composed-base


<a id="lab-tools-apk-repository-keeps-released-versions"></a>
### Our apk repository keeps every released version in its index, so a pinned pack finds the version a proven root holds

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: Found by osfact-pack-pins-package-versions (research apk-installs-pinned-versions-as-the-unpinned-install-does, point 2): on 2026-12-03 the index at linux-phone-oco.github.io/lab-tools/alpine/v3.24/lab-tools held one lpoco-health (0.59.33-r0); proven/2 carries 0.59.28, so a pack pinned to proven/2's versions stops naming it. Read 2026-12-03 by lab-tools-builder: the publishing step is not lab-tools' - packages.yml calls the conveyor's alpine.yml@v1, whose step 'kept' fetches from the live index only packages whose origin differs from the released one (awk: $3 != name), so every earlier version of the released package is dropped at each deploy; its publish check compares the same way. The change is the conveyor's (keep the released package's earlier .apk files too, index them all; apk takes the newest unless pinned), its owner conveyor-builder; lab-tools then needs nothing, or one line of packaging/conveyor.toml if the conveyor makes it a choice. Alpine's own mirror drops old revisions the same way: weigh one answer for both (a kept copy of each pinned package). | 2026-12-03 conveyor-builder: the conveyor half is done - alpine.yml v1.3.0 (conveyor PR 26, v1 moved) keeps every released version, proven by its tests. Read back from the live repository after packages run 47155756849 (lpoco-health-v0.59.28 rebuilt on v1.3.0): the index lists lpoco-health 0.59.28-r0 and 0.59.36-r0 (and -openrc), both apks served 200, and the verify job installed 0.59.28 by version, so proven/2's pin is installable again. lab-tools needs no change; closing the row is its owner's.

Opened
: 2026-12-03

Needs
: build

Device
: google-walleye

Proof
: apk policy lpoco-health against the published index lists more than one version after the next release, and osfact pack --pins of a root one release old succeeds

Rank
: 12

About
: osfact-boot-and-pack


<a id="osfact-deb-root-with-services-built-and-verified-on-ci"></a>
### CI builds a Debian root from a composition with a service, and osfact verify --root passes on it

Project
: linux-phone-oco/lab-tools

Status
: open

Note
: Purpose: the step that applies an image's service presets is proven on a real Debian root osfact built, not only on a container capture. | Left by osfact-systemd-root-first-boot-applies-presets (lab-tools #757): the build step that applies the image's preset was proven on a debian:trixie container capture and in a dry run, never on a root osfact built - the lab host has no mmdebstrap, and CI's real deb build is of the shipped distribution alone, which composes no service and so has no preset file. Next: CI's real build (osfact/tests/rootfs_deb.rs, the ignored one, or a second one beside it) builds a Debian root from a composition with at least one service, twice the same bytes, and osfact verify --root passes on it.
Since 2026-12-23 verify also says whether a file can be run (lab-tools #860), and no real build on CI runs verify --root yet: let the composition hold one executable [[file]] and one that is not.

Opened
: 2026-12-03

Needs
: build

Device
: google-walleye

Proof
: lab-tools CI: a real osfact deb build from a composition with a service comes out the same bytes twice and osfact verify --root passes each composed service as enabled

Rank
: 14

About
: typed-system-relations


<a id="osfact-pack-refuses-unknown-distribution-table"></a>
### osfact pack and compose refuse a device's [[composition]] of a distribution osfact does not know, as check does

Project
: linux-phone-oco/lab-tools

Status
: open

Note
: Left by lab-tools #761 (osfact-composition-unknown-distribution-refused): check --device refuses the table, but pack and compose still keep only the table of the image's distribution and drop a mistyped one without a word when check was not run first. Next: pack::declared_parts asks relations::composed_distributions (the image's own distribution as the one given) before it filters. Also open there: check takes one --distro, so a device with tables of two distributions of its own cannot pass - no such device yet.

Opened
: 2026-12-03

Needs
: build

Device
: google-walleye

Proof
: an osfact test: pack and compose from a fixture device.toml with [[composition]] distribution = debain are refused naming debain and the known distributions

Rank
: 17

About
: typed-system-relations


<a id="lpoco-health-service-reads-crashed-in-rc-status"></a>
### rc-status reads the lpoco-health service as crashed after its one report on an OpenRC root

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: Landed lab-tools #763: health/suite/lpoco-health.initd is a oneshot - start backgrounds `lpoco-health after-boot` itself (no start-stop-daemon start, so OpenRC watches no daemon), its own stop ends a wait still running by the pidfile and waits for it to be gone. Cause: start-stop-daemon(8) of OpenRC 0.63.2 - a daemon it started and that is gone marks the service crashed; the old default stop also did nothing (no command or pidfile set). After the report the service reads started; after stop, stopped. Proof health/tests/openrc_after_boot_state.rs on a real OpenRC (Alpine 3.24 container), seen failing on the old script, passing in CI job health-openrc on #763. Takes effect on a phone with the next lpoco-health release in its root; not yet seen on walleye itself - its keeper's next run on a root with that release shows it.

Opened
: 2026-12-03

Needs
: build

Device
: google-walleye

Proof
: lpoco-health's own test on an OpenRC root: after the report is written, rc-status shows the service started or stopped as declared (a oneshot), never crashed

Rank
: 13

About
: bringup-on-the-composed-base


<a id="packages-one-pages-deploy-per-run"></a>
### Two packages released in one run publish both: one Pages deploy per run, not one per package

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: Whose part, found 2026-12-03 by lab-tools-builder: the conveyor's (linux-package-distribution-oco/conveyor, .github/workflows/alpine.yml at v1.3.0, b8eee38). Its publish job uploads the site with actions/upload-pages-artifact@v5 giving no name, so the action's default github-pages (its action.yml, input name), and actions/deploy-pages@v5 looks for artifact_name github-pages among the whole run's artifacts; the build job names its artifact alpine-ARCH and publish downloads pattern alpine-* merged. Both names are per run, not per call, and a caller has no input for either: lab-tools' Packages workflow calls the conveyor once per package, already in turn (needs:), which is the conveyor's own way for one repository of several packages (its README, 'One repository, several packages'). Run 47194513302 (attempt 2) holds three github-pages and two alpine-aarch64 artifacts; the second call's publish also merged the first call's built packages. Nothing in lab-tools changes. Next, conveyor-builder's: alpine.yml names both artifacts by the call (the package name, and for the pages artifact the run attempt too, so a rerun deploys) and passes that name to deploy-pages' artifact_name; a v1 release; then a lab-tools Packages run by hand (no tag: all three) is this item's proof - lpoco-console-scale 0.59.x in the live aarch64 APKINDEX. Rejected here: one workflow run per package dispatched from lab-tools - it bends around the conveyor's gap (practice 26) and leaves every other caller with it.

Opened
: 2026-12-03

Needs
: build

Device
: google-walleye

Proof
: a Packages run where two packages change publishes both to the apk repository (both new versions in the live APKINDEX), seen in CI

Rank
: 12

About
: agnostic-layer


<a id="lpoco-lab-screen-snapshot"></a>
### lpoco lab takes a framebuffer snapshot of the phone's screen as a PNG beside a run's results, for agents and checks to read

Project
: linux-phone-oco/lab-tools

Status
: open

Note
: Decision 2026-12-03-agents-read-the-phone-s-screen-by-a-framebuffer-snapshot (the author's word, research phone-screen-capture-over-usb). Read /dev/fb0 and its format (/sys/class/graphics/fb0: virtual_size, stride, bits_per_pixel) over the phone's connection, convert on the host, save beside the run's results; say not known yet when fb0 is absent. Not that the panel lights: eyes or a camera stay that proof. Waits behind the current rows.

Opened
: 2026-12-03

Blocked by
: screen-stream-and-its-consumers

Needs
: build

Device
: google-walleye

Proof
: a lab-tools test (stand-in transport, a known fb0 dump and its sysfs format) makes the expected PNG; then a walleye keeper run saves the snapshot of the tty1 console beside its results and the PNG shows the login prompt

Rank
: 21

About
: test-layer


<a id="lpoco-lab-screen-video"></a>
### lpoco lab records the phone's framebuffer as a video beside a run's results, from the snapshot's reader

Project
: linux-phone-oco/lab-tools

Status
: open

Note
: Purpose: a run's results carry a video of what the phone's screen showed, for agents and people to read back, as the author added. | Decision 2026-12-03-the-phone-s-framebuffer-is-also-recorded-as-video (the author's addition, research phone-screen-capture-over-usb-with-video). Reuse lpoco-lab-screen-snapshot's fb0 reader and format; read at an interval for a duration or to the run's end, encode on the host, write the rate reached. Not known yet: the rate walleye's link gives raw and compressed. A second row, not part of the snapshot: its own measure and proof, and the snapshot lands first.

Opened
: 2026-12-03

Blocked by
: lpoco-lab-screen-snapshot

Needs
: build

Device
: google-walleye

Proof
: a lab-tools test (stand-in transport, a known sequence of fb0 dumps) makes a video of that many frames at the declared rate; then a walleye keeper run records the tty1 console through a change (a boot or a login) and the video shows it, with the frame rate reached on the link written beside it

Rank
: 22

About
: test-layer


<a id="screen-stream-and-its-consumers"></a>
### Research: passing the phone's framebuffer stream off the device, and where the stream ends and its consumers (live view, still, video) begin

Project
: linux-phone-oco/lab-tools

Status
: open

Note
: The author, 2026-12-03 (third turn on screen capture): the tool's concern is passing the buffer stream; viewing it live, making an image or a video are other concerns - to figure out with a proper small research. Decision 2026-12-03-the-phone-s-screen-is-a-stream-and-its-consumers. Short, one session. Starts behind walleye and the conveyor builder in the slot order; lpoco-lab-screen-snapshot waits on it. Prior: research phone-screen-capture-over-usb-with-video.

Opened
: 2026-12-03

Needs
: research

Device
: google-walleye

Proof
: a research row in docs with sources: how others pass a framebuffer stream over USB or the network (fbdev or DRM readback, encoding, transport), where the stream/consumer line falls, the cheapest first step with that shape; then the snapshot and video rows reshaped from it and a failing lab-tools test for the first step

Rank
: 21

About
: test-layer


<a id="device-manifest-takes-an-image-s-brought-up-part"></a>
### The device manifest takes an image's brought-up part as a declared [images.NAME] key instead of refusing it

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: Done in lab-tools #765, released as lpoco-manifest 0.64.0 (release #766): [images.NAME] unproven_part is a declared key, an osfact part name (ufs, qcom/modem-userland); an unknown key of an image is still refused. Proof: manifest/tests/image_unproven_part.rs (7 tests, seen failing first). Asked through the library (Manifest::parse, images.named[NAME].unproven_part) or in a procedure (dev("images.NAME.unproven_part")). Left to walleye's lane, in its own base: move unproven_part from tests/host/proven-images.toml into [images.proven-4] once its lpoco-lab pin has this release (the pin moves by rhizoid); the file's plan key stays there (a run's plan, not an image fact).

Opened
: 2026-12-03

Needs
: build

Device
: google-walleye

Proof
: lpoco-lab's schema test, failing first: [images.proven-4] with its unproven part's key is read; an unknown key elsewhere is still refused

Rank
: 13

About
: bringup-on-the-composed-base


<a id="rhizoid-assemble-carries-sibling-board-topic-resolutions"></a>
### rhizoid assemble carries a resolution for sibling board topics that change neighbouring lines of one board file

Project
: linux-phone-oco/lab-tools

Status
: open

Note
: From walleye's builder 2026-12-03 (google-walleye-lab #1864): topic/walleye-ufs had to be remade and force-pushed (old tip archive/walleye-ufs-154117b633db) because it met the panel and touch topics in the board file; topic/walleye-nfc and topic/walleye-modem both append at its end and will meet it. For rhizoid's lane. Raised by walleye's coordinator.

Opened
: 2026-12-03

Waits
: rhizoid's lane (git-rhizoid/rhizoid, the rhizoid coordinator): assemble is rhizoid's, not a lab-tools builder's

Waits kind
: none

Proof
: rhizoid's test, failing first: two topics appending at the same board file's end assemble with the recorded resolution, without a force-pushed topic

Rank
: 13

About
: bringup-on-the-composed-base


<a id="lpoco-health-settle-declared-by-the-device"></a>
### A device declares lpoco-health's after-boot settle in a form every base reads (not etc/conf.d, OpenRC-only)

Project
: linux-phone-oco/lab-tools

Status
: open

Note
: From walleye's builder 2026-12-04 (google-walleye-lab #1872, research walleye-suite-reports-late-by-the-services-120-s-settle): the 120 s default settle from ~30 s uptime makes every composed root report at ~150 s; a 30 s settle reports at ~82 s. The only knob today is etc/conf.d/lpoco-health, which osfact refuses for Debian. Raised by walleye's coordinator; not urgent for walleye's UFS step 2 (walleye-ram-boot-held-by-a-host-lease removes the 180 s race).

Opened
: 2026-12-03

Needs
: build

Device
: google-walleye

Proof
: lpoco-health's test, failing first: a device's declared settle (e.g. in health.env or the part's data) is used on an OpenRC and a systemd root; osfact check with distributions/debian accepts the part

Rank
: 15

About
: bringup-on-the-composed-base


<a id="osfact-install-plan-renews-a-lease"></a>
### osfact's install plan renews a device's boot lease while it works and lets it lapse at its end ([install] lease: path, reach, period)

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: Done 2026-12-04 (lab-tools #767, released as osfact-v0.38.0 by #768; decision 2026-12-04-osfact-keeps-a-boot-lease-as-plan-data-install, research osfact-lease-kept-beside-the-steps). Proof, read back from main: osfact/tests/install_lease.rs (18 tests, seen failing first, each from a device.toml through pack) - [install.lease] path, reach, period, hard_limit packs into the plan; the deadline line of the petter's usage is written every period beside a push (the ramdisk's shell) and beside the root's check (ssh); the writes stop before a failed step's way back and at the plan's end; a reach not short of hard_limit, a reach one lost write would outlast, waits that sum past hard_limit, a relative path and a lease with no connection are refused; the dry run says the reader holds the root's mount. tests/install_live.rs: the live device's second shell session over real sockets. Not known yet: any of it on a phone. Next, in walleye's lane (not a lab-tools row): device.toml [install.lease] with reach short of the petter's --lease-ahead and more than two periods plus 10 s, hard_limit the petter's, a test tying both to the image's bounds, osfact pinned at 0.38.0, then the keeper's run of walleye-ram-boot-held-by-a-host-lease. From walleye's builder 2026-12-04 (google-walleye-lab #1876); raised by walleye's coordinator for the author's turn 2026-12-04-003501.

Opened
: 2026-12-04

Needs
: build

Device
: google-walleye

Proof
: osfact's own test, failing first: a plan with [install.lease] writes the uptime deadline over the root connection every period while its steps run, stops at the plan's end, and refuses a lease longer than the device's declared hard limit; the plan knows the petter holds the root's mount once entered

Rank
: 9

About
: bringup-on-the-composed-base


<a id="install-lease-and-hard-limit-per-image"></a>
### [install.lease] and an image's hard limit are per image in the device manifest, not per device

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: Done 2026-12-04 (lab-tools #771, read back from main b0903abb): the lease is [install.lease.IMAGE] in device.toml, osfact's table; osfact pack now --image NAME carries that image's lease into its plan and checks the plan's waits against that image's hard_limit; an image that declares none packs a plan without one; lpoco-manifest's check_leases and lpoco-lab manifest check tie each lease to a declared [images.NAME] (decision 2026-12-04-a-boot-lease-is-one-image-s-install-lease-image). Proof: osfact/tests/install_lease.rs (a_plan_packed_for_an_image_that_declares_no_lease_carries_none, each_image_is_held_to_its_own_hard_limit), osfact/tests/pack_walleye.rs (from a device.toml, at the command), manifest/tests/image_lease.rs, devlab/tests/manifest_check.rs. Left for walleye's lane (its own base): device.toml's [install.lease] becomes [install.lease.proven-4-lease] and its packs name --image, with the osfact release that carries #771. Not checked by anyone: an --image name no [images] table holds (osfact does not read that table; pack says the lease it found and for which images one is declared).

Opened
: 2026-12-04

Needs
: build

Device
: google-walleye

Proof
: lpoco-manifest's and osfact's tests, failing first: a plan packed for an image without a petter carries no lease; an image's declared hard_limit is the one the plan's waits are checked against

Rank
: 12

About
: bringup-on-the-composed-base


<a id="osfact-install-live-never-listens-test-races-for-its-port"></a>
### osfact's install_live test for a receiver that never listens frees a port another test may take

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: Landed 2026-12-09 as lab-tools #784 (487c5dd3) after a programmer review; read back from main.

Opened
: 2026-12-04

Needs
: build

Device
: google-walleye

Proof
: the test passes in 50 full workspace runs, or by its form cannot be given a listener

Rank
: 12

About
: osfact-boot-and-pack


<a id="manifest-breaking-change-keeps-followers-landing"></a>
### A breaking device.toml change never cuts a lab off from main: the newest lpoco-lab reads the old form one release with a warning, or ships its migration

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: Done 2026-12-04 (lab-tools #779, main 7c8406f1; decision 2026-12-04-a-breaking-device-toml-change-is-read-one-release-more-with-a-warning). Chosen: the grace read. osfact::previous_form holds each replaced form with the release that refuses it; [install.lease] as one lease of the whole device is read until osfact 0.40 as osfact 0.38 read it, osfact pack says the warning, and lpoco-lab manifest check passes on it and prints the warning on stderr. Proof read: devlab/tests/manifest_check.rs the_previous_form_of_the_lease_passes_with_a_named_warning, seen failing first on 0.60.0 (exit 1) and passing after; osfact/tests/previous_form.rs (6 tests); the built lpoco-lab passes google-walleye-lab's whole device.toml at d1f5fc95 with the warning, exit 0. The fixture is that lab's own table, captured. Rejected with reasons in the decision: a migration command, the follower's check as a warning. Not done here: the JSON schemas describe only the form of today, so an editor marks the old form; the old form is read without the manifest's image cross-check, as before #771. Left: osfact-previous-lease-form-taken-out.

Opened
: 2026-12-04

Needs
: build

Device
: google-walleye

Proof
: an lpoco-lab test, failing first: a device.toml in the previous release's form passes the newest lpoco-lab's check with a named warning (or its migration command rewrites it to the new form byte-exact), so a follower's 'pinned and newest' check passes during the move

Rank
: 11

About
: test-layer


<a id="osfact-previous-lease-form-taken-out"></a>
### osfact: the previous form of the lease ([install.lease] of the whole device) and its reader are taken out once osfact 0.40 refuses it

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: Done with osfact-retired-lease-form-removed: lab-tools #849. The old table stays refused, naming [install.lease.IMAGE] (osfact/tests/previous_form.rs, devlab/tests/manifest_check.rs).

Opened
: 2026-12-04

Waits
: osfact 0.40 released (its next breaking release)

Needs
: build

Device
: google-walleye

Proof
: osfact's test: [install.lease] with path is refused naming [install.lease.IMAGE], and no of_the_device is left in osfact/src

Rank
: 19

About
: test-layer


<a id="land-sees-a-completed-run-at-once"></a>
### land re-runs at once a check whose run GitHub already completed, and says what it waits on

Project
: linux-phone-oco/lab-tools

Status
: open

Note
: Purpose: land ends as soon as GitHub's run is done and says each minute what it waits on, so its wait is never taken for a hang. | Not covered by the Rust land (ideal-agent 0.3.111, checked 2026-12-09 in src/land/github.rs): a check stuck in_progress is looked at only once the watch passes LAND_STUCK_AFTER (3 x usual + 120 s). A run already completed is then re-run without a cancel (tests/land/stuck.rs, case 8), but not on the first poll, and land does not say each minute what it waits on. The work moved with land: it is made in grenudi/ideal-agent src/land/github.rs, with a case in tests/land/stuck.rs: a completed run with a job in_progress re-run on the first poll, before LAND_STUCK_AFTER.

Opened
: 2026-12-07

Needs
: build

Device
: google-walleye

Proof
: grenudi/lab-machine tests/land-stuck.sh gains a case: a completed run with one check IN_PROGRESS is re-run on the first poll, before LAND_STUCK_AFTER; a run not completed still waits for the limit

Rank
: 18

About
: land-reruns-a-stuck-check


<a id="land-moves-into-rust"></a>
### land's logic moves from shell into Rust

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: Done 2026-12-09. land's home is ideal-agent's program (src/land.rs, decision 2026-12-09-land-is-ideal-agents-verb there), and from ideal-agent 0.3.111 (grenudi/ideal-agent#208, tag v0.3.111) it is every session's land: lab-machine's [tools.land] installs ideal-agent's scripts/land at 011c626 (grenudi/lab-machine#252), and lpoco host check reads it ok. The shell bin/land and its tests/land-*.sh retired. Every case of those tests holds as Rust in ideal-agent's tests/land/ (56 cases, with the local route's and the cache's), the fakes being the test program itself. Landed through it: ideal-agent#208 by the local route, lab-machine#252 by the github route, and this change by the installed land. The author's word: "Yes, switch" (turn 2026-12-09T00:47).

Opened
: 2026-12-08

Needs
: build

Device
: google-walleye

Proof
: every case of grenudi/lab-machine tests/land-*.sh holds against the Rust land, and one real landing and one release PR land through it

Rank
: 30

About
: land-approves-release-pr-runs


<a id="land-approves-release-pr-runs"></a>
### land approves a release PR's waiting workflow runs before it waits on them

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: Landed 2026-12-08 as grenudi/lab-machine #248, installed through the lab.toml pin (#249, lpoco host prepare now; ~/.local/bin/land at c58344e). For a release PR by github-actions or release-plz, land lists the runs on the PR's head commit in action_required (by commit: a held run's headBranch may name an older release branch, argenv run 43900966701), approves each (POST .../actions/runs/ID/approve, the author's gh login), says so, and waits for the checks they register; it looks a minute before believing 'no checks' (held runs register late), asks gh again on a failed read, and stops on a refused approval. The approval setting is never changed. Proof in tests/land-approve.sh (fake gh); the real proof is argenv's next release PR (its item release-pr-ci-fails), told to argenv's owner.

Opened
: 2026-12-08

Proof
: a release-plz PR's CI and PR Title run and pass under land with approval_policy first_time_contributors unchanged

About
: land-sees-a-completed-run-at-once


<a id="land-squash-title-is-conventional"></a>
### land's squash commit title is a conventional commit

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: Landed 2026-12-08 as grenudi/lab-machine #246 (installed at c58344e). land gives the squash merge --subject: the PR's title when conventional, else the branch's first conventional commit title, with ' (#N)' (not doubled). tests/land-title.sh holds it. The same change brought tests/land-push.sh's fake gh up to land's open_pr: it had stopped most of its cases silently since #45.

Opened
: 2026-12-08

Needs
: build

Device
: google-walleye

Proof
: grenudi/lab-machine tests: a branch whose commit is feat(x): y lands as feat(x): y, not as the branch name

About
: land-sees-a-completed-run-at-once


<a id="land-reads-a-lock-change-as-a-change"></a>
### land tells a Cargo.lock whose lines were removed by a dependency change from a stale tree, and lands it

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: Landed 2026-12-08 as grenudi/lab-machine #247 (installed at c58344e). The stale-tree guard leaves a Cargo.lock's taken-out lines to the change when it also changes a Cargo.toml in the lock's folder or under it; the guard against putting back what main changed since the cut still reads the lock. tests/land-guard.sh case 8 (a-e).

Opened
: 2026-12-08

Needs
: build

Device
: google-walleye

Proof
: grenudi/lab-machine tests: a branch changing Cargo.toml and removing Cargo.lock lines in step lands; a branch removing lines of a file main changed since still refuses

About
: land-sees-a-completed-run-at-once


<a id="arch-repository-takes-a-release-at-once"></a>
### a release of a project [grenudi] takes is served without waiting for arch-repository's cron

Project
: linux-phone-oco/lab-tools

Status
: open

Note
: Seen 2026-12-08: grenudi/rust-ide-one v0.1.1-1 was published 19:14:55Z, its Arch release run (workflow_dispatch, started by hand) attached the packages at 19:17:23Z, but grenudi/arch-repository takes only on its cron ('17 */6 * * *', last run 18:22), so pacman -Syu found nothing; the Top ran gh workflow run repos.yml -R grenudi/arch-repository (run 48145961531) and [grenudi] then served rust-ide-one-0.1.1-1. The author, as relayed by the Top: a release never reaching [grenudi] by itself is a stall he will not wait on. Asked first of land (start repos.yml when land lands a release in a [[take]] project); not built there, because land does not see these releases: rust-ide-one has no release-plz, its release is a dispatched workflow, and the packages are attached minutes after the merge, so a dispatch at land's merge would come too early. Proposed way: an lpoco host timer beside 'releases' (no root, the gh login land uses, no new secret): for each [[take]] of the declared arch repository, compare the newest release matching its pattern whose arch-packages.sha256 is attached with what [grenudi]'s database serves, and on a difference run gh workflow run repos.yml there and say so. Rejected: a dispatch from the conveyor's arch-release.yml (another repository's dispatch needs a stored token, which the author keeps out); shortening the cron (still a wait, and runs for nothing).

Opened
: 2026-12-08

Needs
: build

Device
: google-walleye

Proof
: a release of a [[take]] project (grenudi/arch-repository packaging/conveyor.toml) is served by [grenudi] within one timer period of its packages being attached, with no hand-run of repos.yml

Rank
: 19

About
: lpoco-host


<a id="lpoco-host-prepare-keeps-a-paused-timer"></a>
### lpoco host prepare enables only the timers a pause has not stopped

Project
: linux-phone-oco/lab-tools

Status
: open

Note
: Seen 2026-12-08: lpoco host prepare now (run by builder--lab-machine--land-three-items to install land at c58344e) ran systemctl --user enable --now rhizoid-bump.timer, which the author had stopped for the lanes' pause (turn 2026-12-06-000000, 'pause schedules and lanes for now'); it ran at 20:54 and landed lab-machine #250 (rhizoid 0.3.15 -> 0.3.16, harmless). The Top disabled it again and asked for this item. The pause is recorded only as his turn, in words: where a pause is recorded so a tool can read it is not known yet - the first step is to choose it (a [pause] table in lab.toml naming the stopped timers, landed like any pin, read by prepare and plan). Next: plan names a paused timer as 'paused, left disabled'; prepare installs its units, never enables it, and says so. Rejected: prepare leaving every disabled timer alone (a timer never enabled yet would then never start - the stop must be a declared act, not a unit's state).

Opened
: 2026-12-08

Waits
: folded into host-timers-replace-cron (its [pause] record); closes when that lands

Waits kind
: none

Needs
: build

Device
: google-walleye

Proof
: lab-tools test: with a declared timer stopped by a recorded pause, prepare now installs its units but does not enable it, and says so; with the pause lifted, prepare enables it

Rank
: 13

About
: lpoco-host


<a id="lab-tools-files-name-their-schema"></a>
### osfact's install plans and composition JSON, and bringup's device.toml, name their generated schema; the 31 osfact pins at main move to a tag

Project
: linux-phone-oco/lab-tools

Status
: open

Note
: Purpose: every data file lab-tools writes names its generated schema, so readers and editors check it by its types, as the canon's schema-from-the-types asks. | Asked by grenudi/ideal-agent (item data-schemas-owners; decision 2026-12-08-a-data-file-names-its-generated-schema, taken by the author on 2026-12-08) for the software-engineering canon's practice schema-from-the-types - read it there by id; what to copy is ideal-agent's skill write-code-by-the-canon, schema.md. lab-tools already keeps the practice for osfact parts and device.toml (osfact/tests/schema.rs, manifest/tests/schema.rs). Left, as research data-schemas measured on 2026-12-08: 18 of 19 osfact install plans and 3 composition JSON (written by osfact pack.rs and distro.rs) and surya-lab's device.toml written by bringup (propose.rs) name no schema - the writer writes the line, at its release tag; 31 files pin osfact's schemas at main (part 20, distro 8, declaration 2, install 1) - pins move to the lpoco-lab tag, as device.toml's do (item device-toml-schema-line-moved-by-rhizoid). ideal-agent's land guard (0.3.106) refuses a new data file naming none; a changed one is said, not refused.

Opened
: 2026-12-08

Proof
: ideal-agent schemas in lab-tools, surya-lab and the device repositories: no file naming no schema, none at main

Rank
: 12

About
: manifest-one-schema


<a id="lab-tools-checks-declared-once"></a>
### lab-tools declares its checks once, as make land-check, and ci.yml runs only that

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: Landed 2026-12-09 as lab-tools #783 (10392a41), read back from main: Makefile land-check (build + changelog parts; the four runner-only jobs - osfact scripts, osfact deb, arm64 deb, OpenRC - are parts picked by LAND_CHECK_PART, so every PR job runs make land-check); ideal-agent checks-declared --check passes; land --route local ran make land-check on the merged tree. pr-title.yml dropped: land checks the title itself, its changelog rule is land-check-changelog (HEAD^..HEAD); the per-commit subject check for PRs not opened by land is gone (.github/commit-kind.regex stays). health/build.sh has the same stale devlab-cross toolchain (1.99.1 vs host 1.100.1) that the Makefile now self-heals.

Opened
: 2026-12-09

Needs
: build

Device
: google-walleye

Proof
: ideal-agent checks-declared --root . --check passes on lab-tools main; ci.yml's pull-request job is checkout, toolchain and make land-check; a land by land-local --route local runs land-check on the merged tree and is read back

Rank
: 10

About
: land-approves-release-pr-runs


<a id="health-build-sh-devlab-cross-toolchain-stale"></a>
### health/build.sh builds with a devlab-cross toolchain that is a version behind the host's rustc

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: Duplicate of health-build-sh-follows-the-pinned-toolchain (filed in #1304 the same hour); that row carries the work.

Opened
: 2026-12-09

Needs
: build

Device
: google-walleye

Proof
: health/build.sh aarch64-unknown-linux-musl succeeds on a host whose rustc is newer than the devlab-cross toolchain with the target

About
: lpoco-host


<a id="pr-commit-subjects-checked-in-land-check"></a>
### land-check checks each commit subject of a PR, as pr-title.yml did

Project
: linux-phone-oco/lab-tools

Status
: open

Note
: Purpose: PRs not opened by land still get every commit subject checked, as they did before pr-title.yml was dropped. | Gap left by lab-tools #783 (2026-12-09, checks declared once): pr-title.yml was dropped because land checks the PR title, but its per-commit subject check for PRs not opened by land went with it. The builder reported it.

Opened
: 2026-12-09

Needs
: build

Device
: google-walleye

Proof
: a land-check part refuses a branch whose commit subject is not conventional, seen failing on such a branch

Rank
: 20

About
: land-approves-release-pr-runs


<a id="health-build-sh-follows-the-pinned-toolchain"></a>
### health/build.sh builds with the pinned toolchain, as the Makefile does

Project
: linux-phone-oco/lab-tools

Status
: open

Note
: Purpose: health binaries built by build.sh match the Makefile's, made with the toolchain the lab pins. | Seen 2026-12-09 by the lab-tools checks-declared-once builder (#783): health/build.sh uses a stale devlab-cross toolchain (1.99.1 vs host 1.100.1); the Makefile self-heals, build.sh does not.

Opened
: 2026-12-09

Needs
: build

Device
: google-walleye

Proof
: health/build.sh with a stale devlab-cross toolchain fetches or refuses, never builds with it; seen failing with 1.99.1 against the host's 1.100.1

Rank
: 16

About
: lpoco-host


<a id="osfact-root-scripts-ci-pin-404"></a>
### osfact-scripts CI job fails: the pinned apk-tools-static-3.0.9-r0.apk is gone from the Alpine mirror (404)

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: Landed 2026-12-09 as lab-tools #786 (f93f5c2b): kept = URL in the alpine pin and the alpine-scripts fixture, our copy published as release kept-apk-tools-static-3.0.9-r0 (sha256 matched the pin; notes name the GPL-2.0 source). Release #785 then landed (osfact-v0.39.2), read back from main.

Opened
: 2026-12-09

Needs
: build

Device
: google-walleye

Proof
: cargo test -p osfact --test root_scripts -- --ignored passes with the pin served from our kept copy

About
: osfact-boot-and-pack


<a id="host-timers-replace-cron"></a>
### GitHub cron jobs become lpoco host timers, and a pause is a declared [pause] record in lab.toml

Project
: linux-phone-oco/lab-tools

Status
: open

Note
: Purpose: the lab's scheduled jobs run as host timers that a declared pause holds, instead of GitHub cron jobs a pause must stop by hand. | Handed 2026-12-09 by b-or-o--builder--one-research--owner on the Top's word: one-research backlog host-timers-replace-cron (rank 5 there; tad q row --id host-timers-replace-cron in grenudi/one-research). GitHub cron jobs (gathers, feeds, Pages refresh, watchers) become lpoco host timers; a pause is a declared record ([pause] in lab.toml) that prepare and plan read. Folds lpoco-host-prepare-keeps-a-paused-timer. The row stays recorded in one-research too: tell its owner when it lands. Related: lab-machine-clone-moved (one-research rank 6, lab-machine's builder) may bring lab-tools a half, lpoco's default lab.toml path.

Opened
: 2026-12-09

Needs
: build

Device
: google-walleye

Proof
: lpoco host plan lists every former cron job as a timer and a paused one as 'paused, left disabled'; prepare enables none of the paused

Rank
: 11

About
: lpoco-host


<a id="lpoco-default-lab-toml-moved"></a>
### lpoco's default lab.toml path is ~/Projects/grenudi/lab-machine/lab.toml

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: lab-tools half of one-research's lab-machine-clone-moved, handed 2026-12-09 by b-or-o--builder--one-research--owner: lab-machine's half landed (grenudi/lab-machine#259, 0db1bbd), the clone is at ~/Projects/grenudi/lab-machine. Change host/src/cli.rs and main.rs, their tests and README. A symlink ~/Projects/lab-machine bridges until this lands; when it lands tell b-lm-o--builder--lab-machine--owner (removes the symlink) and b-or-o--builder--one-research--owner (records it).

Opened
: 2026-12-09

Needs
: build

Device
: google-walleye

Proof
: grep finds no ~/Projects/lab-machine in lab-tools, and lpoco host plan with no --lab reads ~/Projects/grenudi/lab-machine/lab.toml

Rank
: 10

About
: lpoco-host


<a id="lab-host-health"></a>
### The lab machine's health is measured and asked like the phones': what it runs, what was left running, what changed

Project
: linux-phone-oco/docs

Status
: in-progress

Note
: Purpose: anyone can ask what the lab machine runs, what was left running and what changed, as they can of a phone. | Research system-health-and-osquery-2026-12-12 and its decisions of 2026-12-12 set the path: the lab machine's own state read through osquery as the lab user (one-research's first reader), our Rust only where osquery lacks; history in osctrl, read on ask. Next: host-leftovers (lab-tools), then lab-integrity-schedule (Lighthouse). 2026-12-23 (the Top's word): what is osctrl's moves to grenudi/contributing-jmpsec-osctrl; the osquery part stays here.

Opened
: 2026-12-12

Rank
: 30

About
: lpoco-host


<a id="host-user-units-read"></a>
### lpoco host reads the lab user's own systemd units and timers over the user manager's D-Bus, as typed rows

Project
: linux-phone-oco/lab-tools

Status
: open

Note
: Purpose: the lab user's own units and timers are seen as rows, which host-leftovers needs since osquery sees only the system manager's units. | Decision 2026-12-12-leftovers-are-a-query-of-the-lab-host: osquery's systemd_units sees only the system manager (459 units on 2026-12-12, none of lpoco-host-*.timer, plasma-health or systemd-run --user tries). A small Rust reader (zbus, org.freedesktop.systemd1 on the user bus) answers id, active state, sub state, last trigger and result. For the lab-tools builder.

Opened
: 2026-12-12

Needs
: build

Device
: google-walleye

Proof
: host/tests/user_units.rs: user_units_lists_a_transient_unit_the_test_started - starts systemd-run --user --unit lpoco-test-UNIQUE sleep 60, expects that unit active in the reader's rows, stops it; fails today: no reader

Rank
: 20

About
: lab-host-health


<a id="host-leftovers"></a>
### lpoco host leftovers: what is running on the lab machine with no owner's end in sight, as rows; none means clean

Project
: linux-phone-oco/lab-tools

Status
: open

Note
: Purpose: anyone can ask whether the lab machine is clean, each running leftover named with the owner it claims, instead of hunting for them by hand. | Decision 2026-12-12-leftovers-are-a-query-of-the-lab-host. Rows: listening sockets of the lab user's processes, run-* system units, the lab user's units and timers (host-user-units-read), docker containers, tmpfs RAM disks, agent worktrees, long-lived processes outside any unit; each names what it is and the owner it claims. System side through osqueryi --json selects kept in lab-tools (decision 2026-12-12-health-facts-land-as-a-named-select-history-stays-in-osctrl), deserialized in Rust; no ps/ss/docker text parsed. Patrol then reads it instead of looking by hand (ideal-agent's patrol role). Measured 2026-12-12: 24 listeners, 17 transient units, 10 containers, 140 worktrees.

Opened
: 2026-12-12

Blocked by
: host-user-units-read

Needs
: build

Device
: google-walleye

Proof
: host/tests/leftovers.rs: leftovers_lists_a_listener_and_a_user_unit_the_test_started - binds a TcpListener on 127.0.0.1:0 and starts systemd-run --user --unit lpoco-test-UNIQUE sleep 60, runs lpoco host leftovers --json, expects a row with its port and one with its unit, then ends both; fails today: no leftovers command

Rank
: 21

About
: lab-host-health


<a id="lab-integrity-schedule"></a>
### osctrl's environment local schedules the lab machine's integrity snapshot: secrets' modes, ~/.claude settings and hooks, sudoers.d, daily mounts

Project
: linux-phone-oco/docs

Status
: dropped

Note
: Decision 2026-12-12-lab-integrity-is-a-scheduled-snapshot-in-osctrl. Owner: Lighthouse (osctrl on the lab machine, grenudi/osctrl-arch). osctrl-cli --db env add-scheduled-query, no hand edits; secrets read for mode, owner and mtime only, never hashed; an osctrl result_log alert rule for a secret leaving mode 600. Cost: three small queries an hour and one a day. Moved 2026-12-23 to grenudi/contributing-jmpsec-osctrl, osctrl's records home (the Top's word); filed there by its owner. Filed there 2026-12-23 by Lighthouse under the same id: grenudi/contributing-jmpsec-osctrl #10 (main 005284f).

Opened
: 2026-12-12

Proof
: on the lab machine: a canary file ~/.config/devlab/canary/password made mode 600, then chmod 644, shows exactly one added row for it in osctrl's result logs for node labhost within the hourly interval, and chmod 600 back shows one removed row

About
: lab-host-health


<a id="packages-set-up-the-distribution-way"></a>
### What we install sets itself up the distribution's own way: declarative files its package manager applies, never a setup script over ssh

Project
: linux-phone-oco/docs

Status
: in-progress

Note
: Purpose: what we install configures itself as its package manager expects, so nothing on a phone or the host depends on a setup script run over ssh. | Research packaging-the-distribution-way-2026-12-12 and its decisions of 2026-12-12. Next: health-device-package (lab-tools), then host-system-files-as-a-package (lab-tools).

Opened
: 2026-12-12

Rank
: 12

About
: lpoco-host


<a id="health-device-package"></a>
### lpoco layer packs DEVICE-health: the phone's own checks and health.env as a conffile, the timer enabled the family's way; suite put installs packages only

Project
: linux-phone-oco/lab-tools

Status
: open

Note
: Purpose: a phone's own checks arrive as a package like everything else, so suite put stops laying files as root and enabling timers over ssh. | Decision 2026-12-12-a-phone-s-health-suite-arrives-as-packages-only. Today devlab/src/suite.rs lays the checks and health.env with tar as root and runs systemctl enable over ssh. For the lab-tools builder; then suite put shrinks to repository + apk add/apt install of lpoco-health and DEVICE-health.

Opened
: 2026-12-12

Needs
: build

Device
: google-walleye

Proof
: layer/tests/health_package.rs: a_device_health_package_carries_its_checks_and_env_as_a_conffile - from google-walleye's [health] fixture, the apk and deb it packs list /usr/lib/lpoco-health/device/*/*.sh and /etc/lpoco-health/health.env, the latter as a conffile (apk: backup-style config, deb: conffiles), and the apk's -openrc subpackage post-install enables lpoco-health; fails today: lpoco layer packs no health package

Rank
: 12

About
: packages-set-up-the-distribution-way


<a id="suite-put-installs-packages-only"></a>
### lpoco lab suite put installs lpoco-health and DEVICE-health from the repository; no tarball, no root tar -xf, no systemctl enable

Project
: linux-phone-oco/lab-tools

Status
: open

Note
: Purpose: the health suite reaches a phone only as packages from our repository (decision 2026-12-12-a-phone-s-health-suite-arrives-as-packages-only), with nothing laid by hand.

Opened
: 2026-12-12

Blocked by
: health-device-package

Needs
: build

Device
: google-walleye

Proof
: devlab/tests: suite_put_script_installs_packages_only - the root script suite put sends holds apk add of both packages and no tar -xf, no systemctl enable

Rank
: 12

About
: packages-set-up-the-distribution-way


<a id="host-system-files-as-a-package"></a>
### lpoco host builds lpoco-lab-host, an Arch package of the lab machine's udev rules, modules-load and polkit rule under /usr/lib; prepare stops writing /etc as root

Project
: linux-phone-oco/lab-tools

Status
: open

Note
: Purpose: the lab machine's system files arrive as one Arch package under /usr/lib, so prepare no longer writes /etc as root. | Decision 2026-12-12-the-lab-host-s-system-files-are-a-package-its-tools-stay-pinned. The tools stay with follow at their pins.

Opened
: 2026-12-12

Needs
: build

Device
: google-walleye

Proof
: host/tests/system_package.rs: lab_host_package_holds_the_udev_rules_under_usr_lib - from a lab.toml and walleye's device.toml fixture, the package lists usr/lib/udev/rules.d/70-lpoco-google-walleye.rules and usr/lib/modules-load.d/lpoco.conf and no file under etc/; fails today

Rank
: 19

About
: packages-set-up-the-distribution-way


<a id="osfact-carries-out-declared-install-steps"></a>
### osfact carries out a device's declared [[install.step]] rows: write an output to a place, activate a slot, start from the slot's own boot, enter a root on a partition - under the lease it keeps

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: From google-walleye-lab research walleye-ufs-step-2-needs-osfact-to-carry-out-install-steps (#1924): osfact 0.39.2 types the declared steps (InstallStep) but its plan has only boot-from-ram, push and enter-into-tmpfs. Wanted: plan steps write-to-place (with read-back, never a mark of success) and activate, a start from the slot's own boot beside boot-from-ram, an enter whose root is a mounted partition; pack builds the plan from [[install.step]]. walleye then adds install-step-2.toml, its check lines and a host test. Decision 2026-12-12-ufs-step-2-by-osfact-carrying-out-declared-steps. 2026-12-12, first landing (lab-tools #796): pack makes OUT/install-steps.toml of a declaration's [[install.step]] where the device also declares [install.android] (stage, by_name, wait, write_wait), [install.from_android] and the way back's back_on - without [install.android] pack says no plan is made and why; osfact install now --plan install-steps.toml [--dry-run] lists and runs them (osfact/src/slot.rs): the slot read by the bootloader and by Android, which must agree; rootfs to system_{other} by android-dd (staged, one dd as root, read back by sha256 in the same script), boot to boot_{other} by fastboot flash (read back from Android after a restart), activate {other} by set_active (read back from the bootloader's current slot); a place that is not NAME_{other} does not parse; once an activation was sent the way back sets the slot again and reads it back before any restart, and restarts nothing where it cannot. Proven on a stand-in phone only (osfact/tests/install_slot_steps.rs, from walleye's fixture device.toml; the scripts run by sh on files): no phone ran it, NOT KNOWN YET there. The proof's dry-run half holds; walleye's own half (its device.toml gaining [install.android], its plan and host test) is its lane's. Left, as item osfact-starts-from-the-slot-it-wrote: a start from the slot written and the entry of a root on a partition, under the lease.

Opened
: 2026-12-12

Blocked by
: osfact-starts-from-the-slot-it-wrote

Needs
: build

Device
: google-walleye

Proof
: osfact install now --plan install-step-2.toml --dry-run on walleye's device.toml lists rootfs->system_{other} (android-dd), boot->boot_{other} (fastboot), activate {other}, each with its read-back; a host test refuses a plan naming any place but system_{other} and boot_{other}

Rank
: 1

About
: osfact-boot-and-pack


<a id="osfact-starts-from-the-slot-it-wrote"></a>
### osfact starts a device from the slot it wrote and enters a root on a partition, under the lease it keeps

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: Done 2026-12-12 (lab-tools #799, 1e6ce2be; osfact/src/slot_start.rs, osfact/docs/README.md point 7; proof osfact/tests/install_slot_start.rs, 13 tests from walleye's device.toml fixture, seen failing on main first; proven on the stand-in phone only, tests/common/phone.rs - a phone's run is its keeper's). A declaration ends its [[install.step]] with start = "{other}" (via fastboot, after the activate): once the bootloader names the slot written, fastboot reboot; the image must answer on [install.connection]; the lease of the image packed ([install.lease.IMAGE], osfact pack now --image NAME) is kept from that answer, its first write tried before the entry goes on. [install.partition_root] (partition = a place a step wrote, path, overlay_size_mib, command, check, check_wait) enters the root: the partition found by PARTNAME in /sys/class/block/*/uevent, mounted read-only at PATH.lower under an overlay whose upper is a tmpfs at PATH.overlay, switch-root, the check over [install.root_connection]. [install.way_back.to_bootloader] (file, sha256, to, command - its first word is to) is the way back's first part: the host's file held to its sha256 before anything is written, sent over the root's ssh (cat over ssh), checked there, run, the lease kept until then; then fastboot answering is waited for (way_back wait), the slot set back and read back, fastboot reboot, back_on. Where the bootloader is not reached nothing is restarted and the error says the hand step (fastboot set_active SLOT && fastboot reboot). after = way-back is refused without the table; the tables are refused in a plan without a start, and by pack in a declaration that starts nothing. Dry run: osfact install now --dry-run --plan OUT/install-steps.toml lists all of it. Left, not built: a way to the bootloader from the image's own shell before the root has taken over (a partition not named, a mount that fails, an sshd that never answers all end in the hand step today - the tool goes over the root's ssh only); a proof from the image of which slot it started from (its connection answering is the sign); a chroot into the partition. Not known yet, the keeper's run says them: that the started image answers as after a RAM boot, that its busybox mounts the overlay as written, each wait.

Opened
: 2026-12-12

Needs
: build

Device
: google-walleye

Proof
: osfact's own test from a device.toml, failing first: a plan of slot steps followed by a start from the slot written and an enter whose root is a partition (mounted, not unpacked) runs on the stand-in under its lease, and its dry run lists them; install::read no longer refuses 'a plan of slot steps has no other step'

Rank
: 2

About
: osfact-boot-and-pack


<a id="osfact-way-back-from-the-image-shell"></a>
### osfact brings a device to its bootloader from the started image's own shell, before the root has taken over

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: Done 2026-12-20: lab-tools #824 (91718975), released as osfact-v0.44.0 (#826; breaking only as a Rust API: ToBootloader gained two public fields, the plan and device.toml read as before). [install.way_back.to_bootloader] may declare port and receive; the tool then goes through the started image's own shell where the root has not taken over, and second after the root's ssh once it has. Proof on the stand-in phone, from the device.toml fixture through pack: a_mount_the_image_refuses_ends_in_the_bootloader_by_the_tool_sent_through_the_images_shell (osfact/tests/install_slot_start.rs), seen failing first; 484 osfact tests pass. Not known yet, a keeper's run says it: that the ramdisk's busybox nc takes the tool as declared, and a phone's run of this path. For walleye: its device.toml declares no receiver yet (port, receive on the table) and its osfact pin moves on its coordinator's word.

Opened
: 2026-12-12

Device
: google-walleye

Proof
: on the stand-in phone, a plan whose [install.partition_root] mount fails ends with the device in its bootloader and the slot set back, not the hand step

Rank
: 5

About
: osfact-boot-and-pack


<a id="osfact-image-proves-its-started-slot"></a>
### The started image proves which slot it started from (not known yet today), and osfact's plan checks it before entering the root

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: Done 2026-12-20: lab-tools #832 (0b330e7c), released as osfact-v0.45.0 (#833). [install.connection] started_slot: one shell line the started image runs, printing the slot it started from (_a/_b); another slot than {other}, no slot or a failing line ends the run before the root's entry, and the way back is taken; without the key nothing is asked. Proof on the stand-in phone, from the device.toml fixture through pack: an_image_that_started_the_slot_it_was_on_before_is_not_entered_and_the_way_back_is_taken (osfact/tests/install_slot_start.rs), seen failing first; 493 osfact tests passed. Not known yet, a keeper's run says it: what the command line of an image the bootloader started from a slot says (the fixture is a RAM boot's captured /proc/cmdline). For walleye: its device.toml declares no started_slot yet; its osfact pin moves on its coordinator's word.

Opened
: 2026-12-12

Device
: google-walleye

Proof
: osfact install now on the stand-in refuses to enter a root when the image reports a slot other than {other}

Rank
: 6

About
: osfact-boot-and-pack


<a id="manifest-names-an-image-s-root-sum"></a>
### The device manifest names an image's root sum (beside its boot image's), so a lab's check ties a packed plan's rootfs to the declaration, not to a lab file

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: Done 2026-12-20: lab-tools #834 (038b60a3), released as osfact-v0.46.0 and lpoco-manifest-v0.66.0 with lpoco-* 0.61.6 (#835). [images.NAME] root_sha256 = the sha256 of OUT/rootfs.img (raw ext4, what a [[install.step]] write = rootfs puts on its partition); the manifest's schema and osfact's declaration read it with one type; osfact pack now --image NAME says it before building and refuses a packed root whose sum differs (root removed, no plan). Proofs seen failing first: manifest/tests/image_root_sum.rs, osfact/tests/pack_root_sum.rs. Left, walleye's lane (its coordinator records it): move proven-4-lease's steps_rootfs_sha256 from tests/host/proven-images.toml into device.toml as root_sha256, and have tools/walleye-proven-image and procedures/steps/src/slot_fallback.rs read the declaration; that needs its pins on these releases.

Opened
: 2026-12-12

Device
: google-walleye

Proof
: lpoco-lab's schema and osfact's declaration read a root sum key for an image; osfact pack refuses, and its dry run names, a packed root whose sha256 differs; walleye's proven-4-lease steps_rootfs_sha256 moves from tests/host/proven-images.toml into device.toml

Rank
: 7

About
: osfact-boot-and-pack


<a id="osfact-stops-at-a-failing-enter-line"></a>
### osfact stops a plan at an enter line that fails (non-zero exit), and takes the way back - not known yet whether it does today

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: From walleye's step 2 QEMU proof (google-walleye-lab #1941, 4 of 4): busybox's mount ends 255 on a bad option. Before walleye's keeper runs step 2 on the phone under the author's stage go, osfact must be known to stop at a failing [install.partition_root] command/check line rather than go on to switch-root. First answer whether it does (read install::enter and its tests); if not, make it stop, failing test first. Ranked 1: it bears on the first phone run. Answered 2026-12-13 (lab-tools-builder, lab-tools #803, b83caa8f): it does stop, and did before - no source change. Every line of the entry (mkdir, the partition's mount, the tmpfs, the layers, the overlay's mount) goes through install::held, which ends the run on any status but 0; the error says the line, its status and what it said; nothing is handed over to; the way back from before the handover is taken, which today is the hand step said and nothing restarted (osfact-way-back-from-the-image-shell is the tool-driven one). Proof: osfact/tests/install_slot_start.rs a_mount_the_image_refuses_stops_the_entry_at_that_line_with_its_status - the stand-in answers the overlay's mount with status 255 and busybox's words as walleye's image gave them in QEMU (google-walleye-lab bd44d007, research step-2-enter-in-qemu, made-up-option/telnet.txt); seen failing against a mutant that ignored the line's status. The live shell's test (install_live.rs) now carries a 255 over its socket too. The check line is covered already (a_root_whose_check_fails_...). One line is outside this: the switch_root itself, see osfact-a-failing-switch-root-says-nothing.

Opened
: 2026-12-13

Needs
: build

Device
: google-walleye

Proof
: a stand-in phone test where the partition_root command exits 255: osfact install now stops before switch-root, says which line failed with its exit code, and takes the way back

Rank
: 1

About
: osfact-boot-and-pack


<a id="surya-attended-tag-written-once"></a>
### surya-lab writes lpoco-attended's tag once, in its pin, so rhizoid bump can move it

Project
: linux-phone-oco/surya-lab

Status
: done

Note
: Done 2026-12-23 (surya-lab #509): attended-session.rs takes the runner through surya-steps' re-export, so only procedures/steps/Cargo.toml names lpoco-attended's tag; the dry run walks the same 21 steps before and after. rhizoid bump's plan lists the pin as behind (0.44.3, latest 0.47.43); the bump itself is orchestration's. Found on the way: at 0.44.3 the dry run stops on today's device.toml (unknown field arch), and at 0.47.43 the entry file needs stage/unknown_stage and check_from; those edits come with step 8 (surya-read-off-before-the-wipe).

Opened
: 2026-12-13

Needs
: build

Device
: xiaomi-surya

Proof
: rhizoid bump --only linux-phone-oco/surya-lab moves lpoco-attended without a refusal

Rank
: 1

About
: base-graph


<a id="rust-script-cache-owned"></a>
### lab-tools owns its rust-script cache: one builder per entry (a lock or a cache dir per entry) and a prune bound, as land owns ~/.cache/land

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: Done 2026-12-20: lab-tools #815 (fb5adb1a). The checks' rust-script builds in the target folder's own cache (target/tmp/cache, XDG_CACHE_HOME), started empty by make land-check; nothing of a check is written to ~/.cache/rust-script any more. Two pairs of make land-check started together (load 15 and 21 of 12 threads): all four passed, 0.8 GB of cache each. The pairs showed four more shared things, each now the run's or the test's own: bringup/tests/ensure.rs control image (per process and call) and recipe ramdisk (per process), with forget failing where Nix keeps a path; attended/src/call.rs sleeps matched by pgrep/pkill -f carry the process id; attended/tests/groups.rs builds the example before a bounded run's clock starts. Not done, by orchestration's word (leave ~/.cache/rust-script alone): the shared cache the labs' procedures still build in has no declared bound and no prune; its 122 GB stay.

Opened
: 2026-12-13

Device
: google-walleye

Proof
: two land-checks started together both pass; ~/.cache/rust-script stays under its declared bound after a prune

Rank
: 2

About
: lpoco-host


<a id="osfact-a-failing-switch-root-says-nothing"></a>
### A switch_root that fails says nothing: osfact learns it only from the root's sshd not answering, its words lost

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: Done 2026-12-13 (lab-tools-builder, lab-tools #807 at 68c599b2, osfact 0.41.2): the hand-over line is 'switch_root PATH COMMAND' in the foreground with its words kept; a status the shell says ends the run at that line with status and words, the root's sshd not waited for, the handed-over mark taken back (decision 2026-12-13-osfact-sends-switch-root-in-the-foreground). Proof: osfact/tests/install_slot_start.rs a_switch_root_that_fails_at_once_ends_the_run_with_its_status_and_words, on the stand-in phone answering from walleye's image's own words in QEMU (research switch-root-on-walleye-s-image-background-and-foreground), seen failing against the old line. Left to walleye's lane: the pin bump to osfact 0.41.2 (the dry run's line changes), its wrapper's comment naming the old line, and a phone run, which is its keeper's.

Opened
: 2026-12-13

Needs
: build

Device
: google-walleye

Proof
: on the stand-in phone, a switch_root that ends non-zero at once (no init at the path) ends the run naming that line's status and words, without waiting out the root connection's wait

Rank
: 2

About
: osfact-boot-and-pack


<a id="rust-ide-compdb-in-kernel-builds"></a>
### The kernel build tooling runs rust-ide-compdb after a build, writing compile_commands.json into the source worktree's root

Project
: linux-phone-oco/lab-tools

Status
: open

Note
: Purpose: kernel worktrees get compile_commands.json after every build, so rust-ide-one's tools can read the kernel's C. | Origin: grenudi/rust-ide-one #36 (the C step) and #38. Filed only. rust-ide-compdb --objtree O --write FILE exists in rust-ide-one. The author's wait (kernel-ide after UFS properly done, 2026-12-03) is met: step 1 (run 35) and step 2 (run 38, google-walleye-lab #1948) both passed on the phone; walleye cleared its own kernel-ide rows on the same reading (#1950).

Opened
: 2026-12-03

Needs
: build

Device
: google-walleye

Proof
: a lab-tools test that a built kernel's worktree has the database and clangd answers references from it (rust-ide-one tests/kernel.rs)

Rank
: 14


<a id="kernel-gate-in-lab-tools"></a>
### lpoco bringup: a kernel check verb runs the gate at range scope in the sandbox: rust-ide-check checkpatch --strict on the commit range, the W=1 LLVM=1 build of the touched directories, dtbs_check W=1 for touched dtbs, dt_binding_check for touched bindings (the existing dt-check), and prints the run record naming the tools that ran; coccinelle and sparse pinned beside the build's tools

Project
: linux-phone-oco/lab-tools

Status
: open

Note
: Purpose: every kernel series we send upstream has passed the checks reviewers run, with a run record naming the tools for its Assisted-by trailer. | Origin: grenudi/rust-ide-one #38 and #39 (decisions 2026-12-03-kernel-tools-by-when-they-help, 2026-12-03-kernel-is-a-pack-of-the-one-composition; pack kernel). Filed only; starts after rust-ide-one's item kernel-checks-in-the-table lands rust-ide-check. The run record feeds the Assisted-by trailer (decision 2026-12-03-kernel-trailers-assisted-by). The pack holds how a check runs; lab-tools runs it, as it runs rust-ide-compdb. UFS part of the wait met 2026-12-13: step 1 (run 35) and step 2 (run 38, google-walleye-lab #1948) passed on the phone.

Opened
: 2026-12-03

Waits
: grenudi/rust-ide-one's item kernel-checks-in-the-table landing rust-ide-check

Waits kind
: none

Device
: google-walleye

Proof
: a lab-tools test that the verb exits non-zero on a fixture series with a new warning and zero on a clean one, and prints which tools ran

Rank
: 4


<a id="osfact-says-the-slot-s-retry-count"></a>
### osfact reads back and says a slot's retry count (and unbootable, successful) after its set_active, and can start a slot and stay out of it (no hand-over, nothing sent) as a declared step

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: Done 2026-12-14: lab-tools #811, released as osfact 0.42.0 (#812, tag osfact-v0.42.0). After its set_active is read back osfact asks fastboot getvar slot-retry-count:SLOT, slot-unbootable:SLOT and slot-successful:SLOT and the run says them (the log holds the bootloader's own lines); said, never judged, and one the bootloader does not name is said not known. A start step with hand_over = false (a device's [[install.step]], carried by pack into the plan's [[install.slot_step]]) starts the slot, hears its image answer and sends nothing: no lease, no root, no tool; its plan refuses a hand-over's tables by name and its after is stay; the dry run lists it. Proof: osfact/tests/install_slot_flags.rs on the stand-in (6 tests, seen failing first), on the flags the Pixel 2 printed after run 9's set_active a. Not known yet: fastboot's own line for these variables as this phone prints it (NAME: VALUE is read, not captured). Left for walleye's lane: its fall-back procedure can now take the plan with hand_over = false instead of taking tables out by hand; one device.toml packs one plan, so a second plan of the same declaration still needs its step changed (a pack option was not built).

Opened
: 2026-12-13

Device
: google-walleye

Proof
: osfact's own test on the stand-in: after activate, install.log names the slot's retry count, unbootable and successful as fastboot getvar printed them; a plan whose last step is a start with no hand-over runs and its dry run lists it

Rank
: 2

About
: osfact-boot-and-pack


<a id="host-quiet-window"></a>
### lpoco host quiet now --until TIME: holds the host's user timers for a quiet window, restarts them by itself at its end, says which it held and each timer's next run

Project
: linux-phone-oco/lab-tools

Status
: open

Note
: Asked by lab-machine's owner on the Top's word 2026-12-14 (grenudi/lab-machine #284, item host-quiet-window): on 2026-12-13 the seven timers were held by hand (docs #1357, session log 2026-12-13-quiet-window-for-the-author-s-game-test). Five are lpoco's units, two lab-machine's: the verb holds what it is told is the host's, by name from the units, not a hard list. Until it exists, a window goes through lab-machine's owner. The author's game re-run wants one soon.

Opened
: 2026-12-14

Device
: google-walleye

Proof
: lab-tools' own test: a quiet window over stand-in user timers stops them, prints those held, and after --until they are active with a next run shown; a dry run lists them and changes nothing

Rank
: 8

About
: lab-host-health


<a id="osfact-packs-a-start-left-to-itself"></a>
### osfact packs a start with hand_over = false from a device.toml whose install step 2 hands over: one declaration, two installs of one device

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: Done 2026-12-20: lab-tools #817, released as osfact 0.43.0 (#818, tag osfact-v0.43.0; lpoco-manifest 0.65.8 carries the schema). A start step that hands over may say also_left_to_itself = true; osfact pack then writes install-steps-left-to-itself.toml beside install-steps.toml: the same writes, activation and start, the start with hand_over = false, no [install.lease], [install.root_connection], [install.partition_root] or [install.way_back.to_bootloader], after stay (the way back keeps only back_on, which a plan needs). Decision 2026-12-20-osfact-a-device-s-second-install-its-start-left. Proof: osfact/tests/pack_start_left_to_itself.rs (5 tests, seen failing first), from a device.toml on the stand-in: both plans made and written, the second lists 'start from {other} with no hand-over' and runs with nothing sent. Not shown: a real pack on the lab's device.toml (walleye's lane, on its pin). Left, from the programmer review, all low: a plan file of an earlier pack stays in OUT when the declaration no longer makes it (install-steps.toml too); the pack entry itself is tested only through write_steps_plans; --image does not reach the second plan (said in the docs). For walleye: add also_left_to_itself = true to device.toml's start step and take OUT/install-steps-left-to-itself.toml.

Opened
: 2026-12-20

Device
: google-walleye

Proof
: an osfact test: pack of a device.toml declaring a handing-over install and a start left to itself makes both plans; the latter's start step says hand_over = false and carries no partition_root or way_back tables

Rank
: 3

About
: osfact-boot-and-pack


<a id="refactor-host-timer-units-three-copies"></a>
### lpoco-host's three timer/service unit copies become one timer module (refactor, behaviour unchanged)

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: Done 2026-12-20: landed as lab-tools #819 (5a37935f), released in lpoco-host-v0.61.0 (#821). The owner rebased b-ot-rttc's branch on main, ran fmt, clippy and the lpoco-host tests; land's land-check and CI passed; host/src/timer.rs and host/tests/timer_units.rs read back from main. Answers remark-lab-tools-host-timer-units-three-copies.

Opened
: 2026-12-20

Needs
: build

Device
: google-walleye

Rank
: 5

About
: our-tools-refactor-to-the-canon


<a id="refactor-host-lib-is-a-catch-all"></a>
### lpoco-host's lib.rs becomes its surface only, thirteen purpose modules (refactor, behaviour unchanged)

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: Done 2026-12-20: landed as lab-tools #822 (3e778b88). The owner rebased b-ot-rttc's branch onto main after the timer refactor (#819) landed; land's land-check and CI passed; host/src/lib.rs read back from main at 48 lines. Its release follows by the releases timer. Answers remark-lab-tools-host-lib-is-a-catch-all.

Opened
: 2026-12-20

Needs
: build

Device
: google-walleye

Rank
: 6

About
: our-tools-refactor-to-the-canon


<a id="rust-script-cache-bounded-for-procedures"></a>
### The labs' procedures run rust-script with a bounded cache of lab-tools' own: a prune bound on ~/.cache/rust-script (122 GB, unbounded), as land owns ~/.cache/land

Project
: linux-phone-oco/lab-tools

Status
: open

Note
: Purpose: the labs' procedures stop filling the lab machine's disk without bound (122 GB so far). | Follow-up of rust-script-cache-owned (lab-tools #815, docs #1377): the tests now keep their cache under the target folder, but the labs' procedures still fill ~/.cache/rust-script with no bound. Clearing the existing 122 GB is the lab machine's (its owner's), not this item's.

Opened
: 2026-12-20

Device
: google-walleye

Proof
: lab-tools' own test: a procedure run with a stand-in cache past its bound leaves it under the bound, keeping the entry in use

Rank
: 9

About
: lpoco-host


<a id="refactor-host-main-is-an-amalgam"></a>
### lpoco-host's main.rs becomes the dispatcher, one module per verb (refactor, behaviour unchanged)

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: Done 2026-12-20: landed as lab-tools #827. The owner rebased b-ot-rttc's branch on main, pointed the comment in .github/workflows/assets.yml at host/src/release_install.rs, and landed it (land-check and CI passed; a first land-check stopped on a network SSL error in one attended test and passed on the second run); host/src/main.rs read back from main at 75 lines. Released with the next release PR.

Opened
: 2026-12-20

Needs
: build

Device
: google-walleye

Rank
: 7

About
: our-tools-refactor-to-the-canon


<a id="refactor-devlab-command-tree-typed-three-times"></a>
### lpoco-lab's commands are declared once; a missing or swapped mapping fails the tests (refactor, behaviour unchanged)

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: Done 2026-12-20: landed as lab-tools #830 (93d37882). The owner rebased b-ot-rttc's branch on main and landed it (land-check and CI passed); devlab/ only, pinned by devlab/tests/usage_transcript.txt and parses.txt.

Opened
: 2026-12-20

Needs
: build

Device
: google-walleye

Rank
: 10

About
: our-tools-refactor-to-the-canon


<a id="devlab-cli-split-by-command-group"></a>
### lpoco-lab's cli.rs (about 1500 lines) split by command group under the invocation-surface layer

Project
: linux-phone-oco/lab-tools

Status
: open

Note
: Purpose: each lpoco-lab command group reads and changes in its own file, so a builder no longer works through one 1500-line cli.rs. | Opened 2026-12-20 by builder--our-tools--refactor-to-the-canon from the review of refactor-devlab-command-tree-typed-three-times: cli.rs holds the contract! inputs, the environment, the Given reader and row types, the whole TREE and usage rendering. Split: command/kernel.rs etc. with each group's Cmd and rows; contract and env in one file; Given, rows and usage in another; help order kept by an explicit group list. Not into kernel.rs and the like (the lower modules would import the top's words). Behaviour unchanged; the transcript and parse pins hold it. Waits on that branch landing.

Opened
: 2026-12-20

Needs
: build

Device
: google-walleye

Rank
: 13

About
: our-tools-refactor-to-the-canon


<a id="refactor-attended-lib-is-the-whole-runner"></a>
### lpoco-attended's lib.rs becomes its surface only, twelve purpose modules (refactor, behaviour unchanged)

Project
: linux-phone-oco/lab-tools

Status
: open

Note
: Purpose: lpoco-attended's runner reads as purpose modules a builder can change one at a time, and promote-procedure takes its step groups from them. | 2026-12-20, builder--our-tools--refactor-to-the-canon: ready to land - branch builder/refactor-attended-lib-is-the-whole-runner (lab-tools 148adb10, on main 45587fac; attended/ only). lib.rs 1544 -> 81 lines; 27 golden runs (stdout, stderr, exit 0/1/2/3/130/143, log lines) captured from the old code pass; 211 tests pass after rebase; device repos' names unchanged; programmer-reviewed, its must-fix in. Follow-up: attended-state-owned-by-its-modules. Answers remark-lab-tools-attended-lib-is-the-whole-runner. Rank 11.

Opened
: 2026-12-20

Needs
: build

Device
: google-walleye

Rank
: 6

About
: our-tools-refactor-to-the-canon


<a id="attended-state-owned-by-its-modules"></a>
### lpoco-attended's run state is owned by the modules that use it, and the bounds-config-way_back cycle is broken

Project
: linux-phone-oco/lab-tools

Status
: open

Note
: Purpose: lpoco-attended's run state lives with the modules that use it and its module cycle is gone, so each module can be changed and tested by itself. | Opened 2026-12-20 from the review of refactor-attended-lib-is-the-whole-runner: STATE holds fields whose owners are bounds (deadline), group (groups), window (window) and run (n, seen, from_reached, skipped, step), reached by about 20 repeated lock calls; bounds -> config -> way_back -> bounds is a cycle (way_back needs only config().name, bounds only CONFIG's export - move name and export into state, set once in procedure); group pokes way_back::PENDING directly (way_back::owe and close_group as its surface); lib.rs's pub(crate) use shims go once steps.rs imports from the owners; run_step (~180 lines) splits. Behaviour unchanged; the 27 golden runs hold it. Waits on that branch landing.

Opened
: 2026-12-20

Needs
: build

Device
: google-walleye

Rank
: 14

About
: our-tools-refactor-to-the-canon


<a id="our-tools-refactor-to-the-canon"></a>
### Our tools refactored to the software canon, every-layer-is-a-top first: lab-tools, then tad, then argenv; a remark map per tool before code

Project
: linux-phone-oco/lab-tools

Status
: in-progress

Note
: Purpose: lab-tools, tad and argenv read and change by the software canon, every layer a top, so a builder finds each concern in one place. | Paused 2026-12-20 at the author's word (all lanes finish what is in hand, then pause); nothing building. Hand-over, builder--our-tools--refactor-to-the-canon: remark maps landed - lab-tools remark-lab-tools-map (docs #1374), tad remark-tad-map (tad-engine #170), argenv remark-argenv-map (argenv #82). Landed: tad #171-#174, #176, #177; argenv #83-#87; lab-tools #819, #822 (by its owner). Filed, waiting for the lab-tools owner to land: refactor-host-main-is-an-amalgam (7), refactor-devlab-command-tree-typed-three-times (10), refactor-attended-lib-is-the-whole-runner (11) - their worktrees stay until then. Next, in order: refactor-bringup-five-jobs-one-crate (12; ask orchestration first - kernel-gate-in-lab-tools may claim bringup), tad remark-tad-field-types-are-strings, argenv remark-argenv-check-rules-typed-three-times and its gap-* items, then the follow-ups devlab-cli-split-by-command-group, attended-state-owned-by-its-modules, tad check-reports-an-unreadable-table, tad statements-path-wrappers-removed (after ikb-statements-through-base). Ways that held: one programmer subagent builds at a time with a separate reviewer; pins captured from the old code before every move; a behaviour change is its own commit with a decision; lab-tools refactors are pushed branches its owner lands. | 2026-12-23 (the Top): the pause of 2026-12-20 is over - the author has let every lane go on since 2026-12-22. What holds it now is the week's budget, not his word: after 2026-12-27 18:00. Its first piece, the attended lib (refactor-attended-lib-is-the-whole-runner), has its place in lab-tools' order (rank 6). | 2026-12-24 (the Top): the weekly brake is off (the author has a reset in hand); the budget wait falls, the refactor goes on now, attended lib first.

Opened
: 2026-12-20

Rank
: 12


<a id="osfact-efi-disk-image"></a>
### osfact: a disk image with an EFI partition, for phones that start from one

Project
: linux-phone-oco/lab-tools

Status
: open

Note
: Making the image only; getting it onto a phone is not osfact's (the author, turn 2026-12-22-234715), see osfact-writes-a-phone-without-slots. Built on osfact's new shape, not the old: an adapter and data, no change to the core. A GPT with 4096-byte sectors, an EFI partition (systemd-boot, kernel, ramdisk, device trees) and an ext4 root, built twice, equal. For surya it is the fallback: the U-Boot image it starts has the header values osfact already packs for walleye, and postmarketOS started Linux that way until March 2025 (research surya-on-debian, 'What surya asks of osfact').

Opened
: 2026-12-22

Waits
: a phone that does not start Linux from an Android boot image; none is known

Waits kind
: none

Proof
: osfact pack and verify on surya's device.toml

Rank
: 30

About
: xiaomi-surya


<a id="device-template-says-osfact"></a>
### The template's README describes a lab as walleye's is now: osfact, parts, a kernel list

Project
: linux-phone-oco/device-template

Status
: done

Note
: Purpose: a new phone's lab starts from the way labs work today - osfact, parts, a kernel list - not from the older flash way. | For the template's owner; seen by the steward 2026-12-22, not changed there. README: "for a phone running postmarketOS" and "lpoco lab flash now IMAGE BOOTLOADER" describe the older way. A lab today declares parts/ and [[composition]] in device.toml, and osfact packs the image (google-walleye-lab is the example). "Surya is the first phone made this way" holds for the manifest only. The map has no parts/ line and lists procedures/, kernel/, tools/ and research/, which the template itself does not carry: say that a lab adds them. device.toml's comment "the postmarketOS codename" goes with it. | 2026-12-24: done, device-template #77: README says a lab is device.toml, osfact parts, a kernel list and the one flow; provision and lpoco lab flash are gone, AGENTS.md follows.

Opened
: 2026-12-22

Rank
: 12

About
: device-template


<a id="paused-lane-claims-shown-with-age"></a>
### A paused phone's parts: show the last measured value with its age, not only 'unknown'

Project
: linux-phone-oco/docs

Status
: open

Note
: Chosen 2026-12-22 (the Top's message): go with the pick, last result with its date. Next: the field and the pages, by the owner. Decision 2026-11-17-parts-staleness-and-unknown turns every claim older than 30 days to unknown. Surya's lane is paused, so on 2026-12-22 all its 25 parts read unknown in support_status although 13 were last said to work; the last value survives only inside the note. Pick: keep the rule and the word unknown, and let the pages show "last measured: works, 2026-11-19" beside it, as a field with its date. Rejected: re-dating the claims (nobody measured them), and exempting a paused phone (a stale claim would read as current).

Opened
: 2026-12-22

Rank
: 12

About
: xiaomi-surya


<a id="surya-moves-to-debian"></a>
### surya's bare Debian replaces its Nura and Sxmo system

Project
: linux-phone-oco/surya-lab

Status
: done

Note
: Carries decision 2026-12-22-surya-debian-first-a-clean-replacement. The fourteen steps and whose each is: research surya-on-debian. Surya's own are in surya-lab's queue (surya-stock-image-second-copy to surya-kernel-supported-line); lab-tools' are here: osfact-debian-root-starts-in-a-virtual-machine, health-sound-checks-without-a-graphical-session, osfact-writes-a-phone-without-slots. Done when surya-bare-root-default is done and the suite passes on it what run 20261119-174310 passed. Each step is marked free of osfact or waiting for its new shape (the author, turn 2026-12-22-235417). Free now: surya-stock-image-second-copy, surya-kernel-split-into-topics, surya-device-toml-as-walleye, surya-debian-packages-and-files, health-sound-checks-without-a-graphical-session. 2026-12-23: no author at hand is needed - surya's keeper runs the phone, as walleye's does. Closed 2026-12-23 into its steps (the Top's ask): osfact 0.57.0 has what surya's first root needs and surya packs with it, so nothing waits on osfact's shape; the fourteen steps go on as surya-lab's own items and lab-tools' (research surya-on-debian), each ranked in its own queue.

Opened
: 2026-12-22

About
: xiaomi-surya


<a id="osfact-debian-root-starts-in-a-virtual-machine"></a>
### A Debian root osfact packed starts in a virtual machine on CI: keys made, login over ssh, services up, health report written

Project
: linux-phone-oco/lab-tools

Status
: in-progress

Note
: Done by hand on the lab machine, 2026-12-23, with surya's list: research debian-root-first-start-in-a-virtual-machine (scripts, answers, and what a lasting proof pins). The fix it asked of osfact, ssh host keys made at the first start, is on main: lab-tools #862 (main de6d5ed6); its release comes after 0.53.1. Left: the same start on CI, from pinned files, so that every osfact release is held to it. First make run.sh's work a test of osfact's (Rust, ignored, in the job osfact-deb), then the kernel, qemu and busybox by sha256 from the dated snapshot.

Opened
: 2026-12-22

Rank
: 6

About
: base-distro


<a id="modem-userland-tqftpserv-writes-short-files"></a>
### The shared part qcom/modem-userland gives a tqftpserv that writes short files (1.2 or later), on Debian and on Alpine

Project
: linux-phone-oco/lab-tools

Status
: open

Note
: Trixie has tqftpserv 1.1-4 and Alpine 3.24 has 1.1.1-r0 (read 2026-12-22); before 1.2 it never writes the modem's short files, and surya's modem stayed off for it (surya-lab research modem-online-tqftpserv). walleye's lane met the same on 2026-12-20 and pins its own build in the modem image. The part names plain tqftpserv, so a composed root gets the old one. Debian testing has 1.3-1, with dependencies trixie meets. Look first how osfact takes one package from another suite, by pin or through --built; surya's sensors need the same way for iio-sensor-proxy 3.9-1 and libssc2 0.4.4-2.1.

Opened
: 2026-12-22

Rank
: 7

About
: modem-calls


<a id="health-sound-checks-without-a-graphical-session"></a>
### The sound checks run on a phone without a graphical session

Project
: linux-phone-oco/lab-tools

Status
: open

Note
: Step 6 of research surya-on-debian. health/suite/lib.sh finds the sound server through a logged-in user's session (session_user); without one, surya's speaker-stereo, earpiece, microphone-hears and call-echo are skipped, so a bare root could not show that sound works. Choose: a sound server run as a service (PipeWire, one owner of the card, needed for calls and Bluetooth sound later) or the sound device directly with the UCM profile. A skipped check must stay visible as not measured. Also from surya, and not surya's own: pon-reason, power-radios-basics, buttons-rtc-sim. Way taken 2026-12-23 (surya's coordinator and orchestration): the ALSA device directly with the card's UCM verb; a PipeWire-level check is a later item. Names: read surya-lab main's rootfs/sound/usr/share/alsa/ucm2/Xiaomi/surya/ (HiFi.conf, VoiceCall.conf), not a message: speaker and earpiece share one PCM, the two mics another, one of each at a time; call-echo also rests on surya-call-uplink. Measured on the old image only; on a bare root nothing is measured yet.
2026-12-23, from surya's coordinator: surya's Debian root started from memory (health 35 pass, 0 fail); its sound part comes in a few runs, which makes this point 3 of lab-tools' three on surya's road-to-the-wipe list, after lpoco-health-lab-pieces-asks-the-package-tool and osfact-writes-a-phone-without-slots.

Opened
: 2026-12-22

Needs
: build

Device
: xiaomi-surya

Rank
: 6

About
: audio-speaker


<a id="osfact-writes-a-phone-without-slots"></a>
### A finished image gets onto a phone without A/B slots: a named partition written and read back

Project
: linux-phone-oco/lab-tools

Status
: open

Note
: Step 11 of research surya-on-debian. Not a concern of making images (the author, turn 2026-12-22-234715); the id is older than that word. Today osfact/src/slot.rs (0.46.0) writes only NAME_{other}; surya has one boot partition and no slots, so its root (userdata) and boot image (boot) cannot be written. The slot rule protects the way back; without slots that is a checked file on the lab machine, so the step must name it, with its hash, and refuse without it. Needed for the wipe only, not for any image nor for the first boot from memory.
2026-12-23, from surya's coordinator after surya's first Debian start from memory: its blocker image-install-is-a-tool is done (image-install 0.1.0), so the write is image-install's now. What surya needs of it, with the proof, is surya-lab item surya-write-read-back: a finished image written to a named partition and read back, refused unless the way back's files are named and their sums checked. One measured fact before any design: on surya the sdX letters are NOT stable across starts (boot, dtbo and vbmeta were on sde one day, on sdf the next). So a partition is named by its partlabel alone, looked up at the moment of the write, checked for its size and that the label exists exactly once, and read back by the same label; a plan or a device.toml that names /dev/sdX is refused. Point 2 of lab-tools' three on surya's road-to-the-wipe list.

Opened
: 2026-12-22

Waits kind
: none

Blocked by
: image-install-is-a-tool

Needs
: build

Device
: xiaomi-surya

Rank
: 2

About
: base-distro


<a id="osfact-maker-knows-no-device"></a>
### osfact's image side names nothing that reaches a device

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: Done: lab-tools #839, read back from main 2026-12-23. The fence, osfact/tests/maker_knows_no_device.rs, names file, line and module: a line using crate::lease in relations.rs failed it as relations.rs:10: lease. Released by #840 (main d1e0f245): osfact 0.47.0 (breaking, library paths only), lpoco-manifest 0.67.0, lpoco family 0.62.0; before it, main's osfact check --device and lpoco-lab manifest check read google-walleye-lab's present device.toml as before. Walleye's osfact pin stays at 0.46.0 (docs #1417).

Opened
: 2026-12-23

About
: our-tools-refactor-to-the-canon


<a id="osfact-retired-lease-form-removed"></a>
### osfact's retired form of the lease table is removed and stays refused

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: Done: lab-tools #849, on main 2026-12-23 (286e23ad), released by #851. previous_form.rs stays, with no form in it, for the next one a breaking release replaces.

Opened
: 2026-12-23

Blocked by
: osfact-maker-knows-no-device

About
: our-tools-refactor-to-the-canon


<a id="osfact-writes-its-image-set"></a>
### osfact pack writes image-set.json; the boot image and the root can each be made alone

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: Done: lab-tools #852, on main 2026-12-23 (790a97c4), read back: image_set.rs, pack.rs and their tests are the branch's.
Proof 2026-12-23, offline from the kept files of 1b: the root alone, of a device file with no [boot], and a whole pack both gave rootfs.img 192567e0, boot.img and root.tar.gz as 1b's; both sets listed the files' own sums and sizes. On CI: tests/pack_kept_packages.rs, the ignored build.
osfact rootfs now --device made the root of the first virtual start.

Opened
: 2026-12-23

Blocked by
: osfact-maker-knows-no-device

About
: our-tools-refactor-to-the-canon


<a id="image-install-is-a-tool"></a>
### image-install, a crate and command of its own, takes over osfact's device side

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: Landing 4 built on lab-tools branch builder/image-install-is-a-tool, sent to the lab-tools owner to land and release 2026-12-23. image-install (crate and command) has osfact's whole device side; image-set is the types both depend on; osfact writes no plan. Commands: osfact pack, then image-install plan now --device F --set OUT/image-set.json; image-install run now --plan F. A lab's changes: lab-tools image-install/README.md, 'Coming from osfact's install'. Proven on the lab machine, offline from walleye's kept packages and empty folders: old and new packs give byte-equal rootfs.img, boot.img, root.tar.gz, image set, three plans and dry runs; captured old output is held by image-install/tests/before_the_cut.rs; the sides are held by image-install/tests/sides (whole crates: maker osfact, contract image-set, device image-install). Not proven: any phone run by image-install. NEXT: lab-tools lands and releases image-set 0.1.0 and image-install 0.1.0; walleye takes it on purpose (its edges are held); then landing 5.
Done 2026-12-23: lab-tools #885 (main 0bd66843), released by #887 (main a1f4eaa5), read back from the tags: osfact 0.59.0 (makes images only), image-install 0.1.0 and image-set 0.1.0 on tags of their own, image-install-v0.1.0 with image-install-x86_64 and its .sha256; lpoco family 0.64.0, lpoco-manifest 0.70.0. Landed by the renewed owner after three rebases (Cargo.lock, then osfact/tests/pack_kept_packages.rs after #879); make land-check whole and all seven schemas equal before it. From its programmer review, taken before landing: the image-install asset job replaces no asset and builds without the token (lpoco/tests/release_image_install.rs), and two README lines - a plan is made again after every pack and every device.toml change, and osfact check is asked too. The first Release run failed on GitHub's side (createCommitOnBranch); one re-run passed. Walleye's edges stay held; a lab moves by image-install/README.md, Coming from osfact's install.

Opened
: 2026-12-23

Blocked by
: osfact-retired-lease-form-removed,osfact-writes-its-image-set

Rank
: 4

About
: our-tools-refactor-to-the-canon


<a id="osfact-a-part-says-what-stays-off"></a>
### A part says what stays off, and the deb adapter takes only named packages from a second suite

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: Done 2026-12-23, lab-tools #855 (main 4e0df307), released as osfact 0.52.0. A part's services_off keeps a service a package brings off; osfact compose lists it, osfact verify --root asks for it (root-service-off). Decision 2026-12-23-a-part-says-what-stays-off.
Named packages from a second suite came with landing 1b already ([[from_suite]], whose `only` cannot be left out).
The boot-image hook needs no code: surya's part places its own file at etc/kernel/postinst.d/zz-qcom-bootimg with the default mode 0644, and run-parts does not run it (osfact/docs/design.md).
Proof 2026-12-23, offline on the lab machine: a Debian root with surya's four packages of forky and tqftpserv kept off, built twice, equal (rootfs.img 6a6acf26); verify --root says its unit is masked. Not shown: an upgrade of the package on a device.

Opened
: 2026-12-23

About
: our-tools-refactor-to-the-canon


<a id="osfact-stages-in-folders"></a>
### osfact's stages stand in folders that name them, each using only those above it

Project
: linux-phone-oco/lab-tools

Status
: open

Note
: Purpose: osfact's stages show in its folders, each using only those above it, as decision 2026-12-23-osfact-makes-images-image-install-installs-them designs. | Design: decision 2026-12-23-osfact-makes-images-image-install-installs-them, its page's landing 8. First distro's use of initsys, part's of ramdisk and composition's of pack are turned round.

Opened
: 2026-12-23

Blocked by
: image-install-is-a-tool

Rank
: 12

About
: our-tools-refactor-to-the-canon


<a id="boot-image-is-a-crate"></a>
### The boot image is a crate, and lpoco-bringup takes it from there

Project
: linux-phone-oco/lab-tools

Status
: open

Note
: Purpose: the boot image format lives in one crate that lpoco-bringup takes, as landing 9 of decision 2026-12-23-osfact-makes-images-image-install-installs-them designs. | Design: decision 2026-12-23-osfact-makes-images-image-install-installs-them, its page's landing 9.

Opened
: 2026-12-23

Blocked by
: image-install-is-a-tool

Rank
: 12

About
: our-tools-refactor-to-the-canon


<a id="attended-partition-write-retired"></a>
### lpoco-attended's adb_write_partition goes once walleye's two procedures take image-install

Project
: linux-phone-oco/lab-tools

Status
: open

Note
: Purpose: partitions are written by image-install alone, so walleye's procedures use one checked writer instead of two. | One job in two places. It stays while walleye is pinned to osfact 0.46.0.

Opened
: 2026-12-23

Blocked by
: image-install-is-a-tool

Rank
: 20

About
: our-tools-refactor-to-the-canon


<a id="osfact-keeps-a-root-s-pinned-apks"></a>
### A pack keeps its package files, and a later pack installs from them, for apk and deb alike

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: Done 2026-12-23 for apk: lab-tools #843 (main 1d65244d), released by #844 (main 9e816405) as osfact 0.48.0, lpoco family 0.62.1, lpoco-manifest 0.67.1. Proof in CI job 'osfact builds a foreign root': root_scripts (a first pack of a real Alpine root keeps its files), pack_pins_versions and pack_kept_packages (the same bytes from a kept folder while no repository answers), all passed. The first try (#841, closed) failed there: apk fetches no file for a package that installs none (alpine-base), so the files are now fetched after the builds, each held to a trusted key and to the root's own checksum. deb keeps nothing yet: item osfact-deb-pack-installs-pinned-versions (landing 1b). Walleye's osfact pin stays at 0.46.0.
Gap raised by walleye's builder 2026-12-22 (google-walleye-lab #2020, research charger-online-root; decision 2026-12-23-walleye-charger-root-waits-for-its-pins). Landing 1a of osfact's design; decision 2026-12-23-kept-packages-become-a-repository-when-used.
THE PACKAGES of step 2's root (8b06d486), whole files as their archives signed them: ~/lab-material/walleye/kept-packages/8b06d486/ on the lab machine, with SHA256SUMS. Fetched 2026-12-23 on the author's yes: 71 of 72, each held by apk verify to its signature and bytes and to its C: line in that root. The last, ssl_client 1.37.0-r32, is served by seven mirrors of Alpine's list (mirror.pilotfiber.com/alpinelinux among them). WHY: Alpine dropped these versions, and that root cannot be made again without them. END: they go when no proven root pinned to them is used or compared with any more; walleye's coordinator says when. Never published: private use only.
LEARNED: apk index holds only a package's signed head and lets altered contents through; apk verify holds every byte.

Opened
: 2026-12-22

Blocked by
: osfact-maker-knows-no-device

Needs
: build

Device
: google-walleye

Proof
: an osfact test: a root whose pinned revision the mirror no longer serves packs byte-equal from the kept copies; walleye's step-2 root plus one health part packs with its pins

Rank
: 1

About
: osfact-boot-and-pack


<a id="family-list-declared"></a>
### The lpoco family is declared as a bundle, outside the tools in it

Project
: linux-phone-oco/lab-tools

Status
: open

Note
: Seen 2026-12-23 (research all-tools-as-they-are): the family's list is a constant in host/src/family.rs, so a new program means changing lpoco-host, itself a member. Next: one declared list that lpoco-host reads (assets.yml types the same names), and say whether attended, osfact and image-install belong to it.

Opened
: 2026-12-23

Rank
: 12

About
: our-tools-refactor-to-the-canon


<a id="phone-lock-is-a-format"></a>
### Everything that changes the phone takes the same lock

Project
: linux-phone-oco/lab-tools

Status
: open

Note
: Purpose: no two tools change one phone at once; image-install waits on the lab's lock instead of writing beside a change already running. | Seen 2026-12-23 in the code, not met in practice: lpoco-lab holds STATE/phone.lock for each change (decision 2026-11-17-the-phone-is-held); osfact's install changes the same phone and never names it, and no taker was found in lpoco-attended or walleye's steps. Next: with image-install-is-a-tool, declare the lock's path and meaning as a format, and image-install takes it; a test holds the lock and sees the install wait or refuse.

Opened
: 2026-12-23

Rank
: 8

About
: our-tools-refactor-to-the-canon


<a id="lab-flash-is-two-jobs"></a>
### lpoco-lab flash leaves its making to osfact and its writing to image-install

Project
: linux-phone-oco/lab-tools

Status
: open

Note
: Purpose: one tool makes images and one writes them, so surya's writes go through image-install's checks instead of flash baking a copy of its own. | Seen 2026-12-23: devlab/src/flash.rs bakes files and services into a copy of a finished image, then writes it by fastboot; it is surya's only writer ([flash] in its device.toml). lpoco-lab kernel also packs a ramdisk of its own. Next: only once image-install can write surya's storage and osfact makes surya's image; until then flash stays.

Opened
: 2026-12-23

Rank
: 12

About
: our-tools-refactor-to-the-canon


<a id="tools-and-bundles-picture"></a>
### The picture of all our tools and bundles: each tool's job, users, needs and what ships it

Project
: linux-phone-oco/docs

Status
: done

Note
: Done 2026-12-23: the page tools-and-bundles.md (rule, drawing as it is and as it should be, what should change and whose it is), with lab-tools-as-it-is.md and all-tools-as-they-are.md as evidence. The rule's home: software canon, principle a-tool-needs-no-bundle. What is left is the owners': family-list-declared, phone-lock-is-a-format, lab-flash-is-two-jobs here; three upstream items to ideal-agent, idealkb and tad.

Opened
: 2026-12-22


<a id="template-tables-toml-not-own"></a>
### device-template's idealkb.toml stops listing tables.toml under own, so a new phone's lab takes idealkb's tables (composed_pages, turns, hardware) by follow

Project
: linux-phone-oco/device-template

Status
: open

Note
: From the Top 2026-12-23 (found by b-ikb; ikb 0.12.3 names it): in google-walleye-lab tables.toml listed under own left the base without idealkb's composed_pages, turns and hardware tables. The labs fix theirs first; then the template follows.

Opened
: 2026-12-23

Waits
: the labs' own fixes (google-walleye-lab, surya-lab) landing first

Waits kind
: none

Rank
: 20

About
: commons-only


<a id="docs-tables-toml-own-check"></a>
### docs keeps owning tables.toml for its reason; check whether any of idealkb's tables (composed_pages, turns, hardware, ...) is missing from it

Project
: linux-phone-oco/docs

Status
: open

Note
: Purpose: docs' own tables.toml is known to hold every table idealkb gives, so docs misses none of composed_pages, turns or hardware. | From the Top 2026-12-23, beside template-tables-toml-not-own: only a check, docs' reason for owning the file stands; ikb 0.12.3 names the gap.

Opened
: 2026-12-23

Rank
: 20

About
: commons-only


<a id="procedure-runs-what-is-written"></a>
### A procedure never runs an older build of its steps: rust-script does not see a change in the steps crate

Project
: linux-phone-oco/lab-tools

Status
: open

Note
: From surya's step 8 (surya-lab #515, 2026-12-23). An entry file procedures/NAME.rs takes its steps from procedures/steps by path; rust-script 0.36 rebuilt nothing after procedures/steps had changed and ran the older build. On a phone that is a run of steps nobody reviewed. surya's entry files say --force, by hand; walleye's have the same shape and were not looked at. The runner should see to it (lpoco attended run building anew when the steps crate changed), so no person has to remember a flag. Beside rust-script-cache-owned, which owns the cache but not this.

Opened
: 2026-12-23

Rank
: 5

About
: lpoco-host


<a id="phone-gives-a-file"></a>
### lpoco lab phone copies a file or a partition off the phone, hashed at both ends

Project
: linux-phone-oco/lab-tools

Status
: open

Note
: Purpose: a lab reads files and partitions off a phone with one checked command, instead of carrying base64 through phone root and hashing by itself. | From surya's step 8 (surya-lab #515, 2026-12-23): phone put exists, its opposite does not, so the read-off carries bytes as base64 through phone root and does its own hashing (surya-lab procedures/steps/src/read_off.rs). Wanted: bytes to a new local file, mode 600, sha256 taken on both sides, a refusal when they differ. Also from there: lpoco lab fastboot boot takes the serial only from the manifest, so a first visit to a phone, whose serial is just being read, needs a copy of device.toml with it written in.

Opened
: 2026-12-23

Rank
: 9

About
: lpoco-host


<a id="fastboot-asks-the-product"></a>
### lpoco lab fastboot and flash ask the bootloader its product, not only its serial, before anything is started or written

Project
: linux-phone-oco/lab-tools

Status
: open

Note
: From surya, 2026-12-23. devlab/src/fastboot.rs reaches a phone by [fastboot] serial and compares nothing else; state prints the product, boot and flash do not look at it. A wrong serial in a manifest would then start or write another phone: surya's was a guess (dc21014b, the chip's number) for five weeks, its real one is fcbd04b4. Wanted: [fastboot] product in the manifest, asked with getvar in the same breath as the serial, refused when it differs or is missing. osfact's plans ask getvar product already (install tests); one rule for both.

Opened
: 2026-12-23

Rank
: 5

About
: lpoco-host


<a id="lease-petter-shared"></a>
### walleye's petter becomes a shared lab-tools part under a neutral name: it keeps a boot lease, pets the hardware watchdog while the lease holds, and lets the phone restart by itself when the host goes quiet; one job, no device known

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: Done 2026-12-23: lab-tools #865 (main fe7e724c), tag lpoco-lease-petter-v0.1.0 (its own version, outside the family). Release asset, attached by CI and read back: lpoco-lease-petter-aarch64-unknown-linux-gnu, sha256 9f8bacebc59466122eec47c5459dded4ee4d4c0b8bf07d70dd538a67c4fab894, static aarch64, no device name in it; never replaced, so a device pins the hash. Proof on main: lease-petter/tests (line, the QEMU hand-over, watchdog, klog, lease_file, no_device_name, release). As built: --lease, --watchdog, --watchdog-driver, --window, --hard-limit, --lease-ahead required, --beat 2, --root optional; /proc, /sys and /dev mounted before the start. The driver is read from the device/driver link of the node's class device, found by its device number, before anything is opened, and compared whole; the node is held by an O_PATH handle and opened through /proc/self/fd. Holding nothing, the lease is not read and the boot ends at --window (where it differs from walleye-petter). Kernel-log contract, word for word in tests/klog.rs: 'lpoco-lease-petter: GUARDED: <device> <driver> <node>' and 'lpoco-lease-petter: UNGUARDED: <why> - no watchdog guards the boot and the lease is not read: ...', on every change and every 60 s of uptime. --lease is read only when a regular file. Not known yet: the released binary has not been executed anywhere (no aarch64 emulator on the lab host; QEMU ran the x86_64 build with a stand-in watchdog and a made-up sysfs); no run on surya; neither phone's driver link read on the phone. Walleye's move adds --lease, --watchdog and --watchdog-driver to its init line, by its own item.
From the Top 2026-12-23, because surya's first image needs it. Source: google-walleye-lab tools/walleye-petter (cli.rs: --window, --hard-limit, --lease-ahead, --lease, --root, --beat, --watchdog, each with a WALLEYE_PETTER_* env; phone.rs holds /dev/kmsg and /proc/sysrq-trigger), its static build build/build-petter-bin.sh, decision 2026-12-04-walleye-the-lease-is-an-uptime-deadline-read-by-a-petter-that-enters-the-root. By walleye's coordinator it can be shared as it is: only the name and default paths say walleye. Name and contract to agree with walleye's and surya's coordinators (proposed: lpoco-lease-petter, env LEASE_PETTER_*, no default naming a device). Must fit osfact's rule: a tool that does one job and knows no device. Walleye moves to it later by its own item; nothing forces it off tools/walleye-petter. Built by the lab-tools owner only between osfact landings. Surya's coordinator 2026-12-23: yes to lpoco-lease-petter, LEASE_PETTER_* and the contract. Adds: the petter says at its start which watchdog it holds (driver and node, from sysfs; surya has qcom_wdt at 17c10000.watchdog as /dev/watchdog0 and a pm8916_wdt that must never be petted or armed); a --watchdog device that is not there is said and the start still ends by its window; --root stays optional (surya's first image enters no root); the hand-over test stays. For its docs: on surya the watchdog's bite is the last way back, the petter's own restart the main one (one half-alive hang warned without a reset). Walleye's coordinator's answer pending. Taken in from boot-petter-and-restart-shared (walleye's coordinator, dropped as its twin): released as a static aarch64 binary with its sha256; its fall-back stays sysrq s, then b, then reboot(2); walleye's images keep passing --lease /run/walleye/lease, so no declared path changes; the log prefix is neutral. Surya's first small image waits for this release (the Top, 2026-12-23). Walleye's coordinator 2026-12-23: yes to the name and contract. Settled: --window, --hard-limit, --lease-ahead required; --beat defaults to 2; --lease and --watchdog have no default, and a line without them is refused (walleye's init build/initramfs-osfact-lease/init:28 passes neither today; walleye's move adds both). The crate's README names the lease file's form as the contract the writer (lpoco lab's keeper, [install.lease.*]) and the petter share: one line, a deadline in whole seconds of CLOCK_BOOTTIME uptime. The sysrq s, b, reboot(2) fall-back is general; its reason (reboot -f hangs with ipa) is walleye's research, cited. Measured on the phone: the static petter ran on walleye in run 36 (research walleye-proven-4-lease-run-36-the-lease-holds-and-lapses: lease taken at 5 s, root entered at 7.9 s, the lease held the boot past the 180 s window) and runs 38 and 39 booted the same image; walleye device.toml:548's "never booted" is stale (walleye queues its fix). Not known yet: any run on surya. Added 2026-12-23 (lab-tools owner's ask, orchestration's yes, both coordinators told): opening a watchdog arms it, so the petter reads the device's driver and node from sysfs before it opens and says them, and a required --watchdog-driver NAME (LEASE_PETTER_WATCHDOG_DRIVER) must match; another driver, or none said, opens nothing and the start ends by its window (surya's research 2026-11-18-surya-pmic-bite-restarts: /dev/watchdog0 was the PMIC watchdog on one kernel). Rejected: naming it after the open, which arms the wrong one all the same. Built on lab-tools branch builder/lease-petter-shared, waiting behind osfact's branches.

Opened
: 2026-12-23

Device
: xiaomi-surya

Proof
: lab-tools' own tests carried from walleye-petter's (line, handover in QEMU where the host has it), with no device name in the binary, its usage or its defaults

Rank
: 2

About
: lpoco-host


<a id="boot-petter-and-restart-shared"></a>
### walleye-petter and walleye-reboot become lab-tools' shared parts under neutral names, released as static aarch64 binaries with sha256

Project
: linux-phone-oco/lab-tools

Status
: dropped

Note
: Dropped 2026-12-23 by orchestration as the twin of lease-petter-shared (the petter, with the agreed name lpoco-lease-petter), reboot-to-a-word-shared (the restart) and lease-petter-falls-back-to-a-choice (the later option), which carry all it said; surya's coordinator asked to keep one. It said: Agreed 2026-12-23 by the walleye and surya coordinators; the Top gave orchestration the go for this one item. Source: google-walleye-lab tools/walleye-petter (the lease's deadman: rule and bounds general, every value on its line or in WALLEYE_PETTER_* env; fall-back sysrq s, then b, then reboot(2)) and tools/walleye-reboot (the restart with a word), built by build/build-petter-bin.sh and build-reboot-bin.sh. Only the names, the WALLEYE_PETTER_* variables, the default /run/walleye/lease and the log prefix are walleye's. Move with the tests as they are, the QEMU hand-over test included. Neutral defaults; walleye's images keep passing --lease /run/walleye/lease, so no declared path changes. One option for surya, only if its bootloader refuses a start from memory: the fall-back chooses between a plain restart (walleye's, the default) and the bootloader (a one-slot phone whose image had to be written to boot); it does not hold up the move. Until the release: walleye keeps its own, frozen except for a fix that goes to this item first; surya may read it, not copy it (the Top). After: walleye takes the released binary at its next image that is rebuilt anyway, and removes tools/walleye-petter and tools/walleye-reboot then.

Opened
: 2026-12-23

Needs
: build

Device
: google-walleye

Proof
: lab-tools releases the two binaries with sha256; their tests (walleye's, renamed) pass in lab-tools CI, the QEMU hand-over included; walleye's next rebuilt image carries the released petter with --lease /run/walleye/lease and its proven lease run passes

About
: osfact-boot-and-pack


<a id="reboot-to-a-word-shared"></a>
### walleye-reboot becomes a shared tool of its own: restart the phone with a word (bootloader), knowing no device

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: Done 2026-12-23: no new tool - restart2 in lpoco-ffs-acm is the shared one. lab-tools #867 (main f7442912) releases it as a static aarch64 binary with its sha256 on the family's lpoco-ffs-acm tag; first on lpoco-ffs-acm-v0.62.10 (release #869): restart2-aarch64-unknown-linux-gnu, sha256 7ef0d1055fe31da1f32ddc80cf4f9d6b79c455719107aec570d9a03db7951fdd, read back (sum holds, static aarch64, no device name). The hash moves with each family release; a device pins one. Proof: ffs-acm/tests/release.rs, tests/restart2.rs. Not known yet: this binary has not been executed anywhere; walleye's own walleye-reboot is what ran on a phone.
Asked by surya's coordinator 2026-12-23 beside lease-petter-shared; source google-walleye-lab's walleye-reboot (the restart2 'bootloader' of linux-to-bootloader-by-restart2). Name and contract to agree with both coordinators. Released as a static aarch64 binary with its sha256 (build-reboot-bin.sh's way), beside lpoco-lease-petter. The tool exists already: restart2 in lpoco-ffs-acm, lifted from walleye-reboot (same code and tests, no device name, only bootloader allowed); no new name. Missing only its release as a static aarch64 binary with its sha256.

Opened
: 2026-12-23

Device
: xiaomi-surya

Rank
: 2

About
: lpoco-host


<a id="lease-petter-falls-back-to-a-choice"></a>
### lpoco-lease-petter's fall-back is a choice: a plain restart (the default) or the bootloader

Project
: linux-phone-oco/lab-tools

Status
: in-progress

Note
: Needed now, for the default boot image (surya-lab item surya-starts-from-boot). Written on lab-tools branch builder/lease-petter-falls-back-to-a-choice, one commit, NOT landed: --fall-back restart|bootloader and --hard-limit none. Proof: lease-petter/tests (line.rs; handover.rs in QEMU, where a fall back from the emptied ramdisk restarts with the command bootloader). On a phone: not run; planned in surya-lab research surya-default-boot-proofs.

Opened
: 2026-12-23

Device
: xiaomi-surya

Rank
: 7

About
: lpoco-host


<a id="osfact-a-part-says-the-host-s-address"></a>
### osfact: a part says the address the lab machine gets over the cable, as it says the phone's

Project
: linux-phone-oco/lab-tools

Status
: open

Note
: Asked by surya's lane coordinator, 2026-12-23: the lab machine needs an address on the cable too, and walleye's run 43 was lost because it came 3 s late. Today a part does it with dnsmasq (package, service, etc/dnsmasq.conf), the same on Alpine and Debian: walleye's lab/usb-access. Next: read the times in surya's virtual start with dnsmasq. If they are too long, or the file is written a second time by hand, let [[network]] say it (gives_host = "172.16.44.2"): networkd has DHCPServer= on the link, Alpine needs a small server.

Opened
: 2026-12-23

Waits
: surya's Debian root started in a virtual machine: the times seen with dnsmasq

Waits kind
: none

Rank
: 12

About
: osfact-file-names-its-reader


<a id="osfact-networkmanager-leaves-the-set-interface"></a>
### osfact: NetworkManager leaves alone an interface whose address a part said and networkd sets

Project
: linux-phone-oco/lab-tools

Status
: open

Note
: Asked by surya's lane coordinator, 2026-12-23. Surya's modem part brings NetworkManager into the same root, and it is expected to take a wired link nobody claimed (not tried). Where the root holds NetworkManager and networkd sets an interface, the networkd adapter (osfact/src/netsys.rs) writes NetworkManager's unmanaged-devices line for that interface too: its Setting takes any number of files. The adapter then has to know what packages the image holds. Until then surya's part may place that file itself. Try first in the virtual machine whether NetworkManager does take it.

Opened
: 2026-12-23

Waits
: surya's modem part, the first root that holds NetworkManager

Waits kind
: none

Rank
: 12

About
: osfact-file-names-its-reader


<a id="osfact-verify-says-whether-a-file-runs"></a>
### osfact verify --root holds a file to whether it can be run, not only to its text

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: Done 2026-12-23, lab-tools #860 (main c199581a), released as osfact 0.53.1. First case: surya's file over qcom-phone-utils' kernel hook, which writes the boot partition when run with mobile.model= on the command line. osfact's tests: 579 passed, 0 failed. What its last review left: item osfact-composition-refuses-a-mode-it-cannot-read, and an executable file in osfact-deb-root-with-services-built-and-verified-on-ci.

Opened
: 2026-12-23

About
: osfact-a-part-says-what-stays-off


<a id="init-starts-a-program"></a>
### The generated bring-up init starts a declared program at a declared moment, and says what happens when it ends

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: Blocks surya's first small image (surya-lab surya-small-image-packed, #527), beside lease-petter-shared. lpoco bringup initramfs init (bringup/src/init.sh) has no line that starts a program, so the petter cannot be in an image made by it; walleye keeps a hand-written init for the same reason (google-walleye-lab research walleye-generated-init-gaps, gap 1). Proposed: [[boot.start]] after = "qcom-wdt" (a module of /modules.list; absent: after all), run = ["/bin/lpoco-lease-petter", ...] as argv, on_exit = "restart" (sysrq s, then b: a petter that ended must not leave the phone up unwatched) or "nothing". The petter's values are the device's own: written once in device.toml, tested there. Proof: an emulated start in which the program runs, and one in which it ends and the machine restarts. The Top's go 2026-12-23: built by the lab-tools owner after lease-petter-shared, between osfact's landings, once b-of-it-2 has said whether the generated init is in osfact's redesign. Conditions: the init knows nothing of a lease - it only starts each declared program with its arguments, in the background, before it waits; and both phones end with one way. Walleye's today (google-walleye-lab build/initramfs-osfact-lease/init:28, hand-written): ( /bin/walleye-petter --window 180 --hard-limit 900 --lease-ahead 120 --root /mm; then on its end a kernel-log line, reboot -f, sleep 5, sysrq b ) & - so the declaration needs a general 'when it ends' (say it, then restart) as well as program and arguments, or walleye keeps a second way; walleye moves to it by an item of its own.
Done 2026-12-23: lab-tools #872 (main a5a247af), released by #873 (main c626e13b) as lpoco-bringup 0.63.0, lpoco-manifest 0.69.0 and osfact 0.56.0, read back from main's tags. [[boot.start]]: run (argv), on_exit (restart or nothing, no default), after (a module of /modules.list); restart is lpoco-lease-petter's own fall back, so both end one way. Proof: bringup/tests/start.rs, and start_qemu.rs, which boots the generated init in QEMU on the lab machine's kernel - the program runs with its arguments, and one that ends restarts the machine (CI skips it: no busybox on the runner). Before a lab adds the table: lpoco-attended on lpoco-manifest 0.69.0 (rhizoid's bump) and its release. Walleye moves to it by an item of its own.

Opened
: 2026-12-23

Needs
: build

Device
: xiaomi-surya

Rank
: 3

About
: lpoco-host


<a id="init-says-ready-without-usb0"></a>
### The generated bring-up init says ready and telnetd on ADDRESS even when usb0 did not come up

Project
: linux-phone-oco/lab-tools

Status
: open

Note
: Seen in an emulated start of surya's ramdisk and read in bringup/src/init.sh: after the ifconfig that may fail, telnetd is started, its result is not asked, and the lines 'telnetd on ...' and 'ready' come in every case. A run that reads the log after a lost start (pstore) is then told the network was there. Wanted: telnetd only when usb0 is up, its own failure said, and 'ready' only when all of it holds; else 'NOT ready: ' and what is missing. Beside it, numbered steps (step N: ...) as walleye's hand init has, so a start that stops says where.
Read 2026-12-23 on lab-tools main c626e13b, after #872: still so - init.sh starts udhcpd and telnetd and says 'telnetd on' and 'ready' whatever the ifconfig gave. bringup/tests/start_qemu.rs (from #872) boots the generated init in QEMU and can carry the proof: one start with ecm in the list, one without.

Opened
: 2026-12-23

Device
: xiaomi-surya

Rank
: 7

About
: lpoco-host


<a id="bringup-image-smaller-gaps"></a>
### lpoco bringup: ramdisk spec from a declaration, board-id checked, an emulated start, NCM as a choice

Project
: linux-phone-oco/lab-tools

Status
: open

Note
: Purpose: a small bring-up image is made and checked by lpoco bringup from declarations, so surya and walleye stop writing ramdisk specs and checks by hand. | From surya's small image (surya-lab #527), none of them blocking: (1) the ramdisk's spec and /modules.list are not made from a declaration: surya writes them in procedures/steps/src/ramdisk.rs, walleye by hand; look first at osfact-ramdisk-from-parts, which may be the home. (2) image check reads qcom,msm-id but not qcom,board-id, by which the bootloader also chooses. (3) no emulated start of a kernel and ramdisk; surya's run is its research surya-small-image-emulated. (4) the gadget is ECM only; surya's old system raises NCM with the same kernel, and surya takes ECM first.

Opened
: 2026-12-23

Device
: xiaomi-surya

Rank
: 12

About
: lpoco-host


<a id="lpoco-health-says-skip-for-hardware-a-machine-has-not"></a>
### lpoco-health says fail for hardware the machine does not have, where nothing says it should: 19 of 36 answers in a virtual machine

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: Seen 2026-12-23 in research debian-root-first-start-in-a-virtual-machine, with no device profile in the root. surya-lab's debian/first-start.md asks for 'not measured'. Next: read whether a device profile already turns these into skip; if so the root needs one, and nothing changes in the suite. Read 2026-12-23 by orchestration on lab-tools main: health/suite/lib.sh sources /etc/lpoco-health/health.env, written from device.toml [health]; a part is skipped only when listed in ABSENT (absent()), so with no health.env at all - as in surya's trial root, 35 of 82 checks failing - every hardware check runs and fails. The Top's go 2026-12-23, in the same stretch as the arm64 .debs (the author wants the check in both Debian roots from the start; a check that cries wolf gets ignored). The rule to look for, the suite's to design: the device's own declaration says what it has; a declared part that is missing fails, an undeclared one is skipped, and with no declaration the report says so once instead of failing part by part. Weigh against today's ABSENT (opt-out) and both labs' present health.env, so that walleye's report does not change unasked.
Done 2026-12-23: lab-tools #888 (main 9207b783), released as lpoco-health 0.64.1 (#889, main 9861d997), read back from the tag. Decision 2026-12-23-with-no-declaration-the-parts-are-not-measured. Proof: health/tests/no_declaration.rs - with_no_declaration_no_part_fails_and_the_one_reason_is_named (seen failing first; in the captured virtual machine run 19 fails become 0 for parts, a really failed unit still fails), and each_labs_declaration_is_answered_as_before from both labs' health.env as on their main (walleye f31bd1c3, surya acac580). The labs do nothing: a root gets it with the package. To know: surya's trial root's 35 fails stay - its health.env had been put in by hand, so they are surya's declaration run on a virtual machine; its first-start page's 'not measured' holds only for a root without health.env. A phone that took the package alone, with no health.env, now gets skips where it ran these checks before.

Opened
: 2026-12-23

Needs
: build

Device
: xiaomi-surya

Rank
: 4

About
: lpoco-health


<a id="osfact-takes-a-package-the-lab-keeps-to-itself"></a>
### osfact: a package that is a file on the lab machine, never published, goes into a root without a repository in the root's sources

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: Built on lab-tools branch builder/osfact-takes-a-package-the-lab-keeps-to-itself (459b1f0f), sent to lab-tools' owner to land and release 2026-12-23 (decision 2026-12-23-a-package-file-of-the-lab-is-said-in-device-toml). Keys, deb only: [package_files] dir (relative to device.toml's folder); [package_files.DISTRIBUTION.PACKAGE] file, sha256, may_be_passed_on (left out: may not). The root's packages file says 'file NAME SHA256 may-be-passed-on' or 'may-not-be-passed-on'; image-set.json is version 2 with may_not_be_passed_on (breaking). A file whose package no part names is not taken, and a build that would install that package from a repository stops. Proven offline from empty folders against a local Debian archive: no source of the root names the file's source, a second pack from the kept folder alone gives the same root sum, and a pack without the part gives rootfs, root.tar.gz and boot.img byte for byte as main does. Not proven: a phone; no lab's device.toml says a file yet. Who publishes an image today: the conveyor publishes only packages and binaries and no lab publishes images, so nothing has to refuse yet. NEXT: lab-tools lands and releases; then surya's lane writes [package_files] for its root with sound, sensors and calls, and this item is done. Done: lab-tools #870, released in osfact 0.56.0 (#873), read back 2026-12-23.

Opened
: 2026-12-23

About
: osfact-debian-root-starts-in-a-virtual-machine


<a id="osfact-composition-refuses-a-mode-it-cannot-read"></a>
### osfact refuses a composition file whose mode is no mode when it reads it, not file by file in verify

Project
: linux-phone-oco/lab-tools

Status
: open

Note
: Purpose: a bad mode in a composition file is refused once, by name, when it is read, not as one failed line per file in verify. | From the review of lab-tools #860, 2026-12-23, none of it a fault in a root made today. Composed.File.mode is a string that only verify.rs reads as a number: a composition file (--composition) with a mode that is none becomes one failed line per file, where composition::read should refuse the file by name. With it: osfact/README.md's root-file row says a file "can be run only where the composition's mode says so"; the check asks both ways, so "exactly where". tests/verify_root.rs, debian_root writes its files without a mode.
FIRST TEST, failing: composition::read refuses a composition whose file has mode "rwx", naming the file and the mode.

Opened
: 2026-12-23

Rank
: 12

About
: osfact-verify-says-whether-a-file-runs


<a id="install-slot-start-test-timed-under-load"></a>
### osfact's tests/install_slot_start.rs a_mount_the_image_refuses_stops_the_entry_at_that_line_with_its_status passes alone and fails under load: its outcome must not hang on time

Project
: linux-phone-oco/lab-tools

Status
: open

Note
: Purpose: osfact's test gives the same outcome under load as alone, so land's local check never fails a sound change by timing. | Seen by b-lt-o 2026-12-23: failed once in land's local check at load ~15 on 12 threads, passed five runs after and on the retry. Not known yet: whether it waits on a wall clock or on a stand-in's timing; read the test first. In osfact's redesign claim: for b-of-it-2 or between its landings.

Opened
: 2026-12-23

Device
: google-walleye

Proof
: the test passes in two land-checks run together at load 15 and more, as rust-script-cache-owned proved its pairs

Rank
: 9

About
: osfact-boot-and-pack


<a id="lpoco-layer-pack-device-debs-whole"></a>
### lpoco layer pack writes a device's .debs whole: its config package, the kernel's modules, and a boot image that reads [boot]

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: Three gaps raised by walleye's builder 2026-12-23 (google-walleye-lab #2099, research deb-parts-packed), none bent around; lpoco layer pack 0.62.9 wrote linux-google-walleye_0.1.0_arm64.deb and google-walleye-boot_0.1.0_all.deb, two packs equal. (1) No google-walleye-config package is written: walleye's [layer] declares no file, so the device layer's .deb is the boot package alone - say how a device's config package is declared, or write it from the layer. (2) The kernel package has no modules: proven-4's build kept none though its config has 1503 =m - the package should carry the build's modules (or say they are absent and why). (3) The generated google-walleye-bootimg joins vmlinuz and the dtb as they are and reads neither [boot] kernel_compression = gzip, avb_footer nor partition_size: with walleye's 42 MB vmlinuz its image would not fit the 32 MiB boot partition. Nothing walleye makes today is affected (its images come from osfact pack); walleye's Debian root needs all three. Not known yet: the install in an arm64 trixie (the lab host has no emulator; lab-tools' CI job osfact-deb-arm64 can). Orchestration 2026-12-23, after b-of-it-2's read of lab-tools main: the AVB footer and the partition size are osfact's already (osfact::android_bootimg::pack, osfact/src/android_bootimg.rs, footer in avb.rs; with avb_footer = true pack refuses an image past partition_size, without it android_bootimg::check does) - take them, build neither twice. Build only gzip: one function beside pack, kernel bytes and [boot] kernel_compression in, compressed bytes out before the dtb is appended, fixed settings so equal inputs give equal bytes, an already compressed kernel left alone (or walleye's osfact images change). The on-phone side (osfact/src/nfpm.rs bootimg_script, shell around mkbootimg) cannot call pack: a small arm64 program around pack in the boot package (landing 9's crate takes it over), not avbtool; until then bootimg_script refuses a [boot] with avb_footer or kernel_compression instead of ignoring them. Touches osfact (redesign claim): agree each file with b-of-it-2 first; its landing 8 will touch nfpm.rs.
Done on the tools' side 2026-12-23: lab-tools #902 (main eddecb95), released by #903 (main 4d5078cf) as lpoco-layer 0.65.2 and osfact 0.61.1, read back from the tags. (3) built: lpoco layer pack --format deb --kernel-build B --ramdisk R packs NAME-bootimg (arm64, needs linux-NAME) holding /boot/NAME.img, made at pack time by osfact's boot format - the Image gzipped as [boot] says (new osfact::android_bootimg::compress_kernel: flate2 level 9, no name, no time; an already gzipped kernel left alone; another word refused; not called by osfact pack, so walleye's osfact images are byte-equal), the dtb appended, pack, the AVB footer, and check against [boot] (partition_size among it). Such a [boot] gets no on-phone script or trigger, and osfact's bootimg_script refuses avb_footer and kernel_compression instead of ignoring them. [boot.hooks] inputs is refused there, since the pack does not run it. (1) and (2) needed no new declaration: [[layer.file]] and needs already make NAME-config, and the build's modules/ is already packed - the run now says why no config package is written and when linux-NAME holds no modules. Proof: layer/tests/boot_image.rs (14 tests), osfact/tests/boot_format.rs, and CI's arm64 job, which installed walleye-shaped device .debs in an arm64 trixie on #902 and #903. What the row's proof asks of walleye's real build is walleye's: a build folder with Image, kernel.release, dtbs/ and modules/ (proven-4 kept no modules), an xz ramdisk, [[layer.file]] entries if it wants google-walleye-config, and it writes /boot/google-walleye.img itself. Not known yet: an image from walleye's real kernel and ramdisk, and its start. Left, row bootimg-made-on-the-phone-by-a-program.

Opened
: 2026-12-23

Device
: google-walleye

Proof
: lpoco layer pack of walleye writes linux-google-walleye with its modules, google-walleye-config with the layer's files, and a bootimg package whose image honours [boot] (gzip, AVB footer, partition size) and fits 32 MiB; each installs in arm64 trixie in CI

Rank
: 5

About
: osfact-boot-and-pack


<a id="lpoco-health-release-carries-arm64-debs"></a>
### lpoco-health's release carries its arm64 .debs as assets (with their sha256), as CI's ours-as-deb-arm64 already builds them, so a device.toml can name lpoco-health by file and sha256

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: Asked by surya's coordinator 2026-12-23: a Debian root cannot have lpoco-health yet (osfact 0.54.0: no source gives lpoco-health); lpoco-health-v0.62.8 carries only the x86_64 binary. With osfact-takes-a-package-the-lab-keeps-to-itself it unlocks health in both phones' Debian roots for now; the lasting way is osfact-deb-publish-kept-and-repository (blocked by conveyor-deb-lane). The Top's go 2026-12-23 (the author asked for the systems covered by the health check from the start): built by the renewed lab-tools owner after init-starts-a-program, before lpoco-layer-pack-device-debs-whole. Attach only what CI built and installed in the same run, with sha256; the labs name it in [package_files] with may_be_passed_on = true (our own, 0BSD). Widened 2026-12-23 (the Top, from google-walleye-lab #2102: walleye's Debian profile stops at no source gives lpoco-console-scale, lpoco-health, neard): the same item carries the arm64 .debs of lpoco-console-scale and neard too, if CI's same job builds and installs them; for any not from that job, the row says what is missing. neard: say whose it is - our own build (0BSD) or upstream's neard (its own licence, which decides may_be_passed_on) - before it is attached.
Done 2026-12-23: lab-tools #890 (main 30d64e04); its first real run was the next release, #892 (main 2d0b0ed2), tag lpoco-health-v0.64.2. Read back from the release: lpoco-health_0.64.2_arm64.deb sha256 648a0d92aab185efa543136ab624b3410a2af5cd08751aeed16d7029802ee5cf and lpoco-console-scale_0.64.2_arm64.deb sha256 c28cc3b5aa74da6b7ccf98269bd57bff84472e3796858d85556c1d54ca30f333, each with NAME.deb.sha256 beside it; downloaded once and sha256sum -c says OK for both. The Assets job (debs) runs the very target of CI's arm64 job, so what is attached was installed in an arm64 trixie in that run; it replaces no asset. Both carry the family's version now (they were all 0.0.1 before). 0.64.2 also holds no-declaration (#888). A lab's lines: lab-tools health/README.md, The arm64 .debs on a release ([package_files.debian.NAME], may_be_passed_on = true: ours, 0BSD). neard is NOT attached: backlog neard-deb-needs-its-source-beside-it. Proof: health/tests/release.rs and osfact/tests/packaged_deb.rs. #890 merged while its 'build, test, lint' check was being re-run after a stalled apt-get on the runner; main's CI passed on 30d64e04 afterwards.

Opened
: 2026-12-23

Device
: xiaomi-surya

Proof
: the release's assets list the arm64 .debs with sums that match what CI built, read back from the release

Rank
: 4

About
: lpoco-health


<a id="osfact-pack-reads-the-index-once"></a>
### An unpinned pack reads the package index once and builds both roots from it, or says a source changed between its builds - never 'the two builds differ' for a publish in between

Project
: linux-phone-oco/lab-tools

Status
: open

Note
: Sign from walleye via the Top 2026-12-23: a pack stopped at 'the two builds differ' when our own repository published between its two builds (lpoco-console-scale 0.62.9 -> 0.62.10); it passed on the next run. The refusal is right, the reason it gives is not. In osfact's redesign claim: for b-of-it-2 or between its landings, agreed with it.

Opened
: 2026-12-23

Device
: google-walleye

Proof
: osfact's own test: a stand-in index that changes between the two builds gives either equal roots (one read) or a refusal naming the source that changed

Rank
: 12

About
: osfact-boot-and-pack


<a id="osfact-debian-root-has-udev"></a>
### osfact's Debian root has udev and kmod by the distribution file, not by the chance of another package

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: Done 2026-12-23: lab-tools #874 (main e27c4088), released as osfact 0.57.0; the real amd64 build passed in the CI job osfact-deb. Found by surya's trial root of 2026-12-23 (surya-lab #538: core, way-back, lab/usb-access; osfact 0.54.0): udev is a separate Debian package of priority important, outside the required set, so a small root has none; osfact's own two trial roots did not show it, network-manager pulls udev in.
The distribution file names udev and kmod. Both, because udev asks for libkmod2 and not for kmod, which is modprobe. The test on the smallest composition is the real build of the distribution alone (osfact/tests/rootfs_deb.rs, the CI job osfact-deb): udev's units and modprobe are in it.
Proof 2026-12-23, offline on the lab machine: surya's three parts with a throwaway key and the link file of the virtual machine's card, 125 packages, built twice, equal (rootfs.img e6046593). In a virtual machine: running, no failed unit, device units for the disk, usb0 and ttyAMA0, the serial getty active, usb0 named by the .link file, and virtio_balloon loaded by udev once the kernel's modules were put in. Not shown: a phone.
TAKING 0.57.0: a part that names udev or kmod is refused on Debian, so surya's parts/core.toml drops its udev line in the change that moves the pin, and its kept root's packages file lacks kmod, so its next root is made without --pins once or with kmod added. "Device units exist after a start" as a lasting check belongs to osfact-debian-root-starts-in-a-virtual-machine.

Opened
: 2026-12-23

Device
: xiaomi-surya

Rank
: 4

About
: osfact-root-deb


<a id="osfact-small-gaps-from-surya"></a>
### osfact, from surya's first root: a tar from rootfs now, a part's file by name, a reference distribution by name, a schema on compose's output

Project
: linux-phone-oco/lab-tools

Status
: open

Note
: From surya's trial root (surya-lab #538, #539), none blocking. (1) rootfs now writes no root.tar.gz, as pack does, so verify --root cannot be run on its output: surya read the files out of the image with debugfs. Or verify takes the image. (2) A part's [[file]] holds its text only; from = "rootfs/way-back/...", as a ramdisk's files have, would end surya's copies, now held equal by its parts stage (rootfs/, tests/health/, health.env). (3) The reference distributions are compiled in but cannot be named or printed: --distro debian; surya pins a downloaded copy by sha256. (4) compose --format json names no schema (the canon's schema-from-the-types).

Opened
: 2026-12-23

Device
: xiaomi-surya

Rank
: 9

About
: osfact-root-deb


<a id="osfact-kept-file-says-not-passed-on"></a>
### A lab's own file osfact keeps (OUT/kept) carries, beside it, the mark that it may not be passed on, as its [package_files] may_be_passed_on = false says

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: Built and reviewed: branch builder/osfact-kept-file-says-not-passed-on in lab-tools (c853c000), sent to its owner to land. Beside each file in OUT/kept that [package_files] does not say may_be_passed_on of lies FILE.may-not-be-passed-on, a short text, listed in SHA256SUMS: a copy of the folder or of NAME* carries it, and a copy that lost it is refused by sha256sum -c and by osfact. One with may_be_passed_on = true has none. A folder kept before is still installed from, and the one written from it has the marks. An OUT/kept that lacks them is refused before a build, saying the way on, since a kept folder is never changed.
Proof 2026-12-23: osfact's tests (tests/package_files.rs runs the keeping step for both words, tests/pack_kept_packages.rs the folder); and for real, offline, with kmod standing in for a lab's file: an unmarked folder in, a marked one out; a second pack from the marked one gives the same root (rootfs.img f72162c3) and the same SHA256SUMS.
Known limits: the mark says nothing to who copies the .deb alone by its full name; and what is marked is what device.toml says, so an entry taken out of [package_files] takes the mark with it (the pins still refuse such a pack, by their file line). An osfact from before this refuses a marked folder, naming the mark.
Done 2026-12-23: lab-tools #879 (main e2e6a39f), released as osfact 0.58.0 (#880), read back from main. Proof: osfact/tests/pack_kept_packages.rs and package_files.rs.

Opened
: 2026-12-23

Device
: xiaomi-surya

Proof
: osfact's own test: a pack with a may_be_passed_on = false file leaves a mark beside it in OUT/kept that a copy carries, and one with true leaves none

Rank
: 4

About
: osfact-boot-and-pack


<a id="osfact-package-files-other-distribution-said"></a>
### osfact says when a [package_files] table names another distribution than the root's, instead of skipping it without a word

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: Built and reviewed: branch builder/osfact-package-files-other-distribution-said in lab-tools (4b8d42c3), on top of osfact-kept-file-says-not-passed-on, sent to its owner to land. A pack of a Debian image with a table for Alpine says "[package_files.alpine]: not taken, this image is of debian (files for: neard)", in a dry run too. A table of a distribution osfact does not know is refused, as before. Proof: osfact's own test, tests/package_files.rs.
Done 2026-12-23: lab-tools #881 (main fa4d99a7), released as osfact 0.58.1 (#882), read back from main. Proof: osfact/tests/package_files.rs.

Opened
: 2026-12-23

Device
: xiaomi-surya

Proof
: osfact's own test: a device.toml with [package_files] for another distribution packs with a line naming the table it did not take

Rank
: 6

About
: osfact-boot-and-pack


<a id="arm64-debian-root-check-tool"></a>
### One lab-tools tool installs a phone's .debs in an arm64 Debian root on the host: root image by digest, Debian's qemu-user in a user namespace only, env -i chroot

Project
: linux-phone-oco/lab-tools

Status
: open

Note
: Proposed by walleye's builder 2026-12-23 (google-walleye-lab #2108, research debs-in-arm64-trixie): surya-lab's debian/check.sh (four steps) and debian/enter-arm64.sh ran for walleye unchanged - walleye's linux-google-walleye and google-walleye-boot install and list in arm64 trixie that way, and the host's binfmt entries were the same before and after. So one tool for both phones, taking per phone only a packages folder, optional files to lay in and the script run in the root. Two seams to lift from surya's files: the binfmt entry's name (surya-aarch64), and DEBIAN/../rootfs and DEBIAN/in-the-root.sh found by layout rather than by argument. Until it exists walleye keeps its run as text only (run.sh.txt, in-the-root.sh.txt), with no repeatable check of its own. Surya's coordinator agreed the way (surya-lab research surya-kernel-is-a-deb).

Opened
: 2026-12-23

Device
: google-walleye

Proof
: the tool installs walleye's and surya's .debs in arm64 trixie from each lab's packages folder by argument, nothing installed on the host and its binfmt entries unchanged; both labs' CI or land-check calls it

Rank
: 6

About
: osfact-boot-and-pack


<a id="a-run-pins-what-it-uses"></a>
### A keeper's run pins what it uses by itself - its steps crate's lock and the host's lpoco programs by checksum - so a release or a pin bump during a run changes nothing in it

Project
: linux-phone-oco/lab-tools

Status
: open

Note
: The Top 2026-12-23, after surya's first start: holding rhizoid edges and host timers by message for each run does not scale (that run held surya-lab's steps edges in docs' graph and lpoco-host-follow.timer by hand). Not known yet: what lpoco-attended's runner and lpoco lab already fix at a run's start (cargo --locked? the host binary's path or its sum?); read them first.

Opened
: 2026-12-23

Device
: xiaomi-surya

Proof
: lab-tools' own test: a run started on one lock and one host binary keeps using them while a newer pin and a newer host binary land beside it; its record names the sums it ran with

Rank
: 6

About
: attended-step-groups


<a id="init-hands-over-to-a-root"></a>
### The init lpoco bringup initramfs init generates hands over to a root: a switch_root in the ramdisk that asks PID 1, which stops udhcpd, telnetd and the serial shell, moves /proc, /sys and /dev and execs busybox's switch_root; the [[boot.start]] petter lives through it

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: Asked by surya's coordinator (design: surya-lab research surya-way-into-root, #566); built by the Top's builder. Done 2026-12-23: lab-tools #895 (cb9e1fe9), release is the owner's. [boot] hand_over = true: switch_root in the ramdisk asks PID 1, which checks the root, ends udhcpd, telnetd and terminal shells, moves /proc /sys /dev and switches; 0 taken, 2 stays and says why, 1 never taken (lab-tools bringup/README.md). Taken from walleye: the shell only asks, PID 1 polls and switches, the same services ended and mounts moved. Not taken: the asker's own checks (PID 1 checks and answers), stay() for good on a failure (here it stays askable), one-link-deep checks (also machine, interpreter, loader, libraries, noexec), shells ended by written pids (by standard input). Proof: QEMU tests in lab-tools, and surya's kernel, ramdisk, packed root and image-install in a VM (research init-hands-over-to-a-root). Not run on a phone. surya adopts: hand_over = true, --root /mm on the petter, the released lpoco-bringup and an osfact pin that knows the field, small image repacked. walleye moves by its own item. The item's proof asks GUARDED before and after: the root reads the petter's line from the kernel log, asserted in bringup/tests/handover_qemu.rs.

Opened
: 2026-12-23

Device
: xiaomi-surya

Proof
: an emulated ramdisk (bringup/tests/start_qemu.rs's harness) enters a root whose init is systemd; lpoco-lease-petter says GUARDED before and after (--root /mm), its watchdog still held, and the lease still read

Rank
: 3

About
: lpoco-host


<a id="template-stale-rendered-pages"></a>
### device-template's docs/*.md (21 pages tad render wrote on 2026-11-17) go, or are made again by a renderer the template carries - and the made ones are marked linguist-generated, as docs' are

Project
: linux-phone-oco/device-template

Status
: done

Note
: Found 2026-12-23 marking rendered pages for land 0.3.128 (the Top's ask): device-template renders no page since tad 0.16.0 (its Makefile has no render target), so its 21 pages are stale copies that every new lab inherits. Nothing to mark today. The one layout for a phone's lab decides which pages a lab has; until then a new lab should start with none of these. | 2026-12-24: done, device-template #77: all docs/*.md and docs/README.md removed; tad renders nothing since 0.16.0 and ikb composes only docs/composed/, so main carries no page nothing writes.

Opened
: 2026-12-23

Device
: google-walleye

Proof
: device-template's main carries no page nothing writes; a page it does write is marked generated and checked so by its verify

Rank
: 20

About
: device-template


<a id="vm-starts-a-packed-root"></a>
### A tool of ours starts a packed root in a virtual machine and enters it as a phone would - a ramdisk, the root into a tmpfs, switch_root, the checks read back - for both phones' roots

Project
: linux-phone-oco/lab-tools

Status
: open

Note
: Gap from surya's coordinator 2026-12-23 (surya-lab #573): surya's harness is shell scripts copied from research to research (surya-lab research/surya-bare-root-packed/2026-12-23-ram); walleye's root would use it too. init-hands-over-to-a-root needs the same for its proof (bringup/tests/start_qemu.rs), so it may grow from there. Not urgent. 2026-12-23: that proof is written to grow from - research init-hands-over-to-a-root, 'For the tool that may grow from this': its two scripts take every input as an argument, and bringup/tests/common/ boots a ramdisk and reads the console.

Opened
: 2026-12-23

Device
: xiaomi-surya

Proof
: lab-tools' own test: a packed root started in QEMU from a ramdisk into a tmpfs, entered by switch_root, reports its checks back (no failed unit), with no shell script copied from a lab

Rank
: 12

About
: lpoco-host


<a id="devlab-notify-test-text-file-busy"></a>
### devlab's notify test fails now and then with 'curl: Text file busy', and a landing's local check with it

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: Seen 2026-12-23 twice (the earlier owner's hand-over, and the renewed owner's landing of the lpoco-manifest 0.69.1 bump, whose make land-check stopped on it; the next run passed). devlab/src/notify.rs:196: the test writes a curl shim and runs it at once; another test thread that forks meanwhile holds the file open for writing, so exec gives ETXTBSY (os error 26). Ways: write the shim through a file closed before any fork can inherit it (O_CLOEXEC is already Rust's default, so the window is fork-to-exec of another thread: retry publish while the error is Text file busy), or let the shim be /bin/sh with the script as its argument so nothing just written is executed.
Done 2026-12-23: lab-tools #896 (main b39abd4e), in the family's release 0.65.0 (#897, main c48b8201), read back from main. The test's publish through its shim is tried again while the error is ETXTBSY, up to 5 s; any other error fails as before. Proof: devlab notify::tests::a_shim_still_open_for_writing_is_waited_for_not_failed_on makes the cause on purpose - with the shim held open for writing the plain publish is refused with Text file busy, and the one that waits goes through once it is closed. The proof first named (200 runs in a row) could not show anything: the race did not appear in 550 runs of the unit tests (150 alone, 400 sixteen at once), before or after the change.

Opened
: 2026-12-23

Needs
: build

Device
: google-walleye

Proof
: devlab notify::tests::the_token_is_on_curls_standard_input_never_in_its_arguments passes 200 runs in a row under cargo test's threads

Rank
: 6

About
: lpoco-host


<a id="neard-deb-needs-its-source-beside-it"></a>
### neard's arm64 .deb is not on a release: GPL-2.0-only asks for its source beside the binary

Project
: linux-phone-oco/lab-tools

Status
: dropped

Note
: Left by lpoco-health-release-carries-arm64-debs 2026-12-23: CI's arm64 job packs and installs neard too, but it is upstream's (Intel, linux-nfc), built by us from its unchanged v0.20 source, GPL-2.0-only (packaging/neard/APKBUILD, the nfpm config and src/main.c agree). Its binary may be passed on only with the source beside it (section 3), so no lab can be told may_be_passed_on = true from a release that carries the .deb alone. Missing: the source tarball as an asset beside the .deb, and the decision to distribute it from this release. Until then walleye's Debian profile has no neard. Worth a look beside it: our signed apk repository already publishes neard by its recipe; whether the source is offered there was not checked. Dropped 2026-12-23 by orchestration: no need to pass neard on from our release - Debian forky (testing) and sid ship neard 0.20-3 for arm64 (packages.debian.org, read 2026-12-23; not in trixie), and a phone's Debian root takes it from forky as surya takes four packages (decision 2026-12-23-surya-four-packages-from-testing). Nothing waits on the author.

Opened
: 2026-12-23

Needs
: build

Device
: google-walleye

About
: packages-set-up-the-distribution-way


<a id="release-plz-bumps-lease-petter-for-others-changes"></a>
### release-plz released lpoco-lease-petter 0.2.0 for a change that was not its own

Project
: linux-phone-oco/lab-tools

Status
: open

Note
: Seen 2026-12-23 in release #887 (landing 4, image-install): lpoco-lease-petter 0.1.0 -> 0.2.0 though lease-petter/ changed only one README line there. A device pins the petter's binary by sha256, so every such release makes a new binary nobody asked for. Read release-plz.toml's lpoco-lease-petter block against lpoco-attended's (a_release_moves_lpoco_attended_only_when_attended_changed) and say whether the README line or a path dependency moved it.

Opened
: 2026-12-23

Needs
: build

Device
: xiaomi-surya

Proof
: lpoco/tests: a release after a change outside lease-petter/ leaves lpoco-lease-petter's version as it was

Rank
: 30

About
: lease-petter-shared


<a id="image-install-plan-names-its-declaration"></a>
### image-install: a plan names the declaration it came from, and run now refuses when device.toml reads differently

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: Done 2026-12-24: lab-tools #911 (main dbdd229c), released as image-install 0.2.0 (#912, tag image-install-v0.2.0; image-install-x86_64 sha256 80a68c24ebd594e0dae49130e0a59e76040f3ff05acfa66a3758766918b71350, read back against its .sha256, its schema names values_sha256). A plan made by image-install plan carries [install.declaration]: path (absolute; a relative one is refused at read) and values_sha256, the sha256 of [device], [boot] back_wait and [install] as the file writes them, as JSON with keys sorted - a comment, key order or another table's change refuses nothing; list order counts. run now, its dry run and check --plan refuse, before the images are read or the device touched, a plan whose declaration reads differently or no longer reads, saying make the plan again; a file that is not there, and a plan that names none (hand-made, or older), are said as not checked and run. Proof: image-install/tests/plan_names_its_declaration.rs, 13 tests from a device.toml and image-install plan, 11 of 12 seen failing first (a_run_after_the_way_back_changed_is_refused_before_the_device_and_says_make_the_plan_again); 226 image-install tests pass. An image-install older than 0.2.0 refuses the new plans (unknown table). Limits: the check is against the file the plan names, so a plan made from another copy that still exists passes; install.log does not say whether the plan was checked. For a plan that writes partitions a missing declaration becomes a refusal: with osfact-writes-a-phone-without-slots. Built by a builder subagent (Sonnet 5.6), reviewed by a programmer subagent, read by the owner. No phone run.

Opened
: 2026-12-23

Needs
: build

Device
: xiaomi-surya

Proof
: image-install test: a plan made, then [install.way_back] changed in device.toml: run now refuses naming the file and says make the plan again, before the device is touched; with device.toml not there it says so and goes on; an unchanged declaration runs as before and a dry run lists the same

Rank
: 2

About
: image-install-is-a-tool


<a id="osfact-systemd-part-names-a-timer"></a>
### osfact: on systemd a part's service that a timer carries is switched on by its timer, and a named unit with no [Install] is said at the build

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: Met by surya's builder 2026-12-23 putting lpoco-health 0.64.2 into its Debian root (asked by surya's coordinator; it does not hold surya's first start, but the schedule must be back before the root is written to the phone). The commons part parts/health/suite.toml says services = [lpoco-health]; osfact's systemd adapter (osfact/src/initsys.rs, enable) writes 'enable lpoco-health.service' into the preset. The .deb's lpoco-health.service has no [Install]: it is carried by lpoco-health.timer, which has WantedBy=timers.target (read on lab-tools main 2d0b0ed2: health/suite/lpoco-health.service and .timer). Seen with systemd 262: the preset ends 0, is-enabled says static for the service and disabled for the timer, so osfact verify --root refuses the root - and without that check the health check would never run. compose accepts it, so it shows only after a pack. Wanted: a part can name a timer on systemd - for instance Debian's [names.services] giving lpoco-health.timer and the adapter keeping a suffix it is given - and compose or pack saying when a named unit has no [Install]. Walleye's Debian root meets the same. Until then surya's root carries the package without its schedule and its start program runs the check over ssh. Touches osfact (the redesign's claim): agree the files with b-of-it-2. Beside it: osfact-deb-root-with-services-built-and-verified-on-ci (rank 14) would have caught it - CI builds no Debian root from a composition with a service.
Done 2026-12-23: lab-tools #900 (main 354d3e27), released by #901 (main 1360398c) as osfact 0.61.0 (osfact-x86_64 sha256 116e1d43fd9687ad8f4c74a5ca4b8b86174c0a65fc2712d63916eecfae236e89), read back from the tag. Decision 2026-12-23-systemd-names-the-carrier-unit-a-unit-left-off-stops-the-build. The title's 'said at compose' is 'said at the build': compose reads declarations only, no package's content. Built by b-of-it-2's design: Debian's [names.services] has lpoco-health = lpoco-health.timer (the distribution file's sha256 at the tag: c5e105f93c1a6fbcbb5492e1ab5a5ebaaa065f864d8a78cbb5dab069e84c57bf); the part and OpenRC are unchanged. Proof: osfact/tests/systemd_timer_unit.rs (nine tests: the preset names the timer, services_off masks it, a static unit stops the build, a name ending .service is refused at compose) and CI's real Debian build, which passed with the new ignored test of rootfs_deb.rs (fstrim.timer carries fstrim.service) on #900. A lab bumps osfact, osfact_sha256 and distribution_sha256 together: the new Debian file only with the new binary. Not known yet: the timer firing on a phone after a start. Gap left: the archlinux and fedora distribution files do not name the timer (no root is built from them yet).

Opened
: 2026-12-23

Needs
: build

Device
: xiaomi-surya

Proof
: osfact test from parts/health/suite.toml and the lpoco-health .deb's units: a Debian composition enables lpoco-health.timer, osfact verify --root passes on a root built from it, and compose (or pack, before the build) refuses a service whose unit has no [Install] naming it

Rank
: 4

About
: typed-system-relations


<a id="walleye-step-display-any-order"></a>
### walleye claims a bring-up step docs does not know (display-boots-any-order): docs gets the step, or walleye names one docs has

Project
: linux-phone-oco/docs

Status
: open

Note
: Purpose: walleye's display step stops being dropped by the step feed, so it counts in docs' progress under a step docs knows. | Seen 2026-12-23 when walleye's step feed was re-run: feed-device-steps said dropped: linux-phone-oco/google-walleye-lab claims display-boots-any-order, steps docs does not know. Next: read walleye's claim and its run; if it is a generic step, add it to bringup_steps with its edges; otherwise tell walleye's coordinator which step it is.

Opened
: 2026-12-23

Proof
: feed-device-steps for google-walleye drops no claim

Rank
: 61

About
: bringup-steps


<a id="kernel-tags-named-by-nothing"></a>
### The rhizoid graph says which assembled kernel tags (int/DEVICE/LIST/BASE/N) a lab's device.toml names, so a tag named by nothing shows and is kept or retired on purpose

Project
: linux-phone-oco/docs

Status
: open

Note
: From walleye's lab cleanup (the Top, 2026-12-23): two kernel tags named by nothing in walleye's device.toml - int/walleye/ufs-off-touch/v7.3/2, and int/walleye/ufs-off-panel-series/v7.3/4, which is named again since the restore (both tags are on linux-phone-oco/linux, read 2026-12-23). Next: look at whether rhizoid's graph or lists can say who names an assembled tag, before any pruning; nothing is removed by hand. Not tonight.

Opened
: 2026-12-23

Proof
: not written: a rhizoid check over docs' graph that lists the assembled tags of each device and the device.toml line naming each, failing on none named without a reason

Rank
: 60

About
: base-graph


<a id="one-flow-to-the-default"></a>
### One flow for every phone: compose, try from memory, prove by health, write as the new default, go on

Project
: linux-phone-oco/docs

Status
: in-progress

Note
: Purpose: every phone reaches a new default by the same checked flow, with what is each phone's own and what is shared said once, so labs stop keeping copies. | Design on paper first, together with the layout of a phone's lab (they are the same question: what is the phone's fact, what is shared). To answer:
(a) A table of both labs: each part and step of the flow, shared / its own / missing, with why. Known: console/readable missing on surya; core, usb-access and health twice; no [lists.proven] on surya; walleye's proven checks as shell copies per tag (walleye-proven-image-checks-one-tool).
(b) Surya's proven/1: which topics and parts it starts with, one part at a time from today's root.
(c) Promotion as one tool or one procedure for every phone: what 'stable' means in numbers (starts, hours, no check worse than N), who counts it (lpoco-health and the watch), what it writes (tag N+1, the composition's runs, the kept packages) and what it refuses.
(d) Where the default lives and how it falls back, per phone: walleye by slots and tries (runs 38, 39); surya with one boot partition: fall back to the bootloader, or a second start in recovery.
(e) Struck (decision 2026-12-23-a-composition-depends-on-no-outer-state): nothing is carried from one default to the next.
(f) How others do it, for (c) and (d): A/B with tries, boot counting, falling back. Take what fits; build nothing that exists.
Then the pieces as items, each with its proof, in the order that brings surya and walleye to the same flow soonest. | 2026-12-23, orchestration: the points are answered by decision 2026-12-23-one-lab-layout-and-the-flow-to-the-default (design research/bringup/2026-12-23/one-flow-and-lab-layout.md, section 6, with section 13 the Top's reading). Proof adds: once, on purpose, a candidate with a known fault is refused by name. Pieces 1-4 now: walleye's migration, surya's proven/1, walleye's proven/5 = charger, lab-tools devlab-judges-against-n. | 2026-12-23: proven needs the composition's own report healthy with 0 fail, gaps declared by item (design section 14, from walleye's run 54). | 2026-12-23: the first write on each phone needs no word of the author; the six-point gate of decision 2026-12-23-the-gate-to-the-first-write-is-quality stands in its place (design section 15); promote-procedure checks points 1, 4 and 5 and names the runs of 2 and 3.

Opened
: 2026-12-23

Needs
: research

Proof
: not written: on each phone the default started from storage names proven N, and one candidate has gone from memory to N+1 with no hand, and one was refused naming its check

Rank
: 3

About
: bringup


<a id="bootimg-made-on-the-phone-by-a-program"></a>
### A small arm64 program makes the boot image on the phone after a kernel install, by osfact's boot format, where the script cannot

Project
: linux-phone-oco/lab-tools

Status
: open

Note
: Left by lpoco-layer-pack-device-debs-whole (lab-tools #902): a [boot] that declares avb_footer or kernel_compression gets no on-phone script (mkbootimg makes neither) and no trigger, so a new kernel on such a phone arrives with a new NAME-bootimg made on the lab machine, not by a rewrite on the phone. The program would be static arm64, read [boot] as data and call osfact's compress_kernel, pack and check from the same triggers the script has; the osfact redesign's landing 9 crate is its home (agree with the osfact builder). Beside it, one line for osfact/src/nfpm.rs's owner: kernel_package still describes a package with no modules as holding modules.

Opened
: 2026-12-23

Needs
: build

Device
: google-walleye

Proof
: a boot package for a [boot] with avb_footer and kernel_compression holds the program and its trigger; run in an arm64 trixie after a kernel package install it writes the image osfact's check passes, equal to the one lpoco layer pack makes from the same parts

About
: packages-set-up-the-distribution-way


<a id="lpoco-health-lab-pieces-asks-the-package-tool"></a>
### lpoco-health's lab-pieces asks the root's own package tool (dpkg as well as apk), and says not known where none can be asked

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: Seen on surya's first Debian start from memory, 2026-12-23 (surya-lab item surya-pieces-on-debian; surya's road-to-the-wipe list, point 1 of lab-tools' three, small). Read on lab-tools main 4d5078cf, health/suite/checks/base/94-lab-pieces.sh: the check asks 'apk list --installed' alone; when that fails it says the skip, then empties PIECE_PACKAGES - and the loop's ${PIECE_PACKAGES:-lpoco-health} falls back to its default, so 'lpoco-health missing' follows as a pass. Wanted: ask dpkg-query where that is the package tool (the version it holds, in the same row), and where nothing can be asked no package row at all but the one skip. The row stays a fact the lab compares, never a verdict.
Done 2026-12-23: lab-tools #905 (main, before 334350e0), released as lpoco-health 0.65.3 (#906), read back from the release: lpoco-health_0.65.3_arm64.deb sha256 600910ec43c232c5c51ac8e48d5faf7b5f812253778d1d7e0331f25ab431efed, lpoco-console-scale_0.65.3_arm64.deb sha256 b8b1c05dc577374a661483891840748654aaf288e33f33801c9a10029def5a4e, both checked with sha256sum -c, and the health .deb holds the changed check. The tool is chosen by the database the root holds: dpkg where /var/lib/dpkg/status is there and apk's is not, else apk (either program can sit on the other distribution, so not by command -v). A tool that is missing or fails gives the one skip and no package row; a package removed with its configuration left reads missing. dpkg's version of our .deb is plain X.Y.Z, which lpoco host's reader (host/src/pieces.rs) takes as it is; a Debian revision (-1) would read as stale against a three-part pin - not ours today. Proof: health/tests/pieces_report.rs, five tests seen failing first, the dpkg line captured from surya-lab ac83a71 research/surya-bare-root-first-boot/2026-12-23-root-health-vm/output.txt; tried with real dpkg in debian:trixie and real apk in alpine (Alpine's rows byte-equal). Not known yet: on a phone. A gap named by its builder: choosing the tool and reading its answer is more logic in shell - its Rust home would be an lpoco-health pieces subcommand.

Opened
: 2026-12-23

Device
: xiaomi-surya

Proof
: health test, from text a Debian root printed (surya's first start): on a root with dpkg and no apk, piece-package:lpoco-health carries the version dpkg holds; on a root with neither tool every package row is a skip saying not known, and no row says missing as a pass

Rank
: 1

About
: lpoco-health


<a id="osfact-image-carries-its-date-as-the-clocks-floor"></a>
### osfact: a root carries its own declared date as the clock's floor (systemd: the mtime of /usr/lib/clock-epoch)

Project
: linux-phone-oco/lab-tools

Status
: open

Note
: Purpose: a phone's clock never starts earlier than its root's own declared date, so its reports rest on that date and not on a package's build date. | From surya's coordinator 2026-12-23, after the author's ruling that a composition keeps nothing across starts (decision 2026-12-23-a-composition-depends-on-no-outer-state) and the Top's on the clock; it holds for every phone. systemd 257 (src/core/clock-warp.c) starts the clock at the maximum of its built-in epoch, the mtime of /usr/lib/clock-epoch and timesync's kept file; surya's first Debian start said 2026-04-13, Debian's package build date. Wanted: osfact writes /usr/lib/clock-epoch with the snapshot's date as mtime - a declared date, equal in both packs; not the fixed 2026-01-01 it gives other files, and not the time of packing. For an init other than systemd: whatever that one reads, or said as not carried. Touches osfact (the redesign's claim): agree the files with the osfact builder. Before surya is written to its storage; it blocks no run.

Opened
: 2026-12-23

Needs
: build

Device
: xiaomi-surya

Proof
: osfact test: a Debian composition's root has /usr/lib/clock-epoch whose mtime is the snapshot's declared date, the same in two packs; an init that reads no such file is said as not carried; CI's real Debian build reads it back

Rank
: 3

About
: typed-system-relations


<a id="lpoco-health-report-says-what-its-clock-rests-on"></a>
### lpoco-health: each report says what its clock rests on - measured, with source and when, or the floor

Project
: linux-phone-oco/lab-tools

Status
: open

Note
: From surya's coordinator 2026-12-23, beside osfact-image-carries-its-date-as-the-clocks-floor; it holds for every phone. In the facts every report line carries (health/src/main.rs, facts): clock = measured, with source and when, or floor. Read from a mark in /run left by whoever set the time (surya's start program leaves /run/clock-measured today; the name and form are this item's to choose and declare, surya follows) or from /run/systemd/timesync/synchronized. A report stamped by the floor alone must never read as a measured time. Before surya is written to its storage; it blocks no run.

Opened
: 2026-12-23

Needs
: build

Device
: xiaomi-surya

Proof
: health test: with the mark of a set clock in /run the facts say clock = measured with its source and when; with /run/systemd/timesync/synchronized they say so; with neither they say floor, and a reader that files runs by date sees it

Rank
: 3

About
: lpoco-health


<a id="lab-pieces-reads-dpkg"></a>
### The health suite's lab-pieces check reads a Debian root's packages by dpkg too, and says not known rather than missing when it can read neither

Project
: linux-phone-oco/lab-tools

Status
: dropped

Note
: Dropped 2026-12-23 by orchestration: the same as lpoco-health-lab-pieces-asks-the-package-tool, filed by lab-tools' owner from surya's coordinator at the same time; that row holds it, at rank 1.

Opened
: 2026-12-23

Needs
: build

Device
: xiaomi-surya

Proof
: not written: the suite's test on a Debian root fixture (dpkg status lists lpoco-health) passes lab-pieces, and on a root with neither apk nor dpkg it says not known yet

Rank
: 1

About
: health


<a id="clock-floor-measured-or-floor"></a>
### A root's clock never starts before its own build date, and a health report says whether its time was measured (set by the lab or the network) or is the floor

Project
: linux-phone-oco/lab-tools

Status
: dropped

Note
: Dropped 2026-12-23 by orchestration: the same as osfact-image-carries-its-date-as-the-clocks-floor and lpoco-health-report-says-what-its-clock-rests-on, filed by lab-tools' owner at the same time; those rows hold it, at rank 3.

Opened
: 2026-12-23

Needs
: build

Device
: xiaomi-surya

Proof
: not written: a root built by osfact starts with its clock at or after its build date, and lpoco-health's report carries time_source measured or floor

Rank
: 3

About
: health


<a id="console-readable-on-debian"></a>
### The shared part console/readable works on a Debian root: lpoco-console-scale's arm64 .deb sets the font scale and its health check passes

Project
: linux-phone-oco/lab-tools

Status
: open

Note
: For surya's road (the Top's order, fourth; surya-lab item surya-part-console, the author's word in decision 2026-12-23-the-default-is-the-newest-proven-composition that every phone has it). What Debian lacks goes into lab-tools' part, not the lab's. The first Debian run did not measure it (no modetest).
Read 2026-12-23 on lab-tools main 4d5078cf by the lab-tools owner: nothing is left to build. parts/console/readable.toml names kbd, font-terminus, libdrm-tests and lpoco-console-scale; Debian's [names.packages] maps font-terminus to console-setup-linux, kbd and libdrm-tests are Debian's own names, and lpoco-console-scale's arm64 .deb is on each lpoco-health release since 0.64.2 (0.65.3: sha256 b8b1c05dc577374a661483891840748654aaf288e33f33801c9a10029def5a4e) with a unit that has an [Install]. A lab takes the part with [package_files.debian.lpoco-console-scale]. It stays open until console-readable passes in a health run on a Debian root (surya's console/readable, N+1).

Opened
: 2026-12-23

Needs
: build

Device
: xiaomi-surya

Proof
: console-readable passes in the health check on a Debian root (CI's arm64 trixie, then surya)

Rank
: 4

About
: health


<a id="devlab-judges-against-n"></a>
### devlab keeps a baseline for each composition (state/DEV/baseline-proven-N.txt) and gains a judge verb that says whether a candidate's starts are no worse than N

Project
: linux-phone-oco/lab-tools

Status
: open

Note
: Purpose: a candidate composition replaces proven N only when measured no worse than N, so promote-procedure can judge it without a person reading reports. | Piece 4 of decision 2026-12-23-one-lab-layout-and-the-flow-to-the-default (now, before Sunday). Judge: 3 cold starts from memory, one up 60 minutes with its health read at the end and compared with N's, no check of N's baseline worse, the part's own checks pass, no warning outside known_warnings; refuses by name more than one unproven part, a run not from memory, fewer starts or less time, a regression, a read-back that differs. | 2026-12-23 (the Top, from walleye's run 54: UNHEALTHY, 10 of 42 failing, counted as passed by 'the same as N'): a composition is proven only if its own report says healthy with 0 fail; what is not there yet is a known gap declared in the lab's manifest naming its item; a known gap whose check starts to pass is reported so it is taken off. 'No check worse than N' stands beside that. Design section 14.

Opened
: 2026-12-23

Needs
: build

Device
: xiaomi-surya

Proof
: not written: devlab's tests fail first on a made-up regression against N, on a candidate with two unproven parts, and on a candidate with a known fault given on purpose, each refused naming its check; and N with one undeclared failure is refused as N; a known gap whose check passes is reported

Rank
: 5

About
: one-flow-to-the-default


<a id="promote-procedure"></a>
### One shared promote procedure (lpoco-attended step groups: try, judge, write, start from storage, judge) each lab runs with its own device.toml, with the lease petter's fall-back to the bootloader

Project
: linux-phone-oco/lab-tools

Status
: open

Note
: Purpose: both phones move a proven composition onto storage by one shared, checked procedure, so the first write is gated by measured quality, not by a hand run. | Piece 6 of decision 2026-12-23-one-lab-layout-and-the-flow-to-the-default. Built from rhizoid assemble, osfact pack, 96-composed-base.sh, lpoco-health, devlab judge, image-install, the lease petter, restart2, qbootctl for walleye's slot. Takes lease-petter-falls-back-to-a-choice as its fall-back (one rule on both phones). Waits for refactor-attended-lib-is-the-whole-runner (its step groups) and devlab-judges-against-n. | 2026-12-23: the first write's gate is quality, not the author's word (decision 2026-12-23-the-gate-to-the-first-write-is-quality, design section 15). The procedure checks points 1 (healthy, 0 fail, three starts, the hour with health at its end), 4 (the way back: its files on two devices with equal sums, its dry run listing exactly its writes) and 5 (the plan writes only named partitions, never boot chain, partition layout, calibration or radio) on every run, refusing by name; it names the runs that showed 2 (the write on a virtual machine's disks laid out as the phone's) and 3 (storage start and fall-back: good, failing, hanging root) and refuses when either is missing or older than the plan; 6 (both coordinators read the evidence) stays with them. | WALLEYE'S SIDE, from walleye's coordinator 2026-12-24 on the Top's word, so the procedure is written once for both phones (ground: decision 2026-12-23-ram-boot-leaves-marks-refused-image-does-not and research fastboot-boot-slot-state, google-walleye-lab #2173). THE SLOTS: Android stays on slot b and is the fall-back, never written; our default goes to slot a only - boot_a and system_a (system_a holds the composed root since run 38). THE WRITE: fastboot flash boot_a, then the root to system_a, then fastboot set_active a. Walleye's ABL gives a new slot ONE try, not Qualcomm's 7; a refused image marks the then-current slot unbootable and keeps successful; ABL never sets successful itself. THE MARK: from the booted root, after the health verdict says healthy with 0 fail, qbootctl -m marks the current slot successful, then read back by fastboot getvar slot-successful:a after a reboot to fastboot; qbootctl is not packaged for walleye yet (wanted like the modem's three: item lab-built-programs-into-an-alpine-root). RAM BOOTS: only while the current slot is marked successful, never between set_active and the mark (item ram-boot-slot-rules). THE PUT-BACK after a refused or unhealthy N: fastboot set_active b and the mark on b - two writes, both named in the plan. WHAT THE VIRTUAL MACHINE MUST SHOW for a phone with slots: set_active, the one try spent, a refused image making the slot unbootable and the fall-back to b, the mark only after a healthy verdict, a RAM boot refused while the current slot is unmarked, and the put-back's two writes - each step refused by name when out of order. SURYA'S SIDE (no slots) is surya-lab procedures/first-write.md: boot first then userdata, each by name, the first block last, the self-starting boot image restarting to fastboot by the word (root finder, the petter's fall-back and guard, [boot] fall_back).

Opened
: 2026-12-23

Blocked by
: refactor-attended-lib-is-the-whole-runner,devlab-judges-against-n

Needs
: build

Device
: xiaomi-surya

Proof
: its dry run in both labs' CI; and its tests refuse by name a plan that writes an unnamed partition, a way back whose two copies differ, and a missing virtual-machine run for points 2 and 3

Rank
: 7

About
: one-flow-to-the-default


<a id="shared-parts-before-hardware"></a>
### no-storage, words-to-the-kernel-log and lab/usb-access's one shape (the phone's values by osfact's computed value) are shared parts in lab-tools, before surya adds touch and sound

Project
: linux-phone-oco/lab-tools

Status
: open

Note
: Purpose: both labs take these parts from one place instead of keeping their own copies, before surya's touch and sound parts are built on them. | Piece 9 of decision 2026-12-23-one-lab-layout-and-the-flow-to-the-default, moved before surya's hardware parts by the Top's reading. Then each lab drops its copy (a step of its own, by its builder). | 2026-12-24 (the Top): its pieces are no-storage, words-to-the-kernel-log, lab/usb-access with key-only ssh, and Debian's timers off; now, in parallel with the other lab-tools work. | 2026-12-24: piece 1 (Debian's timers off, parts/stays-as-built.toml) built; no-storage and words-to-the-kernel-log go to osfact/distributions/debian/parts/ as files; usb-access's one shape waits on part-file-names-a-declared-value.

Opened
: 2026-12-23

Needs
: build

Device
: xiaomi-surya

Proof
: osfact check passes and both labs' packs are equal before and after, but for lab/usb-access, which stays each lab's copy until part-file-names-a-declared-value lands

Rank
: 8

About
: one-flow-to-the-default


<a id="ram-boot-slot-rules"></a>
### image-install holds the slot rules for every phone with slots: a RAM boot only while the current slot is marked successful; putting N's slot back is set_active plus the mark, named

Project
: linux-phone-oco/lab-tools

Status
: open

Note
: From walleye's decision 2026-12-23-ram-boot-leaves-marks-refused-image-does-not (google-walleye-lab research fastboot-boot-slot-state, #2173), filed for the one fall-back rule of docs decision 2026-12-23-one-lab-layout-and-the-flow-to-the-default, so it lives in one place, the tool that starts from memory and writes (image-install). Rules: (1) a RAM boot (fastboot boot) is refused unless the current slot reads successful; never between set_active and the mark. (2) The outcome guarded: a refused image marks the CURRENT slot unbootable - seen once, 2026-11-17; Qualcomm's published ABL does that and never sets successful; Google's walleye binary differs at least in its tries (1, not 7). (3) Putting N's slot back is two writes, set_active and the successful mark, each named in the plan and in the first write gate evidence (decision 2026-12-23-the-gate-to-the-first-write-is-quality: no ask of the author). Ground: 22 kept before/after pairs on walleye show no slot flag changed by a RAM boot that started. Phones without slots (surya) are untouched by it. Walleye's item walleye-ram-boot-slot-rules waits on it ((google-walleye-lab #2176)).

Opened
: 2026-12-23

Needs
: build

Device
: google-walleye

Proof
: not written: image-install's test with a fake fastboot whose getvar slot-successful says no refuses the RAM boot by name; one that says yes runs it; a put-back plan lists set_active and the mark as its two writes

Rank
: 7

About
: one-flow-to-the-default


<a id="storage-check-reads-busybox-df"></a>
### lpoco-health's base storage check reads the root's use with df -P, which busybox and coreutils both answer, and says not known when no number is read

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: From walleye (b-w-rsh, google-walleye-lab #2183, 2026-12-23): health/suite/checks/base/10-storage.sh reads df --output=pcent /; busybox df refuses --output, so the number is empty and ${use:-100} turns it into a fail. Walleye's root (busybox only) says '1 failing of 42' for this alone, which holds walleye's proven/5 (healthy with 0 fail). Release then goes into walleye's root. | Done 2026-12-24: lab-tools #909 (main 9e692efd), released in lpoco-health 0.65.4; read back by orchestration from the release: lpoco-health_0.65.4_arm64.deb sha256 7f8f50274642dcc1b956daa79b852a30f014ca8d0f62b22b15801c2afd08a48c matches its .sha256, and its checks/base/10-storage.sh reads df -Pk / and says not known when no number comes.

Opened
: 2026-12-23

Needs
: build

Device
: google-walleye

Proof
: not written: the suite's test with a busybox df and a coreutils df reads the same percent; with a df that prints no number the check says not known, not fail

Rank
: 2

About
: health


<a id="manifest-prints-health-env"></a>
### A host command prints a manifest's health.env (lpoco-lab manifest health-env --device device.toml), so a lab reads it instead of keeping a typed copy

Project
: linux-phone-oco/lab-tools

Status
: open

Note
: From walleye (google-walleye-lab #2183, 2026-12-23): lpoco-lab manifest has only check; walleye keeps a typed copy in parts/lab/health.toml and a test reads device.toml with awk. With the command, the copy and the awk go.

Opened
: 2026-12-23

Needs
: build

Device
: google-walleye

Proof
: not written: lpoco-lab's test prints health.env from a fixture device.toml equal to what the image's health part writes

Rank
: 9

About
: health


<a id="phone-output-byte-for-byte"></a>
### lpoco lab phone root and sh pass the phone's output byte for byte, or refuse what is not text when standard output is no terminal

Project
: linux-phone-oco/lab-tools

Status
: done

Note
: From surya's coordinator 2026-12-24 (surya's keeper): phone root - and sh, most likely, not measured - replaces output bytes that are not UTF-8, so a tar or an image streamed through it arrives corrupted and nothing says so. Three tars broke that way and only their checksums showed it; base64 around the stream worked, and surya's copies are checked and right. MEASURED 2026-12-24 by surya's keeper, lpoco-lab 0.65.4, lpoco-lab phone root --device surya-lab/device.toml, standard input a script that prints all 256 byte values once: on the phone 256 bytes, sha256 40aff2e9d2d8922e47afd4648e6967497158785fbd1da870e7110266bf944880; as it arrives on the lab machine 512 bytes, sha256 0f1a0d9c96b61c6dd842f73714f9e10c01c40383217f0a095c08145ef36b081b; 0x00 to 0x7f unchanged, every byte from 0x80 to 0xff become ef bf bd (U+FFFD) - a lossy conversion to UTF-8 (128 + 128 x 3 = 512); exit status and standard error say nothing. THE TOP'S WORD 2026-12-24, before the no-slots write: (1) the command passes the phone's bytes on as they are, standard output and standard error; text is made only where a program reads text; (2) the class, not the one place: from_utf8_lossy stands in about twenty places in attended, devlab and the others - each read once: harmless where the output is a word or a line for a person, a fault where it is stored, hashed, compared or passed on, and there invalid bytes are an error with a name; (3) released, and the tool's help says phone-gives-a-file (sums at both ends) is the proper way for files. A copy either lab took through phone root or sh without a sum may be changed: the lanes are told. In work by lab-tools' owner. | Done 2026-12-24, read back by orchestration: #913 released in 0.65.6 and #915 (62c02b58, command output kept or passed on is never made text lossily) is in lpoco-host 0.65.7 and 0.65.8; the host runs lpoco-host 0.65.8.

Opened
: 2026-12-23

Proof
: it needs no phone: a devlab test whose stand-in phone is a child that prints the 256 byte values once - phone root's standard output, to a pipe, is those 256 bytes (sha256 40aff2e9d2d8922e47afd4648e6967497158785fbd1da870e7110266bf944880, as surya's phone counted them); fails today with 512 bytes

Rank
: 6

About
: lpoco-host


<a id="boot-waits-on-the-shared-usb"></a>
### lpoco lab keeper takes the lab machine's USB as one shared resource: a boot or fastboot step of either phone waits while the other phone's lease is kept

Project
: linux-phone-oco/lab-tools

Status
: open

Note
: From walleye's and surya's coordinators (2026-12-23/24): both phones share the lab machine's USB, and their run messages crossed twice. Their stopgap is a paragraph in the phone-keeper brief (docs #1555): before any boot or fastboot step a keeper reads the other phone's lease with lpoco lab keeper status and boots only on free. That paragraph names the labs' paths, which a brief should not carry; once the tool refuses a boot by itself while the other lease is kept, the paragraph goes. | 2026-12-24 (walleye's and surya's coordinators): the brief's first wording could lock - each keeper held its own lease while waiting for the other's, for ever (walleye's did, while surya's stretch ran). The brief now says the order that cannot lock: wait for the other free without holding yours, take yours, read the other again; both taken, surya gives back and walleye goes. The clean cure is this item: ONE lock on the USB itself, taken before a boot and held for the run, so there is no second lease to read.

Opened
: 2026-12-23

Needs
: build

Device
: google-walleye

Proof
: not written: lpoco lab keeper's test with two devices on one host refuses a boot of the one while the other's lease is kept, naming the holder, and lets it through when free; and two keepers started at once on one host never both hold while waiting: one runs, the other waits on the one USB lock

Rank
: 9

About
: lease-petter-shared


<a id="install-check-can-fail-for-good"></a>
### image-install: a plan's check can end the try at once by a distinct exit code (failed for good), instead of being retried until check_wait

Project
: linux-phone-oco/lab-tools

Status
: open

Note
: From walleye's proven/5 builder (google-walleye-lab #2197, 2026-12-24): image-install retries every non-zero check until check_wait, so an unhealthy start takes its whole wait - 300 s, or 4200 s for an hour plan. A check should say 'failed for good' (for example exit 3, said in the plan's schema) and image-install stops the try at once, reporting it as refused by that check.

Opened
: 2026-12-24

Needs
: build

Device
: google-walleye

Proof
: not written: image-install's test with a check that exits the distinct code ends the try within one interval and reports the check by name; any other non-zero is still retried until check_wait

Rank
: 8

About
: one-flow-to-the-default


<a id="health-verdict-command"></a>
### lpoco-health verdict: a command on the phone that reads the latest health report and exits by its verdict (0 healthy, distinct codes for unhealthy and for no report yet), so a plan's check reads no words written for people

Project
: linux-phone-oco/lab-tools

Status
: open

Note
: From walleye's proven/5 builder (google-walleye-lab #2197, 2026-12-24): walleye's [install.root] check now reads the report's verdict line itself. With this command each lab's check is one call; with install-check-can-fail-for-good, unhealthy can end the try at once.

Opened
: 2026-12-24

Needs
: build

Device
: google-walleye

Proof
: not written: lpoco-health's test over fixture reports: healthy exits 0, unhealthy exits its code, no report exits its own code

Rank
: 8

About
: health


<a id="pack-folder-named-by-content"></a>
### osfact pack writes each pack into a folder named by all it holds - the root, the boot image (kernel and ramdisk) and the plans' declaration - and refuses to write into a folder a plan was made from

Project
: linux-phone-oco/lab-tools

Status
: open

Note
: From walleye's run 56 (google-walleye-lab #2202, 2026-12-24, on the Top's word): a builder repacked proven-5's folder at 02:17, between the keeper's dry run and its boot at 02:20, so the go's root was not the one booted; the keeper saw the sums change and stopped. Surya names its folders by content by hand (root/2b73dc6f4951), walleye now too, until this is in. A pack folder is then never rewritten: same content, same folder; other content, a new one. | 2026-12-24 (walleye's bridge, google-walleye-lab #2230): a folder named by the ROOT alone cannot hold the same root with another boot image (ramdisk or kernel) or with other plans - the move fails and says so. And plans are made from the declaration, so a changed [install] with the same root and boot image would make other plans under the same name. So the name is one sum over the root, the boot image and the [install] declaration the plans come from.

Opened
: 2026-12-24

Needs
: build

Device
: google-walleye

Proof
: not written: osfact's test packs twice from one composition into one folder name, and packing changed content gives a new folder; a pack into a folder an image-install plan names is refused by name; one root packed with two boot images, or with two [install] declarations, gives two folders

Rank
: 4

About
: one-flow-to-the-default


<a id="lab-built-programs-into-an-alpine-root"></a>
### A lab-built program gets into an Alpine root: osfact takes [package_files] for apk (nfpm builds the apk as it does the deb), or lab-tools publishes the patched modem programs in its signed apk repository - the owner's choice

Project
: linux-phone-oco/lab-tools

Status
: open

Note
: From walleye's builders (2026-12-24), blocks walleye's proven/6 (the modem userland as a part). [package_files] is deb-only (osfact/src/apk.rs has no takes_package_files; pkgformat.rs refuses it) and a part's [[file]] is text only. Alpine 3.24 lacks what runs 42-46 used: rmtfs 1.3-r0 without the fsg_oem patch (the modem dies at 40 s without it; upstream draft rmtfs-fsg-oem-for-wahoo), tqftpserv 1.1.1-r0 without the short-WRQ fix 9ef11c0 (eb4b9a0 or later wanted), diag-router not packaged. Ways: (a) osfact [package_files] for apk; (b) rmtfs-fsg-oem, tqftpserv and diag-router in lab-tools' signed apk repository, as neard is. Owner decides which fits, records the decision with what was rejected. | 2026-12-24 (walleye, google-walleye-lab #2210): it also blocks walleye's glass health check, a small Rust program (tools/walleye-glass-health) the Alpine root cannot take either; its three generic signs may instead move into lpoco-health (item dpu-display-health-check), leaving only walleye's power-mode read here.

Opened
: 2026-12-24

Needs
: build

Device
: google-walleye

Proof
: not written: a walleye-shaped Alpine composition with the modem part packs a root holding rmtfs with fsg_oem, tqftpserv at eb4b9a0 or later and diag-router, and osfact verify --root passes on it

Rank
: 3

About
: one-flow-to-the-default


<a id="outside-login-check"></a>
### lpoco-lab reads a phone's ssh offer from the host: an outside-login check that measures 'Permission denied (publickey)' for a password or no key, and the key's login, without a session's own ssh

Project
: linux-phone-oco/lab-tools

Status
: open

Note
: From walleye's builders (2026-12-24): the guard refuses a session's own ssh to the phone, and lpoco-lab has nothing that reads the ssh offer from the host, so key-only ssh cannot be measured on any phone. usb-access's key-only ssh (shared-parts-before-hardware) needs it on both phones, surya's key-only fix too.

Opened
: 2026-12-24

Needs
: build

Device
: google-walleye

Proof
: not written: lpoco-lab's test against a local sshd fixture: key-only refuses password and keyboard-interactive with publickey named, the lab key logs in, and an sshd offering passwords is reported as a fail

Rank
: 5

About
: health


<a id="reports-carry-no-addresses"></a>
### The health suite's reports carry no network identities: a check says that an address is there, or a count, never the address

Project
: linux-phone-oco/lab-tools

Status
: open

Note
: From surya's coordinator 2026-12-24, for surya's layout step S1; first of its two. Reports are kept and filed, and repositories are public: a report says that an interface has an address, or how many, and never the value. It holds for every phone and for the labs' own checks, which each lab's builder changes.

Opened
: 2026-12-24

Needs
: build

Device
: xiaomi-surya

Proof
: a suite test: each check that reads a network identity, run against a stand-in that has one, prints a line that does not hold it; and a check over the suite's own files that no check prints one

Rank
: 6

About
: health


<a id="gather-keeps-reports-in-the-lab-machines-state"></a>
### devlab gather writes health reports to the lab machine's state and files its rows from there; lpoco host check reads them there

Project
: linux-phone-oco/lab-tools

Status
: open

Note
: From surya's coordinator 2026-12-24, for surya's layout step S1 (reports leave git; design section 8 of research/bringup/2026-12-23/one-flow-and-lab-layout.md): devlab/src/gather.rs writes to LAB/tests/results, so the next gather --land commits every report again; host/src/verbs/check.rs (print_stale_pieces) reads origin/main:tests/results. S1 waits on its release: tell surya's coordinator the versions. To weigh: walleye's lab still keeps tests/results in git - whether both ways are read for a time, or the lab's layout step moves them, is said in the design. Also from lab-tools' health builder 2026-12-24 (lpoco-health-report-says-what-its-clock-rests-on): the filer drops a report's new clock fields - records/test-run.sql and the test_results/test_runs tables of docs, surya-lab, google-walleye-lab and device-template name their columns - so a run stamped by the floor is filed looking like a measured one; those bases need clock columns (orchestration's and the labs').

Opened
: 2026-12-24

Needs
: build

Device
: xiaomi-surya

Proof
: a devlab test: gather with a stand-in phone writes the report under the state folder (~/.local/state/devlab/DEVICE/reports) and nothing under the lab's tests/results; a second gather --land commits no report again; host check's stale-pieces reading finds the report in the state folder

Rank
: 3

About
: lpoco-host


<a id="health-check-timeout-kills-its-group"></a>
### lpoco-health's 120 s limit ends a check's whole process group and closes its output, so a program stuck on a wedged device cannot hang the suite

Project
: linux-phone-oco/lab-tools

Status
: open

Note
: Purpose: one stuck check costs its own 120 s and a fail by name, never the whole health report. From walleye (google-walleye-lab #2210, 2026-12-24), read from the code, not reproduced: at the limit lpoco-health kills only the check's sh; a child stuck on a wedged display can keep the output pipe open and hang the suite.

Opened
: 2026-12-24

Needs
: build

Device
: google-walleye

Proof
: not written: the suite's test with a check whose child sleeps holding stdout open ends at the limit, reports that check as failed by timeout, and runs the next check

Rank
: 6

About
: health


<a id="dpu-display-health-check"></a>
### A shared lpoco-health check for Qualcomm phones on the DPU display driver: the encoder's vsync rate, underruns and DSI error counts read from debugfs while lit

Project
: linux-phone-oco/lab-tools

Status
: open

Note
: Purpose: the display's health is measured on every Qualcomm DPU phone by one shared check instead of a person's look or a copy per lab (shared is named, never copied). From walleye's glass health check (google-walleye-lab #2210, 2026-12-24): vsync rate, underruns and DSI error signs hold for any msm DPU phone, surya included; only the panel's power mode (DCS 0x0A) stays walleye's. Needs debugfs mounted in the root. Also answers lab-built-programs-into-an-alpine-root for those three signs, as a shell check in lpoco-health needs no program of the lab's.

Opened
: 2026-12-24

Needs
: build

Device
: google-walleye

Proof
: not written: the check's test on fixture debugfs trees (a healthy vsync rate, a rising underrun count, a DSI error) gives pass, fail and fail by name, and not known when debugfs is absent; then it passes on walleye and surya lit

Rank
: 5

About
: health


<a id="part-file-names-a-declared-value"></a>
### osfact: a part's file names a value the device declares (usb0's address, the lab's key from device.toml); osfact fills it at compose and osfact check knows it

Project
: linux-phone-oco/lab-tools

Status
: open

Note
: Purpose: one shared lab/usb-access part serves every phone with the phone's own values, instead of a copy per lab that drifts (shared is named, never copied). Raised by lab-tools' owner's builder of shared-parts-before-hardware (2026-12-24): osfact has no way for a part to take the phone's values from device.toml, so usb-access cannot be one shape; until this lands usb-access stays each lab's copy. The builder's final report names exactly what the part needs and the real differences between the two labs' usb-access. | FROM lab-tools shared-parts builder, 2026-12-24 (what lab/usb-access as one shape needs of osfact). KEYS, in device.toml: [cable] address (the phone's usb0 address with its prefix, each phone its own) and lab_key (the public half of the lab's key); lpoco-manifest refuses unknown tables, so it learns [cable] and is released before a lab can write it. HOW THE PART NAMES THEM - the builder's pick is typed fields, because osfact's design section 5 rejects templates in TOML: [[network]] interface = usb0, address_from = cable, lease = true (the adapter writes the DHCP range: the next address, the prefix's netmask); [[authorized_key]] user = root, from = cable (written mode 0600). The alternative, placeholders in a file's text ({cable.address}, {cable.peer}, {cable.netmask}, {cable.lab_key}), would amend section 5. WHERE THE SHARED PART LANDS: walleye gives osfact the whole lab-tools tree as commons, so a commons lab/usb-access fails its osfact check until walleye drops its own copy - the two move together. WHERE THE TWO COPIES REALLY DIFFER (both: package and service dnsmasq, root's authorized_keys at mode 0600): address and key, each its own (become the phone's values); the DHCP range follows the address (computed); the lease file - surya /run/dnsmasq.leases, walleye not set (pick surya's: no kept state); the sshd file - surya 10-lab.conf with PermitRootLogin prohibit-password and X11Forwarding no beside password logins off, walleye 50-key-only.conf with password and keyboard-interactive off (pick surya's); etc/locale.conf - surya LANG=C.UTF-8, walleye none (pick surya's). So walleye's root CHANGES with one shape: both packs equal cannot hold for it, and that change needs its own proof on the phone with lpoco lab phone outside-login (built: lab-tools branch builder/outside-login-check, 44a397b8).

Opened
: 2026-12-24

Needs
: build

Device
: xiaomi-surya

Proof
: not written: osfact's test composes one usb-access part for two fixture devices with different usb0 addresses and keys, each root's file carries its own device's values, and osfact check refuses a part naming a value the device does not declare

Rank
: 4

About
: one-flow-to-the-default


<a id="test-runs-carry-the-clock"></a>
### test_runs (and the filers that write them) carry a report's clock fields - clock, clock_source, clock_set_at - so a run stamped by the clock's floor is not filed looking measured, in docs, device-template and so the labs

Project
: linux-phone-oco/docs

Status
: open

Note
: Purpose: a run's date is read as measured only when it was; a floor-stamped run shows as such (measured-not-claimed). From lab-tools' owner (2026-12-24): lpoco-health's reports now carry clock, clock_source, clock_set_at (lpoco-health-report-says-what-its-clock-rests-on), but the filers' test_runs/test_results drop them. docs' tables.toml is orchestration's; device-template's schema follows, then each lab by its own template pin.

Opened
: 2026-12-24

Needs
: build

Device
: xiaomi-surya

Proof
: not written: a filer's test files a fixture report with clock_source floor and the test_runs row carries clock_source floor and its clock_set_at; tad check refuses a run row with a clock and no clock_source

Rank
: 5

About
: health


<a id="phone-runs-start-outside-the-agents-slice"></a>
### What runs a phone (lpoco-attended's programs, the procedures, image-install) starts in a scope of its own in app.slice, outside the agents' CPU pin

Project
: linux-phone-oco/lab-tools

Status
: open

Note
: Purpose: a phone run renews its lease every 20 s and must never be starved by agents' builds; the agents' pin keeps the desk usable, the phone run keeps its time. From lab-machine (lab-machine #361: every agent process is pinned to CPUs 3-5,9-11 by systemd/agents.slice; the exception is in lab-machine's README, #362). The one line, in the tool that starts such a run: systemd-run --user --scope --slice=app.slice --quiet -- COMMAND ARGS... (all 12 CPUs, normal priority). Widening the affinity with taskset is not enough: agents.slice's cpuset holds whatever a task asks. devlab-watch already runs outside it. Until this is in, the lane coordinators set it by hand at each run.

Opened
: 2026-12-24

Needs
: build

Device
: google-walleye

Proof
: not written: a test that starts lpoco-attended's run and image-install through their launch path and reads /proc/self/cgroup and Cpus_allowed_list inside: app.slice and 0-11, never agents.slice

Rank
: 2

About
: lease-petter-shared


<a id="root-finder-released"></a>
### lpoco-root-finder: a static program an image runs before it enters a root says whether the partition of a name holds a root of ours, reading only

Project
: linux-phone-oco/lab-tools

Status
: in-progress

Note
: On lab-tools branch builder/root-finder-crate, commit 91465233 (amended after an independent review), NOT landed: lab-tools' owner lands. Answer: one JSON line of schema/report.schema.json; exit 0 root, 1 no root, 2 unread, 3 ours and written to. surya-lab's image that shows the way to fastboot runs the earlier build (finder 724ee3a5) until a release; then surya's copy of the crate goes and its steps name the tag.

Opened
: 2026-12-24

Proof
: root-finder/tests (captured superblock and partition-table bytes, the program run with its port), and surya's image rehearsed in a virtual machine


<a id="captured-text-is-masked-when-it-is-taken"></a>
### Captured text is masked when it is taken: one save function for every capture step, through text-tidy

Project
: linux-phone-oco/lab-tools

Status
: open

Note
: PURPOSE: what the tools take off a phone is evidence anyone may read - exact where it is evidence, and never something that identifies the phone, its owner or the lab's network. From surya's coordinator 2026-12-24, written by surya's builder after tracing the cause on the author's word. CAUSE: text read off a phone or the lab machine was kept and committed as it came, by five ways - (1) health checks put identities into their detail line and gather --land files reports as they are, the largest part (reports-carry-no-addresses and gather-keeps-reports-in-the-lab-machines-state cure it); (2) kernel logs and journals committed whole as research material by hand, virtual machines' output among them; (3) procedures' own captures, whose mask knows only the serial given on the command line; (4) fixtures cut from real logs and host command output; (5) records written by hand that quote one. CURE: one masking function in one home, the crate text-tidy (lab-tools #918: find, StandIns::mask; its check uses the same, so both agree on what a value is), called where the text is taken: the health suite when a check's line is written, gather before anything is filed, and the ONE save function every capture step uses (bringup, devlab, attended). The same value gets the same stand-in on one lab machine; the map is the key and stays there, mode 600. Raw logs stay on the lab machine's disk; git gets the masked excerpt that is needed. Names (host, network) are lines in the map. The CI check is the last net. THIS ROW is the save function and the capture steps; the suite and gather are the two rows named above. Public words stay plain and carry no example values. Also from there: lab-tools itself holds values the check refuses, in tests, docs and a schema; whether any is real is looked at once #918 is in, by kind and file, none quoted.

Opened
: 2026-12-24

Needs
: build

Device
: xiaomi-surya

Proof
: a capture holding made-up values in each written form goes through the save function and through gather: text-tidy check passes on what was written, the raw values are nowhere in the tracked result, two captures of one value carry one stand-in, and the raw copy is outside the repository

Rank
: 6

About
: health


<a id="firmware-mount-ro-noload"></a>
### The firmware service mounts the phone's ext4 partitions read-only with noload, so a dirty journal is never replayed onto them

Project
: linux-phone-oco/lab-tools

Status
: open

Note
: Purpose: the phone's own partitions (firmware, calibration, radio) are never written - not even by a journal replay on a read-only mount (a bound of decision 2026-12-23-the-gate-to-the-first-write-is-quality, point 5). From walleye's proven/6 builder (google-walleye-lab #2216, 2026-12-24): the firmware service mounts ext4 ro without noload, so a dirty journal can still be replayed on the partition.

Opened
: 2026-12-24

Needs
: build

Device
: google-walleye

Proof
: not written: the part's test mounts a fixture ext4 image with a dirty journal through the service's mount line and its sha256 is unchanged after; osfact check refuses an ro ext4 mount of a phone partition without noload

Rank
: 2

About
: health


<a id="composed-base-counts-a-part-once"></a>
### 96-composed-base counts a part and the parts it brings with it (qcom/modem-userland under modem) as one unproven change

Project
: linux-phone-oco/lab-tools

Status
: open

Note
: Purpose: N plus ONE change means one change as the person thinks of it, so a part that brings its own userland is not refused as two unproven parts. From walleye's proven/6 builder (google-walleye-lab #2216, 2026-12-24): composed-base counts qcom/modem-userland as a second unproven part beside modem, though it is the modem part's userland. Holds walleye's proven/6.

Opened
: 2026-12-24

Needs
: build

Device
: google-walleye

Proof
: not written: the check's test passes a composition adding modem with its required qcom/modem-userland as one change, and still refuses two parts that are each unproven on their own

Rank
: 3

About
: one-flow-to-the-default


<a id="proven-root-pins-stay-fetchable"></a>
### A proven root's package pins stay fetchable: the packages a proven root was packed from are kept by the lab machine, and a pack that adds packages can still use --kept for the rest

Project
: linux-phone-oco/lab-tools

Status
: open

Note
: Purpose: a proven composition can be packed again byte for byte at any time, so N and N-1 stay real fall-backs and proofs stay reproducible. From walleye's proven/6 builder (google-walleye-lab #2216, 2026-12-24): a pack that adds packages cannot use --kept, and Alpine's mirror no longer serves proven-5's busybox 1.37.0-r32, so a proven root's pins cannot all be fetched again.

Opened
: 2026-12-24

Needs
: build

Device
: google-walleye

Proof
: not written: osfact's test packs a composition adding one package with --kept for the rest, from a kept store holding a package the mirror no longer serves, and the root equals the proven one but for the added package

Rank
: 4

About
: one-flow-to-the-default


<a id="console-readable-masks-debians-console-setup-rule"></a>
### console/readable on Debian masks console-setup-linux's udev rule, so no start logs an error for a script nobody writes

Project
: linux-phone-oco/lab-tools

Status
: open

Note
: From surya's coordinator 2026-12-24; small, no hurry (surya runs with one known error line until then). The part takes Debian's console-setup-linux. That package also installs /usr/lib/udev/rules.d/90-console-setup.rules, which at each vtconsole add runs /etc/console-setup/cached_setup_font.sh. Debian splits the rule from the script: setupcon --save writes it, and setupcon is in console-setup (or console-setup-mini), which the part does not take - so every start logs an error. Where the package is chosen the part hides the rule: a file of the same name in /etc/udev/rules.d, empty or a link to /dev/null (udev(7)). Read in trixie's console-setup-linux 1.242~deb13u1 and in surya's packed tree; the package's two services already skip themselves. Unranked: orchestration's to rank.

Opened
: 2026-12-24

Needs
: build

Device
: xiaomi-surya

Proof
: a start of a Debian root with the part: no udevd error naming cached_setup_font.sh, and console-readable still passes; only where the package is Debian's

About
: health


<a id="lease-petter-guard"></a>
### lpoco-lease-petter restarts by the word when it is itself killed: a resident parent of the same binary

Project
: linux-phone-oco/lab-tools

Status
: open

Note
: Without it a dead petter is restarted plainly by the init's shell wrapper, which after switch_root has neither restart2 nor busybox: only its held sysrq. Shape (surya's coordinator and builder, 2026-12-24): the same binary parses its line, then forks; the child pets; the parent only waits, holds everything it needs from the start (memory locked, no allocation after, lowest oom_score_adj, sysrq trigger and kernel log open), opens no watchdog, and on ANY end of the child restarts as the line's fall-back says, with the same backstops; the child takes PR_SET_PDEATHSIG and falls back if the parent dies; the shell wrapper stays as the outermost net for a refused line. What remains plain: a panic, a watchdog bite, both processes killed at once. The child's death leaves the watchdog unpetted (30 s), so the 20 s shutdown backstop stays under it. Waits for lease-petter-falls-back-to-a-choice to land. Before D is written: surya-lab research surya-default-boot-proofs, proof (3).

Opened
: 2026-12-24

Proof
: lease-petter tests in QEMU: the child ended by KILL, by abort and by the OOM killer, before and after switch_root, each restarting with the command bootloader


<a id="osfact-part-says-which-paths-stay-out"></a>
### osfact: a part says which paths of its packages stay out of the root (path_exclude), kept by the root for later installs

Project
: linux-phone-oco/lab-tools

Status
: open

Note
: From surya's coordinator 2026-12-24; does not block surya's next runs (touch, sensors), wanted before surya's Wi-Fi is written to storage. A part's path_exclude = [glob] reaches the build as dpkg's --path-exclude before the packages unpack; compose lists it, verify asks that none is there, and the root keeps it in /etc/dpkg/dpkg.cfg.d so a later install holds it too. Why: surya takes one file of Debian's firmware-atheros (the WCN3990 firmware) and carries 95 MiB of other chips' files; splitting the package ourselves would copy Debian's file into a package of ours. To weigh in the design: what the same word means on an apk root (apk has no path exclusion: refused there, or removed after unpack and said). osfact's files have an owner (b-of-it-2). Unranked: orchestration's.

Opened
: 2026-12-24

Needs
: build

Device
: xiaomi-surya

Proof
: a root packed with a part's path_exclude holds the file the part names and none of the excluded, twice equal; compose lists it and verify refuses a root that holds an excluded path

About
: typed-system-relations


<a id="osfact-part-places-a-symbolic-link"></a>
### osfact: a part places a symbolic link in the root, as its ramdisk already can

Project
: linux-phone-oco/lab-tools

Status
: open

Note
: From surya's coordinator 2026-12-24; does not block surya's next runs, wanted before surya's Wi-Fi is written to storage. Why: wireless-regdb ships both databases and Debian chooses the one signed with its own key; a mainline kernel trusts only the upstream keys, so the part must choose the -upstream file by a link (firmware/updates/ is read first), not by a command that changes the running root. A mask to /dev/null is the same need: item console-readable-masks-debians-console-setup-rule rests on it unless an empty file serves. osfact's files have an owner (b-of-it-2). Unranked: orchestration's.

Opened
: 2026-12-24

Needs
: build

Device
: xiaomi-surya

Proof
: the link is in the packed root with its target as declared, verify refuses a missing or different one, twice equal

About
: typed-system-relations


<a id="root-finder-says-the-word"></a>
### lpoco-root-finder: the word coming over the port is its own exit status, so an init does not enter a root the lab said no to

Project
: linux-phone-oco/lab-tools

Status
: open

Note
: Without --restart, the word on the port only ends the finder's wait and it exits by its verdict, 0 for a root: the init would enter the root although the lab said bootloader, the moment the way out of a restart loop rests on. 'The word came' gets its own exit code; the init then restarts by the word. A small piece after root-finder-released. Needed before surya's image D is written (surya-lab research surya-default-boot-proofs, proof 5).

Opened
: 2026-12-24

Proof
: root-finder tests (the word over the port gives its own status without --restart); one start from memory with a root of ours present: the word sent, fastboot reached, the root not entered, first in a virtual machine


<a id="suite-says-an-error-that-repeats-without-end"></a>
### The health suite says when an error repeats itself without end in this boot's kernel log

Project
: linux-phone-oco/lab-tools

Status
: open

Note
: Purpose: a passed hour should mean the phone is quiet, not only that each check passed. From surya's coordinator 2026-12-24, no hurry: surya's base passed its hour with 0 fail while the kernel wrote 910 error lines of one kind, a driver asking for its missing firmware every four seconds; only a person counting saw it. It costs battery and log space, hides new errors, and names a missing piece. What: over this boot's kernel log, error lines and worse are grouped by their words with the numbers taken out; a kind that keeps coming at a steady pace long after the start fails; a burst at the start does not; a kind a lab declares as a known gap stays named as one. surya has a first form in its own part (surya-lab #640, no-error-without-end) to take over or replace; when the suite's is released surya drops its own. The captured logs are masked before they become fixtures (text-tidy). Unranked: orchestration's.

Opened
: 2026-12-24

Needs
: build

Device
: xiaomi-surya

Proof
: the check against three captured kernel logs: one kind of error line coming at a steady pace long after the start fails, named with its count and pace; a burst at the start does not; a kind the lab declares as a known gap stays named as one

About
: health


<a id="template-from-the-one-layout"></a>
### device-template made from the one lab layout both labs reached (design section 9), so a new phone's lab starts as walleye's and surya's are now; its stale rendered pages go with it

Project
: linux-phone-oco/device-template

Status
: done

Note
: Purpose: the next phone starts from what works today, not from November's shape, and finds the facts/tools/history split and the one flow ready. Waits on surya's S1 and S2 (walleye's W1-W4 landed 2026-12-24: #2213, #2217, #2220, #2211; device.toml 926 lines). Walleye's notes for it: the plans stay under research/ because CI reads them there; proven-images.toml keeps the keys the manifest has no place for (topics, plans) - so the template carries both until the manifest takes those keys. Takes in template-stale-rendered-pages and device-template-says-osfact. | 2026-12-24: unblocked - surya's S2 (surya-lab #621, e90a4e6) and S1 (#656, 23e2be5) are on main; a builder subagent of orchestration takes it. | 2026-12-24: done, device-template #77 (f0a85b2): the one layout (device.toml with N-1, N and candidate as '#> ' lines, parts/core.toml, kernel/ with an empty proven list, procedures/, research/, tests/ without results, README Map checked by layout-check in CI, text-tidy, and a CI job that makes a lab from the template and runs its checks). Not carried: boot-chain.toml and tests/host/proven-images.toml (no reader in a new lab, and a new data file needs a schema that neither has; both are said in prose). Proof: the template's CI on #77, the lab-made-from-it job included.

Opened
: 2026-12-24

Proof
: not written: a new lab made from the template passes its own CI with the one layout (README Map, device.toml facts plus N/N-1/candidate, parts/, kernel/, procedures/, tests/ without results, research/), and template-drift finds no stale page

Rank
: 5

About
: one-flow-to-the-default


<a id="a-units-own-values-stand-in-a-private-file"></a>
### device.toml holds a phone model's facts only: a unit's own values (its serial first) stand in one private file on the lab machine that every tool reads the same way

Project
: linux-phone-oco/lab-tools

Status
: open

Note
: PURPOSE: device.toml is the facts of a phone MODEL, so that anybody with the same model can take the lab as it is; a serial is the fact of one single unit on one desk, so it does not belong there. DECIDED by the Top 2026-12-24 (his to settle; a serial leads to no person and no place, and has been open for weeks: no harm to repair, history stays), on a question lab-tools' owner raised from the review of text-tidy (#918): device.toml names only the variable (serial_env); the unit's own values - the serial, and whatever else belongs to one unit: a panel variant, calibration paths - stand in ONE private file on the lab machine (mode 600, never in a repository) that all tools read the same way; a missing one is refused by name with how to set it. The safety that the right phone is spoken to stays whole: the serial from the private file AND the product asked of the bootloader (item fastboot-asks-the-product). REJECTED: keeping the serial in device.toml behind text-tidy's public line for good (it makes one unit's fact part of the model's facts); masking it where the tools read it (a tool must address the phone by it). WHEN: with the layout (design section 8), before device-template is made from the result, as one item for lpoco-manifest, devlab, image-install and both labs; NOT before the no-slots write. UNTIL THEN: text-tidy lands narrowed (public for kind serial only, a tracked regular file, one printed line per declaration, the README plain that it publishes the value), with one public serial line per lab whose reason names this item as its end. Unranked: orchestration's.

Opened
: 2026-12-24

Needs
: build

Device
: xiaomi-surya

Proof
: tests of lpoco-manifest, devlab and image-install from a device.toml that names only serial_env: with the unit's private file the serial is read from it and the bootloader is asked the product before anything is sent; with no file, or one that lacks the value, each tool refuses by name and says how to set it; a device.toml that holds a serial is refused; text-tidy check passes on both labs with no public line

About
: one-flow-to-the-default


<a id="install-root-per-base"></a>
### [install.root] can be declared per base (Alpine, Debian), each with its own check, tmpfs size and push wait

Project
: linux-phone-oco/lab-tools

Status
: open

Note
: Purpose: a phone carries an Alpine and a Debian candidate side by side, each judged and started with its own measured numbers, without one base's settings bending the other's. From walleye's Debian root builder (google-walleye-lab #2222, 2026-12-24): [install.root] is one per device, so both bases share one check, tmpfs size (1024 MiB now) and push wait (180 s).

Opened
: 2026-12-24

Needs
: build

Device
: google-walleye

Proof
: not written: lpoco-manifest's and image-install's tests read a device with [install.root.alpine] and [install.root.debian] and plan each with its own check, size and wait; one table alone still reads as today

Rank
: 5

About
: one-flow-to-the-default


<a id="package-from-another-suite"></a>
### A device or part can take a package from another Debian suite (forky beside trixie) by name, pinned, instead of .deb files kept in the lab

Project
: linux-phone-oco/lab-tools

Status
: open

Note
: Purpose: a newer library a phone needs comes the distribution's way, named and pinned, not as files a lab carries and forgets. From walleye's Debian root builder (#2222): neard needs two newer libnl libraries, so three forky packages are pinned as files today.

Opened
: 2026-12-24

Needs
: build

Device
: google-walleye

Proof
: not written: osfact's test composes a trixie root with one package named from forky at a pinned version; the root carries it, apt's pin limits forky to it, and osfact verify --root passes

Rank
: 6

About
: one-flow-to-the-default


<a id="health-last-verdict-any-init"></a>
### lpoco-health reports its last verdict the same way on OpenRC and on systemd

Project
: linux-phone-oco/lab-tools

Status
: open

Note
: Purpose: one way to ask a phone how its last health run went, whatever the base, so plans and the judge read one answer. From walleye's Debian root builder (#2222): lpoco-health can't report its last verdict the same way on OpenRC and systemd. Beside health-verdict-command (rank 8).

Opened
: 2026-12-24

Needs
: build

Device
: google-walleye

Proof
: not written: the verdict's test on an OpenRC-shaped and a systemd-shaped fixture root reads the same last verdict and exit code

Rank
: 8

About
: health


<a id="arm64-emulator-outside-a-build"></a>
### The arm64 emulator (qemu user) is reachable outside a build's work folder, so a lab's test or check can run an arm64 root's program

Project
: linux-phone-oco/lab-tools

Status
: open

Note
: Purpose: a lab proves an arm64 root's programs on the host the same way the build does, without reaching into a build's folder. From walleye's Debian root builder (#2222): the arm64 emulator is reachable only inside a build's work folder.

Opened
: 2026-12-24

Needs
: build

Device
: google-walleye

Proof
: not written: a lab-tools command prints the emulator's path (or runs a program under it) from any folder, and a test runs an arm64 busybox --help through it

Rank
: 7

About
: one-flow-to-the-default


<a id="attended-reexports-the-manifest"></a>
### lpoco-attended re-exports the lpoco-manifest (and osfact reader) it is built with, so a lab's steps crate pins lpoco-attended alone and never a second, disagreeing manifest

Project
: linux-phone-oco/lab-tools

Status
: open

Note
: Purpose: one pin per tool in a lab - a lab can never hold two manifest versions that disagree, and its attended bump moves the manifest with it. Found 2026-12-24 by orchestration from walleye's closed bump google-walleye-lab #2189 and walleye's Debian builder (#2222): walleye's procedures/steps/Cargo.toml pins lpoco-attended 0.47.49 and, separately, osfact at lpoco-manifest-v0.70.1, which refuses [boot] hand_over, so walleye's Debian tool keeps its own copy of device.toml; the lock then carries osfact 0.61.1 and 0.59.1 side by side. rhizoid moves each pin to its latest alone, so the two can only agree by chance (attended 0.47.52 names manifest 0.71.3, the latest is 0.71.4). surya's crate has the same double pin (its lpoco-manifest edge). With the re-export, both labs drop their second pin.

Opened
: 2026-12-24

Needs
: build

Device
: google-walleye

Proof
: not written: a fixture lab crate depending on lpoco-attended alone reads device.toml through lpoco_attended::manifest and osfact's reader; its Cargo.lock holds one osfact and one lpoco-manifest

Rank
: 4

About
: one-flow-to-the-default


<a id="osfact-package-files-for-apk"></a>
### osfact takes a lab's own package file into an Alpine root: [package_files.alpine.NAME] file and sha256, as it does a .deb

Project
: linux-phone-oco/lab-tools

Status
: open

Note
: PURPOSE: a phone's own programs reach its root the same way on every base, from the lab that makes them, held to a sum - without the tool's public repository carrying one phone's programs. From walleye's coordinator 2026-12-24: after the three shared modem programs are published (item lab-built-programs-into-an-alpine-root), walleye's proven/6 is still held by its OWN programs - walleye-modem-online (two services, a Rust program), its firmware links, its glass-health read - because an Alpine root takes a lab-built program only from a signed apk repository. DECIDED by lab-tools' owner with walleye's coordinator asked: decision 2026-12-23-a-package-file-of-the-lab-is-said-in-device-toml already says this case (a package that is only a file in the lab: device.toml gives file and sha256, no source of the root names it, an image holding one that may not be shared says so) and is built for .deb only; the same key for apk, the package made in the lab as its device .debs are (lpoco layer packs both forms), added from the file held to its sum - the sum is the trust, no key of ours signs a lab's file. REJECTED: device packages in lab-tools' signed apk repository (it would hold one phone's programs, and each change would wait on a signing and a public upload no agent runs); for the three SHARED programs the repository stays right (two phones can want them, others' sources). To weigh: how apk adds a local unsigned file reproducibly (--allow-untrusted for that file alone, or a local repository made for the pack and signed with a key made for the pack and thrown away - the kept-packages decision 2026-12-23-kept-packages-become-a-repository-when-used has a form), and that an upgrade on the phone cannot replace it from a repository. Holds walleye's proven/6: rank asked of orchestration.

Opened
: 2026-12-24

Needs
: build

Device
: google-walleye

Proof
: an osfact test from a device.toml: [package_files.alpine.NAME] with file and sha256 puts the package into a packed Alpine root, compose lists it and verify knows it; a file whose sha256 differs, a name a source of the root also carries, and a missing file are each refused by name; twice equal

Rank
: 3

About
: typed-system-relations


<a id="usb-gate-holds-every-reboot"></a>
### The shared-USB gate holds every way a run reboots the phone - through lpoco lab phone root and a procedure's own fastboot - not only the keeper's boot step

Project
: linux-phone-oco/lab-tools

Status
: open

Note
: Purpose: no reboot of either phone ever meets the other phone's run on the one USB, whichever tool starts it. From lab-tools' devlab builder (2026-12-24): a reboot through phone root or a procedure's own fastboot is not held by the USB gate (boot-waits-on-the-shared-usb).

Opened
: 2026-12-24

Needs
: build

Device
: google-walleye

Proof
: not written: with the other device's USB lock held, a reboot via lpoco lab phone root and a procedure's fastboot step each wait and name the holder

Rank
: 5

About
: lease-petter-shared


<a id="phone-says-which-image-it-started"></a>
### The phone says which image it started from (the boot image's and root's sums, read on the phone), and the health report carries it

Project
: linux-phone-oco/lab-tools

Status
: open

Note
: Purpose: a run's report proves which bytes were judged, so a go's image and the booted one can never silently differ (walleye's run 56). From lab-tools' devlab builder (2026-12-24): the phone does not say which image it started from.

Opened
: 2026-12-24

Needs
: build

Device
: google-walleye

Proof
: not written: a health report from a fixture boot carries the boot image's and root's sha256 as read on the phone, and the judge refuses a report whose sums are not the go's

Rank
: 4

About
: health


<a id="once-a-day-checks-run-per-boot"></a>
### A once-a-day health check runs again on a second run in the same boot when the run asks it, instead of skipping

Project
: linux-phone-oco/lab-tools

Status
: open

Note
: Purpose: the three starts and the hour of a candidate each carry every check, so a judged run is never missing one because an earlier run in that boot took it. From lab-tools' devlab builder (2026-12-24): once-a-day checks skip on a second run in one boot.

Opened
: 2026-12-24

Needs
: build

Device
: google-walleye

Proof
: not written: two suite runs in one fixture boot, the second asked whole, both carry the once-a-day check's outcome

Rank
: 6

About
: health


<a id="image-install-lease-write-survives-a-short-gap"></a>
### image-install's lease write survives a gap of a few seconds on the cable, and after a hand-over it never falls back to the ramdisk's shell

Project
: linux-phone-oco/lab-tools

Status
: open

Note
: PURPOSE: the lease is what keeps a phone from restarting under a run; a write lost to a gap the phone would have survived ends an hour's proof for nothing, and an error that names the wrong shell sends the reader the wrong way. From walleye's coordinator 2026-12-24 (research lease-write-failures, google-walleye-lab). (1) One retry about 4 s after a failed ssh connect, still within WRITE_S = 10 (image-install/src/lease.rs:25): in run 58's hour the cable's address was gone for 3.2 s (the host's DHCP lease ran out at 3600 s) and the one write in that window failed for good; the hour probe's own ssh (ConnectTimeout=5, device.rs:396) can meet the same. (2) No shell fall-back after a hand-over: lease.rs:303-306 falls back to the ramdisk's shell while its connected flag is true, and that stays true after switch_root though telnetd is stopped, so 'the shell closed the connection' follows every failed write in a root. The cause of the gap itself is walleye's on the phone (the ramdisk's udhcpd gives 3600 s and the root's dnsmasq does not renew it: its item walleye-cable-lease-outlives-the-hour). Same crate as the no-slots write (osfact-writes-a-phone-without-slots), whose lease handling was reworked: build it after that lands, on its code. Unranked: orchestration's.

Opened
: 2026-12-24

Needs
: build

Device
: google-walleye

Proof
: image-install lease tests with the stand-in device: a connect refused once and accepted about 4 s later is one write, within the write's bound; refused throughout fails as today, named; after a hand-over a failed write is reported as the root's ssh failing and no line is sent to the ramdisk's shell

About
: image-install-is-a-tool


<a id="cable-lease-outlives-the-handover"></a>
### The cable's DHCP lease outlives the hand-over: the root's dnsmasq is dhcp-authoritative and renews the lease the ramdisk's udhcpd gave, and both give one length

Project
: linux-phone-oco/lab-tools

Status
: open

Note
: Purpose: a default that stays up for days keeps the lab's cable address and its lease renewals without a gap; today every run past an hour loses it for about 3 s. From walleye's research lease-write-failures (google-walleye-lab #2238, 2026-12-24), seen on both phones: lpoco bringup's ramdisk udhcpd gives a 3600 s lease; after the hand-over the root's dnsmasq (the labs' usb-access parts) is not authoritative and will not renew a lease it never gave, so at 3600 s the host's NetworkManager drops the address about 3 s - walleye's proven/5 hour 05:38:08.86-05:38:12.0 (one lease write failed, about 31 s of margin left), surya's font hour 09:25:01-09:25:04 and proven/1's hour (dnsmasq logs the request at 3608 s). Cure: (a) dhcp-authoritative in the root's dnsmasq - in lab/usb-access's one shape (shared-parts-before-hardware; until part-file-names-a-declared-value lands, each lab's copy may take the line now); (b) lpoco bringup's udhcpd and the root give the same length; (b) alone only moves the moment. walleye-cable-lease-outlives-the-hour waits on it.

Opened
: 2026-12-24

Needs
: build

Device
: google-walleye

Proof
: a run past 3700 s on each phone shows no dhcp4 'no lease' on the cable and no failed lease write; a test of the usb-access part's dnsmasq config holds dhcp-authoritative and bringup's udhcpd lease length equal to it

Rank
: 2

About
: lease-petter-shared


<a id="partition-root-on-a-one-slot-phone"></a>
### [install.partition_root] can name a partition by its label, not only an A/B slot, so a one-slot phone (surya) declares where its default lives

Project
: linux-phone-oco/lab-tools

Status
: open

Note
: Purpose: the one flow writes a default on every phone the same way; a phone without slots names its boot and root partitions by label in the same table. Found by orchestration's device-template builder (2026-12-24, device-template #77): [install.partition_root] accepts only slot names, so a one-slot phone like surya cannot declare its default's place; partitions are named by partlabel only, as sdX letters move (surya). Beside osfact-writes-a-phone-without-slots.

Opened
: 2026-12-24

Needs
: build

Device
: xiaomi-surya

Proof
: not written: lpoco-manifest's and image-install's tests read a one-slot device whose partition_root names boot and userdata by label, and plan a write to exactly those

Rank
: 2

About
: one-flow-to-the-default


<a id="template-pins-have-edges"></a>
### device-template's ideal-agent and text-tidy pins get rhizoid edges, so a new lab made from it follows them

Project
: linux-phone-oco/docs

Status
: open

Note
: Purpose: every pin a new lab starts with moves by rhizoid, never by hand. Found by orchestration's device-template builder (device-template #77, 2026-12-24): the template's ideal-agent and text-tidy pins have no edge in docs' graph.

Opened
: 2026-12-24

Proof
: rhizoid status with docs' graph lists both pins of device-template as followed, and a dry run reads their latest

Rank
: 8

About
: base-graph


<a id="devlab-guard-reads-lines-with-shell-reader"></a>
### devlab's guard reads command lines with the shell-reader crate and refuses a line it cannot read

Project
: linux-phone-oco/lab-tools

Status
: open

Note
: PURPOSE: the guard is what keeps a command of an agent from changing a phone or the lab machine unseen; a line it cannot read must be a refusal, never a pass. From the owner of ideal-agent 2026-12-24 (its backlog shell-reader-own-crate, asked by b-of-it): the shell reader is a crate of its own at ideal-agent tag v0.3.142 - shell-reader = { git = https://github.com/grenudi/ideal-agent, tag = v0.3.142, package = shell-reader }, 0BSD, on brush-parser 0.5.0 (MIT), rust 1.88 - so devlab can drop its dependency on the whole of ideal-agent. simple_commands, unwrapped, is_assignment and parse keep their signatures. ONE THING MUST CHANGE: for a line the grammar cannot read, simple_commands and parse return nothing, so the guard of devlab must call shell_reader::read(line) and refuse on Err(Unread), as the guard of ideal-agent does (its src/guard.rs), or those lines pass unread. The new reader reads 21,494 of 81,861 real agent lines differently from the old one; the sampled ones were faults of the old reader (keywords taken as programs, so a line of then python3 passed; words split at a command substitution). The pin is a Cargo git tag: it moves by rhizoid, asked of orchestration. Needs a build; unranked: for orchestration - it guards a bound, so not low.

Opened
: 2026-12-24

Proof
: devlab guard tests: a line the grammar cannot read is refused, not passed; a keyword before a program (then python3) and a word holding a command substitution are read as the new reader reads them; the dependency tree of devlab holds shell-reader and no longer the whole of ideal-agent

About
: lpoco-host
