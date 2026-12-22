# Tools and bundles

Asked for by the author on 2026-12-22 (turn 2026-12-22-235739). This page holds the rule and one drawing, for osfact and
lab-tools so far. The other tools (land, rhizoid, the conveyor, tad, ikb, argenv, rust-ide-one, ideal-agent) are not on it
yet: item tools-and-bundles-picture. What each crate is today, with the evidence: [lab-tools as it is](lab-tools-as-it-is.md).

## Two words

- **A tool** is a program or a library that does one job and can be used alone.
- **A bundle** is what puts several tools into someone's hands together: a package that depends on them, a plugin that
  carries them, a release that ships them under one version. It adds no job of its own.

A repository is neither. It is where tools are kept.

## The rule

> A tool does one job, reads and writes declared formats, and needs no bundle.
> A bundle may depend on tools. Two tools share a format, never each other's code.

The test is to take the bundle away: every tool in it still builds, runs and passes its tests.

## The drawing

As it is. An arrow says "is built with":

```
  attended --> manifest --> osfact  <-- layer, bringup, lab
  host ------> manifest                osfact = makes images + installs them + packs the layer
  lab --> ideal-agent
  the nearest thing to a bundle: one version (0.61.6) for eight crates, and the front door `lpoco`
```

As it should be, for osfact. A line of dots is a file, an arrow is "is built with":

```
  osfact ........ image-set.json ........ image-install
      \                                     /
       +------> image-set (the format) <---+

  manifest --> osfact, image-install     it checks device.toml, whose tables they own
  bringup  --> the boot image crate      no longer osfact whole
  layer    --> osfact                    open: see osfact's design
```

osfact's own design, with what changes for each phone: [osfact as tools that work
together](../../osfact/2026-12-23/interworkable-tools.md).

## Where the rule bends

| Case | What holds |
|---|---|
| two programs in Rust read one format | they share the crate that is the format; it has no behaviour |
| two tools need the same adapter | the adapter is a library below both |
| one file has tables of several owners (`device.toml`) | whoever checks the whole file depends on each owner; an owner reads its own tables and the file's header |
| several tools are released under one version | a fact of releasing, not a need. It does make a change in one a release of all |
| a front door runs `lpoco-NAME` | the door finds the tool by its name; the tool does not know the door. The name alone is no dependency |
| a tool runs another tool: lpoco-attended runs devlab and lpoco-bringup, devlab runs lpoco-bringup | allowed, by its command and its declared output. The tool says plainly when the other is missing, and its record names the need |
| a list of data names a tool: osfact's distribution files name the package `lpoco-health` | allowed: it is what an image holds, not what the tool needs |

One case is against the rule today: **lpoco-lab is built with ideal-agent's shell reader** (`devlab/src/guard.rs`). The reader
could be a library both stand on, and its owner has filed that (ideal-agent, item shell-reader-own-crate).

## How others say it

Nobody was found to say it in these words. The nearest are Martin's package principles (no cycles; depend toward what is
stable), Git's plumbing below its porcelain, and Debian's metapackages, which depend on tools and hold none. A small shared
crate is the usual way to break a cycle. Links: the sources of research osfact-as-tools-that-work-together.

## What holds it

A test in osfact fails when the making side names the installing side. When image-install is a crate, the compiler holds
that cut, and the test that osfact is built with no lpoco crate stays. For the other tools nothing holds it yet.

## Open

- Which bundle ships osfact and image-install, if any.
- Where the general rule lives, once the other owners' tools are drawn: the Top's to say.
