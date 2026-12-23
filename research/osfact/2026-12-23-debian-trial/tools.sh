set -eu; umask 022; P=$1; X=$P/tools; mkdir -p $X; tar -xzf $2/base/*.tar.gz -C $X --exclude=./dev --exclude='dev/*'
mkdir -p $X/proc $X/dev $X/sys $X/debs; mount --rbind /proc $X/proc; mount --rbind /dev $X/dev
while read -r n v; do awk -v n=$n '{k=split($3,a,"/"); if (index(a[k], n"_")==1 && a[k] ~ /_(amd64|all).deb$/) print $3}' $3; done < $4 | sort -u | while read -r f; do cp $2/$f $X/debs/; done
ls $X/debs | wc -l
chroot $X /usr/bin/env -i PATH=/usr/sbin:/usr/bin DEBIAN_FRONTEND=noninteractive dpkg -i --force-depends -R /debs > $P/tools.log 2>&1 || { tail -5 $P/tools.log; exit 1; }
rm -rf $X/debs; chroot $X /usr/bin/env -i PATH=/usr/sbin:/usr/bin sh -c 'dpkg --audit; mmdebstrap --version; apt-get check'
