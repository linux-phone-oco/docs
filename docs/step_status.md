<!-- Generated from data/ by tad. Do not edit by hand. -->

# Step Status

### Row 1

Device id
: xiaomi-surya

Step id
: bootloader-unlocked

Status
: done

Proof
: fastboot-unlocked

Run
: first-fastboot-probe

Notes
: docs' log first-fastboot-probe: fastboot getvar all said unlocked: yes

Updated
: 2026-11-05


### Row 2

Device id
: xiaomi-surya

Step id
: stock-measured

Status
: unknown

Notes
: no suite result for its proof in this base's runs; nobody checked

Updated
: 2026-11-18


### Row 3

Device id
: xiaomi-surya

Step id
: stock-facts-read

Status
: unknown

Notes
: no suite result for its proof in this base's runs; nobody checked

Updated
: 2026-11-18


### Row 4

Device id
: xiaomi-surya

Step id
: slot-state-known

Status
: unknown

Notes
: no suite result for its proof in this base's runs; nobody checked

Updated
: 2026-11-18


### Row 5

Device id
: xiaomi-surya

Step id
: control-image-boots

Status
: unknown

Notes
: no suite result for its proof in this base's runs; nobody checked

Updated
: 2026-11-18


### Row 6

Device id
: xiaomi-surya

Step id
: boot-image-packs

Status
: not-needed

Notes
: surya's bootloader starts U-Boot, which starts the kernel from an EFI partition: we pack no Android boot image and swap no ramdisk in the stock one

Updated
: 2026-12-22


### Row 7

Device id
: xiaomi-surya

Step id
: dtbo-accepted

Status
: unknown

Notes
: no suite result for its proof in this base's runs; nobody checked

Updated
: 2026-11-18


### Row 8

Device id
: xiaomi-surya

Step id
: initramfs-gadget-emulated

Status
: unknown

Notes
: no suite result for its proof in this base's runs; nobody checked

Updated
: 2026-11-18


### Row 9

Device id
: xiaomi-surya

Step id
: stock-kernel-runs-our-init

Status
: not-needed

Notes
: surya's bootloader starts U-Boot, which starts the kernel from an EFI partition: we pack no Android boot image and swap no ramdisk in the stock one

Updated
: 2026-12-22


### Row 10

Device id
: xiaomi-surya

Step id
: crash-window

Status
: unknown

Notes
: no suite result for its proof in this base's runs; nobody checked

Updated
: 2026-11-18


### Row 11

Device id
: xiaomi-surya

Step id
: kernel-builds

Status
: unknown

Notes
: no suite result for its proof in this base's runs; nobody checked

Updated
: 2026-11-18


### Row 12

Device id
: xiaomi-surya

Step id
: reference-kernel-boots

Status
: unknown

Notes
: no suite result for its proof in this base's runs; nobody checked

Updated
: 2026-11-18


### Row 13

Device id
: xiaomi-surya

Step id
: kernel-reaches-init

Status
: done

Proof
: suite run itself

Run
: 20261119-013649

Proven on
: kernel 7.1.0-sm7150-calls+, boot 9ed41a74

Notes
: The suite ran on this kernel's boot: no-oops and no-processor-crashes pass in the same run. The step's own proof test (kernel-alive) has no result of its own; claimed from the boot the run rode.

Updated
: 2026-11-19


### Row 14

Device id
: xiaomi-surya

Step id
: uart-console

Status
: unknown

Notes
: no suite result for its proof in this base's runs; nobody checked

Updated
: 2026-11-18


### Row 15

Device id
: xiaomi-surya

Step id
: gadget-enumerates

Status
: done

Proof
: gadget-enumerates

Run
: 20261119-042511

Proven on
: kernel 7.1.0-sm7150-calls+, boot 9ed41a74

Notes
: Present and answering only (tests/health/base/boot-basics.sh, PR 348); not an end-to-end proof.

Updated
: 2026-11-19


### Row 16

Device id
: xiaomi-surya

Step id
: banner-on-console

Status
: unknown

Notes
: no suite result for its proof in this base's runs; nobody checked

Updated
: 2026-11-18


### Row 17

Device id
: xiaomi-surya

Step id
: shell-on-console

Status
: done

Proof
: shell-on-console

Run
: 20261119-042511

Proven on
: kernel 7.1.0-sm7150-calls+, boot 9ed41a74

Notes
: Present and answering only (tests/health/base/boot-basics.sh, PR 348); not an end-to-end proof.

Updated
: 2026-11-19


### Row 18

Device id
: xiaomi-surya

Step id
: first-dmesg-mapped

Status
: unknown

Notes
: no suite result for its proof in this base's runs; nobody checked

Updated
: 2026-11-18


### Row 19

Device id
: xiaomi-surya

Step id
: dmesg-clean

Status
: partial

Proof
: boot-warnings, no-oops

Run
: 20261119-013649

Proven on
: kernel 7.1.0-sm7150-calls+, boot 9ed41a74

Notes
: boot-warnings pass (3 warnings, all known), no oops. Not clean: calls+ boot warnings are known and listed, not zero. dmesg-clean proof not run by that name.

Updated
: 2026-11-19


### Row 20

Device id
: xiaomi-surya

Step id
: pmic-bound

Status
: done

Proof
: pmic-bound

Run
: 20261119-042511

Proven on
: kernel 7.1.0-sm7150-calls+, boot 9ed41a74

Notes
: Present and answering only (tests/health/base/boot-basics.sh, PR 348); not an end-to-end proof.

Updated
: 2026-11-19


### Row 21

Device id
: xiaomi-surya

Step id
: charger-online

Status
: done

Proof
: charger-online

Run
: 20261119-013649

Proven on
: kernel 7.1.0-sm7150-calls+, boot 9ed41a74

Notes
: Re-run: pm8150b-charger online=1 when plugged in.

Updated
: 2026-11-19


### Row 22

Device id
: xiaomi-surya

Step id
: watchdog-way-back

Status
: partial

Proof
: way-back-* checks

Run
: 20261119-013649

Proven on
: kernel 7.1.0-sm7150-calls+, boot 9ed41a74

Notes
: The set-up is checked (panic_on_rcu_stall=1, panic=5, ramoops bound, qcom_wdt picked by identity). The way back itself is not proven: a suspend try failed to return 2026-11-18 (resume-stall); no unattended suspend until the repro is read.

Updated
: 2026-11-19


### Row 23

Device id
: xiaomi-surya

Step id
: storage-readonly

Status
: done

Proof
: storage-readonly

Run
: 20261119-042511

Proven on
: kernel 7.1.0-sm7150-calls+, boot 9ed41a74

Notes
: Present and answering only (tests/health/base/boot-basics.sh, PR 348); not an end-to-end proof.

Updated
: 2026-11-19


### Row 24

Device id
: xiaomi-surya

Step id
: usb-network

Status
: partial

Proof
: usb-awake,usb-role

Run
: 20261119-013649

Proven on
: kernel 7.1.0-sm7150-calls+, boot 9ed41a74

