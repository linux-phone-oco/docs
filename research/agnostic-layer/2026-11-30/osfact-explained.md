# osfact, explained: what it is, how the world does the same job, and whether it is what we aimed for

Written for the author, 2026-11-30, by the research lead of item `osfact-design-review-for-the-author`
(research row `osfact-design-review`, decision `2026-11-30-osfact-parts-are-declared-units-profile-is-the-distro`).
No background assumed: every word that matters is explained where it first appears. Read from lab-tools main
c77a6b7 (osfact 0.7.2) and google-walleye-lab main, 2026-11-30.

**The short answer.** The engine is right and lean - about 4,300 lines of Rust that do what every serious image
builder in the world does, without Python and without belonging to one distribution. But the *description* is not
yet what we aimed for. The aim was one neutral description of a device from which anyone can build their own
distribution. Today a device's working parts are not described anywhere as units: each part is spread over five
places, and the biggest piece of it sits inside a file that is supposed to describe only the distribution. That is
the road to "one more distribution's one-off scripts", just written in TOML instead of Python. It is fixable with
one new kind of file - the **part** - and by shrinking the distro profile back to the distro. Section 6 shows how.

---

## 1. The job, in plain words

A phone running Linux needs two things on it:

- a **boot image** - the small file the phone's bootloader loads first: the Linux kernel, a tiny starter file
  system (the *ramdisk*), and the *device tree* (a file that tells the kernel what hardware the board has);
- a **root file system** - the actual operating system: programs, libraries, settings, services.

Building these is called *making an image*. Every Linux distribution (Alpine, Debian, postmarketOS, OpenWrt...)
has its own way to make one. The trouble the author named: each distribution's way only serves that distribution.
Work done to make a Pixel 2 run under postmarketOS helps postmarketOS; Debian must do it again.

The aim of osfact (decision `2026-11-27-osfact-own-rust-in-lab-tools`): **describe the device once, neutrally,
and let anyone build any distribution for it from that description.**

## 2. What osfact is today

One command:

    osfact pack now --device device.toml --distro alpine.toml --parts DIR --out OUT

```mermaid
flowchart LR
    D["device.toml<br/>(the device: arch, boot image format, how to install)"]
    P["distro profile<br/>alpine.toml<br/>(the distribution)"]
    K["parts folder<br/>kernel, ramdisk, dtb"]
    subgraph osfact
      R["1. root tree<br/>the distro's own installer<br/>(apk) run without root"]
      G["2. glue<br/>links the skipped<br/>install scripts would make"]
      F["3. file system<br/>ext4, built twice, compared"]
      B["4. boot image<br/>android-bootimg adapter<br/>(+ AVB footer)"]
      I["5. install plan<br/>install.toml"]
    end
    D --> B & I
    P --> R --> G --> F
    K --> B
    F --> O1["rootfs.img / root.tar.gz"]
    B --> O2["boot.img"]
    I --> O3["install.toml + one command<br/>osfact install now"]
```

What each piece means:

| piece | what it is | where it lives |
|---|---|---|
| **device declaration** | the tables of the device's `device.toml` that osfact reads: `[device]` (name, processor kind), `[boot]` (the boot image's numbers: addresses, page size, command line), `[install]` (how an image gets onto the phone and how to get back to Android if it fails) | google-walleye-lab `device.toml`, mixed with the lab's own tables |
| **distro profile** | data, not code: which package format (apk), which mirror, which release, which init (OpenRC), which packages, plus links and files | lab-tools fixture `alpine.toml`, and walleye's own copy `rootfs/osfact-alpine.toml` |
| **parts folder** | a folder holding `kernel`, `ramdisk`, the `.dtb` - built elsewhere by lab scripts | outside git, on the lab host |
| **format adapter** | the only code that knows a package format. One exists: `apk`. Debian's (`deb`, by mmdebstrap) is planned, not built | `osfact/src/apk.rs` |
| **boot adapter** | the only code that knows a boot image format. One exists: `android-bootimg` | `osfact/src/android_bootimg.rs`, `avb.rs` |
| **install plan** | `install.toml`: boot from RAM over fastboot, push the root compressed with its checksum checked on the phone, enter it (switch_root into OpenRC), check it over ssh, and a confirmed way back to Android. Nothing written to the phone | `osfact/src/install.rs` |
| **schemas and `osfact check`** | each file's JSON Schema is generated from the Rust types, so an editor completes keys and flags mistakes while you type; `osfact check` checks what the files refer to | `osfact/schema/` |

