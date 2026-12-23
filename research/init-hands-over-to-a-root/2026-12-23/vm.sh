#!/bin/sh
# usage: vm.sh NAME held|let-go   (run the copy prepare.sh put in its OUT folder)
# image-install runs that plan against a virtual machine that stands in for the phone, in a private network of its own
# (no root, no way to a real phone). Read back into run-NAME/: image-install.log, the console, the watchdog's pets
# counted each second, root.txt (what the root shows over ssh) and summary. Ends when the machine has ended.
set -u
V=$(dirname "$(realpath "$0")")
if [ "${IN_NS:-}" != 1 ]; then IN_NS=1 exec timeout -k 10s 22m unshare -Urnm --kill-child -- "$0" "$@"; fi
name=$1; R=$V/run-$name; rm -rf "$R"; mkdir -p "$R"
cp "$V/$2.toml" "$R/install.toml"   # image-install writes its own log beside the plan
key=$(sed -n 's/^key = "\(.*\)"$/\1/p' "$R/install.toml")
ip link set lo up
ip tuntap add tap0 mode tap
ip addr add 172.16.44.2/24 dev tap0
ip link set tap0 up
export VM_DIR="$V" VM_RUN="$R" XIAOMI_SURYA_SERIAL=vm PATH="$V/bin:$PATH"
: > "$R/pets"
t0=$(date +%s)
# one line a second: seconds since the run began, bytes the watchdog has been written
( while :; do echo "$(($(date +%s) - t0)) $(stat -c %s "$R/pets")"; sleep 1; done ) > "$R/pets.seconds" 2>/dev/null &
sampler=$!
g() {
    ssh -F /dev/null -i "$key" -o IdentitiesOnly=yes -o BatchMode=yes -o ConnectTimeout=5 \
        -o StrictHostKeyChecking=no -o UserKnownHostsFile=/dev/null -o LogLevel=ERROR root@172.16.44.1 "$@"
}
(
    until g true 2>/dev/null; do sleep 3; done
    g 'echo "uptime $(cut -d. -f1 /proc/uptime)"; echo "pid 1: $(cat /proc/1/comm)"; findmnt -rno TARGET,FSTYPE / /run /proc /sys /dev
       dmesg | grep -E "lpoco-lease-petter|switch_root|VM: "
       p=$(pgrep -x petter.real); echo "petter pid $p, started at $(($(cut -d" " -f22 /proc/$p/stat) / 100)) s of uptime: $(tr "\0" " " < /proc/$p/cmdline)"; ls -l /proc/$p/fd | grep watchdog
       pgrep -a "telnetd|udhcpd"; ps -eo pid,ppid,comm | awk "\$2==1 && \$3 ~ /^(init|sh)$/"'
    while g 'echo "uptime $(cut -d. -f1 /proc/uptime) lease $(cat /run/surya/lease 2>/dev/null) $(systemctl is-system-running)"
             dmesg | grep -E "lpoco-lease-petter" | tail -n 1' 2>/dev/null; do sleep 20; done
) > "$R/root.txt" 2>&1 &
observer=$!
"$V/bin/image-install" run now --plan "$R/install.toml" > "$R/image-install.log" 2>&1
echo "image-install ended $? after $(($(date +%s) - t0)) s" >> "$R/image-install.log"
if [ -s "$R/qemu.pid" ]; then
    while kill -0 "$(cat "$R/qemu.pid")" 2>/dev/null; do sleep 1; done
fi
echo "machine ended after $(($(date +%s) - t0)) s" >> "$R/image-install.log"
kill $sampler $observer 2>/dev/null
wait 2>/dev/null
awk '{ if ($2 != n) { if (at != "" && $1 - at > max) max = $1 - at; at = $1; n = $2 } }
     END { print "longest wait between pets " max " s; " n " bytes written, the last at run second " at }' "$R/pets.seconds" > "$R/summary"
