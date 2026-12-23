# osfact as tools that work together

The design asked for on 2026-12-22 (turns 2026-12-22-234715 and 2026-12-22-235417). Read at lab-tools `add64961`,
osfact 0.46.0. Nothing here ran on a phone.

## The point

osfact makes the files of an image. Putting them on a device, starting it and bringing it back is
one other job. Today both are one crate, and the maker cannot be compiled, read or changed without the other.

After this design each job is a tool of its own. A tool reads declared files and writes declared files. It does not
know who calls it or which package ships it.

## As it is

```
 device.toml ----------+
 distribution.toml ----+--> osfact 0.46.0 (one crate, 36 public modules)
 parts/ ---------------+        |
                                +-- makes:  root tree, ext4, boot image, ramdisk list
                                +-- plans:  install.toml, install-steps.toml, ...-left-to-itself.toml
                                +-- writes: a slot's partitions, by adb and fastboot
                                +-- starts: from RAM or a slot, keeps the lease, enters the root, goes back
                                +-- packs:  the device layer's packages (used only by lpoco-layer)

 lpoco-manifest, lpoco-layer, lpoco-bringup, lpoco-lab  --depend on-->  osfact, whole
```

What every crate of lab-tools is, needs and is shipped by is the steward's picture, which this page rests on:
[lab-tools as it is](../../tools-and-bundles-picture/2026-12-23/lab-tools-as-it-is.md). It shows one more cost of the one
crate: lpoco-manifest takes types from osfact, so lpoco-host and lpoco-attended build osfact too, and neither names it.

Counted in the source, 13,863 lines:

| Concern | Modules | Lines |
|---|---|---|
| Starting and writing a device | install, slot, slot_start, lease, device, log | 4,375 |
| Making the files | the rest | about 9,500 |

Where the maker reaches into the device side:

| Module | Takes from | Why |
|---|---|---|
| `declaration` | install, lease, slot, slot_start | the `[install]` tables are fields of the one `Declaration` type |
| `pack` | install, lease, slot, slot_start | builds the three plans, 400 of its 1,012 lines |
| `relations` | install | checks a plan file |
| `schema` | install | prints the plan's schema |

And back: install, slot and slot_start use `rootfs::sha256`, because a digest had no module of its own. Inside the
device side, install, slot, slot_start and lease depend on each other in a circle.

Three more things sit in the wrong place:

- **`Packed` is three named files** (rootfs, boot, root). A device whose image is one disk file does not fit it.
- **`[boot]` mixes the image with the lab.** The header facts make the image. `device_wait`, `back_wait` and
  `to_bootloader` are for starting the phone and coming back; the maker refuses to pack without `back_wait`.
- **The packing of the device layer** (`nfpm`, `mechanism`) is called only by lpoco-layer.

The same job in two places, in lab-tools:

| Job | Places |
|---|---|
| write a partition of the other slot by `dd`, read it back | `osfact/src/slot.rs`; `attended/src/install.rs` |
| speak fastboot | `osfact/src/device.rs`; `devlab/src/fastboot.rs` |
| make the other slot the active one | `osfact/src/slot.rs`; `devlab/src/fastboot.rs` |

## How others do it

Read at their own documentation on 2026-12-22 and 23 by a researcher; the links are in the source rows.

| Tool | Jobs it holds | What crosses to the next tool |
|---|---|---|
| systemd: mkosi and repart, sysupdate, boot assessment | one tool for each: make; write; count tries and mark good | `SHA256SUMS`, then a transfer file naming a target |
| RAUC | write and choose the slot, never make | a manifest: `compatible`, and for each image `filename`, `sha256`, `size` |
| Android | fastboot writes; the bootloader counts tries; the running system marks itself good | `android-info.txt`, `fastboot-info.txt` |
| bmaptool | write and verify, for any disk | a block map with checksums; the target is not in it |
| pmbootstrap | make, and write | one tool, one `deviceinfo` for both |

Taken: the file between maker and writer names each file with its size and sha256, and the target is said elsewhere;
RAUC's four words are used as they are. RAUC keeps the choice of slot behind an adapter of its own, apart from the
write. Not taken: signed bundles, deltas, and any of these formats whole, because each brings its own writer, which
nobody has shown on our phones. Nobody was found to state the rule about tools and bundles as the author does; the nearest
are Martin's package principles (no cycles, depend toward what is stable) and Debian's metapackages, which depend on
tools and hold none.