Notes
: usb-awake pass (on USB to a host), usb-role pass; gadget-up has no result of its own. Not claimed done.

Updated
: 2026-11-19


### Row 25

Device id
: xiaomi-surya

Step id
: rootfs-boots

Status
: done

Proof
: root-writable, root-has-room

Run
: 20261119-013649

Proven on
: kernel 7.1.0-sm7150-calls+, boot 9ed41a74

Notes
: Rootfs up, written to (root-writable pass), 4% full, systemd units fine (no-failed-units pass). Step proof rootfs-ssh not run by that name; the lab reached the phone and ran the suite in it.

Updated
: 2026-11-19


### Row 26

Device id
: xiaomi-surya

Step id
: health-suite-runs

Status
: done

Proof
: suite run 20261119-013649 filed

Run
: 20261119-013649

Proven on
: kernel 7.1.0-sm7150-calls+, boot 9ed41a74

Notes
: The run is filed: 85 results (76 pass, 3 fail, 6 skip), base+shell+telephony layers. Skips: no SIM or not measured; fails: image-sensor x2, reader-exposed (parts not brought up).

Updated
: 2026-11-19


### Row 27

Device id
: xiaomi-surya

Step id
: battery-gauge-reads

Status
: done

Proof
: battery-gauge

Run
: 20261118-204845

Proven on
: 7.1.0-sm7150-calls+

Notes
: suite run 20261118-204845 battery-gauge pass

Updated
: 2026-11-18


### Row 28

Device id
: xiaomi-surya

Step id
: off-mode-charging

Status
: unknown

Notes
: no suite result for its proof in this base's runs; nobody checked

Updated
: 2026-11-18


### Row 29

Device id
: xiaomi-surya

Step id
: thermal-zones-sane

Status
: done

Proof
: thermal-zones

Run
: 20261118-204845

Proven on
: 7.1.0-sm7150-calls+

Notes
: suite run 20261118-204845 thermal-zones pass

Updated
: 2026-11-18


### Row 30

Device id
: xiaomi-surya

Step id
: lab-link-held-awake

Status
: done

Proof
: usb-awake

Run
: 20261118-191339

Proven on
: 7.1.0-sm7150-calls+

Notes
: suite run 20261118-191339: usb-awake=pass

Updated
: 2026-11-18


### Row 31

Device id
: xiaomi-surya

Step id
: firmware-reachable

Status
: unknown

Notes
: no suite result for its proof in this base's runs; nobody checked

Updated
: 2026-11-18


### Row 32

Device id
: xiaomi-surya

Step id
: pd-mapper-before-remoteproc

Status
: done

Proof
: sound-card

Run
: 20261118-202945

Proven on
: 7.1.0-sm7150-calls+

Notes
: suite run 20261118-202945: sound-card=pass (the 19:13 run failed on a boot whose ADSP came up without its audio services; see log 2026-11-18-2035-adsp-audio-restart)

Updated
: 2026-11-18


### Row 33

Device id
: xiaomi-surya

Step id
: remoteprocs-running

Status
: done

Proof
: adsp-running,cdsp-running,modem-running,no-processor-crashes

Run
: 20261118-191339

Proven on
: 7.1.0-sm7150-calls+

Notes
: suite run 20261118-191339: adsp-running=pass cdsp-running=pass modem-running=pass no-processor-crashes=pass

Updated
: 2026-11-18


### Row 34

Device id
: xiaomi-surya

Step id
: fastrpc-helpers-stable

Status
: done

Proof
: no-processor-crashes

Run
: 20261118-191339

Proven on
: 7.1.0-sm7150-calls+

Notes
: suite run 20261118-191339: no-processor-crashes=pass

Updated
: 2026-11-18


### Row 35

Device id
: xiaomi-surya

Step id
: panel-lit

Status
: done

Proof
: panel-connected,backlight

Run
: 20261118-191339

Proven on
: 7.1.0-sm7150-calls+

Notes
: suite run 20261118-191339: panel-connected=pass backlight=pass

Updated
: 2026-11-18


### Row 36

Device id
: xiaomi-surya

Step id
: touch-input

Status
: done

Proof
: touch-device

Run
: 20261118-191339

Proven on
: 7.1.0-sm7150-calls+

Notes
: suite run 20261118-191339: touch-device=pass

Updated
: 2026-11-18


### Row 37

Device id
: xiaomi-surya

Step id
: buttons-report

Status
: partial

Proof
: buttons-report

Run
: 20261119-174310

Proven on
: 7.1.0-sm7150-calls+

Notes
: The key devices are present; no press was made, and the volume-down key is known to chatter

Updated
: 2026-11-19


### Row 38

Device id
: xiaomi-surya

Step id
: haptics-buzz

Status
: done

Proof
: vibrator

Run
: 20261118-191339

Proven on
: 7.1.0-sm7150-calls+

Notes
: suite run 20261118-191339: vibrator=pass

Updated
: 2026-11-18


### Row 39

Device id
: xiaomi-surya

Step id
: gpu-renders

Status
: unknown

Notes
: no suite result for its proof in this base's runs; nobody checked

Updated
: 2026-11-18


### Row 40

Device id
: xiaomi-surya

Step id
: audio-codec-attached

Status
: done

Proof
: sound-card,mic-records

Run
: 20261118-202945

Proven on
: 7.1.0-sm7150-calls+

Notes
: suite run 20261118-202945: sound-card=pass mic-records=pass

Updated
: 2026-11-18


### Row 41

Device id
: xiaomi-surya

Step id
: sound-card-registered

Status
: done

Proof
: sound-card

Run
: 20261118-202945

Proven on
: 7.1.0-sm7150-calls+

Notes
: suite run 20261118-202945: sound-card=pass, 2 cards

Updated
: 2026-11-18


### Row 42

Device id
: xiaomi-surya

Step id
: speaker-amps-fed

Status
: done

Proof
: amp-channels,amp-volume-0x4c,amp-volume-0x4d

Run
: 20261119-174310

Proven on
: 7.1.0-sm7150-calls+

Notes
: All three pass; amp-channels had failed in 20261118-191339

Updated
: 2026-11-19


### Row 43

Device id
: xiaomi-surya

Step id
: ucm-hifi-profile

Status
: done

Proof
: default-output,speaker-stereo

Run
: 20261118-202945

Proven on
: 7.1.0-sm7150-calls+

Notes
: suite run 20261118-202945: default-output=pass speaker-stereo=pass

Updated
: 2026-11-18


### Row 44

Device id
: xiaomi-surya

Step id
: speaker-heard

Status
: partial

Proof
: mic-hears-speaker,mic-top-hears-speaker

Run
: 20261119-174310

Proven on
: 7.1.0-sm7150-calls+

Notes
: Both microphones hear the speaker, and a person heard left and right on 2026-11-09 (audio-speaker); the lab ear's heard-left and heard-right are not in a run here

Updated
: 2026-11-19


### Row 45

