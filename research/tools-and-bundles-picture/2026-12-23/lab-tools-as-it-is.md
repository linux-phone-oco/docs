# osfact and lab-tools as they are: the first part of the tools-and-bundles picture

What each crate of `linux-phone-oco/lab-tools` is, needs and is shipped by, read at `add64961` on 2026-12-23. It describes
what is and proposes nothing. The other tools (land, rhizoid, the conveyor, tad, ikb, argenv, rust-ide-one, ideal-agent and
the rest) are not drawn yet. Read from `cargo metadata`, a text search of the sources, `release-plz.toml` and
`assets.yml`; a use through a re-export would not show in the search.

## Six things under one name

| Kind | In lab-tools |
|---|---|
| repository | one: lab-tools |
| crate | eleven, below; plus `parts/`, which is data |
| command | `lpoco`, `lpoco-attended`, `lpoco-bringup`, `lpoco-health`, `lpoco-host`, `lpoco-lab` (also `devlab`), `lpoco-layer`, `lpoco-manifest`, `lpoco-tone` (also `tone`), `ffs-acm`, `restart2`, `console-scale`, `osfact` |
| package (apk, deb) | sources in `packaging/`: lpoco-health, lpoco-console-scale, and neard, which is not ours |
| shared version | one for eight crates (0.61.6): lpoco, health, bringup, lab, tone, host, ffs-acm, layer. Own versions: osfact 0.46.0, manifest 0.66.0, attended 0.47.43 |
| bundle | none declared. The nearest are the shared version and the `lpoco` command, which runs `lpoco-NAME` |

## The crates

"Needs" are crates of ours linked as code. Outside programs are those started by name in the crate's `src/`.

| Crate | Its job in its own words | Needs | Starts |
|---|---|---|---|
| osfact | an installable image and its install command, for a device | none | fastboot, mount, tar, gzip, git, chmod, sh |
| lpoco-manifest | `device.toml` declared once: its types and schema | **osfact** | - |
| lpoco-layer | a device layer packed as distribution packages | manifest, **osfact** | tar |
| lpoco-bringup | boot images made, read and checked against the manifest | manifest, **osfact** | git, id, nix-store |
| lpoco-lab | reach a phone, try a kernel, test | manifest, host, tone, **osfact**, **ideal-agent** (git, pinned) | **lpoco-bringup** (from its MCP server), adb, fastboot, git, gh, land, tad, systemctl and others |
| lpoco-host | the lab machine prepared from declarations | manifest | git, gh, land, systemctl, sh |
| lpoco-attended | an attended procedure as named steps | manifest | **devlab**, **lpoco-bringup**, sh, curl, ps, pgrep, pkill, kill |
| lpoco-health | the suite the phone runs on itself | tone | systemctl, dmesg, logger, hciconfig, sh |
| lpoco-tone | a test tone made and found | none | - |
| lpoco-ffs-acm | helpers that run on the phone | none | - |
| lpoco | the front door | none in code; finds `lpoco-NAME` when run | - |

```
osfact <--- manifest <--- attended
  ^            ^  ^------ host <--- lab ---> ideal-agent
  |            |                     |
  +-- layer ---+                     +---> tone <--- health
  +-- bringup -+
  +-- lab -----+          (lpoco and ffs-acm stand alone)
```

## What is taken from osfact

| By | What |
|---|---|
| manifest | `declaration` (check, InstallTables, Identity, DeclaredImage, Sha), `part::PartName`, `lease::Lease`, `layer::Layer` |
| layer | `nfpm`, `distro` (Package, Profile, FirmwareKind, InitramfsTool), `initsys::for_init`, `mechanism` |
| bringup | `boot` (format, Boot, Finding, Verdict), `android_bootimg` |
| lab | `declaration::check`, `previous_form` |

## Who ships what

- `assets.yml` attaches seven programs to one `lpoco-v` release: lpoco, lab, bringup, health, host, tone, layer; osfact to its
  own `osfact-v` release. The build line read there names neither attended, manifest nor ffs-acm.
- The shared version's change log includes osfact, by decision 2026-11-28-every-family-member-includes-osfact: a change in osfact
  releases all eight.
- `lpoco host prepare` fetches the programs at their pins, else builds them with cargo.

## Where the rule meets the code

The rule to test: a bundle may depend on a tool, a tool never on a bundle, and two tools share a declared format, not code.

1. **The format lives in the tool.** manifest defines `device.toml` for everyone and takes types from osfact, so host and
   attended build osfact although neither names it. The leases and install tables are part of what it takes.
2. **Three tools take osfact's insides, not a format:** layer, bringup and lab.
3. **lab depends on ideal-agent,** for its shell reading in `devlab/src/guard.rs`. If ideal-agent is a bundle, this is a tool that
   depends on one.
4. **One version for eight tools** makes a release of one a release of all: the bundle's bond laid on the tools.
5. **Two tools start other tools by name:** attended runs devlab and lpoco-bringup (`attended/src/lib.rs`), and lab's MCP server runs
   lpoco-bringup (`devlab/src/mcp.rs`). No code is shared, but neither works alone. Added after the first version, which
   searched only for names written at the call.
6. **Already as the rule wants:** tone, ffs-acm, osfact and the front door need no crate of ours. osfact depends on no lpoco crate;
   its other side, what it does to devices, is its own redesign's question.

## Not known yet

- What each command does beyond its own description: whether lab, bringup and osfact do one job or several.
- Users outside: which commands the labs, `device-template` and the timers call, and at which pins. All three name lpoco or osfact in their
  files; surya-lab's `procedures/steps` is a crate of its own.
- Every tool outside lab-tools.
- How others state the rule.