## How it should be

```
  device.toml   distribution.toml   parts/   built kernel and ramdisk
        \              |              |              /
         +-------------+------+-------+-------------+
                              v
                          [ osfact ]              makes files; knows no device it could reach
                              |
                       image-set.json             each file: name, format, size, sha256
                              |
                              v
  device.toml [install] -> [ image-install ]      puts them on a device, starts it, brings it back
                              |
                        its own plan: install.toml
```

The arrows are files. Neither tool depends on the other's crate.

### The two tools

| Tool | Its one job | Knows | Must not know |
|---|---|---|---|
| **osfact** | make an image's files from a device, a distribution and parts | package formats, inits, boot formats, file systems | fastboot, adb, ssh, slots, leases, whether a device exists |
| **image-install** | put an image on a device, and never lose the way back | places, slots, leases, starts, how to read back | how the files were made; distributions, packages, parts |

### Why writing and starting are one tool, and not two

The first draft had three tools: one to write, one to start. A review against the code showed what that would lose:

- When a write fails today, the same run restarts the phone and confirms that it is back (`install.rs`, `slot_way_back`).
  A writer that knows nothing of starting would leave the phone in its bootloader, with nobody to bring it back.
- Rules reach across the cut. A slot is activated only after this plan wrote it. A root is entered only on the partition
  this plan wrote and read back. Between two tools these become claims in a file, which can be old or of another phone.
- Surya has no Android to write from. Its storage has to be written from a system started from memory, so its writer
  stands on the starter.

Whatever changes a phone's state must own bringing it back. So the state of the phone has one owner, and a write is a step
in its run. Inside the tool the concerns are still apart, each a module behind a port:

| Module | Concern | Port, with its adapters |
|---|---|---|
| `plan` | the device's `[install]` tables and the image set become a plan | |
| `run` | the steps in order, and the way back when one fails | |
| `place` | put a file in a place, read it back, compare | place: Android's `dd`, fastboot; later a system started from memory, and a disk of this machine |
| `start` | from memory or from a slot; the root entered | |
| `lease` | the boot lease kept beside the steps | |
| `reach` | fastboot, adb, the root shell, ssh | device: the real one, a stand-in in tests |

A disk writer without any of this becomes a tool of its own when somebody writes a card. `place` is cut so that it can leave.

### The contracts

**`image-set.json`** is new, written by osfact:

```json
{
  "$schema": ".../image-set.schema.json",
  "version": 1,
  "compatible": "google-walleye",
  "arch": "aarch64",
  "image": "proven-4-lease",
  "made_by": "osfact 0.47.0",
  "files": [
    { "name": "rootfs", "filename": "rootfs.img",  "format": "ext4",            "size": 2684354560, "sha256": "..." },
    { "name": "boot",   "filename": "boot.img",    "format": "android-bootimg", "size": 33554432,   "sha256": "..." },
    { "name": "root",   "filename": "root.tar.gz", "format": "tar+gzip",        "size": 88080384,   "sha256": "..." }
  ]
}
```

The sizes are examples. `compatible`, `filename`, `size` and `sha256` are RAUC's words.

| Rule | Why |
|---|---|
| `files` is a list | a device may have one disk file, or only a root |
| `filename` is a plain name beside the set: no folder, no leading `-` | the folder can be moved, and the name reaches a device's shell |
| a disk image also says its `sector_size` | a table made for 4096-byte sectors is wrong on a disk of 512 |
| the old set is removed first and the new one written last | a set that is there is whole |
| a reader refuses another `version`, and a `compatible` that is not its device's codename | the wrong phone's image is refused before anything is touched |

**`install.toml`** and **`install-steps.toml`** stay as they are. They were always the installer's own plan, and only the
wrong tool wrote them. Walleye's own tools read them, so their form does not change with this move.

**`[install]`** in `device.toml` stays as it is, and image-install is its one reader. `[device]` is the declaration's
header and is read by all.

The types of `image-set.json` are a small crate, `image-set`: the format, with its reader and schema, and no behaviour.

### Inside osfact

The stages stay one crate, in folders that name them. Each is usable alone, by a command with declared files.

