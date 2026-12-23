# Tools and bundles

Asked for by the author on 2026-12-22 (turn 2026-12-22-235739). This page holds the rule and the drawing for all our
tools, then osfact and lab-tools closer up. The evidence: [lab-tools as it is](lab-tools-as-it-is.md) and [all our tools as
they are](all-tools-as-they-are.md).

## Two words

- **A tool** is a program or a library that does one job and can be used alone.
- **A bundle** is what puts several tools into someone's hands together: a package that depends on them, a plugin that
  carries them, a release that ships them under one version. It adds no job of its own.

A repository is neither. It is where tools are kept.

## The rule

> A tool does one job and needs no bundle. A bundle may depend on tools.
> A tool may stand on a library or a tool beneath it, by what that one offers and releases.
> Two tools side by side share a format, not each other's insides.

The test is to take the bundle away: every tool in it still builds, runs and passes its tests.

It binds all our code, so its home is the software canon: principle `a-tool-needs-no-bundle`. The first wording here said
"never each other's code". Testing it on all our tools changed that: nearly every one is built with argenv, and rightly so.

## All of it, in one drawing

As it is. Each line stands on the lines below it. `!!` marks what goes against the rule.

```
 BUNDLES     rust-ide-one      ideal-agent           idealkb         lpoco family        the lab machine's
 put tools   (package)         (agent plugin)        (base layer)    !! not declared:    list of pins
 in hands                      !! land is inside,                    its list is inside  (not called a bundle)
                                  not a tool alone                   the tool lpoco-host
 ------------------------------------------------------------------------------------------------------------
 TOOLS       rust-ide-*        guard, hooks          ikb             lpoco-lab, bringup, attended, host,
 do one      programs          land                   |              layer, health, tone, osfact
 job each                       ^                     v                 |
             rhizoid            |                    tad                |
             conveyor           +--------- !! lpoco-lab is built -------+
                                              with all of ideal-agent
 ------------------------------------------------------------------------------------------------------------
 LIBRARIES   argenv (what a program can be asked)        schema-from-types (what a data file may say)
```

As it should be:

```
 BUNDLES     rust-ide-one      ideal-agent           idealkb         lpoco               the lab machine's pins
             a package         skills, roles, hooks  a base layer    a declared list
                |                 |                     |               |
                v                 v                     v               v            a bundle points down, only down
 ------------------------------------------------------------------------------------------------------------
 TOOLS       rust-ide-*        land (?) guard        ikb --> tad     osfact ... image-set.json ... image-install
             rhizoid  conveyor                                       bringup   lab   attended   host   layer   health
 ------------------------------------------------------------------------------------------------------------
 LIBRARIES   argenv    schema-from-types    shell reader    boot image    image-set
```

Dots are a file that two tools share. `(?)`: whether land becomes a tool of its own is its owner's to say.

## What should change, and whose it is

| Sign | Owner | Filed as |
|---|---|---|
| lpoco-lab is built with all of ideal-agent for two functions | ideal-agent | shell-reader-own-crate, in its base |
| `land` comes only with all of ideal-agent; many tools and every session use it | ideal-agent | upstream item land-is-a-tool-alone |
| ikb is built with one tad and runs another | ideal-knowledge-base | upstream item ikb-one-route-to-tad |
| tad's pin mover reads ikb's pin: a tool that knows its user | tad | upstream item tad-mover-knows-ikb |
| the lpoco family's list is typed inside lpoco-host | lab-tools | item family-list-declared |
| the phone's lock is taken by lpoco-lab only, though osfact changes the phone too | lab-tools | item phone-lock-is-a-format |
| lpoco-lab `flash` also makes and writes images | lab-tools | item lab-flash-is-two-jobs |

## osfact and lab-tools closer up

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
| a tool runs another tool: attended runs devlab and bringup, lpoco-host runs land, ikb runs tad | allowed, by its command and its declared output. The tool says plainly when the other is missing, and its record names the need |
| a tool stands on a library: nearly all on argenv, ikb on tad's | allowed: it is beneath, and taken by what it offers at a release. One route only: built with it or run by its command, not both |
| a bundle has programs of its own (rust-ide-one) | allowed while they only make the parts into one. Once somebody else needs one, it is a tool |
| a bundle nobody declared (the lpoco family) | declare it: a list outside every tool in it, so that a new member changes no tool |
| a list of data names a tool: osfact's distribution files name the package `lpoco-health` | allowed: it is what an image holds, not what the tool needs |

The cases against the rule today are in "What should change" above.

## How others say it

Nobody was found to say it in these words. The nearest are Martin's package principles (no cycles; what is reused alone is
released alone; a need for a package is a need for everything in it), Git's plumbing below its porcelain, and Debian's metapackages, which depend on tools and hold none. A small shared
crate is the usual way to break a cycle. Links: the sources of research osfact-as-tools-that-work-together.

## What holds it

A test in osfact fails when the making side names the installing side. When image-install is a crate, the compiler holds
that cut, and the test that osfact is built with no lpoco crate stays. For the other tools nothing holds it yet. A check could read each Cargo file and
refuse a tool that names a bundle, once the bundles are declared.

## Open

- Which bundle ships osfact and image-install, if any.
- Whether `land` becomes a program of its own. ideal-agent turned a second program down on 2026-12-09, before this rule.
- Whether the lab machine's pins are to be called a bundle.