Device id
: xiaomi-surya

Step id
: mic-captures

Status
: done

Proof
: mic-records

Run
: 20261118-202945

Proven on
: 7.1.0-sm7150-calls+

Notes
: suite run 20261118-202945: mic-records=pass

Updated
: 2026-11-18


### Row 46

Device id
: xiaomi-surya

Step id
: mic-hears-speaker

Status
: done

Proof
: mic-hears-speaker,mic-top-hears-speaker

Run
: 20261118-202945

Proven on
: 7.1.0-sm7150-calls+

Notes
: suite run 20261118-202945: both pass

Updated
: 2026-11-18


### Row 47

Device id
: xiaomi-surya

Step id
: earpiece-plays

Status
: partial

Proof
: earpiece-heard

Run
: 20261118-202945

Proven on
: 7.1.0-sm7150-calls+

Notes
: suite run 20261118-202945: earpiece-heard=pass (played: yes); heard by a person is a witnessed test, not claimed

Updated
: 2026-11-18


### Row 48

Device id
: xiaomi-surya

Step id
: headset-jack

Status
: partial

Proof
: jack-detector

Run
: 20261118-202945

Proven on
: 7.1.0-sm7150-calls+

Notes
: suite run 20261118-202945: jack-detector=pass; headset-loop not measured (witnessed)

Updated
: 2026-11-18


### Row 49

Device id
: xiaomi-surya

Step id
: modem-file-services

Status
: done

Proof
: modem-running

Run
: 20261118-191339

Proven on
: 7.1.0-sm7150-calls+

Notes
: suite run 20261118-191339: modem-running=pass

Updated
: 2026-11-18


### Row 50

Device id
: xiaomi-surya

Step id
: modem-seen

Status
: done

Proof
: modem-seen

Run
: 20261118-191339

Proven on
: 7.1.0-sm7150-calls+

Notes
: suite run 20261118-191339: modem-seen=pass

Updated
: 2026-11-18


### Row 51

Device id
: xiaomi-surya

Step id
: sim-ready

Status
: unknown

Notes
: no suite result for its proof in this base's runs; nobody checked

Updated
: 2026-11-18


### Row 52

Device id
: xiaomi-surya

Step id
: modem-registered

Status
: done

Proof
: modem-registered

Run
: 20261117-124915

Notes
: The SIM has been out since 2026-11-17, so later suites skip it

Updated
: 2026-11-17


### Row 53

Device id
: xiaomi-surya

Step id
: sms-both-ways

Status
: done

Proof
: sms-loopback

Run
: 20261117-094741

Notes
: The SIM has been out since 2026-11-17, so later suites skip it

Updated
: 2026-11-17


### Row 54

Device id
: xiaomi-surya

Step id
: mobile-data

Status
: done

Proof
: mobile-data

Run
: 20261117-124832

Notes
: The SIM has been out since 2026-11-17, so later suites skip it

Updated
: 2026-11-17


### Row 55

Device id
: xiaomi-surya

Step id
: mms-both-ways

Status
: unknown

Notes
: no suite result for its proof in this base's runs; nobody checked

Updated
: 2026-11-18


### Row 56

Device id
: xiaomi-surya

Step id
: call-audio-path

Status
: done

Proof
: call-audio-path

Run
: 20261118-202945

Proven on
: 7.1.0-sm7150-calls+

Notes
: suite run 20261118-202945: call-audio-path=pass

Updated
: 2026-11-18


### Row 57

Device id
: xiaomi-surya

Step id
: voice-call-both-ways

Status
: done

Proof
: call-echo

Run
: 20261117-094741

Notes
: The SIM has been out since 2026-11-17, so later suites skip it

Updated
: 2026-11-17


### Row 58

Device id
: xiaomi-surya

Step id
: emergency-numbers-known

Status
: unknown

Notes
: no suite result for its proof in this base's runs; nobody checked

Updated
: 2026-11-18


### Row 59

Device id
: xiaomi-surya

Step id
: volte-call

Status
: unknown

Notes
: no suite result for its proof in this base's runs; nobody checked

Updated
: 2026-11-18


### Row 60

Device id
: xiaomi-surya

Step id
: wifi-joins

Status
: done

Proof
: wifi-interface,wifi-connected,wifi-reaches-gateway

Run
: 20261118-191339

Proven on
: 7.1.0-sm7150-calls+

Notes
: suite run 20261118-191339: wifi-interface=pass wifi-connected=pass wifi-reaches-gateway=pass

Updated
: 2026-11-18


### Row 61

Device id
: xiaomi-surya

Step id
: bt-controller-up

Status
: done

Proof
: bt-controller,bt-powered

Run
: 20261118-191339

Proven on
: 7.1.0-sm7150-calls+

Notes
: suite run 20261118-191339: bt-controller=pass bt-powered=pass

Updated
: 2026-11-18


### Row 62

Device id
: xiaomi-surya

Step id
: bt-pairs-carries-audio

Status
: unknown

Notes
: no suite result for its proof in this base's runs; nobody checked

Updated
: 2026-11-18


### Row 63

Device id
: xiaomi-surya

Step id
: nfc-reads-tag

Status
: unknown

Notes
: no suite result for its proof in this base's runs; nobody checked

Updated
: 2026-11-18


### Row 64

Device id
: xiaomi-surya

Step id
: usb-host-works

Status
: partial

Proof
: usb-role,usb-host-device

Run
: 20261118-191339

Proven on
: 7.1.0-sm7150-calls+

Notes
: suite run 20261118-191339: usb-host-device=- usb-role=pass

Updated
: 2026-11-18


### Row 65

Device id
: xiaomi-surya

Step id
: hotspot-shares-data

Status
: unknown

Notes
: no suite result for its proof in this base's runs; nobody checked

Updated
: 2026-11-18


### Row 66

Device id
: xiaomi-surya

Step id
: sensor-hub-stable

Status
: done

Proof
: no-processor-crashes

Run
: 20261118-191339

Proven on
: 7.1.0-sm7150-calls+

Notes
: suite run 20261118-191339: no-processor-crashes=pass

Updated
: 2026-11-18


### Row 67

Device id
: xiaomi-surya

Step id
: sensors-exposed

Status
: done

Proof
: motion-and-light

Run
: 20261118-202945

Proven on
: 7.1.0-sm7150-calls+

Notes
: suite run 20261118-202945: motion-and-light=pass

Updated
: 2026-11-18


### Row 68

Device id
: xiaomi-surya

Step id
: proximity-reads

Status
: done

Proof
: proximity-reads

Run
: 20261118-202945

Proven on
: 7.1.0-sm7150-calls+

Notes
: suite run 20261118-202945: proximity-reads=pass

Updated
: 2026-11-18


### Row 69

Device id
: xiaomi-surya

Step id
: gnss-fix

Status
: unknown

Notes
: no suite result for its proof in this base's runs; nobody checked

Updated
: 2026-11-18


### Row 70

Device id
: xiaomi-surya

Step id
: fingerprint-unlocks