| Folder | Stage | Command | Port, with its adapters |
|---|---|---|---|
| `describe/` | what a person writes of a device, a distribution, a part | `check`, `schema` | |
| `compose/` | the pure function from those to one resolved image | `compose` | init: OpenRC, systemd |
| `root/` | the root tree | `rootfs` | package format: apk, deb |
| `files/` | a tree and a boot image become files | `rootfs`, `boot` (new) | file system or disk: ext4, later EFI disk. boot format: android-bootimg |
| `verify/` | a built root against its composition | `verify` | |
| `pack` | the stages in order, and the image set | `pack` | |

Three modules go against this order today: `distro` uses the init adapters, `part` uses the ramdisk's types, and
`composition` uses `pack`. The folders come only once these are turned round.

### A proven root made again

Walleye asked for this on 2026-12-23, and surya will. A root's pins name versions, and an archive drops a version when the next one
comes. So a pack keeps the package files it installed, and a later pack can install from them:

| Piece | What it is |
|---|---|
| kept packages | a folder beside the pack's other files: each package file as the archive served it, and their `SHA256SUMS` |
| `osfact pack ... --kept DIR` | every pinned package is taken from the folder and held to its sha256; none is looked for elsewhere in silence |
| the package-format port | one more question to a format: where the pinned versions are still to be had. apk answers with a repository made of the folder for that one pack; deb with Debian's own archive by date, snapshot.debian.org, and keeps no files |

A root proven before this has no such folder. Its files have to be fetched while the archives still serve them. The same files can
be served by our own package repository when someone else needs them: decision
2026-12-23-kept-packages-become-a-repository-when-used.

### Why no finer

- **The installer leaves as a crate**, because the compiler is the one fence nobody can forget (`enforce-boundaries`).
- **osfact's stages stay modules.** They change together and release together. The accepted decision
  2026-11-27-osfact-own-rust-in-lab-tools splits one out when a second user needs it alone.
- **The boot image already has such a user**, lpoco-bringup, so it becomes a crate in a later landing.
- **lpoco-layer needs more than its packing**: the distribution's types and the inits too. Whether they can leave osfact
  is decided when the folders stand. lpoco-manifest keeps its need of osfact: it checks a file that osfact owns tables of.

## The rule about tools and bundles

It is on the shared page with its drawing, so that the other tools can be added there:
[tools and bundles](../../tools-and-bundles-picture/2026-12-23/tools-and-bundles.md).

## Which principle each cut follows

| Cut | Canon |
|---|---|
| making apart from installing | `separation-of-concerns`, `solid` |
| one owner of the phone's state | `every-limit-has-an-owner`, `illegal-states-unrepresentable` |
| a file between them, with a schema | `ask-the-owner-in-a-declared-shape`, `schema-from-the-types` |
| ports and adapters in both | `hexagonal` |
| stages in folders that name them | `every-layer-is-a-top`, `stratified-design`, `screaming-architecture` |
| plans built as values, then written | `functional-core-imperative-shell`, `text-is-a-rendering` |
| no disk writer before it has a user | `yagni` |
| crates and a test hold the direction | `enforce-boundaries` |
| each move pinned by captured output first | `capture-refactor-compare` |

## Checked on paper

### walleye, as declared today

Its `device.toml` needs no change. osfact reads `[device]`, `[layer]`, `[[composition]]`, `[boot]` and
`[images.NAME] root_sha256`. image-install reads `[device]`, `[install]` and `[boot] back_wait`.

| 0.46.0 | When it moves, and not before |
|---|---|
| `osfact pack now ...` makes images and plans | `osfact pack now ...`, then `image-install plan now ...` |
| `osfact install now --plan FILE` | `image-install run now --plan FILE`, the same file |

osfact must stop asking for `[boot] back_wait`: today it refuses to pack a device that does not say it, and it is no fact
of an image.

### surya, with Debian

| Asked | Goes to | Core changed? |
|---|---|---|
| Android boot image, header version 0 | the android-bootimg adapter, as walleye | no |
| ext4 root for `userdata` | the ext4 adapter; the write to `userdata` is image-install's | no |
| Debian root, systemd | the deb and systemd adapters that exist | no |
| three packages from testing | the deb adapter: a repository already takes a suite and becomes a source line. **Missing**: the pin that takes only the named packages from it. Without one apt takes the newest of everything, so the whole root would drift to testing | adapter, and one key in its data |
| the same root made again later | landing 1a: the kept package files | adapter only |
| a service a package brings that must stay off (`qbootctl`) | **missing**: a part switches a service on, never off, and the presets are applied `enable-only` | **yes**: a word in a part, and each init's way of doing it |
| a file a package brings that must not act (its boot-image hook) | **missing, and another thing**: it is no service. A part's file cannot be a link, so it cannot be masked that way; whether a file laid over it does is not tried | **perhaps** |
| disk image with an EFI partition, 4096-byte sectors | a new adapter beside ext4; one entry in the image set | no |
| root alone, for a virtual machine | `rootfs` runs alone today, but only from a distribution file already composed: it must also take the device, the distribution and the parts, as `pack` does, and ask for no `[boot]` | the command, not the core |
| boot image alone, for the first start | `boot`, which is new | no |
| packages built here, in the same root | the local package folder of the build; the firmware package is marked as never published | to be tried |

