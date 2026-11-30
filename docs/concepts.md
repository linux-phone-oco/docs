<!-- Generated from data/ by tad. Do not edit by hand. -->

# Concepts

<a id="one-baseline"></a>
### One baseline per device

Project
: linux-phone-oco/lab-tools

Summary
: Every check that ever passed is held to; a check outside a run's scope is not asked, rather than kept in a second baseline.

Why
: Two baselines would be two truths about one phone.

About
: surya-tested


<a id="refuse-what-cannot-work"></a>
### The conveyor refuses what cannot work

Project
: linux-phone-oco/lab-tools

Summary
: Each mistake that cost a try becomes a refusal with a reason: a kernel that is not an EFI program, a listening test without the word that the microphone is placed.

Why
: A refusal costs a second; a lost try costs a reboot and a wrong theory.


<a id="read-the-record"></a>
### Read the device's own record first

Project
: linux-phone-oco/surya-lab

Summary
: Before cleaning up after an experiment, read what the device itself recorded: a boot entry's try counter, the bootloader's selection, the crash memory.

Why
: Three theories about the bootloader were wrong; the entry's counter settled it in one look.


<a id="relative-listening"></a>
### A placed microphone gives relative levels

Project
: linux-phone-oco/surya-lab

Summary
: A microphone placed by the phone tells which speaker is louder from where it stands, and whether there is sound at all - not absolute loudness.

Why
: Honest about what the instrument can say.

About
: audio-mic


<a id="the-reference"></a>
### The phone is the reference

Project
: linux-phone-oco/surya-lab

Summary
: Kept in a known-working state at all times: every experiment is one try that falls back by itself, and the phone is checked well before and after.

Why
: A reference that drifts cannot tell a regression from a mistake.


<a id="as-good-as-android"></a>
### As good as Android

Project
: linux-phone-oco/docs

Summary
: A phone running Linux that an ordinary person could use as their only phone and not feel they gave something up - counted one feature at a time.

Why
: The aim is plain and counted against Android's everyday use (the idea, section 05); without a measure it would be a hope.

Ord
: 1


<a id="measured-not-claimed"></a>
### Measured, not claimed

Project
: linux-phone-oco/docs

Summary
: A feature counts only when a test run has shown it works; what nobody measured is unknown, never broken.

Why
: The picture is honest or it is worth nothing: status is read off the runs (decision 2026-11-17-support-read-off-results).

Ord
: 2

Rests on
: ideal-agent


<a id="mainline-first"></a>
### Mainline first, everything upstream

Project
: linux-phone-oco/docs

Summary
: Work is done on mainline Linux and written to be sent upstream: each fix its own series, checkpatch-clean, to the upstream it belongs to; vendor code is read as a specification, never copied.

Why
: A fix kept in a fork helps one phone; a fix upstream helps every phone and stays maintained.

Ord
: 3

Rests on
: ideal-agent


<a id="no-manual-steps"></a>
### No manual steps outside tools

Project
: linux-phone-oco/docs

Summary
: What a person does twice becomes a command, a record or a test, so that bringing a phone up can run by itself; where hands or eyes are the measurement, the step is a witnessed test, said before and recorded.

Why
: The conveyor's point (the idea, section 03): the same known steps every time, by a person or an agent; manual_work counts what is still by hand and whether it is automated.

Ord
: 4

Rests on
: ideal-agent


<a id="rust-with-argenv"></a>
### Rust, with argenv

Project
: linux-phone-oco/docs

Summary
: linux-phone's tools are Rust, each declaring its command line and environment once with argenv.

Why
: One declaration gives the parser, the help, the man page and the completions, so they cannot disagree.

Ord
: 5

Rests on
: ideal-agent


<a id="self-explaining-structure"></a>
### A structure that explains itself

Project
: linux-phone-oco/docs

Summary
: Anyone, a person or an agent, knows where a thing is and why just by looking: one meaning per top-level folder with a README saying it, a short map at the top of every README, branch names that say whose and what, one home per kind of thing, and checks that refuse a thing in the wrong home.

