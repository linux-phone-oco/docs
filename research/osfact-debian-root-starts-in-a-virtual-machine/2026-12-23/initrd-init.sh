#!/bin/busybox sh
# the virtual machine's own start: the four modules Debian's kernel keeps apart, then the root as it was packed
/bin/busybox mount -t proc proc /proc; /bin/busybox mount -t sysfs sysfs /sys; /bin/busybox mount -t devtmpfs dev /dev
for m in failover net_failover virtio_net virtio_blk; do /bin/busybox insmod /m/$m.ko || echo "NOT LOADED $m"; done
n=0; while [ ! -b /dev/vda ] && [ $n -lt 50 ]; do /bin/busybox usleep 100000; n=$((n+1)); done
/bin/busybox mount -t ext4 -o rw /dev/vda /root || { echo "NO ROOT"; /bin/busybox poweroff -f; }
/bin/busybox umount /proc /sys /dev; exec /bin/busybox switch_root /root /sbin/init
