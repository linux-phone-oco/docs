# One layout for a phone's lab: a proposal

**A proposal, not agreed yet.** Made 2026-12-23 by surya's lane for walleye's, on the author's word that both labs are cleaned. Once agreed it
becomes a decision here and goes into `device-template`; a lab then points to it and says only where it differs, and why.

## The rule

A lab says what is true of **one phone**, and what a person or keeper **runs on it**. How a kernel is built, a root packed, an image made or a
start guarded is the same for every phone and lives in lab-tools. One question decides a file: **would the next phone copy it?** Then it is
lab-tools', or a shared part. Would nobody ever need it again? Then git's history has it.

Three things follow. A lab holds declarations, not builders. It has programs only for its tries, in Rust, in one crate. What a build puts out is
outside git, and the lab names it by sha256.

## The folders

| Folder | What belongs in it | What does not |
|---|---|---|
| `device.toml` | the phone as facts, and the values its procedures use: one place for each | prose about old systems; a value a tool can read off the phone |
| `parts/` | what one piece of the root needs, as osfact reads it: `parts/PART.toml`, the lab's own in `parts/lab/`; `[[composition]]` names the proven ones | a part another phone would name the same: lab-tools' `parts/` |
| `rootfs/PART/` | the files a part lays into the root, each at the path it has there; ends when a part can take a file by name (docs `osfact-small-gaps-from-surya`) | a whole root, packages lists, runlevels |
| `packages/NAME/` | what a distribution lacks and only this phone needs: control file, patch, pinned source | the script that packs or checks them: lab-tools (`arm64-debian-root-check-tool`, `lpoco layer`) |
| `kernel/` | `topics.toml` and the phone's config | patches and device trees: topic branches of the kernel fork |
| `procedures/` | one whole try per file, `NAME.rs`, run as one command; its steps in the one crate `procedures/steps`; the text a person follows, `NAME.md` | shell with logic; a program that is not a try |
| `tests/` | by where they run: `ci/`, `host/` (the lab's declarations agree with each other), `health/` (this phone's own checks), `results/` (written by `lpoco lab`) | a check every phone needs: the shared suite |
| `research/ABOUT/DATE/` | the material behind a research row | run logs nobody cites |
| the base: `data/`, `queries/`, `records/`, `docs/`, `tables.toml`, `idealkb.toml`, `devicebase.toml`, `bin/` | as idealkb and docs lay them; `bin/` only for its install scripts | anything of the phone's |

**Not in a lab at all:** `build/`, `tools/`, `dt/`, `patches/`, `provision/`, and trial folders named by a subject (`sleep/`, `adsp/`, `ui/`).

## Where each of those goes

| Today | Goes to |
|---|---|
| a script that builds a kernel, an initramfs or an image | the shared tool: `lpoco bringup kernel` and `initramfs`, `osfact`; a lab's init is generated, with its programs in `[[boot.start]]`. Where the tool cannot do it yet, an item at lab-tools and the script stays, naming that item |
| a program of the lab's own under `tools/` | a step in `procedures/steps`, if only a try uses it; lab-tools under a neutral name, if the next phone would (as the petter and the restart tool did today) |
| a device tree or a kernel patch | a topic branch, named in `kernel/topics.toml` |
| what a fresh phone is given | a part |
| a trial of November | research, if a row cites it; else history |

## Outside git, on the lab machine

| Place | What |
|---|---|
| `~/.local/share/devlab/CODENAME/` | what must last: `way-back/`, `kernel/RELEASE/`, `packages/`, `root/VERSION/`, images, `tools/`, private read-offs; each folder with its `SHA256SUMS`. A lab reaches it by a link `build/NAME`, kept out of git |
| `~/.config/devlab/CODENAME/`, `~/lab-material/` | secrets and keys, mode 600 |
| `$AGENT_BUILD` | everything else a run puts out: gone after it |

`~/Projects/walleye-build` and `~/Projects/surya-audio` came before this; what an image or a way back needs moves over when it is next made.

## Both labs beside it

| | surya | walleye |
|---|---|---|
| fits already | `parts/`, `rootfs/PART/`, `kernel/`, `procedures/` with one crate, the base | `parts/`, `kernel/`, `procedures/` with one crate, the base |
| goes | `adsp/`, `sleep/`, `ui/`, `dt/`, `patches/`, `provision/`; `debian/` becomes `packages/` and lab-tools' tool | `build/` (147 files, many inits), `tools/` (19 programs), `dt/`, `provision/`, the old Alpine `rootfs/`; walleye's lane says what each becomes |
| its own, on purpose | no second slot: the way back is a kept image; an old system on the storage until the wipe | two slots with stock Android on one: `boot-chain.toml`, which partitions no flash may touch, and the tries from Android |

## Open, for walleye's lane

1. `packages/` as the folder's name: both labs now make .debs, and walleye packs .apk as well.
2. `boot-chain.toml`: a file of its own, or a table of `device.toml`? Every phone has partitions no flash may touch.
3. `tests/host` is 189 shell files at walleye. Is a check that two declarations agree a test in `procedures/steps`, as surya does it, or shell?
4. The place outside git: is `~/.local/share/devlab/CODENAME/` right for images of tens of gigabytes?
5. What in `build/` and `tools/` has no shared tool yet: that list is lab-tools' work, and the most useful thing both cleanings can give it.