Status
: unknown

Notes
: no suite result for its proof in this base's runs; nobody checked

Updated
: 2026-11-18


### Row 71

Device id
: xiaomi-surya

Step id
: camera-bus-bound

Status
: partial

Run
: research/cameras.md

Notes
: CAMSS and the three control buses were read as bound on 2026-11-11; the camera-bus check is not written

Updated
: 2026-11-11


### Row 72

Device id
: xiaomi-surya

Step id
: image-sensor-identified

Status
: failing

Proof
: image-sensor

Run
: 20261118-202945

Proven on
: 7.1.0-sm7150-calls+

Notes
: suite run 20261118-202945: image-sensor=fail (0 sensors bound): a real gap on this kernel, not a stale run

Updated
: 2026-11-18


### Row 73

Device id
: xiaomi-surya

Step id
: raw-frame-captured

Status
: unknown

Notes
: no suite result for its proof in this base's runs; nobody checked

Updated
: 2026-11-18


### Row 74

Device id
: xiaomi-surya

Step id
: camera-stream-viewable

Status
: unknown

Notes
: no suite result for its proof in this base's runs; nobody checked

Updated
: 2026-11-18


### Row 75

Device id
: xiaomi-surya

Step id
: video-recorded

Status
: unknown

Notes
: no suite result for its proof in this base's runs; nobody checked

Updated
: 2026-11-18


### Row 76

Device id
: xiaomi-surya

Step id
: focus-and-flash

Status
: unknown

Notes
: no suite result for its proof in this base's runs; nobody checked

Updated
: 2026-11-18


### Row 77

Device id
: xiaomi-surya

Step id
: suspend-way-back

Status
: unknown

Notes
: no suite result for its proof in this base's runs; nobody checked

Updated
: 2026-11-18


### Row 78

Device id
: xiaomi-surya

Step id
: s2idle-cycle-returns

Status
: unknown

Notes
: no suite result for its proof in this base's runs; nobody checked

Updated
: 2026-11-18


### Row 79

Device id
: xiaomi-surya

Step id
: suspend-wakes-quiet

Status
: open

Proof
: suspend-irq-quiet

Run
: 20261118-191339

Proven on
: 7.1.0-sm7150-calls+

Notes
: suite run 20261118-191339: suspend-irq-quiet=skip

Updated
: 2026-11-18


### Row 80

Device id
: xiaomi-surya

Step id
: radios-survive-suspend

Status
: unknown

Notes
: no suite result for its proof in this base's runs; nobody checked

Updated
: 2026-11-18


### Row 81

Device id
: xiaomi-surya

Step id
: sensors-across-suspend

Status
: unknown

Notes
: no suite result for its proof in this base's runs; nobody checked

Updated
: 2026-11-18


### Row 82

Device id
: xiaomi-surya

Step id
: resume-without-stall

Status
: unknown

Notes
: no suite result for its proof in this base's runs; nobody checked

Updated
: 2026-11-18


### Row 83

Device id
: xiaomi-surya

Step id
: soc-floor-reached

Status
: open

Proof
: soc-sleeps

Run
: 20261118-191339

Proven on
: 7.1.0-sm7150-calls+

Notes
: suite run 20261118-191339: soc-sleeps=skip

Updated
: 2026-11-18


### Row 84

Device id
: xiaomi-surya

Step id
: call-wakes-from-sleep

Status
: unknown

Notes
: no suite result for its proof in this base's runs; nobody checked

Updated
: 2026-11-18


### Row 85

Device id
: xiaomi-surya

Step id
: all-day-battery

Status
: unknown

Notes
: no suite result for its proof in this base's runs; nobody checked

Updated
: 2026-11-18


### Row 86

Device id
: xiaomi-surya

Step id
: shell-runs-with-hardware

Status
: partial

Run
: 20261119-174310

Proven on
: 7.1.0-sm7150-calls+

Notes
: Sxmo was running during the suite, with touch and the sound card present; the shell-up check is not written. The shell is to be retired

Updated
: 2026-11-19


### Row 87

Device id
: xiaomi-surya

Step id
: on-screen-keyboard

Status
: unknown

Notes
: no suite result for its proof in this base's runs; nobody checked

Updated
: 2026-11-18


### Row 88

Device id
: xiaomi-surya

Step id
: lock-and-unlock

Status
: unknown

Notes
: no suite result for its proof in this base's runs; nobody checked

Updated
: 2026-11-18


### Row 89

Device id
: xiaomi-surya

Step id
: notifications-arrive

Status
: unknown

Notes
: no suite result for its proof in this base's runs; nobody checked

Updated
: 2026-11-18


### Row 90

Device id
: xiaomi-surya

Step id
: update-applies

Status
: unknown

Notes
: no suite result for its proof in this base's runs; nobody checked

Updated
: 2026-11-18


### Row 91

Device id
: xiaomi-surya

Step id
: update-rolls-back

Status
: unknown

Notes
: no suite result for its proof in this base's runs; nobody checked

Updated
: 2026-11-18


### Row 92

Device id
: xiaomi-surya

Step id
: kernel-upgrade-keeps-steps

Status
: unknown

Notes
: no suite result for its proof in this base's runs; nobody checked

Updated
: 2026-11-18


### Row 93

Device id
: xiaomi-surya

Step id
: coprocessor-restart-recovers

Status
: failing

Run
: surya-adsp-audio-after-suspend-loop

Notes
: The audio DSP crashed four times and the sound card did not come back by itself; a second restart through remoteproc0 cured it

Updated
: 2026-11-18


### Row 94

Device id
: xiaomi-surya

Step id
: cycles-repeat-clean

Status
: unknown

Notes
: no suite result for its proof in this base's runs; nobody checked

Updated
: 2026-11-18


### Row 95

Device id
: xiaomi-surya

Step id
: linux-runs

Status
: done

Proof
: linux-runs

Run
: 20261119-042511

Proven on
: kernel 7.1.0-sm7150-calls+, boot 9ed41a74

Notes
: Present and answering only (tests/health/base/boot-basics.sh, PR 348); not an end-to-end proof.

Updated
: 2026-11-19


### Row 96

Device id
: xiaomi-surya

Step id
: daily-usable-phone

Status
: unknown

Notes
: no suite result for its proof in this base's runs; nobody checked

Updated
: 2026-11-18


### Row 97

Device id
: xiaomi-surya

Step id
: complete-phone

Status
: unknown

Notes
: no suite result for its proof in this base's runs; nobody checked

Updated
: 2026-11-18


### Row 98

Device id
: xiaomi-surya

Step id
: pon-reason-read

Status
: done

Proof
: pon-reason-read

Run
: 20261119-174310

Proven on
: 7.1.0-sm7150-calls+

Notes
: PON_REASON1 0x03, POFF_REASON1 0x00, WARM_RESET_REASON1 0x00 read in the suite

Updated
: 2026-11-19


### Row 99

Device id
: xiaomi-surya

Step id
: reset-types-right

