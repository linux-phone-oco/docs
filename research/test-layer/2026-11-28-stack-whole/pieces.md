# Our test stack against the standard one, piece by piece (research test-image-stack-whole-our-harness-vs-standard)

Read from main 2026-11-28 (google-walleye-lab 4dd9ebcf, lab-tools 863a536, docs fdfcdd9). Nothing run on a phone.

| piece | ours today | the well-known one | verdict |
|---|---|---|---|
| boot from RAM | fastboot boot of a packed boot.img, nothing flashed | pmbootstrap flasher boot; LAVA boot method fastboot | keep |
| the ramdisk's init | a bespoke busybox init per image (banner, ACM command loop, ECM + udhcpd + telnetd, a watchdog petter that reboots at 180 s, or init-display's 600 s hold, or ramroot's hold file) that stays PID 1 for the whole run | Nura/pmOS initramfs: mount the root and switch_root; a debug-shell hook (ACM + network gadget, telnet on 172.16.42.1) only when asked | keep for bring-up of a part; replace for the test image by a mount-and-switch_root ramdisk |
| the lab's shell | telnet on 172.16.43.1 to the ramdisk's busybox; osfact's own marker-framed shell | sshd in the booted root over the USB network the initramfs's gadget leaves up (configfs survives switch_root), as Nura's root does | replace in the test image: ssh into the root |
| the deadman | each init's own self-reboot window, not declared by the image; each procedure must know it (modem_boot INIT_WINDOW_S, touch SELF_REBOOT_S; display_smmu did not) | the lab holds every timeout (LAVA per action) and the image runs a real watchdog daemon; a fastboot-booted image's reboot returns to the flashed OS | replace: the window a declared fact of the image now; host-side bounds and the kernel watchdog under the real init later |
| the root | pushed compressed into a tmpfs and entered by chroot (decision 2026-11-28-osfact-enter-by-chroot); the ramdisk binds proc/sys/dev/dev-pts/run (2026-11-28-enter-binds-are-a-named-list) | the root is booted: its own init (OpenRC on Alpine) mounts what it needs | amend: switch_root into the same pushed root, now that the root brings its own shell |
| udev, dbus, ModemManager | mm-up starts udevd in the chroot and replays uevents by hand (walleye decisions 2026-11-27-walleye-mm-up-starts-udevd-for-the-candidate-tags, -replays-by-uevent-writes) | OpenRC's udev, udev-trigger, dbus, modemmanager services; rmtfs, pd-mapper, tqftpserv as services | replace by the root's services (Alpine packages) |
| NFC userspace | walleye-nfc-up, our genetlink opener and poller | neard (Alpine community 0.20) and its nfctool | replace once neard is measured on the phone; keep walleye-nfc-up as the bring-up probe until then |
| procedures and judging | lpoco-attended procedures, Rust steps | LAVA jobs (Python dispatcher), Buildroot/Yocto ptest images | keep our runner (no Python of ours, practice 21); keep attended export to LAVA test definitions as the bridge |
| image composition | osfact pack: kernel, dtb, ramdisk, root, all by sha256 | pmbootstrap install; Buildroot/Yocto image recipes | keep; change the image's contract: the root boots |
| way back | declared commands back to Android | the same in pmOS/LAVA (reboot, power control) | keep |

Upstream: Nura's AI ban (research nura-relation-how-it-stands) closes agent-made give-back there; what we lift goes to Alpine aports, neard, ModemManager upstream, and lab-tools' own crates.
