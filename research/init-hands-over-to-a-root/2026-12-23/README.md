The shared init hands the phone over to a full root (lab-tools `[boot] hand_over`): what was taken from walleye's own
solution and what was not, what was proven in virtual machines (surya's kernel, small ramdisk, packed root and install
plan, driven by the released image-install), and how to run that again. Item `init-hands-over-to-a-root`.

## From walleye, and what differs

walleye's is `walleye-switch-root`, `walleye-handover` and a loop in its hand-written init (google-walleye-lab
`build/initramfs-osfact-display/`), run on a phone.

| | walleye | the shared init |
|---|---|---|
| taken | `switch_root` in the shell only asks; PID 1 polls each second and switches | the same |
| taken | udhcpd and telnetd ended, /proc, /sys and /dev moved, busybox's `switch_root` | the same |
| taken | a refusal is status 2 with words, for image-install's line | the same |
| differs | the asking script checks the root | PID 1 checks and answers it: one place, and the shell hears the answer PID 1 acts on |
| differs | checks: a mount point, an executable COMMAND, one link deep | also: ELF machine, script interpreter, loader and libraries (run inside the root), `noexec`, not under /proc /sys /dev |
| differs | a failed switch ends in `stay()`, a loop for good | a refusal leaves PID 1 in its loop, services untouched; it can be asked again |
| differs | shells are ended by pids written to `/tmp/handover.kill` | by standard input: a session's terminal. What reads something else stays (surya's `/dev/kmsg` sender) |
| not taken | walleye's own `/bin/switch_root` link to a script in the ramdisk spec | the init writes its two scripts out at start: no new file in a device's spec |

## Why the check is so wide

busybox's `switch_root` empties the ramdisk and only then moves the root and execs its init. A root it cannot start is
a kernel panic, not a way back. The review of the first version found roots that passed its check and would have
panicked the phone: a folder or a link inside a mount (not a mount point), a CRLF script, a binary needing a newer
libc (glibc's `--list` ends 0 on it), a `noexec` mount. Each is now a refusal and a case in the tests.

## Proofs kept in lab-tools

`bringup/tests/handover.rs` (the init's text, the ask, the root check on the host; runs in CI) and
`bringup/tests/handover_qemu.rs` (the init booted in QEMU on the host's kernel; skipped in CI, which has no busybox):
ten roots refused with PID 1 alive, then the hand-over; the lease renewed from the root's own /run and let go; the hard
limit counted from boot; a petter killed after the hand-over still resets; a `setsid nc -l -p 9002 < /dev/kmsg &`
still sends new kernel lines afterwards.

## surya's root, in a virtual machine

    prepare.sh OUT KERNEL SMALL_RAMDISK PACKED_ROOT LPOCO_BRINGUP PETTER IMAGE_INSTALL
    OUT/vm.sh held held        # renew past the window, then take the machine back
    OUT/vm.sh let-go let-go    # end in the root, renew nothing

Inputs used: kernel `running-fd78d17954a8-1/Image.gz` (7.1.0-sm7150-calls+), `ramdisk-surya-small.gz`
(sha256 75ebf631...), packed root `c6120bb17c78` (root.tar.gz sha256 9043e789...), lpoco-lease-petter as released
(sha256 9f8bacebc...), image-install 0.1.0 as released. QEMU 11.1.2, `-M virt`, emulated CPU (`QEMU=` names another).

What is not the phone's, all of it beside this file:
- `device.toml`: surya's boot tables with `hand_over = true` and `--root /mm` on the petter's line;
- `petter-wrapper`: names the e1000 card usb0 and stands a PCI serial port in for the watchdog, under surya's driver
  name, so each pet is a byte the host counts; then starts the released petter;
- `fastboot`, `back-on`: a stand-in that starts QEMU (serial `vm`, in a private network namespace);
- the plan: files from OUT, the connection's wait 240 s (no USB controller: the init waits 60 s for one), and for
  `held` a check that stays until 300 s of uptime.

### What each run showed (2026-12-23, final init)

| run | hand-over | lease | petter | end |
|---|---|---|---|---|
| `held/` | at 109 s, check passed (systemd `running`) | renewed from the root over ssh (245 up to 365), held at 283 s, past the 180 s window | pid 83 from second 2, /dev/watchdog0 open; longest wait between pets 3 s | the plan's way back (`reboot`) at the end of the run, 309 s |
| `let-go/` | at 107 s, check passed (systemd `running`) | not renewed after the run ended: "the lease lapsed at 186 s with no renewal" | pid 83 from second 3, /dev/watchdog0 open; longest wait between pets 3 s | reset at 189 s by the petter |

In both, one lease write fell in the hand-over, when neither the image's shell (ended) nor the root's sshd (not up
yet) answered: image-install's lease writer says so, and the deadline written before it reached across. The petter's
deadline must do that: with a 90 s reach and a 30 s period, a root whose sshd takes longer than about a minute after
the hand-over would not be renewed in time.

### The let-go run that broke: the test's timing, not the hand-over

`contended-let-go/`: image-install failed at `gzip -dc /tmp/root.tar.gz | tar -x -C /mm`, "did not end within 60 s",
and reset the machine at 138 s. The console has no `switch_root` line, and PID 1 logs every ask, taken or refused: the
hand-over had not begun. `/mm` was mounted and entered by the petter at 73.8 s, so the unpack had run over 60 s. The
same stretch, mount to ask, took about 30 s in runs beside no other machine (72 to 102 s, 76 to 107 s) and 59 s on a
loaded host (81 to 140 s). The limit is image-install's own, per shell line; the machine that missed it was an
emulated CPU sharing the host with a second machine and a build. On the phone the unpack is native; how long it takes
there is not measured.

## For the tool that may grow from this (`vm-starts-a-packed-root`)

Not built here. What it would own, from what was done by hand or by these two scripts:
- inputs: kernel, ramdisk, packed root with its plan, and the device file - all named by surya's own files today;
- the machine: the NIC under the phone's name, the watchdog stand-in, the stand-in `fastboot` and `back_on`;
- the read-back: pets per second, what the root says over ssh, the petter's lines - today text, which a tool would give
  as a declared answer;
- where to grow: `bringup/tests/common/` already boots a ramdisk the generated init is in and reads the console.

A kernel without virtio transport serves: e1000 and a PCI 16550 are built into surya's. What it cannot show: the USB
gadget (there is no controller, so `usb0` is a PCI card), the real watchdog, and the speed of the phone.

## Not proven

- Nothing ran on a phone: the hand-over with a gadget bound and `usb0` on the cable, `ffs-acm` across it, and the real
  `qcom_wdt` are not measured.
- The init cannot ask the petter whether it has entered ROOT. The 3 s before the switch cover its default beat of 2 s;
  a longer `--beat`, or a `--root` that is not the ROOT handed over to, leaves it behind and the boot ends by the lease.
- A root whose init starts and then fails is not seen by the check: that is the lease's work.
- The root check parses ELF headers in busybox sh (marked phone-side). A small phone-side Rust helper would be its
  canonical home; the image carries none for this, and adding one changes every device's ramdisk spec.
