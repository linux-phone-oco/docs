# The USB network gadget after the host restarts: the reproduction

Both phones went silent towards the lab machine after it restarted with the cable in. This folder holds the
test that reproduces it without a phone, its result, and where else the fault and its mend were looked for.
The finding is the research row `usb-gadget-stale-suspend`.

## Run it

On a build host; nothing is loaded on the host itself, the gadget and `dummy_hcd` live in a QEMU guest.
Needs `qemu-system-x86_64`, `pahole`, the kernel build tools and cargo. TREE is a kernel tree, OUT a build
folder outside it, LOGS any folder:

    ./build-kernel.sh TREE OUT 3          # gcc: LLVM= ./build-kernel.sh ...
    cargo build --release
    timeout 15m target/x86_64-unknown-linux-gnu/release/gadget-suspend-test \
        --kernel OUT/arch/x86/boot/bzImage --vmlinux OUT/vmlinux --logs LOGS

Exit 0 when every scenario's traffic arrives, 1 when one fails or its result line is missing, 2 when the
test could not run: the guest did not get to its end, or in the two fault scenarios the trace shows no
connect after a suspend without a resume between. `cargo test` checks these verdicts on captured lines.

| scenario | what the guest does |
|---|---|
| reset-while-suspended | host configures the gadget and binds no interface driver (altsetting 0), bus suspend, port reset with no resume, cdc_ether binds, traffic; then a suspend and resume alone, traffic again |
| unplug-while-suspended | the same with the port's power off and on in place of the reset |
| suspend-resume | control: suspend, resume, bind, traffic |
| suspend-with-traffic | control: link in use, real suspend, the gadget sends into it, resume, traffic |
| replug | control: traffic, port off and on, traffic |

## Result, 2026-12-29

Linux v7.3 (c03c1a14507d): the first two fail gadget-to-host, the three controls pass. With
`topic/u-ether-stale-suspend` (98c46d753b2f) all five pass, run twice; the unmended kernel built before
it failed the same two again afterwards.

surya's base (fd78d17954a8): the same two fail without the commit; with
`backport/u-ether-stale-suspend/fd78d17954a8` (86a88947c89c) all five pass.

Read by kprobes in the unmended guest, the reset scenario (`txstate` bit 0 is the queue stopped by the driver):

    gether_suspend:  is_suspend=0 txstate=0x0      the suspend at altsetting 0
    ecm_disable                                    the reset: no gether_disconnect follows
    gether_connect:  is_suspend=1 txstate=0x0      altsetting 1, the flag still set
    eth_start_xmit:  ret=0x10                      NETDEV_TX_BUSY, "Port suspended. Triggering wakeup"
    gether_resume:   is_suspend=1 txstate=0x1      the flag set and the queue stopped; traffic flows after

Nothing disables an endpoint or frees a request between the failure and the resume that mends it, so it is
the flag, not a stuck endpoint.

## Looked for, 2026-12-29

- linux-usb (patchwork.kernel.org): Malcolm Macdonald's "usb: gadget: u_ether: Clear stale is_suspend flag
  on connect", v1 2026-12-07, v2 2026-12-25 (message id
  `20261225-u_ether-stale-suspend-v2-1-4704321614a5@gmail.com`), state new, one Tested-by (dummy_hcd too).
  That is what the topic carries.
- Not applied in torvalds master (ec4bfec84a86), linux-next (742bc5bf1c12), usb-next and usb-testing
  (190437dbf86e), usb-linus (0c2bc7e77f8a), read as files.
- Android common kernels, u_ether.c and f_ecm.c: android-mainline (2b61eb911346), android15-6.6
  (1092b628660d), android16-6.12 (e7bfa0cef142), android17-6.18 (ec1328629824) have the same code, unmended;
  android14-6.1 (d183e54960ab) has no `is_suspend`.
- Found by web search, merged downstream on their own: rzxvx/Project-Cascadia pull 76 and
  denialwm/linux-perpetua pull 216, both clearing the flag in `gether_connect()`.
- Not searched: lore.kernel.org (its bot check), the stable queues, linux-usb mail that is not a patch.

## Not shown

- No phone ran the mended kernel.
- Only high speed. A SuperSpeed function suspend keeps the flag by the patch's own guard, and
  `reset_config()` in composite.c does not clear `func_suspended`: the review bot on v2 says a reset there
  can leave the link stuck the same way. Not reproduced.
- Only ECM calls `gether_suspend()` in this tree; NCM, EEM, RNDIS and subset share `gether_connect()` but
  were not run.