What is genuinely good, and rare:

- **No distribution is named in the code** - only a format. A test (`no_names_in_source.rs`) keeps it so.
- **Reproducible**: the file system and the gzip are made twice and compared; times and UUIDs are fixed.
- **Rootless**: nothing needs `sudo`; the distro's own installer runs as an ordinary user.
- **Independent**: osfact depends on no lab crate (`tests/boundary.rs`), so it can leave for its own repository.
- **Safe install**: every value that reaches the phone's shell is quoted; the way back to Android is confirmed,
  not hoped for.

## 3. How the world does this job

Seven tools, each in one paragraph, then a table.

**NixOS modules.** A NixOS system is described by *modules*: small files, each setting options like
`services.modemmanager.enable = true`, `boot.kernelModules = [ ... ]`, `hardware.firmware = [ ... ]`. The key idea
is **merging**: many modules can each add to the same list, and NixOS merges them, refusing two that set one value
differently. The community `nixos-hardware` repository holds a module per device. Strength: a part of a device *is*
one module, listed once. Weakness: everything is NixOS and its own language; nothing serves Debian or Alpine.

**Yocto / OpenEmbedded.** Used by most embedded companies. It separates three things strictly:
the **machine** (`conf/machine/*.conf`: the board, its kernel, its boot format, its *machine features*),
the **distro** (`conf/distro/*.conf`: init system, policies, *distro features*), and the **image** (a recipe that
lists *packagegroups* - named bundles of packages). Kernel work is bundled as **kernel features** (`.scc` files),
each one patches + a config fragment + a description, switched on by `KERNEL_FEATURES`. Vendors ship their boards
as **layers** (meta-qcom for Qualcomm). Strength: the machine/distro/image split is exactly right, and the kernel
feature is a unit. Weakness: it builds everything from source - it is its own distribution - and it is heavy.

**postmarketOS device packages.** Each phone is a set of Alpine packages: `device-google-walleye` (a `deviceinfo`
file of boot numbers, plus dependencies), `linux-google-walleye` (the kernel), `firmware-google-walleye`, and shared
ones like `soc-qcom-msm8998` and `msm-modem` (rmtfs, tqftpserv, pd-mapper with their services).
`pmbootstrap install` makes the image and `pmbootstrap flasher` installs it. Strength: a part shared by many phones
(the Qualcomm modem userland) is one package, listed once. Weakness: every piece of knowledge is an Alpine package;
Debian cannot use it without repackaging (Mobian does exactly that, by hand).

