set -eu; umask 022; P=$1; name=$2; n=$3; X=$P/tools; W=$P/run-$name-$n; mkdir -p $W
mount --rbind $X $X; mount --rbind /proc $X/proc; mount --rbind /dev $X/dev; mount -t tmpfs tmpfs $X/tmp; mount -t tmpfs tmpfs $X/mnt
mkdir -p $X/mnt/repo $X/mnt/out; mount --bind $P/repo $X/mnt/repo; mount --bind $P/out $X/mnt/out; cp $P/prefs $X/mnt/prefs
mount -t binfmt_misc binfmt_misc /proc/sys/fs/binfmt_misc
m='\x7fELF\x02\x01\x01\x00\x00\x00\x00\x00\x00\x00\x00\x00\x02\x00\xb7\x00'; k='\xff\xff\xff\xff\xff\xff\xff\x00\xff\xff\xff\xff\xff\xff\xff\xff\xfe\xff\xff\xff'
printf '%s' ":osfact-aarch64:M::$m:$k:$P/qemu-aarch64:F" > /proc/sys/fs/binfmt_misc/register
inc=systemd-sysv; hook=(); more=(); src='deb [check-valid-until=no] copy:///mnt/repo trixie main'
if [ $name = testing ]; then inc=$inc,tqftpserv,iio-sensor-proxy,libssc2; hook=(--setup-hook='cp /mnt/prefs "$1"/etc/apt/preferences.d/named-from-testing'); more=("deb [check-valid-until=no] copy:///mnt/repo testing main"); fi
chroot $X /usr/bin/env -i PATH=/usr/sbin:/usr/bin HOME=/root SOURCE_DATE_EPOCH=1797552000 mmdebstrap --mode=root --variant=minbase --architectures=arm64 --skip=check/qemu --include=$inc "${hook[@]}" trixie /mnt/out/$name-$n.tar "$src" "${more[@]}"