Why
: The author, 2026-11-22: "currently all our repositories are a damn mess, agents create folders in root folder without trying to group them, to make sense of them, and without making them selfinformative, so that anyone humans or agents could make sense of it and know where things are just by looking at the structure." A place chosen by whoever creates the thing, with nothing tying it to a session or ending it, is how the mess grew (research structure-review-what-is).

Rests on
: 13,22,32,45


<a id="osfact-device"></a>
### device (osfact)

Project
: linux-phone-oco/lab-tools

Summary
: One product model that runs an image (google-walleye): its arch, [boot] with the dtb, [install], its kernel list, and the parts proven on it.

Why
: Word choice of decision 2026-11-30-osfact-declarations-stay-data-distribution-x-device (osfact/docs/design.md §1). Rejected: board (the chips base's word for the product), machine (Yocto's), host (NixOS's).

Rests on
: 23

About
: agnostic-layer


<a id="osfact-part"></a>
### part (osfact)

Project
: linux-phone-oco/lab-tools

Summary
: One declared unit of an image: what one piece of the system needs, listed once - kernel topics and fragments, overlays, firmware, packages and services by neutral name, files, health checks, needs, the proving run. Named by its place under parts/.

Why
: Word choice of decision 2026-11-30-osfact-declarations-stay-data-distribution-x-device (osfact/docs/design.md §1). Rejected: module (the kernel's), feature (docs' features; Yocto's switches), layer (lpoco's and Yocto's collections), component (docs' measured thing), unit, bundle, piece. Six other uses of part in our places: the author's choice, design note §9.

Rests on
: 23

About
: agnostic-layer


<a id="osfact-unproven-part"></a>
### unproven part

Project
: linux-phone-oco/lab-tools

Summary
: A part with no proving run (proven: Option<RunId> absent); it enters an image only when named.

Why
: Word choice of decision 2026-11-30-osfact-declarations-stay-data-distribution-x-device (osfact/docs/design.md §1). Rejected: try (in the labs a try is one attempt on the phone).

Rests on
: 23

About
: agnostic-layer


<a id="osfact-core-part"></a>
### core part

Project
: linux-phone-oco/lab-tools

Summary
: The part every image of a device takes: the base kernel config (the dtb stays in [boot]).

Why
: Word choice of decision 2026-11-30-osfact-declarations-stay-data-distribution-x-device (osfact/docs/design.md §1). Rejected: board (the chips base's word for the product), base (the distribution's base set).

Rests on
: 23

About
: agnostic-layer


<a id="osfact-distribution"></a>
### distribution (osfact)

Project
: linux-phone-oco/lab-tools

Summary
: An operating system as others make it, as one tree: format, names, init and base services, layout, release, mirror, keys, per-machine files, its own parts and variants. Written distro in keys and flags.

Why
: Word choice of decision 2026-11-30-osfact-declarations-stay-data-distribution-x-device (osfact/docs/design.md §1). Rejected: profile (OpenWrt: a device; mkosi: a variant; Gentoo: a policy; Nix: a user environment; sxmo-deviceprofiles), distro as the word (kept as the key only).

Rests on
: 23

About
: agnostic-layer


<a id="osfact-variant"></a>
### variant (osfact)

Project
: linux-phone-oco/lab-tools

Summary
: A distribution's variant: adds or leaves out its parts only, sets no value (variants/NAME.toml, named DISTRIBUTION/NAME).

Why
: Word choice of decision 2026-11-30-osfact-declarations-stay-data-distribution-x-device (osfact/docs/design.md §1). Rejected: profile (mkosi), flavour, based_on with overrides (inheritance).

Rests on
: 23

About
: agnostic-layer


<a id="osfact-image"></a>
### image (osfact)

Project
: linux-phone-oco/lab-tools

Summary
: One distribution (or variant) built for one device, named DISTRIBUTION@DEVICE: boot image, root, install.toml, the health checks to run. No file declares it.

Why
: Word choice of decision 2026-11-30-osfact-declarations-stay-data-distribution-x-device (osfact/docs/design.md §1). Rejected: build, target; not device.toml [images.NAME] (one boot image file, lpoco bringup's).

Rests on
: 23

About
: agnostic-layer


<a id="osfact-neutral-name"></a>
### neutral name

Project
: linux-phone-oco/lab-tools

Summary
: The word a part uses for a package or a service (usually upstream's project name), mapped by each distribution; unmapped, it is the distribution's own name, checked against its index.

Why
: Word choice of decision 2026-11-30-osfact-declarations-stay-data-distribution-x-device (osfact/docs/design.md §1). Rejected: token (lpoco-layer's map, folded into the distribution's names), any one distribution's name.

Rests on
: 23

About
: agnostic-layer


<a id="osfact-service"></a>
### service (osfact)

Project
: linux-phone-oco/lab-tools

Summary
: A long-running program the init starts, named neutrally; the distribution's init adapter enables it (OpenRC: the -openrc subpackage and a runlevel link; systemd: a preset).

Why
: Word choice of decision 2026-11-30-osfact-declarations-stay-data-distribution-x-device (osfact/docs/design.md §1). Rejected: an init script path (etc/runlevels/..., today's profile's form).

Rests on
: 23

About
: agnostic-layer


<a id="osfact-firmware"></a>
### firmware (osfact)

Project
: linux-phone-oco/lab-tools

Summary
: A blob the hardware loads, by its source: the device's own partitions (never packaged), a distribution's package, or a part's file.

Why
: Word choice of decision 2026-11-30-osfact-declarations-stay-data-distribution-x-device (osfact/docs/design.md §1). Rejected: blob, binary (no source said).

Rests on
: 23

About
: agnostic-layer


<a id="osfact-file"></a>
### file (osfact)

Project
: linux-phone-oco/lab-tools

Summary
: A file a part places in the root, by path, mode and content or source.

Why
: Word choice of decision 2026-11-30-osfact-declarations-stay-data-distribution-x-device (osfact/docs/design.md §1). Rejected: overlay (the lab's older word for a tree of files), conffile (Debian's, a package's).

Rests on
: 23

About
: agnostic-layer


<a id="osfact-health-check"></a>
### health check (osfact)

Project
: linux-phone-oco/lab-tools

Summary
: One check of lab-tools' health suite by its id, run after the install for every part of the image: a part's proof.

Why
: Word choice of decision 2026-11-30-osfact-declarations-stay-data-distribution-x-device (osfact/docs/design.md §1). Rejected: test (osfact's own tests), probe.

Rests on
: 23

About
: agnostic-layer


<a id="osfact-needs"></a>
### needs (osfact)

Project
: linux-phone-oco/lab-tools

Summary
: A part's list of the parts it pulls in, once each; a cycle is refused.

Why
: Word choice of decision 2026-11-30-osfact-declarations-stay-data-distribution-x-device (osfact/docs/design.md §1). Rejected: depends (packages' word), imports (NixOS), requires.

Rests on
: 23

About
: agnostic-layer


<a id="osfact-built"></a>
### built files (--built)

Project
: linux-phone-oco/lab-tools

Summary
: The kernel, ramdisk and dtb files an image is packed with, given as osfact pack --built DIR.

Why
: Word choice of decision 2026-11-30-osfact-declarations-stay-data-distribution-x-device (osfact/docs/design.md §1). Rejected: parts (the declared unit's word), artifacts.

Rests on
: 23

About
: agnostic-layer


<a id="osfact-package"></a>
### package (osfact)

Project
: linux-phone-oco/lab-tools

Summary
: A distribution's unit of installation in its format (apk, deb); a part names packages by neutral name, the distribution maps each to its own.

Why
: Word choice of decision 2026-11-30-osfact-declarations-stay-data-distribution-x-device (osfact/docs/design.md §1). Rejected: a part as a package (a part may later be packed as one; it is not one).

Rests on
: 23

About
: agnostic-layer