An earlier draft of this table said "no change to the core" throughout. That is not so: a part can add to what the
packages bring and cannot take away. Any Debian device meets this, and it is a landing of its own.

The disk image fits only because `files` is a list. With today's three fields it would not.

### An SD card, which is no phone

osfact's side is the EFI disk adapter. Writing it is one more adapter of `place`, a disk of this machine: named by its
`/dev/disk/by-id` path, removable, not mounted, large enough, of the set's sector size. It needs no serial, no Android, no
lease. It fits, and it is not built until somebody wants a card.

## The way there

Each landing leaves every test green. Output is captured from the old code before a move. A change of behaviour is a
commit of its own.

| # | Landing | Behaviour |
|---|---|---|
| 1 | The maker is freed inside the crate: `[install]` leaves its `Declaration`, plan making leaves `pack`. A test fails when a maker module names a device module. Every bad `[install]` is still refused | same |
| 1a | A pack of an apk root keeps its package files, and a later pack installs from them | adds |
| 1b | A Debian root says the date it was packed at, and is packed again from Debian's archive of that date, with the packages taken from testing pinned by it too | adds |
| 2 | The retired form of the lease table is removed, with a test that it stays refused | same |
| 3 | `osfact pack` also writes `image-set.json`; `boot` makes the boot image alone; `rootfs` makes a root from device, distribution and parts; `back_wait` is no longer asked | adds |
| 4 | The crate `image-install` with the whole device side, moved as it is; osfact loses `install` and writes no plan. Its release, its binary and `lpoco-lab manifest check` come with it | commands move |
| 5 | The circle inside image-install is undone, and the modules above stand | same |
| 6 | A part can say what stays off; the deb adapter takes only named packages from a second suite | adds |
| 7 | A phone without slots: its places declared by name, the way back a declared restore, the write from a system started from memory | adds |
| 8 | osfact's three upward uses turned round, and the folders | same |
| 9 | The boot image becomes a crate, and bringup takes it from there | same |

Landing 2 stands before 4 for a reason. The retired form is refused by comparing osfact's own version with 0.40. In a new
crate of version 0.1 the form would be accepted again, and its tests would not notice.

Landing 1a comes straight after 1 because walleye's proven roots wait for it now. It only adds, and so do 2 and 3, so walleye can take
it by an ordinary bump, on the Top's word, before the commands move in 4.

Surya needs 1, 3 and 6 for its images, 4 for its first boot from memory, and 7 only for the wipe. The EFI disk adapter is built
only if its bootloader refuses Linux from a boot image.

**walleye is not touched.** It stays on osfact 0.46.0. Its other pins still move, so lpoco must go on reading its present
`device.toml`: that file is a fixture of every landing.

## Set aside

| Way | Why not |
|---|---|
| Only move the device writer out, plans stay | the maker must then know every way a device can be started |
| A writer and a starter as two tools | the way back would have no owner; see above |
| Every stage of osfact its own crate now | seven releases for one user; a test is a cheaper fence |
| Tools that call each other's libraries | then one cannot be replaced or used alone |
| A crate for fastboot and adb shared with devlab | no second user is ready: devlab is paused. It waits |
| Splitting `[boot]` between image and lab keys now | `hooks` and `gadget` help make the image, so the line is not where it seemed; and walleye's file would have to change |
| RAUC, sysupdate or SWUpdate whole | each brings its own writer, shown on none of our phones |

## Not known yet

- Whether surya starts from memory at all. Landing 7 rests on it.
- Two panels on one phone: `[boot] dtb` names one device tree. Ours is known, so it waits.
- What becomes of `adb_write_partition` in lpoco-attended. Two of walleye's procedures use it, so it stays while walleye
  is pinned, and goes when they take image-install.
- The name image-install is a proposal.
