<!-- Generated from data/ by tad. Do not edit by hand. -->

# Tools

<a id="osfact"></a>
### osfact

Project
: linux-phone-oco/lab-tools

Models
: part, tree (the root tree with its packages' scripts run), compose (device + distribution + parts resolved), initsys (InitSystem: how each init, openrc or systemd, switches a neutral service on; its read paths come with osfact-check-sees-a-distribution-gap), a file's reader (osfact-file-names-its-reader), a package format's adapter (apk, deb: pkgformat) and its package database (when its item lands), declaration, distro profile, install plan, boot format (android-bootimg, avb, fdt), ramdisk. Relations: relations.rs (a profile's format has an adapter, a declaration's boot format has one and its device tree is among the parts, a plan's images match their sha256)

Ask
: Rust tests: the osfact crate at the pinned tag (osfact::compose, initsys::for_init, relations, part, distro). Command: osfact check [--device F] [--distro F] [--plan F] [--built DIR] [--commons DIR] (reads and composes, changes nothing; refusals name FILE: field: why); osfact schema --kind declaration|distro|install|part (JSON Schema from the types); osfact pack|rootfs|ramdisk|init|install now ... (--dry-run lists without changing). Not yet at the tag: compose --format json (osfact-composition-as-data), verify --root (osfact-verify-root); until they land, ask the crate, not the parts' TOML by grep

Owner
: builder

About
: os-factory: a device's installable image and its install command, from a device declaration, a distro profile and the parts; a Rust crate and command in lab-tools/osfact, tag osfact-v0.30.2
