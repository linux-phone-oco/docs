#!/bin/bash
# usage: run.sh DISK NAME COMMANDS : start DISK in a private network whose one other end plays the lab machine; when the
# guest answers over ssh, run COMMANDS on the host's side (they call `g CMD`), then power it off. Times are seconds since qemu began.
set -u
V=/home/mll/.cache/agent-build/f8cf01/vm; Q=/nix/store/xpzp1g6k9328b96c8gwv16kkh5vpysh9-qemu-11.1.2/bin/qemu-system-aarch64
if [ "${IN_NS:-}" != 1 ]; then IN_NS=1 exec timeout -k 10s 28m unshare -Urnm --kill-child -- "$0" "$@"; fi
disk=$1; name=$2; commands=$3; R=$V/run-$name; rm -rf "$R"; mkdir -p "$R"
ip link set lo up; ip tuntap add tap0 mode tap; ip link set tap0 address ${MAC:-$(printf "02:%02x:%02x:%02x:%02x:%02x" $((RANDOM%256)) $((RANDOM%256)) $((RANDOM%256)) $((RANDOM%256)) $((RANDOM%256)))} up
t0=$(date +%s.%N); at() { awk -v a="$t0" -v b="$(date +%s.%N)" 'BEGIN{printf "%.1f", b-a}'; }
$Q -M virt -cpu max -smp 4 -m 2048 -display none -no-reboot -kernel "$V"/k/boot/vmlinuz-* -initrd "$V/initrd.gz" \
  -append "console=ttyAMA0 net.ifnames=0 loglevel=4 ${CMDLINE:-}" -drive if=none,id=d,format=raw,file="$disk" -device virtio-blk-pci,drive=d \
  -netdev tap,id=n,ifname=tap0,script=no,downscript=no -device virtio-net-pci,netdev=n,mac=52:54:00:44:00:01 \
  -serial file:"$R/console" -monitor unix:"$R/mon",server,nowait >"$R/qemu" 2>&1 & q=$!
printf '#!/bin/sh\n[ "$1" = bound ] && { ip addr add "$ip/24" dev tap0; echo "$ip from $serverid lease $lease" >%s; }\nexit 0\n' "$R/lease" >"$R/dhcp"; chmod +x "$R/dhcp"
"$V/host/lib/ld-musl-x86_64.so.1" "$V/host/bin/busybox" udhcpc -f -i tap0 -t 0 -T 1 -A 1 -s "$R/dhcp" >"$R/udhcpc" 2>&1 & d=$!
until [ -s "$R/lease" ] || ! kill -0 $q 2>/dev/null; do sleep 0.2; done; echo "lab machine's address after $(at) s: $(cat "$R/lease" 2>/dev/null)"
O="-F none -i $V/id -o UserKnownHostsFile=$R/known -o StrictHostKeyChecking=accept-new -o ConnectTimeout=5 -o BatchMode=yes"
g() { ssh $O root@172.16.44.1 "$@"; }
until g true 2>/dev/null || ! kill -0 $q 2>/dev/null; do sleep 0.5; done; echo "ssh by the key after $(at) s"
. "$commands"
g poweroff 2>/dev/null; for i in $(seq 90); do kill -0 $q 2>/dev/null || break; sleep 1; done; kill $q 2>/dev/null && echo "it did not power off in 90 s"; kill $d 2>/dev/null; wait 2>/dev/null; echo "off after $(at) s"
