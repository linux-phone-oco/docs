# All our tools and bundles as they are

The second part of the picture: who uses lab-tools from outside, whether lab, bringup and osfact do one job, and every tool
outside lab-tools. Read on 2026-12-23 on each repository's main, from Cargo files, workflows, package files and the programs
started by name in the sources. A program started through a variable can be missed. No tool was run on a phone or changed.
The rule and the drawing are on [the page](tools-and-bundles.md); lab-tools' crates are in [the first part](lab-tools-as-it-is.md).

## Who uses lab-tools from outside

| User | Uses | Pinned by |
|---|---|---|
| google-walleye-lab | lpoco-bringup, osfact, lpoco-attended (as a library and a command), lpoco-lab, lpoco-health | each on its own: `bin/install-bringup.sh` 0.61.6, `bin/install-osfact.sh` 0.46.0, `procedures/steps/Cargo.toml` attended 0.47.43 |
| surya-lab | lpoco-lab (reach, flash, provision, test kernel, health), lpoco-attended | attended 0.44.3 in `procedures/steps/Cargo.toml`; lpoco-lab is the lab machine's |
| device-template | lpoco-lab, to check `device.toml` | the schema address on the file's first line |
| the lab machine | the family of seven, by `lpoco-host`; timers run `lpoco-host` and `devlab watch` | the lab machine's own list of pins |
| phones | lpoco-health, console-scale | Alpine and Debian packages |

So walleye's lab takes each tool by itself, which is what the rule wants. Surya's still leans on lpoco-lab for nearly all.

## Do lab, bringup and osfact do one job?

No. They do three jobs, and the lines between the crates do not follow the lines between the jobs.

| Job | Where it is done today | Whose it should be |
|---|---|---|
| make the root and the image | osfact; **also** lpoco-lab `flash`, which bakes files and services into a copy of a finished image; walleye's own `walleye-rootfs` and `walleye-ramroot` | osfact |
| make a boot image | osfact holds the format; lpoco-bringup is a second command over the same code | the boot image crate (item boot-image-is-a-crate) |
| make a ramdisk | osfact writes the list, lpoco-bringup packs the archive; **also** lpoco-lab `kernel`, by `cpio` in a shell | open |
| write an image to a phone | osfact (`slot.rs`), lpoco-attended (`install.rs`), lpoco-lab (`flash.rs`) | image-install |
| start an image from memory, switch the slot | osfact (`device.rs`, `slot.rs`), lpoco-lab (`fastboot.rs`) | image-install |
| reach a running phone, check it, watch it | lpoco-lab, with lpoco-health on the phone | lpoco-lab |
| assemble a kernel from topics, check device trees, compare with stock | lpoco-bringup | lpoco-bringup |

osfact's design already names four of these places. New here:

- **lpoco-lab `flash` is a third writer**, and surya's only one (`[flash]` in its `device.toml`). image-install does not replace it
  until it can write surya's storage. The baking is the maker's job done after the making.
- **lpoco-lab `kernel` packs a ramdisk of its own.**
- **The phone has a lock that only one of its changers takes.** lpoco-lab holds `STATE/phone.lock` for each change
  (decision 2026-11-17-the-phone-is-held). osfact's install reaches the same phone and never names the lock, and no taker was
  found in lpoco-attended or walleye's steps. If a session ran `osfact install` while another ran a `devlab` change, nothing
  would make one wait. The lock is a file, so it can be a declared format both follow, with no code shared.

## The tools outside lab-tools

"Stands on" is what it is built with, of ours. "Starts" is which of our programs it runs.

| Tool | Repository | Its one job | Stands on | Starts | Ships as |
|---|---|---|---|---|---|
| argenv (3 crates: argenv, argenv-resolve, argenv-cli) | argenv-opencommons/argenv | a program's arguments and environment declared once | - | - | crates.io, 0.6.1 |
| schema-from-types | grenudi/schema-from-types | a data file's schema made from the Rust types | - | - | git tag, 0.1.1 |
| tad | creation-guidelines/tad-engine | a database as text files, checked | argenv 0.4, schema-from-types | - | binaries, 0.19.1 |
| ikb | grenudi/ideal-knowledge-base | record into a base by its own commands | argenv 0.4, schema-from-types, **tad 0.8.0** | **tad** from PATH | binaries, 0.12.2 |
| rhizoid | git-rhizoid/rhizoid | forks and pins kept in step | argenv 0.4, schema-from-types | - (a graph names the landing command as data) | binaries, 0.4.0 |
| conveyor | linux-package-distribution-oco/conveyor | build, sign and publish packages | argenv 0.4 | - | workflows called at `@v1`, and a command, 1.9.0 |
| land | grenudi/ideal-agent | bring a branch to main through its checks | argenv 0.4, all of ideal-agent | - | with ideal-agent, 0.3.124 |
| the guard and the other hooks | grenudi/ideal-agent | hold the ways while an agent works | argenv 0.4 | - | with ideal-agent |
| rust-ide-front, -broker, -zed, -compdb, -compose | grenudi/rust-ide-one | one rust-analyzer for people and agents | argenv 0.4 | - | in the package rust-ide-one, 0.1.2 |
| rust-lowering-chains-lensed | grenudi | an editor's core on rust-analyzer's tree | our fork of rust-analyzer | - | not released |
| tad-dbgate | grenudi | a tad base opened in DbGate | - | - | scripts |
| lab-agent | creation-guidelines | jobs for a lab machine through git | argenv 0.3, tad 0.5.0 | - | retiring (ideal-agent decision 2026-11-18-job-route-retires-next); not running here |

