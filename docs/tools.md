<!-- Generated from data/ by tad. Do not edit by hand. -->

# Tools

<a id="rust-ide-one"></a>
### rust-ide-one

Project
: grenudi/rust-ide-one

Models
: A Rust workspace's symbols, their references and definitions, types and diagnostics, as rust-analyzer knows them (one rust-analyzer per worktree, reading one settings file); rename as a workspace edit. Relations: a reference belongs to the symbol it refers to - two functions named read are two symbols; a diagnostic belongs to a file and a line

Ask
: The plugin rust-ide-one (/plugin marketplace add grenudi/rust-ide-one, then /plugin install rust-ide-one --marketplace grenudi/rust-ide-one): its MCP server `rust` answers tools/list (rename_symbol, references, definition, hover, diagnostics, edit_file); ask by position (hover/definition/rename_symbol; `references` by name failed where position worked, 2026-12-03). Claude Code's LSP tool reads the same rust-analyzer. A version: nix eval --raw .#packages.x86_64-linux.rust-analyzer-bare.version in the repository, or `~/.local/share/rust-ide-one/current/bin/rust-ide-analyzer --version`. The row names no version (flake.lock owns them). Not yet seen in a real model session: the lab CLI is not logged in.

Owner
: builder (rust-ide-one-builder)

About
: The composed Rust IDE: Zed, rust-analyzer and a bridge so agents rename and find references through rust-analyzer instead of grep; repository grenudi/rust-ide-one


<a id="osfact"></a>
### osfact

Project
: linux-phone-oco/lab-tools

Models
: part, tree (the root tree with its packages' scripts run), compose (device + distribution + parts resolved), composition (Composed: the parts in composed order with each one's packages and services in the distribution's names, each service's wiring - initsys::Wired, a link or a preset line - each file with mode and text, ramdisk, kernel asks, health ids), initsys (InitSystem: how each init, openrc or systemd, switches a neutral service on, and whether a built root has it switched on - switched_on; its read paths come with osfact-check-sees-a-distribution-gap), a file's reader (osfact-file-names-its-reader), a package format's adapter (apk, deb: pkgformat) with its installed-package database (database, installed: apk lib/apk/db/installed, dpkg var/lib/dpkg/status) and its repository index (pkgformat::Index: every name the unpacked index files given hold, a package or one it provides - index_names: deb Packages, apk APKINDEX; compose::not_in_index: each package the distribution or a part composed alone installs that no given index holds), a built root read without leaving it (root_tree::RootTree: a folder or a tar, links followed inside), verify (a built root's answers to its composition: verify::Line pass|fail per package, service, file and the os-release), declaration, distro profile, install plan, boot format (android-bootimg, avb, fdt), ramdisk. Relations: relations.rs (a profile's format has an adapter, a declaration's boot format has one and its device tree is among the parts, a plan's images match their sha256)

Ask
: Command: osfact compose --device F --distro F [--commons DIR] [--with PARTS] --format json (the resolved composition as JSON, shape osfact schema --kind composition; builds nothing, a refusal prints no data); osfact verify --root DIR|TARBALL (--composition FILE | --device F --distro F [--commons DIR] [--with PARTS]) (a built root against its composition: lines pass|fail TEST COMPONENT detail, TEST one of root-os-release, root-package, root-service, root-file; status 2 on any fail; reads only - a host test calls it once and reads its status); osfact check [--device F] [--distro F] [--plan F] [--built DIR] [--commons DIR] [--index FILES] (reads and composes, changes nothing; refusals name FILE: field: why; with --index, the unpacked index of every repository the distribution takes packages from, comma-separated, given and never fetched, a package none holds is refused naming who wants it); osfact schema --kind declaration|distro|install|part|composition (JSON Schema from the types); osfact pack|rootfs|ramdisk|init|install now ... (--dry-run lists without changing). Rust tests: the osfact crate at its release tag (osfact::composition::of, verify::root, root_tree::RootTree, compose, initsys::for_init, pkgformat::for_format, relations, part, distro). Never the parts' TOML or a root's files by grep

Owner
: builder

About
: os-factory: a device's installable image and its install command, from a device declaration, a distro profile and the parts; a Rust crate and command in lab-tools/osfact


<a id="lpoco-bringup"></a>
### lpoco-bringup

Project
: linux-phone-oco/lab-tools

Models
: The host side of a bring-up: the device's [boot] table (boot::Boot, osfact's) and the bring-up init made from its [boot.gadget], [[boot.start]] programs and hand_over. With hand_over = true the image's shell has switch_root ROOT COMMAND, the line image-install's switch-root handover sends: status 0 taken, 2 the init stays (why on stderr and the kernel log), 1 nothing was handed over

Ask
: lpoco-bringup --help; 'lpoco bringup initramfs init --device device.toml' writes the init; the switch_root contract is in bringup/README.md, 'Handing over to a root'; library lpoco_bringup (boot::read, init::make, image)

Owner
: builder

About
: lpoco-bringup, linux-phone-oco/lab-tools bringup/: boot images and the ramdisk's init, made, read and checked against the device's manifest
