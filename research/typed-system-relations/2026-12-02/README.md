# Typed relations between systems: what osfact holds, what scripts re-derive, what others do (2026-12-02)

The material behind research `typed-system-relations-osfact-is-the-model` and decision
`2026-12-02-system-relations-are-osfact-s-typed-model`: an inventory of the relations between systems (init,
package manager, distribution, device, part) that osfact types and those only host scripts hold, a measure of the
shell on main, a look at eight outside efforts read from their sources, the vectors weighed, and the order the shell
refactor converts scripts in. Read on main: docs 938860b, lab-tools 4abc7f08, google-walleye-lab 58be89c3.

## 1. Inside: what osfact types today (lab-tools/osfact, 8 661 lines of Rust)

| Relation | Where it is typed | Strings left |
|---|---|---|
| part -> needs, packages, services, files, kernel, firmware, ramdisk, health ids | `part.rs` `Part` (serde, `deny_unknown_fields`, JSON Schema) | package and service names are free strings |
| distribution -> package format, release, mirror, init, base packages, pins, emulator | `distro.rs` `Profile`; `relations::profile` | `init` is a string matched in `initsys::for_init` |
| distribution -> neutral name -> its package / service name | `[names.packages]`, `[names.services]` in each distribution file | not checked against the distribution's index |
| init -> how a service is switched on (runlevel link / preset line), the package it needs | `initsys.rs` trait `InitSystem` (`enable`, `early_service`, `presets_units`) | the paths an init reads are not a value: only the ones it writes |
| package format -> dependency form, file name, first-install guard, boot trigger | `[package]` keys and `mechanism.rs` | - |
| device -> arch, boot format, install plan, way back | `declaration.rs`, `boot.rs`, `install.rs`; `relations::packable` | `check` is one shell line by decision 2026-12-01-osfact-check-is-one-shell-line |
| image -> composition (device + distribution + parts, merged as NixOS modules) | `compose.rs` `image`, `each` | - |
| finished root -> required paths, per-machine files, files made at first boot | `required_paths`, `per_machine`, `made_at_first_boot` | checked by `rootfs` on its own build only |

What osfact does **not** hold, and host scripts do:

1. **Which paths an init reads** (`etc/init.d`, `etc/conf.d`, `etc/runlevels` for OpenRC; the unit search path for
   systemd). osfact knows where it *writes* a wiring, not what each init *reads* - so `osfact check` composes a part
   whose `etc/conf.d/dnsmasq` nobody reads on Debian and says ok (measured 2026-12-02, backlog
   osfact-check-sees-a-distribution-gap). google-walleye-lab tests/host/osfact-debian-profile.sh holds it as
   `grep -E '^path *= *"etc/(conf\.d|init\.d|runlevels)/'`.
2. **A file -> the program (and package) that reads it**: `etc/network/interfaces` is read by ifupdown's `ifup`;
   the same script checks `usr/sbin/ifup` by hand.
3. **Where a format keeps its installed-package database and how it spells an entry** (`var/lib/dpkg/status`
   `Package: NAME`; `lib/apk/db/installed` `P:NAME`). osfact's apk and deb adapters write roots through these tools
   but expose no reader; the script greps.
4. **Where an init's units live and what "switched on" reads as in a built root** (`usr/lib/systemd/system` or
   `lib/systemd/system`; the preset line `enable NAME.service`; a runlevel link). osfact writes the preset; the
   script re-parses it.
