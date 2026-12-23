# A Debian root of osfact starts in a virtual machine

Research row `debian-root-first-start-in-a-virtual-machine`. The list is surya-lab's `debian/first-start.md`. The root: 210 packages of
Debian's snapshot 20261218T000000Z, four of them from forky, packed by osfact with trial parts (`parts/`) that carry surya's own files; built
twice, equal, `rootfs.img` 52af5dd3. Made with `osfact rootfs now --device`: no boot image, nothing that writes to a phone.

## Read from the image before the start

| Must hold | Seen |
|---|---|
| no ssh host keys | none in the root's tar |
| login by key only | the key is in place, no account has a password |
| `qbootctl` off | masked (`osfact verify --root`) |
| versions as planned | 210 packages, as apt's offline plan; rmtfs and tqftpserv 1.3-1, iio-sensor-proxy 3.9-1, libssc2 0.4.4-2.1 |
| the firmware package | not in this root |

## The first start

| Asked | Seen |
|---|---|
| comes up by itself | yes: `degraded`, settled after 99 s of emulation; three failed units, all for want of the modem |
| host keys made now | **no, before the fix**: ssh failed. With it: three keys, made this start |
| key lets in, password does not | both tried: yes, and `Permission denied (publickey,password)` |
| our units | `surya-call-uplink` active; `surya-audio-heal` ended well, "no adsp remoteproc"; the sensor unit is not in this root |
| `q6voiced` with `hw:0,6` | started so |
| the cable | `usb0` 172.16.44.1/24; the lab machine's address after 22.5 s, ssh after 26.7 s; NetworkManager lists `usb0` as unmanaged; the wait-online unit is masked |
| way-back settings | `kernel.panic` 5, `kernel.panic_on_rcu_stall` 1 |
| health report | written (the package was put in by hand after the start); **but what needs the phone says `fail`**, 19 times |
| nothing writes the boot partition | no `mobile.model=` on the command line; our hook in place, mode 644 |

## The second start, same disk, and a second copy

| Asked | Seen |
|---|---|
| same keys and machine id | yes; the key service did not run again |
| same units | yes; no new failure |
| a second health report | yes, by its timer |
| the lab machine gets its address | **not when its MAC address changed**: `no address available`; with the lease file in `/run`, yes, two starts with two addresses |
| the sensor file put by hand | not tried: the sensor package is not in this root |
| two copies differ | keys and machine ids differ; started one after the other, not side by side |

## The scripts

`run.sh DISK NAME COMMANDS` starts a disk in a private network whose other end plays the lab machine, needs no root, and powers it off; the
commands are `one.sh` (first start), `twice.sh` (second), `copy.sh`. Their paths are those of the day's build folder, which is gone.
`initrd-init.sh` is the init of a small initramfs: busybox and the four virtio modules Debian's kernel keeps apart. `list-6.txt` names
every file fetched for this, with size and sha256. `first-start.txt` and `second-start.txt` are what the machine answered.
