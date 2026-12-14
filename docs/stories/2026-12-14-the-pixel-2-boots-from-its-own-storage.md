---
title: "The Pixel 2 boots our Linux from its own storage"
description: "A story of the linux-phone-oco run of 12-14 December 2026: mainline Linux read, booted and safely fell back on a 2017 Pixel 2's own UFS storage."
---

# The Pixel 2 boots our Linux from its own storage

*A story of one run of [linux-phone-oco](https://github.com/linux-phone-oco), 12–14 December 2026. The living version is [on GitHub, in the project's docs](https://github.com/linux-phone-oco/docs/blob/main/docs/stories/2026-12-14-the-pixel-2-boots-from-its-own-storage.md); later stories follow it in [the stories folder](https://github.com/linux-phone-oco/docs/tree/main/docs/stories).*

## Why a 2017 phone

Phones stop getting updates long before they stop working. Android on a phone runs on a kernel the vendor forked years ago and then left behind. Mainline Linux is the kernel everyone else shares, and it keeps getting fixes. linux-phone-oco works to make phones run mainline Linux as well as they run Android, one part of the phone at a time, with every step tested and recorded. The Google Pixel 2 ("walleye", 2017) is one of its test phones.

Until this run, our Linux on the Pixel 2 only ever ran from memory: a cable sent it to the phone at each start, and the phone forgot it at the next. **The UFS stage** is the step where Linux uses the phone's own storage chip, its UFS, to read from it and then to start from it, with no cable sending the system. It matters because a phone that cannot start from its own storage is a lab toy, not a phone.

## The three proofs

The author gave one go for the whole stage, with firm bounds: never touch the bootloader or the partition table, never erase, and make every start a one-time try that returns to Android by itself ([the go and its bounds](https://github.com/linux-phone-oco/google-walleye-lab/blob/main/docs/backlog.md#walleye-ufs-on-the-base-stage-go)). The Pixel 2 has two copies of its system, slot **a** and slot **b**. Android lives on **b**. We only ever wrote to **a**, the spare.

```mermaid
timeline
    title The UFS stage on the Pixel 2
    3 Dec : Run 35 - Linux reads the phone's UFS, writing nothing
    12 Dec : Lanes resume - step 2 can't be one command yet, osfact learns to install
    13 Dec : The mount is proven in an emulator first
            : Run 38 - our system starts from the phone's own storage
    14 Dec : Run 39 - a failed start falls back to Android by itself, in 205 s
            : The stage is done - the lanes pause at a stable point
```

1. **It reads (run 35, 3 December).** Our Linux, still started from memory, read the whole UFS chip and its partitions, and wrote nothing. The health checks passed, including a long sustained read that had stalled earlier kernels ([run 35](https://github.com/linux-phone-oco/google-walleye-lab/pull/1870)). That was where this run began.

2. **It boots from the phone (run 38, 13 December).** Our system was written to the spare slot, `system_a`, and its start image to `boot_a`. Each write was read back and compared before anything went further. The phone started from slot a, mounted our system read-only, with a layer in memory on top so that nothing on the chip changes while it runs, and handed over to it. The phone answered over the network and ran its own health suite, and the run brought it back to Android without anyone touching it ([run 38](https://github.com/linux-phone-oco/google-walleye-lab/pull/1948), [what it read](https://github.com/linux-phone-oco/google-walleye-lab/tree/main/research/walleye-bootimage/2026-12-13-proven-4-lease-run-38-step-2)).

3. **A failed start falls back by itself (run 39, 14 December).** The last bound needed proof too: if our system fails to start, does the phone really go back to Android on its own? We started slot a and then deliberately sent nothing. The bootloader counts the tries of a slot nobody has confirmed as good. When the try ran out, it marked slot a unbootable and started Android on slot b, 205 seconds later, with nobody touching the phone ([run 39](https://github.com/linux-phone-oco/google-walleye-lab/pull/1960), [its record](https://github.com/linux-phone-oco/google-walleye-lab/blob/main/docs/research.md#slot-fallback-run-39)).

```mermaid
flowchart LR
    BL["Bootloader<br/>(never touched)"]
    B["Slot b: Android<br/>current, marked good"]
    A["Slot a: our Linux<br/>written, read back,<br/>never marked good"]
    OK["Our system runs:<br/>health suite reports"]
    BACK["The way back:<br/>to the bootloader,<br/>Android's slot set again"]
    BL -- "a one-time try" --> A
    A -- "starts" --> OK
    OK --> BACK
    BACK --> B
    A -- "fails to start:<br/>the try runs out" --> BL
    BL -- "falls back by itself" --> B
```

Through all three, nothing irreversible was done. Only the spare slot's two partitions were ever written. Slot a was never marked as good: that would be the author's own yes, and only when our system is meant to become the phone's default ([decision](https://github.com/linux-phone-oco/google-walleye-lab/blob/main/docs/decisions.md#2026-12-13-slot-a-stays-unmarked)). Android was never harmed and is still the phone's own system.

## The tools that made it safe

Most of the run went into making the step safe and repeatable, not into the step itself.

- **osfact learned to install what a phone declares.** Each phone's lab describes, in one file, how a system reaches it: which partitions to write and how to start them. At the start of the run, osfact, the project's tool that builds and installs these systems, could read that description but could only start a system from memory. Over three days it learned to carry it out: write and read back, start the slot it wrote, enter a system that lives on a partition, say why a hand-over failed, and report a slot's remaining tries ([lab-tools #796](https://github.com/linux-phone-oco/lab-tools/pull/796), [#799](https://github.com/linux-phone-oco/lab-tools/pull/799), [#803](https://github.com/linux-phone-oco/lab-tools/pull/803), [#807](https://github.com/linux-phone-oco/lab-tools/pull/807), [#811](https://github.com/linux-phone-oco/lab-tools/pull/811)). Each gap the phone's work found went to the tool's owner, instead of being patched around in the phone's lab.
- **An emulator first.** Before the phone, the exact commands osfact would send were run in QEMU against the phone's own start image and our system. A deliberately wrong option made the test fail, which shows it can fail ([the QEMU proof](https://github.com/linux-phone-oco/google-walleye-lab/pull/1941)).
- **One keeper and a lease.** Only one session, the keeper, may change the phone, and only through these tools. While a plan runs, the lab holds a lease on the phone. If the lab goes quiet, the phone restarts by itself, so it is never left stuck halfway.
- **A run stops cleanly.** When the author needed to reboot the lab machine mid-run, the keeper stopped the step 17 seconds in, before anything was written, and left the phone in Android ([run 37](https://github.com/linux-phone-oco/google-walleye-lab/pull/1944)).

## How the work is run

The work is done by AI agents, one at a time: a coordinator for each phone keeps its queue, builders make the tools, and a keeper runs each change on the phone. The author gives a go for each stage and draws its bounds, and the agents settle everything else by research and recorded decisions. Every decision, try and result is a record in the project's [knowledge base](https://github.com/linux-phone-oco/docs), landed through checks. How they work: [the ways](https://github.com/grenudi/ideal-agent).

## What we don't know yet

- **Why Android says "watchdog".** After the fall-back, Android reports its last restart as a watchdog reset. It may be the bootloader's own way of ending a try, or something our system did. Not known yet.
- **Whether slot a starts again.** The bootloader marked slot a unbootable when its try ran out. A later write to the slot should clear that, but it hasn't been tried.
- **The real UFS under long use.** Our system ran from the chip read-only, for minutes. Writing to it, and running for days, are later steps.

## What's next, after the pause

- **Kernel tooling,** now unblocked: checks that every change headed upstream meets the kernel's own rules before it is sent.
- **The health suite in Rust:** the phone's last shell-script checks become proper tests.
- **The UFS driver brought in line with Android's,** including newer upstream work on its speed modes.
- **The next parts of the phone:** the modem, audio, and the rest, each one at a time on the proven base.
