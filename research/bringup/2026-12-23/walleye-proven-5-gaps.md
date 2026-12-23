# walleye: what a proven/5 still lacks (walleye coordinator, 2026-12-23, for one-flow-to-the-default)

Relayed by orchestration from lc-w-o's message, read from walleye's records; no run before the migration.

KERNEL - [lists.proven] (board, pmic-wdt, panel, mdss-reset, smmu identity, touch, pm-wakelocks, q6afe) plus topic/walleye-modem and topic/htc-radio-smem, which are proven only on the ufs-off modem lists (runs 42-46), never with display, touch and UFS in one kernel: one assemble of proven plus both, tagged int/walleye/proven/v7.3/5. Its build keeps its modules (walleye-proven-kernel-keeps-modules), so the image's module list and the Debian kernel .deb can carry them.

ROOT, parts/modem.toml (walleye-modem-on-composed-base) - today the modem userland is a static nix build in the ramdisk; the root needs it as packages or a part: rmtfs v1.3 with walleye's fsg_oem patch (upstream draft rmtfs-fsg-oem-for-wahoo), tqftpserv at eb4b9a0 or later, diag-router, qrtr-tools (qrtr-lookup; no userspace qrtr-ns, the kernel serves it), and the modem firmware path (the ramdisk carries /lib/firmware; the root would take it from the phone's own partitions). Missing with no design yet: nothing sets the modem online by itself - ModemManager never enables a sim-missing modem; run 46 set low-power then online from a procedure step. Needs a small boot-time service (an osfact part with a unit), or ModemManager past 1.24.2 (walleye-modemmanager-reads-mode-5).

CHARGER - ready: charger root 50fa1f0a (pack-charger-kept) is proven-4's root plus charger-online.sh, packed byte-for-byte from the kept packages; run 47 passed it.

GLASS READ AS A HEALTH CHECK, in place of a look - today a host procedure (glass-read-on-the-pixel-2.rs, run 52). On the phone: a tests/health/base check reading the encoder's vsync rate and the DSI and underrun error counts from debugfs while lit (debugfs mounted in the root). Later DCS 0x0A in our panel driver against stock's 0x9c (walleye-panel-power-mode-read). The CRC sign is not settled (walleye-glass-read-settles-the-crc).

BASE - proven/5 on the proven Alpine root (kept pins, only parts added) keeps the byte-for-byte proof; Debian comes as its own candidate after walleye-debian-root-boots-and-reports measures it against Alpine. The slot-a mark waits for the author's one question, as the decision says.