**mkosi** (systemd's image builder). Configuration is layered: `mkosi.conf` plus drop-in files that each add
packages, files (`ExtraTrees=`) or scripts, chosen by `[Match]` rules (this distro, this architecture). It drives
dnf, apt, pacman, zypper. Strength: many distributions, layered config. Weakness: Python, systemd-centred, no plain
Alpine, no Android boot image - the device side is left to you.

**debos** (used by Mobian and Droidian). A YAML recipe is a list of actions: debootstrap, install packages, run a
script, write a partition table. Strength: simple, declarative. Weakness: recipes per distribution with devices
inside them - the "one-off scripts" pattern; it runs inside a small virtual machine.

**mmdebstrap** (Debian's own root builder). Makes a Debian root without root rights (`--mode=unshare`), even for
another processor kind (it runs the packages' install scripts under qemu-user emulation), with *hooks* for glue.
It is not an image builder; it is what osfact's deb adapter will call - the same role apk plays today.

**OpenWrt Image Builder.** Takes ready-built packages and a *device profile* (`DEVICE_PACKAGES`, the image format
recipe) and makes a flashable image per device, without compiling. Strength: closest to osfact's shape - compose,
never build. Weakness: OpenWrt only.

```mermaid
flowchart TB
    subgraph world["What every tool separates (or should)"]
      M["the device<br/>(machine)"]
      Ds["the distribution<br/>(distro)"]
      Pt["the parts<br/>(features, packagegroups,<br/>modules, device packages)"]
      Im["the image<br/>(a list of parts)"]
    end
    M --> Im
    Ds --> Im
    Pt --> Im
```

| | device described as | a part is | distro described as | image is | serves which distros | language |
|---|---|---|---|---|---|---|
| **NixOS** | a hardware module | a module (merged) | NixOS itself | the list of modules | NixOS | Nix |
| **Yocto** | machine conf + BSP layer | kernel feature + packagegroup | distro conf | image recipe | its own | BitBake (Python) |
| **postmarketOS** | `device-*` package + deviceinfo | a package (`msm-modem`) | Alpine/pmOS | `pmbootstrap install` + UI choice | Alpine | Python |
| **mkosi** | not at all | a drop-in conf | `Distribution=` | the layered conf | 10+ (no plain Alpine) | Python |
| **debos** | inside the recipe | a recipe step | inside the recipe | the recipe | Debian, Arch | Go + YAML |
| **OpenWrt IB** | device profile (`DEVICE_PACKAGES`) | a package | OpenWrt | profile + package list | OpenWrt | make |
| **osfact today** | `device.toml` tables | **nothing** (spread over 5 places) | profile - **mixed with device and lab** | the profile | Alpine (Debian planned) | Rust + TOML |

## 4. Point by point: simpler, reinvents, weaker

**Where osfact is simpler than the world**

1. *One binary, no Python, no virtual machine, no root.* mkosi, KIWI, pmbootstrap and Yocto need Python; debos a
   VM; most need root or user namespaces. osfact runs the distro's own static installer as a user.
2. *Compose, never compile.* Like OpenWrt's Image Builder and unlike Yocto/Buildroot, it builds nothing from source.
3. *The install is part of the output.* Only pmbootstrap comes close (`flasher`); none plans a RAM-only install with
   a confirmed way back. This is ours and good.
4. *Typed data with schemas generated from the code.* None of the others give editor completion and checked
   references for their config.

**Where osfact reinvents what exists**

1. *The "glue" stage* (`[[link_list]]`, `[[enable]]`): because the phone is ARM and the lab host is x86, the
   packages' install scripts cannot run, so osfact re-does by hand what each script would have done (busybox
   links, service links). Every new package needs its script read and copied into the profile. The world solves
   this with **qemu-user**: mmdebstrap, debos and pmbootstrap run the real scripts under emulation. This list will
   grow without end; it is the one place osfact copies work instead of reusing it.
2. *Listing `-openrc` packages by hand.* Alpine already installs a package's OpenRC script automatically when OpenRC
   is present (abuild's `install_if="openrc ..."`). The profile names `dbus-openrc`, `rmtfs-openrc` and others the
   distro would pull in itself.
3. *Ramdisks per part combination.* walleye has hand-made ramdisks `initramfs-osfact-display`, `-nfc`,
   `-display-nfc` with shell scripts that load the display's 13 modules. Every distro generates its ramdisk from a
   module list (mkinitfs, initramfs-tools, dracut); our own decision `2026-11-19-device-layer-declared-once` already
   says so. Two parts give three ramdisks; five parts would give thirty-one.

**Where osfact is weaker**

1. **There is no part.** This is the main finding. Take walleye's modem as one example of "one proven part". Its
   pieces live today in:

   ```mermaid
   flowchart LR
     modem(("the modem<br/>part"))
     modem --- k["kernel topic<br/>linux repo + kernel/topics.toml"]
     modem --- r["ramdisk / modules<br/>lab build/initramfs-* scripts"]
     modem --- p["packages + services<br/>rmtfs, qrtr, tqftpserv,<br/>modemmanager<br/>→ inside the distro profile"]
     modem --- f["firmware<br/>device.toml [layer.firmware]<br/>(not read by osfact)"]
     modem --- h["health check<br/>lab tests/health,<br/>device.toml [health.remoteprocs]"]
   ```

   Nothing ties these together. Nobody can say "give me walleye with the modem" - only "give me this profile".
   Every tool in the table has the unit we lack: NixOS a module, Yocto a feature + packagegroup, pmOS a package,
   OpenWrt `DEVICE_PACKAGES`.
2. **The distro profile is not only the distro.** walleye's `rootfs/osfact-alpine.toml` calls itself "walleye's
   own osfact distro profile". It holds three different things:
   - the distribution (mirror, release, keys, format, init) - *right*;
   - the device's parts (rmtfs, qrtr, tqftpserv, modemmanager - Qualcomm modem userland) - *the device's*;
   - the lab's test access (usb0 at 172.16.43.1, dnsmasq leasing the lab host, sshd) - *the lab's*.

   So a second phone needs its own copy of "Alpine", with a different address; Debian needs another per phone.
   That is N phones x M distros files - exactly the drift decision `2026-11-19-device-layer-declared-once` rejected.
3. **Services are written as OpenRC paths.** `[[enable]] path = "etc/runlevels/default/rmtfs"` is OpenRC's own
   layout. The same part cannot go to Debian (systemd) without being rewritten. NixOS, Yocto and mkosi say
   "enable rmtfs" and let the init system's adapter make the links.
4. **Package names are Alpine's.** `modemmanager-openrc`, `eudev` - Debian calls them otherwise. The device layer
   decision already has a *token map* (a neutral name mapped to each format's name) in lpoco-layer; osfact does
   not use it.
5. **The device layer is not read.** `[layer]` (kernel, firmware, early modules) is lpoco's, not osfact's; the
   kernel reaches osfact as a loose file in a folder, not as a package. So an installed system cannot be upgraded
   by its package manager, and the decided "parts as packages from a local repository in one transaction" is not
   built.
6. **"Any distro" is not shown yet.** One format adapter (apk); the Debian test
   (`walleye_two_distros.rs`) is still marked ignored and failing.
7. **The neutral description is inside the lab's file.** walleye's `device.toml` holds osfact's tables next to
   the lab's (images, kernel builds, procedures). osfact ignores the rest, which is fine for us, but "the neutral
   description" is not yet a file someone outside could take and use.

## 5. The verdict

| question | answer |
|---|---|
| Is the engine elegant? | **Yes.** Small, rootless, reproducible, typed, no distro in its code, the same cut the best builders make (format adapters for the root, device adapters for boot and install, data for the rest). |
| Does it beat a pile of Python one-offs? | **At the engine, yes.** At the data, **not yet**: the per-device profile and the per-combination ramdisks are one-offs in TOML and shell. |
| Is it "one neutral description of a device from which anyone builds their own distribution"? | **Not yet.** The device's working parts are not described as units, they are not neutral (OpenRC paths, Alpine names), and only Alpine is built. |
| Is it the wrong design? | **No.** Nothing has to be thrown away. Three things are missing: the part, a profile that is only the distro, and an init/name translation. |

## 6. What to change: one proven part = one declared unit

The idea, as Yocto and NixOS show it, in our words: **a part is one file that lists everything one proven piece
of hardware needs, once. An image is a device, a distro and a list of parts.**

```mermaid
flowchart LR
    subgraph device["google-walleye (device)"]
      DT["device.toml<br/>arch, boot format, install"]
      P1["part: board"]
      P2["part: display"]
      P3["part: nfc"]
      P4["part: modem"]
    end
    subgraph soc["msm8998 / qcom (shared)"]
      PQ["part: qcom-modem-userland<br/>rmtfs, qrtr, tqftpserv, pd-mapper"]
    end
    subgraph lab["the lab (ours only)"]
      PL["part: lab-usb-access<br/>usb0 address, dnsmasq, sshd"]
    end
    subgraph distros["distros (data only)"]
      A["alpine.toml<br/>apk, openrc, mirror, keys,<br/>name map"]
      DB["debian.toml<br/>deb, systemd, mirror, keys,<br/>name map"]
    end
    IMG["image.toml<br/>device = google-walleye<br/>distro = alpine<br/>parts = board, display, nfc, modem, lab-usb-access"]
    DT & P1 & P2 & P3 & P4 & PL & A --> IMG
    P4 -. needs .-> PQ
    IMG --> OF["osfact pack"]
    OF --> OUT["boot.img + root + install.toml<br/>+ the list of health checks to run"]
```

A part file, for example walleye's modem (the shape, not final key names):

```toml
#:schema .../osfact/schema/part.schema.json
[part]
name = "google-walleye-modem"
for = "the Pixel 2's modem: mobile data and SMS"
needs = ["qcom-modem-userland"]          # another part, shared by every Qualcomm phone

[kernel]
topics = ["topic/walleye-modem"]        # in the proven list (decision 2026-11-29-walleye-kernel-work-in-topics-one-proven-list)
modules_early = []                       # what the ramdisk must load; the ramdisk is generated from all parts' lists

[firmware]
from_partitions = ["modem", "mba"]       # the phone's own, never packaged

[packages]
want = ["modemmanager"]                  # neutral names; each distro profile maps them to its own

[services]
enable = ["modemmanager"]                # by name; the init adapter (openrc, systemd) makes the links

[health]
checks = ["modem-registers"]             # lab-tools health/suite ids, run after the install

[proven]
test_run = "..."                         # the run that proved it; a part with none is a try, not proven
```

And the image:

```toml
[image]
device = "google-walleye"
distro = "alpine"
parts = ["google-walleye-board", "google-walleye-display", "google-walleye-nfc",
         "google-walleye-modem", "lab-usb-access"]
```

The rules osfact keeps for parts (the merging NixOS taught):

- lists add up (packages, services, modules, topics); a single value set two ways by two parts is refused, naming
  both parts (the dropped item `osfact-cmdline-by-part` had this right for the command line);
- a part names what it needs; osfact pulls it in once;
- the kernel of an image is the proven list built from the topics its parts name - one kernel, as decided;
- the ramdisk is generated from the parts' early modules, never hand-made per combination;
- after the install, the health checks of every listed part run, so "proven" stays true image after image.

What the distro profile keeps - only the distro: format, release, mirror, keys, init, the base package set, and the
map from neutral names to its own (`modemmanager` → Alpine `modemmanager`, Debian `modemmanager`; `eudev` →
Debian `udev`). One `alpine.toml` serves every phone; walleye's copy goes away.

What the lab keeps - its own part, `lab-usb-access` (usb0, dnsmasq, sshd, the key), listed only in test images.

Later, when a distribution wants us natively: a part becomes a package per format (lpoco-layer's nfpm packing
already exists), so an installed phone upgrades through its package manager - the pmOS way, but generated from
the one neutral file instead of written by hand per distribution.

## 7. The changes, in order

Each is a backlog row in lab-tools (see the decision `2026-11-30-osfact-parts-are-declared-units-profile-is-the-distro`):

1. **`osfact-part-unit`** - the part file, its schema, `osfact check` for it, and `osfact pack --image image.toml`
   merging parts with the refusal rules above. Proof: walleye's image packs from five parts and one shared Alpine
   profile, byte-equal to today's root.
2. **`osfact-profile-is-only-the-distro`** - walleye's profile split into its parts and the lab part; one
   `alpine.toml` in lab-tools. Proof: no device or lab value in any profile (a test refuses one).
3. **`osfact-services-and-names-neutral`** - services by name through an init adapter (openrc, systemd) and package
   names through the profile's map. Proof: the same modem part enables its services in an Alpine and a Debian root.
4. **`osfact-install-scripts-under-qemu`** - try running the packages' own install scripts under qemu-user in the
   build's namespace, as mmdebstrap and pmbootstrap do; keep the hand-written glue only where the try fails.
   Proof: the root with scripts run equals or betters the hand-glued one, compared file by file.
5. **`osfact-ramdisk-from-parts`** - the ramdisk generated from the parts' early modules. Proof: walleye's display
   and NFC images come from one generated ramdisk, the three hand-made ones retired.
6. Already queued and now more important: **`osfact-root-deb`** and **`osfact-walleye-two-distros`** - the proof
   that the description is neutral is a Debian image of the same parts.

## Sources

NixOS manual, "Writing NixOS Modules" (option merging): https://nixos.org/manual/nixos/stable/#sec-writing-modules ·
nixos-hardware: https://github.com/NixOS/nixos-hardware ·
Yocto reference, machine and distro features: https://docs.yoctoproject.org/ref-manual/features.html ·
Yocto kernel metadata (`.scc` features: patches + config fragments): https://docs.yoctoproject.org/kernel-dev/advanced.html ·
postmarketOS device package and deviceinfo: https://wiki.postmarketos.org/wiki/Deviceinfo_reference ·
pmaports `modem/` (msm-modem, rmtfs, tqftpserv, pd-mapper): https://gitlab.postmarketos.org/postmarketOS/pmaports/-/tree/master/modem ·
APKBUILD(5), `default_openrc` and `install_if`: https://github.com/alpinelinux/abuild/blob/master/APKBUILD.5.scd ·
mkosi: https://github.com/systemd/mkosi/blob/main/mkosi/resources/man/mkosi.1.md ·
debos: https://github.com/go-debos/debos ·
mmdebstrap (unshare mode, foreign architectures via qemu, hooks): https://manpages.debian.org/unstable/mmdebstrap/mmdebstrap.1.en.html ·
OpenWrt Image Builder: https://openwrt.org/docs/guide-user/additional-software/imagebuilder ·
our own: decisions `2026-11-27-osfact-own-rust-in-lab-tools`, `2026-11-19-device-layer-declared-once`,
`2026-11-29-walleye-kernel-work-in-topics-one-proven-list`; research `osfact-image-builders-landscape`,
`osfact-what-we-have`; lab-tools `osfact/` at c77a6b7; google-walleye-lab `device.toml`, `rootfs/osfact-alpine.toml`,
`build/initramfs-osfact-*`.