Status
: unknown

Notes
: no suite result for its proof in this base's runs; nobody checked

Updated
: 2026-11-18


### Row 100

Device id
: xiaomi-surya

Step id
: power-off-stays-off

Status
: unknown

Notes
: no suite result for its proof in this base's runs; nobody checked

Updated
: 2026-11-18


### Row 101

Device id
: xiaomi-surya

Step id
: charger-mode-entered

Status
: unknown

Notes
: no suite result for its proof in this base's runs; nobody checked

Updated
: 2026-11-18


### Row 102

Device id
: xiaomi-surya

Step id
: reset-state-survives

Status
: unknown

Notes
: no suite result for its proof in this base's runs; nobody checked

Updated
: 2026-11-18


### Row 103

Device id
: xiaomi-surya

Step id
: key-reset-recovers

Status
: unknown

Notes
: no suite result for its proof in this base's runs; nobody checked

Updated
: 2026-11-18


### Row 104

Device id
: xiaomi-surya

Step id
: rtc-alarm-powers-on

Status
: unknown

Notes
: no suite result for its proof in this base's runs; nobody checked

Updated
: 2026-11-18


### Row 105

Device id
: xiaomi-surya

Step id
: shell-autosleep-tamed

Status
: unknown

Notes
: no suite result for its proof in this base's runs; nobody checked

Updated
: 2026-11-18


### Row 106

Device id
: xiaomi-surya

Step id
: real-suspend-under-shell

Status
: unknown

Notes
: no suite result for its proof in this base's runs; nobody checked

Updated
: 2026-11-18


### Row 107

Device id
: xiaomi-surya

Step id
: alarm-wakes-from-sleep

Status
: unknown

Notes
: no suite result for its proof in this base's runs; nobody checked

Updated
: 2026-11-18


### Row 108

Device id
: xiaomi-surya

Step id
: auto-rotate-follows

Status
: unknown

Notes
: no suite result for its proof in this base's runs; nobody checked

Updated
: 2026-11-18


### Row 109

Device id
: xiaomi-surya

Step id
: brightness-follows-light

Status
: unknown

Notes
: no suite result for its proof in this base's runs; nobody checked

Updated
: 2026-11-18


### Row 110

Device id
: xiaomi-surya

Step id
: proximity-blanks-in-call

Status
: unknown

Notes
: no suite result for its proof in this base's runs; nobody checked

Updated
: 2026-11-18


### Row 111

Device id
: xiaomi-surya

Step id
: days-without-reboot

Status
: unknown

Notes
: no suite result for its proof in this base's runs; nobody checked

Updated
: 2026-11-18


### Row 112

Device id
: xiaomi-surya

Step id
: photo-taken

Status
: unknown

Notes
: no suite result for its proof in this base's runs; nobody checked

Updated
: 2026-11-18


### Row 113

Device id
: xiaomi-surya

Step id
: standby-current

Status
: unknown

Notes
: no suite result for its proof in this base's runs; nobody checked

Updated
: 2026-11-18


### Row 114

Device id
: xiaomi-surya

Step id
: test-layer-boots

Status
: unknown

Notes
: Not known yet: linux-phone-oco/surya-lab does not claim this step.

Updated
: 2026-12-22


### Row 115

Device id
: xiaomi-surya

Step id
: display-any-order

Status
: unknown

Notes
: Not known yet: linux-phone-oco/surya-lab does not claim this step.

Updated
: 2026-12-22


### Row 116

Device id
: xiaomi-surya

Step id
: storage-full-speed

Status
: unknown

Notes
: Not known yet: linux-phone-oco/surya-lab does not claim this step.

Updated
: 2026-12-22


### Row 117

Device id
: google-walleye

Step id
: bootloader-unlocked

Status
: done

Proof
: fastboot-unlocked

Run
: google-walleye-bootloader-first-look

Proven on
: stock-bootloader

Updated
: 2026-11-18


### Row 118

Device id
: google-walleye

Step id
: stock-measured

Status
: partial

Proof
: android-reference

Run
: android-reference-walleye-measured

Notes
: read only on LineageOS 15 over the stock vendor; the stock Android of the Pixel 2 itself is not measured

Updated
: 2026-11-18


### Row 119

Device id
: google-walleye

Step id
: stock-facts-read

Status
: done

Proof
: stock-facts-recorded

Run
: walleye-stock-ids-recorded

Proven on
: stock-boot.img

Updated
: 2026-11-18


### Row 120

Device id
: google-walleye

Step id
: slot-state-known

Status
: done

Proof
: slot-report

Run
: walleye-first-state-control-accepted

Notes
: slot flags read and the first state restored; walleye-slot-flip-why says how a failed boot flips them

Updated
: 2026-11-18


### Row 121

Device id
: google-walleye

Step id
: control-image-boots

Status
: done

Proof
: fastboot-boot-control

Run
: walleye-try-s0-control-healthy-state

Proven on
: control

Updated
: 2026-11-18


### Row 122

Device id
: google-walleye

Step id
: boot-image-packs

Status
: done

Proof
: tests/host/land-check-rebuild.sh

Run
: walleye-bootimage

Proven on
: pk3/y2

Notes
: Proven on pk3/y2 by build/check-bootimg.sh, removed with the first images chain on 2026-12-23 (item walleye-lab-cleanup; in git history). What stands for it: each image a landing touches is packed from its recipe and must equal its declared sha256 (make land-check, image ensure --rebuild --changed-since), proven on z21 by tests/host/land-check-rebuild.sh. The header offsets, size and device-tree ids that the old script counted are not judged by that one.

Updated
: 2026-12-23


### Row 123

Device id
: google-walleye

Step id
: dtbo-accepted

Status
: unknown

Proof
: tests/host/dtbo-overlay-merges.sh

Run
: walleye-s4-overlay-symbols-try

Topic
: topic/walleye-board

Notes
: Proven on a one-off image (see the earlier proof); the composed base has not read it yet (decision 2026-12-01-bringup-on-the-composed-base), so not known yet.

Updated
: 2026-12-01


### Row 124

Device id
: google-walleye

Step id
: initramfs-gadget-emulated

Status
: done

Proof
: build/build-initramfs.sh

Run
: walleye-initramfs-usb-gadget

Updated
: 2026-11-18


### Row 125

Device id
: google-walleye

Step id
: stock-kernel-runs-our-init

Status
: done

Proof
: massstorage-window-read

Run
: 2026-11-17-walleye-m1-window-read

Proven on
: m1

Updated
: 2026-11-18


### Row 126

Device id
: google-walleye

Step id
: crash-window

Status
: partial

Proof
: crash-window-read

Run
: walleye-pstore-warm-reset-how-it-stands

Notes
: mass_storage window read on the vendor kernel (m1); pstore empty after every mainline try, so a mainline crash is not yet seen

Updated
: 2026-11-18


### Row 127

Device id
: google-walleye

Step id
: kernel-builds

Status
: done

Proof
: dtb-builds-with-ids

