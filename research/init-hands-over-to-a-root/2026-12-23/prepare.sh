#!/bin/sh
# usage: prepare.sh OUT KERNEL SMALL_RAMDISK PACKED_ROOT LPOCO_BRINGUP PETTER IMAGE_INSTALL
# Everything a virtual machine run needs, in the folder OUT, from the phone's own inputs:
#   KERNEL         the phone's kernel (Image.gz), with e1000, 8250 PCI and PL011 built in
#   SMALL_RAMDISK  the phone's packed small ramdisk (gzip cpio), used whole
#   PACKED_ROOT    the packed root's folder: root.tar.gz, boot.img and the install.toml the phone's plan is
#   LPOCO_BRINGUP  the lpoco-bringup whose init is proven
#   PETTER         the released lpoco-lease-petter the phone's ramdisk holds
#   IMAGE_INSTALL  the released image-install that drives the run
# What differs from the phone is only what is beside this script: device.toml (the phone's boot tables with
# hand_over = true and --root for the petter), three files laid over the ramdisk (the init of that device.toml, and a
# wrapper that gives the machine the names the phone has), a stand-in fastboot and back_on, and the plan's edits below.
set -eu
here=$(dirname "$(realpath "$0")")
mkdir -p "$1"
out=$(realpath "$1")
kernel=$2 small=$3 packed=$(realpath "$4") bringup=$(realpath "$5") petter=$6 image_install=$7
mkdir -p "$out/bin" "$out/overlay"
cp "$kernel" "$out/Image.gz"
cp "$packed/root.tar.gz" "$packed/boot.img" "$out/"
cp "$image_install" "$here/fastboot" "$here/back-on" "$out/bin/"
cp "$here/vm.sh" "$out/"
cp "$here/device.toml" "$here/petter-wrapper" "$out/overlay/"
cp "$petter" "$out/overlay/petter.real"
chmod +x "$out/bin/fastboot" "$out/bin/back-on" "$out/vm.sh"

printf '%s\n' 'dir /bin 755 0 0' 'file /init init 755 0 0' \
    'file /bin/lpoco-lease-petter petter-wrapper 755 0 0' 'file /bin/petter.real petter.real 755 0 0' >"$out/overlay/spec"
(
    cd "$out/overlay"
    "$bringup" initramfs init --device device.toml --net 44 --out init
    "$bringup" initramfs build --spec spec --out overlay.cpio
)
# the kernel unpacks one archive after the other, a later file over an earlier one
cat "$small" "$out/overlay/overlay.cpio" >"$out/ramdisk.gz"

# the plan: the phone's, with its files here, the stand-in back_on, and a longer wait for the shell (no USB controller:
# the init waits 60 s for one before telnetd)
sed -e "s#^file = \".*/\([^/]*\)\"#file = \"$out/\1\"#" -e 's#^wait = 60$#wait = 240#' \
    -e "s#^back_on = .*#back_on = [\"$out/bin/back-on\"]#" "$packed/install.toml" >"$out/plan.toml"
# held: the check also stays until 300 s of uptime, past the petter's 180 s window (the plan's waits must sum under its
# hard limit, 900 s); the run then takes the machine back
sed -e 's#"$(wc -l < /proc/swaps)" -le 1"""#"$(wc -l < /proc/swaps)" -le 1 \&\& while [ "$(cut -d. -f1 /proc/uptime)" -lt 300 ]; do sleep 5; done"""#' \
    -e 's#^check_wait = .*#check_wait = 380#' "$out/plan.toml" >"$out/held.toml"
# let-go: the run ends in the root and nothing renews the lease any more
sed -e 's#^after = "way-back"$#after = "stay"#' "$out/plan.toml" >"$out/let-go.toml"
grep -q 'lt 300' "$out/held.toml"
grep -q '^after = "stay"$' "$out/let-go.toml"
sha256sum "$out/overlay/init" "$out/ramdisk.gz" "$out/root.tar.gz" "$out/overlay/petter.real" >"$out/inputs.sha256"