5. **The composition itself**: the scripts re-read the parts' TOML with grep and sed (`grep -h '^path *= *"' |
   sed ...`) instead of asking osfact what an image composes.
6. **A neutral name that the distribution's index does not hold** (neard in Debian trixie): the package half of
   the same gap; needs the index (Packages / APKINDEX), offline once fetched.

Each is duplicated: the grep in the walleye script, the same paths in osfact-alpine-profile.sh, and osfact's own
`initsys.rs` (which spells `etc/runlevels/` and the preset file when it writes them).

## 2. Measure on main

| Repository | .sh files | with a loop, a function, sed, awk or jq | tests/host | health checks (phone-side readings) |
|---|---|---|---|---|
| google-walleye-lab | 222 | 209 | 170 | 17 |
| lab-tools | 30 | 26 | 0 | 23 |
| docs | 36 | 36 | 0 | 0 |
| surya-lab | 32 | 30 | 1 | 14 |

(The regex is loose: a `for ` in a comment counts. It is a marker, as the brief's own was.)

Of walleye's 170 host tests: 45 touch osfact's model (TOML of parts or declarations, init paths, unit or preset
paths, a package database, os-release, init verbs); 15 read the parts' TOML with grep/sed/awk; 9 run osfact; 6 hold
OpenRC paths; 2 read the phone. The other ~125 are kernel, device-tree, PMIC, UFS and lab-tooling checks
(`dtb-*`, `kernel-*`, `pmic-*`, `ufs-*`, `modem-*`): host logic about the kernel build, not about the relations
here - they are a separate question (a typed device tree / kernel config model), not this one.

Phone-side readings (lab-tools health/suite, the labs' tests/health) are what decision 2026-11-17-health-checks-shell-
and-rust keeps in shell; the ~45 host tests above are host logic that decision already puts in Rust.

## 3. Outside, read from the sources

| Effort | What it types | Could we use it / give to it | Cost |
|---|---|---|---|
| NixOS modules (nixos-writing-modules) | options with types and a merge, generating units, `/etc` files, users; the whole system is one evaluated value | it is the design osfact already copies for parts (lists add up, a value set twice is refused). Using it means Nix's store and NixOS as the distribution; we build Alpine and Debian roots | a different OS; not usable for our roots |
| Guix services (guix-service-composition) | service types that *extend* others (a service adds to `etc-service-type`, `shepherd-root-service-type`, ...), folded into one system | the cleanest model of "a part contributes to what an init reads": an extension edge. Bound to Guix and Shepherd | same: a different OS |
| osbuild (osbuild-systemd-stage) | a pipeline of stages, each with a JSON Schema for its options; `org.osbuild.systemd` takes `enabled_services` and runs `systemctl enable` on the host | the stage schema is what osfact already does (`osfact schema`); it types the build steps, not what an init reads. Python, rpm-first | no gain over osfact |
| mkosi (mkosi-distributions) | a `Distribution` enum with an installer class per distribution (package manager, repositories, default release) | the closest to osfact's distribution file, but code not data, systemd-only, no Alpine, Python | read as a source of facts only |
| goss (goss-system-backends) | expected state as YAML (package installed, service enabled/running, file) checked on a *running* system; backends: package apk/deb/pacman/rpm, service systemd/upstart/"alpineinit"/sysv, chosen by guessing the distribution at run time | the shape of `osfact verify` (expected state as data, then verified) - but goss guesses the init from `/etc/alpine-release`; it cannot judge an unbooted root, and its expectations are written by hand beside the declaration | Go, a second source of truth |
| testinfra (testinfra-modules) | Package, Service, File modules with per-platform backends, in pytest | same as goss, in Python (refused here) | refused |
| rosdep (rosdep-yaml-format) and Repology (repology-phone-packages) | rosdep: key -> OS -> version -> installer -> package names, YAML; Repology: one project name across ~400 repositories, by its rules | osfact's `[names.packages]` is rosdep's shape per distribution. Repology's API answers "is neard in Debian trixie" offline-able per index; rosdep's base.yaml could seed names | read, not depend on; a name missing upstream could be contributed (with the author's word) |
| systemctl --root (systemctl-root) | `enable`, `is-enabled`, `preset-all` operate on a root path directly, no running systemd | the authoritative answer to "is this unit switched on in this root" for systemd roots - better than re-reading our own preset | free on the lab host; an oracle for systemd only |
| debian-packaging crate (debian-packaging-rs) | Rust types for control files, dependency syntax, Packages indexes, repository reading | reading `var/lib/dpkg/status` and a Packages index in osfact's deb adapter without our own parser | a dependency of osfact (MPL-2.0); weigh it against a few lines of our own for the stanza format |
| osinfo-db (osinfo-db) | XML data of operating systems: distributions, releases, install trees, devices | distribution identity and releases for VMs; nothing about inits or files | not for this |

Considered and not read further: Ansible facts and its `service` module (backends chosen per OS family at run
time, as goss), Puppet's types and providers (a typed resource with a provider per platform - the shape of
osfact's `InitSystem` trait, Ruby, judged on a running system), the UAPI group's specifications and file-hierarchy(7)
(where things live, by convention; good citations for osfact's tables, not a machine-readable model).

**Is it specified anywhere as one intelligible piece of data?** No. Each effort types the relations *for its own
system*: NixOS and Guix within their OS, mkosi in code, goss and testinfra as backends picked at run time on a
running system, rosdep and Repology for names only. Nothing outside holds "which paths an init reads, which package
reads a file, where a format keeps its database" as data across Alpine/OpenRC and Debian/systemd for an unbooted
root. The facts themselves are each specified (openrc-run(8), systemd.unit(5), dpkg's status, apk's installed db),
only not in one place. osfact is already the one place in our world that holds the rest of the model.

## 4. Vectors

1. **A new general Rust model of inter-system relations** (a crate of its own: every init, package manager,
   distribution, runtime). Large, beside osfact, which already has the trait and the tables; it would duplicate
   `initsys.rs`, `distro.rs`, the format adapters. Rejected.
2. **Adopt an outside tool** - NixOS/Guix modules (a different OS), goss/testinfra for verification (judges a
   running system, guesses the init, expectations written by hand beside the declaration), osbuild/mkosi (Python,
   no Alpine). Rejected as the model; goss's shape and `systemctl --root` are taken as ideas and an oracle.
3. **Grow osfact's model where the relation already lives, and let tests ask it** (chosen): the init adapter says
   what each init reads; a file says what reads it; the format adapter reads its own package database; osfact
   prints the composition and verifies a built root against it. Host tests ask osfact; none re-parse TOML.
4. **A shared shell library of the relations** (one `relations.sh` sourced by the tests). Keeps the string guessing,
   in one file; against practice 21 and decision 2026-11-17-health-checks-shell-and-rust. Rejected.

## 5. The shell refactor's order (a note for the session queued after ideal-agent's investigation)

Convert by what each osfact step makes possible, not by file count:

1. When `osfact check` knows what each init reads (item osfact-check-sees-a-distribution-gap): drop step (1) of
   google-walleye-lab tests/host/osfact-debian-profile.sh and the same grep in osfact-alpine-profile.sh; they call
   `osfact check --device ... --distro ...` instead.
2. When `osfact compose --format json` exists (item osfact-composition-as-data): the 15 walleye host tests that
   read parts' TOML by grep/sed (`osfact-*`, `image-recipe*`, `part-compare`, `proven-*`, `touch-composed-image`)
   ask it; but the better end is step 3, so convert only those that cannot wait.
3. When `osfact verify --root` exists (item osfact-verify-root): steps (3)-(6) of osfact-debian-profile.sh and the
   root checks of osfact-alpine-profile.sh, osfact-health-in-root.sh, osfact-root-health-read.sh become one
   `osfact verify` call each, or move whole into lab-tools' osfact tests (Rust), as the 2026-11-17 decision says
   host logic should.
4. Kernel, device-tree, PMIC and UFS host tests (~125 in walleye) are not this question: leave them until a typed
   kernel/device-tree model is researched on its own.
5. Phone-side readings (health checks) stay shell, by the 2026-11-17 decision.