snapall, low-latency-arch, osctrl-arch and lem-arch are products or packages for others. They use argenv or the conveyor and
none of the tools above uses them. agent-access-oco is a plan with no program. The archived and older personal repositories were not read.

## The bundles

| Bundle | Declared | Holds | Jobs of its own |
|---|---|---|---|
| rust-ide-one | yes: its PKGBUILD's `depends` | zed, rust-analyzer, the language servers, fonts | yes: the five programs above, and the settings |
| ideal-agent | yes, as a Claude Code plugin | skills, roles, practices, hooks | yes: land, the guard and the checks, one program and one version |
| idealkb | yes: the list `generic`, followed by each base at a pin | queries, records, table parts, `install-ikb.sh` | no; ikb is released apart, by its own version |
| the lpoco family | **no**: a shared version, and a list of names typed in `host/src/family.rs` | seven programs | no |
| the lab machine's pins | **no**, not named a bundle | land, rhizoid, tad, osfact, the lpoco family, nfpm, shellcheck | no |

The repository `[grenudi]` is none of these. It is a shelf: it signs and serves packages and nothing depends on it.

idealkb is the clearest one: the layer and the tool ikb sit in one repository, each with its own version.

## The rule tested

| Case | Holds? | Why |
|---|---|---|
| argenv, schema-from-types | the rule had to change | nearly every tool is built with them. "Never each other's code" would forbid it. They are libraries beneath, taken by what they offer at a release |
| ikb on tad | yes, but by two routes | it stands on tad openly, as a layer on it. It is built with 0.8.0 and runs whatever tad is on PATH, 0.19.1 in the bases read. One question can get two answers |
| tad on ikb | **no** | `bin/update-pins.sh` reads each base's ikb pin before moving tad's: the tool knows its user. The program itself does not |
| rhizoid, conveyor | yes | neither names a tool of ours in its program; what to run is data of the caller |
| **land** in ideal-agent | **no** | see below |
| lpoco-lab on ideal-agent | **no** | two functions of `shell.rs`, at the price of the whole. Filed: ideal-agent, item shell-reader-own-crate |
| a tool that starts another: attended and lab start bringup; lab and host start land and tad; ikb starts tad | yes | by command. The need is real, so the tool says when the other is missing |
| a bundle nobody declared: the family | **no** | the list lives inside lpoco-host, one of its own members. A new program means changing a tool |
| rust-ide-one, a bundle with programs of its own | bends | the programs make the parts into one, and nobody else uses them. If somebody does, that one becomes a tool |
| `device.toml`'s schema | bends | lpoco-manifest owns the format, but the address in the labs carries lpoco-lab's tag: the format is named by another tool's release |

### land

land is one job with many users: every session, lpoco-host's timers and lpoco-lab's gather. It can only be had with all of ideal-agent,
hooks and practices included. Since land moved in, main has 14 version tags, and 8 commits touched land's code. So some
new versions of land bring no change to land.

The tie is thin. land's files take nothing from the rest of the crate but the idea marks (`realises!`). Two other modules use
one function of land's, `default_branch_here`. ideal-agent rejected a second binary on 2026-12-09, because it is one more program to build and pin.
That reason still stands and was given before this rule. The choice is its owner's.

## How others say it

Opened for this:

- Martin, *Design Principles and Design Patterns*: "The granule of reuse is the granule of release"; a dependency on a package is one
  on everything in it. This is the land case and the osfact case.
- Ubuntu's documentation: a metapackage installs no files itself and exists to declare dependencies. This is a bundle in our sense.

## Not known yet

- Whether two changers of the phone have ever met; only the missing lock was read, in the code.
- What a pin of tad 0.8.0 inside ikb misreads in a base of 0.19.1, if anything.
- Who makes the ramdisk after osfact's redesign.