Run
: walleye-kernel-dts

Updated
: 2026-11-18


### Row 128

Device id
: google-walleye

Step id
: reference-kernel-boots

Status
: done

Proof
: reference-alive

Run
: walleye-pk-bisect-returns

Proven on
: pk3/pk5

Updated
: 2026-11-18


### Row 129

Device id
: google-walleye

Step id
: kernel-reaches-init

Status
: done

Proof
: touch-guided-on-the-pixel-2

Run
: research walleye-touch-guided-run-21-proven

Topic
: topic/walleye-board

Proven on
: proven/1

Notes
: Run 21: the composed kernel started the osfact init, which ran the guided test (17 of 17 steps).

Updated
: 2026-12-01


### Row 130

Device id
: google-walleye

Step id
: uart-console

Status
: open

Notes
: waits the cable: walleye-get-uart-setup

Updated
: 2026-11-18


### Row 131

Device id
: google-walleye

Step id
: gadget-enumerates

Status
: unknown

Proof
: gadget-enumerates

Run
: walleye-y-tried

Topic
: topic/walleye-board

Notes
: Proven on a one-off image (see the earlier proof); the composed base has not read it yet (decision 2026-12-01-bringup-on-the-composed-base), so not known yet.

Updated
: 2026-12-01


### Row 132

Device id
: google-walleye

Step id
: banner-on-console

Status
: done

Proof
: banner-seen

Run
: walleye-banner2-tried

Proven on
: banner2

Updated
: 2026-11-18


### Row 133

Device id
: google-walleye

Step id
: shell-on-console

Status
: unknown

Proof
: tests/host/mainline-shell-read.sh

Run
: walleye-z6-tried

Topic
: topic/walleye-board

Notes
: Proven on a one-off image (see the earlier proof); the composed base has not read it yet (decision 2026-12-01-bringup-on-the-composed-base), so not known yet.

Updated
: 2026-12-01


### Row 134

Device id
: google-walleye

Step id
: first-dmesg-mapped

Status
: done

Proof
: dmesg-map

Run
: walleye-z6-dmesg-mapped

Proven on
: z6

Updated
: 2026-11-18


### Row 135

Device id
: google-walleye

Step id
: dmesg-clean

Status
: unknown

Proof
: tests/host/dmesg-clean-check.sh

Run
: walleye-z7-tried

Topic
: topic/walleye-board

Notes
: Proven on a one-off image (see the earlier proof); the composed base has not read it yet (decision 2026-12-01-bringup-on-the-composed-base), so not known yet.

Updated
: 2026-12-01


### Row 136

Device id
: google-walleye

Step id
: pmic-bound

Status
: unknown

Proof
: pmic-bound

Run
: research walleye-pmic-wdt-v1-try-result

Topic
: topic/pmic-wdt-wake-in-suspend

Notes
: Earlier proof was on a one-off image; not run on the composed base (decision 2026-12-01-bringup-on-the-composed-base), so not known yet. The topic is on proven/1 and in the composed boot, but no check there reads the PMIC or watchdog yet.

Updated
: 2026-12-01


### Row 137

Device id
: google-walleye

Step id
: charger-online

Status
: partial

Proof
: tests/health/base/charger-online.sh

Run
: research charger-root-run-47

Proven on
: proven-4-lease boot.img 9cc8c10a, root 50fa1f0a

Notes
: On the proven kernel (7.3.0-proven-4) the root's own check passes: pmi8998-charger type USB, online 1 (run 47). Partial: only the cable-in state seen (the cable is the link); voltage and current not read.

Updated
: 2026-12-23


### Row 138

Device id
: google-walleye

Step id
: watchdog-way-back

Status
: partial

Proof
: way-back

Run
: research walleye-pmic-wdt-v1-try-result

Proven on
: boot-wdt1-a.img (images-wdt1-sysfsless) sha256 9dfea09637a813fa677449780ac475a3b859e81135a056fadd8811dadc2f40b4

