set -e
W=$PWD; A="$W/tools/sbin/apk.static --keys-dir $W/keys/usr/share/apk/keys --no-cache --no-interactive --arch x86_64 -X https://dl-cdn.alpinelinux.org/alpine/v3.24/main -X https://dl-cdn.alpinelinux.org/alpine/v3.24/community"
NEWER="-X https://dl-cdn.alpinelinux.org/alpine/edge/main"
BASE="alpine-base openssh e2fsprogs eudev dbus dbus-openrc modemmanager modemmanager-openrc dnsmasq dnsmasq-openrc"
rm -rf a a2 b c j k; mkdir a a2 j k
export SOURCE_DATE_EPOCH=1767225600 TZ=UTC LC_ALL=C
umask 022
versions() { grep -E '^(P|V):' $1/lib/apk/db/installed | paste - - | sed 's/P://; s/\tV:/=/'; }
order() { grep -o 'Installing [^ ]*' $1 | grep -v osfact-pins; }
same() { rm -f $2/var/log/apk.log $2/lib/apk/db/lock $2/etc/machine-id; diff -r --no-dereference $1 $2 >/dev/null 2>&1 && (cd $1 && find . -printf '%p %u:%g %m %l\n' | sort) > l1 && (cd $2 && find . -printf '%p %u:%g %m %l\n' | sort) > l2 && diff l1 l2 > ldiff && echo "the same tree (contents, owners, modes, links)" || { echo DIFFERENT; diff -rq --no-dereference $1 $2 | head -5; head -5 ldiff; }; }
echo "== a: unpinned, scripts run, the release's index"
$A --root a --initdb add $BASE >a.log 2>&1
versions a > pins.txt; echo "packages: $(wc -l < pins.txt)"
echo "== a2: the same again (what two unpinned installs differ in, but etc/machine-id)"
$A --root a2 --initdb add $BASE >a2.log 2>&1
cp -a a a.kept; rm -f a/var/log/apk.log a/etc/machine-id
same a a2
echo "== j: the world written first (the base set, the order of the arguments), then every pin on a virtual package; index with newer releases"
mkdir -p j/etc/apk; printf '%s\n' $BASE > j/etc/apk/world
$A $NEWER --root j --initdb add --virtual .osfact-pins $(sort pins.txt) >j1.log 2>&1 || { tail -5 j1.log; exit 1; }
order a.log > oa; order j1.log > oj; diff oa oj >/dev/null && echo "install order: the unpinned install's" || echo "install order: differs"
$A $NEWER --root j del .osfact-pins >j2.log 2>&1 || { tail -5 j2.log; exit 1; }
tail -1 j2.log
same a j
echo "== k: the same, the world written sorted by name"
mkdir -p k/etc/apk; printf '%s\n' $BASE | sort > k/etc/apk/world
$A $NEWER --root k --initdb add --virtual .osfact-pins $(sort pins.txt) >k1.log 2>&1
order k1.log > ok; diff oa ok >/dev/null && echo "install order: the unpinned install's" || echo "install order: differs"
$A $NEWER --root k del .osfact-pins >k2.log 2>&1
same a k
