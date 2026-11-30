# Package install scripts in a rootless foreign root: how the world does it, and a try on the lab host

The material of research `osfact-install-scripts-under-qemu` (item of the same id, decision
`2026-11-30-osfact-runs-package-scripts-under-qemu-user-in-a-user-namespace`): what osfact skips today, how other
root builders run or replace the packages' install scripts and what each costs, and a measured try of the chosen way
on the lab host (Linux 7.3.4, util-linux 2.42.4, the user's subordinate ids 100000-165535).

## What is

osfact builds an aarch64 root on an x86_64 host with `apk.static --usermode --no-scripts`, then copies by hand what
it knows the scripts would have made: `[[link_list]]` (busybox's applet links), `[[enable]]` (runlevel links: these are
the image's choice, not a script's), `[[file]]` (and a dnsmasq `user="root"` work-around because no dnsmasq user
exists). Every user and group a script adds is missing: walleye's switched root has no `messagebus`, so dbus and
ModemManager stay stopped (google-walleye-lab #1534); the earlier missing `/sbin/init` was the same class.

The scripts of walleye's package set (read from `lib/apk/db/scripts.tar.gz` of the try below):

| package | script | what it makes |
|---|---|---|
| alpine-baselayout 3.7.2-r1 | pre-install / post-install | group `shadow` (gid 42); `chown root:shadow etc/shadow` |
| busybox 1.37.0-r31 | post-install | `busybox --install -s` (every applet link, /sbin/init); user and group `klogd` |
| busybox | trigger | (re)links applets |
| dbus 1.16.2-r2 | pre-install | user and group `messagebus` |
| dbus | post-install | `dbus-uuidgen --ensure=/etc/machine-id` (a per-machine id) |
| dbus | trigger | `dbus-send ... ReloadConfig` (no bus at build: fails quietly, `|| :`) |
| dnsmasq 2.92_p2-r0 | pre-install | user and group `dnsmasq` |
| openrc 0.63.2-r0 | post-install | migrates old rcS.d links; nothing on a fresh root |
| openssh-server | (sshd user comes from alpine-baselayout's passwd) | - |

None of these is Alpine-only in kind: every distribution's packages add users, groups, owners, links and caches in
scripts; only the shell inside differs.

## How the world does it

| tool | runs the scripts? | foreign arch | rootless? | cost |
|---|---|---|---|---|
| apk (`--root`, alpine-make-rootfs, pmbootstrap) | yes, chrooted into the root | qemu-user via a host binfmt_misc entry | no: root (pmbootstrap via sudo) | root, a host-wide binfmt registration |
| mmdebstrap | yes (`unshare` mode: a user namespace with the user's subordinate ids; `root`, `fakechroot` modes) | qemu-user via a host binfmt_misc entry; `chrootless` mode runs scripts on the host with DPKG_ROOT, only for packages that support it | yes in unshare mode (uidmap, unprivileged userns) | binfmt registered by root once; DPKG_ROOT support partial |
| debos | yes, inside fakemachine (a qemu-system VM or UML) | the VM | yes | a whole VM, a kernel, slow |
| mkosi | yes, in its own user-namespace sandbox | qemu-user via a host binfmt_misc entry | yes | Python (practice 21); host binfmt |
| Yocto | rootfs-time `pkg_postinst` under qemu-user (qemuwrapper) with "postinst intercepts" for known actions (caches); users declared by `useradd.bbclass` and made with the host's useradd `--root`; what cannot run is deferred to first boot (`pkg_postinst_ontarget`, run-postinsts) | qemu-user, no binfmt (explicit wrapper) | yes (pseudo) | users declared per recipe; deferral leaves the image incomplete until boot |
| systemd-sysusers / RPM >= 4.19 | users from declared `sysusers.d` lines, no script (rpm makes them itself; m lines from 4.20) | none needed | yes | only users and groups; Fedora reverted hard user dependencies because many packages still use scripts |
| NixOS | no package scripts: users declared in modules, made by the activation (users-groups, userborn) at boot, static ids | n/a | yes | one OS's own model |

What the world learned: the builders that serve any package set (mmdebstrap, apk, debos, mkosi) run the real scripts
in the target's own userland; the declarative ones (sysusers, NixOS, Yocto's useradd) only reach users and need every
package to declare them - Fedora's revert shows that a package set does not, yet. The hard part of running them is
foreign execution without root: everyone but debos registers qemu-user in the host's binfmt_misc, which needs root.

The piece that removes that root: since Linux 6.7 (execve pull for v6.7-rc1, Christian Brauner's "binfmt_misc:
enable sandboxed mounts") binfmt_misc can be mounted inside a user namespace, one instance per namespace, so an
ordinary user registers qemu-user for its own namespace only, nothing on the host.

## The try (lab host, 2026-11-30, one-off glue in the scratchpad, not a tool)

1. Fetched `apk-tools-static-3.0.9-r0` and `alpine-keys-2.6-r0` (the pins osfact uses, sha256 equal) and
   `qemu-aarch64-11.0.3-r0` for x86_64 from v3.24/community (sha256
   `64715ab0ae3f9f1e82325c2fa0855113495aa61a71a5e309a1df5798ac01d1e4`): `file` says static-pie, one package, no
   dependencies.
2. `unshare --map-auto --map-root-user --mount`: inside, `mount -t binfmt_misc binfmt_misc /proc/sys/fs/binfmt_misc`
   succeeded and the aarch64 entry (magic and mask of qemu's scripts/qemu-binfmt-conf.sh) registered with flag F;
   uid map `0 1000 1`, `1 100000 65536`.
3. `apk.static --root TREE --arch aarch64 --initdb add alpine-base dbus openssh dnsmasq` (not --usermode, not
   --no-scripts) ran every pre/post-install and both triggers: `OK: 21.2 MiB in 46 packages`.
4. The root then had: `messagebus:x:101:102`, `dnsmasq:x:102:103`, `klogd`, group `shadow` 42 owning `/etc/shadow`
   (0:42 640), `/sbin/init -> /bin/busybox`, `/usr/libexec/dbus-daemon-launch-helper` 4750 0:102 - none of which the
   apk database records as an owner except the helper.
5. Built twice (the second with SOURCE_DATE_EPOCH set) and compared file by file (content, owner, mode, link):
   the only differences were `/etc/machine-id` (a random id from dbus's post-install) and `var/log/apk.log`
   (already a build record osfact removes). `/etc/shadow`'s last-change field is the day of the build (20787) in both:
   busybox's adduser does not read SOURCE_DATE_EPOCH, so two builds on different days differ there.

What makes a script-run root reproducible, then: remove the build's records (as today), empty the per-machine files
(`/etc/machine-id`: the distro's init makes it at first boot - dbus's init script runs `dbus-uuidgen --ensure`), set
the shadow files' last-change field to the build's fixed day, drop the `-` backup files (`etc/passwd-`,
`etc/shadow-`, `etc/group-`) the tools leave, and take the owners from the namespace itself (tar inside it) rather
than from the package database under fakeroot - the owners a script sets are in no database.

## Not known yet

- GitHub's Ubuntu 24.04 runners restrict unprivileged user namespaces by AppArmor; the CI job may need
  `sysctl kernel.apparmor_restrict_unprivileged_userns=0` (with sudo) - measured when the item builds.
- Debian (mmdebstrap) under the same namespace: mmdebstrap's unshare mode does its own namespace; whether osfact
  wraps it or calls it with a host-free binfmt is for osfact-root-deb.
- Scripts that need a running system (a bus, udev) fail quietly at build and do their work at first boot, as on any
  distro install; none of walleye's set needs one.