Notes
: A hung kernel is RESET by itself 20 s after arming, unpetted (PMIC watchdog v1, S2 type 7). It does not yet COME BACK to Android by itself with USB in: the phone boots off-mode charging and Android starts after a short power press (the author's words in the research row). Item walleye-wdt-reset-boots-charger-mode.

Updated
: 2026-11-19


### Row 139

Device id
: google-walleye

Step id
: storage-readonly

Status
: done

Proof
: ufs-sustained-read

Run
: research walleye-proven-4-run-35-ufs-reads-on-the-composed-base

Proven on
: proven-4 boot.img bfc323a947174364bd8830cfa2e7680ce8d061a235b6f8f1c493b3121bfc33b2

Notes
: run 35: the composed base with UFS reads 1344 MiB of the card from RAM, rc=0 each step, boot chain equal after; the two UFS topics are still trying in [lists.proven] (a builder's to write known-good)

Updated
: 2026-12-03


### Row 140

Device id
: google-walleye

Step id
: usb-network

Status
: unknown

Proof
: tests/host/gadget-up.sh

Run
: research walleye-z14-tried

Topic
: topic/walleye-board

Notes
: Proven on a one-off image (see the earlier proof); the composed base has not read it yet (decision 2026-12-01-bringup-on-the-composed-base), so not known yet.

Updated
: 2026-12-01


### Row 141

Device id
: google-walleye

Step id
: rootfs-boots

Status
: partial

Proof
: ufs-sustained-read

Run
: research step-2-run-38-root-boots

Proven on
: proven-4-lease boot.img 9cc8c10a, rootfs.img 8b06d486

Notes
: Run 38: on the composed base (int/walleye/proven/v7.3/4) the root on system_a, read-only under a tmpfs overlay, reached OpenRC, sshd and the suite's report from the phone's own UFS. Partial: the step's own procedure (procedures/rootfs-boots-on-the-pixel-2.rs) was not run, and the root is entered from the lab's ramdisk by osfact, not by the image itself.

Updated
: 2026-12-13


### Row 142

Device id
: google-walleye

Step id
: health-suite-runs

Status
: open

Updated
: 2026-11-18


### Row 143

Device id
: google-walleye

Step id
: battery-gauge-reads

Status
: unknown

Proof
: tests/host/fuel-gauge-check.sh

Run
: research walleye-fg1-tried-capacity-matches

Topic
: topic/walleye-fuel-gauge-rfc

Notes
: Earlier proof was on a one-off image; not run on the composed base (decision 2026-12-01-bringup-on-the-composed-base), so not known yet. Its topic is not on [lists.proven]; the checks are walleye-charger-fg-checks-on-the-base.

Updated
: 2026-12-01


### Row 144

Device id
: google-walleye

Step id
: off-mode-charging

Status
: open

Updated
: 2026-11-18


### Row 145

Device id
: google-walleye

Step id
: thermal-zones-sane

Status
: open

Updated
: 2026-11-18


### Row 146

Device id
: google-walleye

Step id
: lab-link-held-awake

Status
: open

Updated
: 2026-11-18


### Row 147

Device id
: google-walleye

Step id
: firmware-reachable

Status
: open

Updated
: 2026-11-18


### Row 148

Device id
: google-walleye

Step id
: pd-mapper-before-remoteproc

Status
: open

Updated
: 2026-11-18


### Row 149

Device id
: google-walleye

Step id
: remoteprocs-running

Status
: partial

Proof
: walleye-modem-up

Run
: walleye-modem-mss-second-boot

Proven on
: modem image ae22f965 (kernel int/walleye/ufs-off-modem/v7.3/1)

Notes
: mss runs (remoteproc 4080000 'now up', modem-up.sh passed live in run 2, PR 1270; first in run 1, PR 1265); adsp and cdsp not measured yet.

Updated
: 2026-11-27


### Row 150

Device id
: google-walleye

Step id
: fastrpc-helpers-stable

Status
: open

Updated
: 2026-11-18


### Row 151

Device id
: google-walleye

Step id
: panel-lit

Status
: done

Proof
: touch-guided-on-the-pixel-2

Run
: research walleye-touch-guided-run-21-proven

Topic
: topic/walleye-panel-s6e3fa5

Proven on
: proven/1

Notes
: The panel showed the guided test's asks and marks on the composed base (run 21); the author saw them and said the words are too small, a separate item.

Updated
: 2026-12-01


### Row 152

Device id
: google-walleye

Step id
: touch-input

Status
: done

Proof
: touch-guided-on-the-pixel-2

Run
: research walleye-touch-guided-run-33-picture-owns-the-glass

Proven on
: proven/2

Notes
: guided test with drawn words, five asks pass on the author's touches (runs 31 and 33); run 33 also measures the picture owning the glass (fbcon unbound, 12 screens read back equal); run 21 proved it on proven/1's base

Updated
: 2026-12-03


### Row 153

Device id
: google-walleye

Step id
: buttons-report

Status
: open

Updated
: 2026-11-18


### Row 154

Device id
: google-walleye

Step id
: haptics-buzz

Status
: partial

Proof
: tests/host/drv2624-builds.sh

Run
: research walleye-drv1-tried-drv2624-probes (lab PR 518)

Proven on
: boot-drv1.img sha256 96e85804db5478aae4525266997dfcf65f6990493cbb00ac3398114cc3501e8b

Notes
: DRV2624 answers at 0-005a, id 0x03, input drv2624:haptics registered. No effect has been played yet.

Updated
: 2026-11-19


### Row 155

Device id
: google-walleye

Step id
: gpu-renders

Status
: open

Updated
: 2026-11-18


### Row 156

Device id
: google-walleye

Step id
: audio-codec-attached

Status
: open

Updated
: 2026-11-18


### Row 157

Device id
: google-walleye

Step id
: sound-card-registered

Status
: open

Updated
: 2026-11-18


### Row 158

Device id
: google-walleye

Step id
: speaker-amps-fed

Status
: open

Updated
: 2026-11-18


### Row 159

Device id
: google-walleye

Step id
: ucm-hifi-profile

Status
: open

Updated
: 2026-11-18


### Row 160

Device id
: google-walleye

Step id
: speaker-heard

Status
: open

Updated
: 2026-11-18


### Row 161

Device id
: google-walleye

Step id
: mic-captures

Status
: open

Updated
: 2026-11-18


### Row 162

Device id
: google-walleye

Step id
: mic-hears-speaker

Status
: open

Updated
: 2026-11-18


### Row 163

Device id
: google-walleye

Step id
: earpiece-plays

Status
: open

Updated
: 2026-11-18


### Row 164

Device id
: google-walleye

Step id
: headset-jack

Status
: open

Updated
: 2026-11-18


### Row 165

Device id
: google-walleye

Step id
: modem-file-services

Status
: open

Updated
: 2026-11-18


### Row 166

Device id
: google-walleye

Step id
: modem-seen

Status
: done

Proof
: modem-mm-starts

Run
: modem-run-42-stays-up

Proven on
: modem image f59a6fbf (kernel int/walleye/ufs-off-modem-part/v7.3/1)

Notes
: run modem-boot-20261223-005640: ModemManager lists 1 modem (qcom-soc, qrtr0 qmi, rmnet_ipa0 net) from about 82 s of uptime; no DOG_HB to the 121 s read; state failed, sim-missing; RAM-booted test image, not an installed system

Updated
: 2026-12-23


### Row 167

Device id
: google-walleye

Step id
: sim-ready

Status
: open

Updated
: 2026-11-18


### Row 168

Device id
: google-walleye

Step id
: modem-registered

Status
: partial

Proof
: modem-operating-mode

Run
: modem-run-46-set-mode

Proven on
: modem image af5cbe0d (kernel int/walleye/ufs-off-modem-radio/v7.3/1)

Notes
: run modem-boot-20261223-085326: set to low-power, then online, the modem accepts both and reads online at 120 s (outcome a), stays up; not registered - no SIM in slot 1, so registration is not measured yet; RAM-booted test image

Updated
: 2026-12-23


### Row 169

Device id
: google-walleye

Step id
: sms-both-ways

Status
: open

Updated
: 2026-11-18


### Row 170

Device id
: google-walleye

Step id
: mobile-data

Status
: open

Updated
: 2026-11-18


### Row 171

Device id
: google-walleye

Step id
: mms-both-ways

Status
: open

Updated
: 2026-11-18


### Row 172

Device id
: google-walleye

Step id
: call-audio-path

Status
: open

Updated
: 2026-11-18


### Row 173

Device id
: google-walleye

Step id
: voice-call-both-ways

Status
: open

Updated
: 2026-11-18


### Row 174

Device id
: google-walleye

Step id
: emergency-numbers-known

Status
: open

Updated
: 2026-11-18


### Row 175

Device id
: google-walleye

Step id
: volte-call

Status
: open

Updated
: 2026-11-18


### Row 176

Device id
: google-walleye

Step id
: wifi-joins

Status
: open

Updated
: 2026-11-18


### Row 177

Device id
: google-walleye

Step id
: bt-controller-up

Status
: open

Updated
: 2026-11-18


### Row 178

Device id
: google-walleye

Step id
: bt-pairs-carries-audio

Status
: open

Updated
: 2026-11-18


### Row 179

Device id
: google-walleye

Step id
: nfc-reads-tag

Status
: open

Updated
: 2026-11-18


### Row 180

Device id
: google-walleye

Step id
: usb-host-works

Status
: open

Updated
: 2026-11-18


### Row 181

Device id
: google-walleye

Step id
: hotspot-shares-data

Status
: open

Updated
: 2026-11-18


### Row 182

Device id
: google-walleye

Step id
: sensor-hub-stable

Status
: open

Updated
: 2026-11-18


### Row 183

Device id
: google-walleye

Step id
: sensors-exposed

Status
: open

Updated
: 2026-11-18


### Row 184

Device id
: google-walleye

Step id
: proximity-reads

Status
: open

Updated
: 2026-11-18


### Row 185

Device id
: google-walleye

Step id
: gnss-fix

Status
: open

Updated
: 2026-11-18


### Row 186

Device id
: google-walleye

Step id
: fingerprint-unlocks

Status
: open

Updated
: 2026-11-18


### Row 187

Device id
: google-walleye

Step id
: camera-bus-bound

Status
: open

Updated
: 2026-11-18


### Row 188

Device id
: google-walleye

Step id
: image-sensor-identified

Status
: open

Updated
: 2026-11-18


### Row 189

Device id
: google-walleye

Step id
: raw-frame-captured

Status
: open

Updated
: 2026-11-18


### Row 190

Device id
: google-walleye

Step id
: camera-stream-viewable

Status
: open

Updated
: 2026-11-18


### Row 191

Device id
: google-walleye

Step id
: video-recorded

Status
: open

Updated
: 2026-11-18


### Row 192

Device id
: google-walleye

Step id
: focus-and-flash

Status
: open

Updated
: 2026-11-18


### Row 193

Device id
: google-walleye

Step id
: suspend-way-back

Status
: open

Updated
: 2026-11-18


### Row 194

Device id
: google-walleye

Step id
: s2idle-cycle-returns

Status
: open

Updated
: 2026-11-18


### Row 195

Device id
: google-walleye

Step id
: suspend-wakes-quiet

Status
: open

Updated
: 2026-11-18


### Row 196

Device id
: google-walleye

Step id
: radios-survive-suspend

Status
: open

Updated
: 2026-11-18


### Row 197

Device id
: google-walleye

Step id
: sensors-across-suspend

Status
: open

Updated
: 2026-11-18


### Row 198

Device id
: google-walleye

Step id
: resume-without-stall

Status
: open

Updated
: 2026-11-18


### Row 199

Device id
: google-walleye

Step id
: soc-floor-reached

Status
: open

Updated
: 2026-11-18


### Row 200

Device id
: google-walleye

Step id
: call-wakes-from-sleep

Status
: open

Updated
: 2026-11-18


### Row 201

Device id
: google-walleye

Step id
: all-day-battery

Status
: open

Updated
: 2026-11-18


### Row 202

Device id
: google-walleye

Step id
: shell-runs-with-hardware

Status
: open

Updated
: 2026-11-18


### Row 203

Device id
: google-walleye

Step id
: on-screen-keyboard

Status
: open

Updated
: 2026-11-18


### Row 204

Device id
: google-walleye

Step id
: lock-and-unlock

Status
: open

Updated
: 2026-11-18


### Row 205

Device id
: google-walleye

Step id
: notifications-arrive

Status
: open

Updated
: 2026-11-18


### Row 206

Device id
: google-walleye

Step id
: update-applies

Status
: open

Updated
: 2026-11-18


### Row 207

Device id
: google-walleye

Step id
: update-rolls-back

Status
: open

Updated
: 2026-11-18


### Row 208

Device id
: google-walleye

Step id
: kernel-upgrade-keeps-steps

Status
: open

Updated
: 2026-11-18


### Row 209

Device id
: google-walleye

Step id
: coprocessor-restart-recovers

Status
: open

Updated
: 2026-11-18


### Row 210

Device id
: google-walleye

Step id
: cycles-repeat-clean

Status
: open

Updated
: 2026-11-18


### Row 211

Device id
: google-walleye

Step id
: linux-runs

Status
: open

Updated
: 2026-11-18


### Row 212

Device id
: google-walleye

Step id
: daily-usable-phone

Status
: open

Updated
: 2026-11-18


### Row 213

Device id
: google-walleye

Step id
: complete-phone

Status
: open

Updated
: 2026-11-18


### Row 214

Device id
: google-walleye

Step id
: pon-reason-read

Status
: open

Updated
: 2026-11-18


### Row 215

Device id
: google-walleye

Step id
: reset-types-right

Status
: open

Updated
: 2026-11-18


### Row 216

Device id
: google-walleye

Step id
: power-off-stays-off

Status
: open

Updated
: 2026-11-18


### Row 217

Device id
: google-walleye

Step id
: charger-mode-entered

Status
: open

Updated
: 2026-11-18


### Row 218

Device id
: google-walleye

Step id
: reset-state-survives

Status
: open

Updated
: 2026-11-18


### Row 219

Device id
: google-walleye

Step id
: key-reset-recovers

Status
: open

Updated
: 2026-11-18


### Row 220

Device id
: google-walleye

Step id
: rtc-alarm-powers-on

Status
: open

Updated
: 2026-11-18


### Row 221

Device id
: google-walleye

Step id
: test-layer-boots

Status
: open

Notes
: not measured yet: lpoco-health test-layer-quiet has not run on a walleye boot; the rootfs-boots step is done (stage 1 Alpine, run 6) but its image is not shown to be the test layer

Updated
: 2026-11-26


### Row 222

Device id
: google-walleye

Step id
: shell-autosleep-tamed

Status
: open

Updated
: 2026-11-18


### Row 223

Device id
: google-walleye

Step id
: real-suspend-under-shell

Status
: open

Updated
: 2026-11-18


### Row 224

Device id
: google-walleye

Step id
: alarm-wakes-from-sleep

Status
: open

Updated
: 2026-11-18


### Row 225

Device id
: google-walleye

Step id
: auto-rotate-follows

Status
: open

Updated
: 2026-11-18


### Row 226

Device id
: google-walleye

Step id
: brightness-follows-light

Status
: open

Updated
: 2026-11-18


### Row 227

Device id
: google-walleye

Step id
: proximity-blanks-in-call

Status
: open

Updated
: 2026-11-18


### Row 228

Device id
: google-walleye

Step id
: days-without-reboot

Status
: open

Updated
: 2026-11-18


### Row 229

Device id
: google-walleye

Step id
: photo-taken

Status
: open

Updated
: 2026-11-18


### Row 230

Device id
: google-walleye

Step id
: standby-current

Status
: open

Updated
: 2026-11-18


### Row 231

Device id
: google-walleye

Step id
: display-any-order

Status
: partial

Proof
: display-boots-any-order

Run
: walleye-display-any-order-b-r2-b-rp2-clean

Proven on
: B-r2 c05ae4ec, B-rp2 29fce8b7

Notes
: two orders at 2 s clean (0/0/0, 13 of 13); autoload by modalias and three cold boots not yet

Updated
: 2026-11-23


### Row 232

Device id
: google-walleye

Step id
: storage-full-speed

Status
: partial

Proof
: ufs-matched-image-on-the-pixel-2

Run
: walleye-ufs-try-2-run-10-unpinned-ramp-passes-at-hs-gear3

Proven on
: ufs-match image sha256 461077869fb2

Notes
: Run 10: under an unpinned read the card chose HS_GEAR3, 2 lanes, HS_RATE_B, 200 MHz, reads to 2048 MiB fine. Idle stays HS_GEAR1 at 50 MHz. Reads only; writes not tried (stage 3).

Updated
: 2026-11-24
