set -e
W=$PWD; A="$W/tools/sbin/apk.static --keys-dir $W/keys/usr/share/apk/keys --no-cache --no-interactive --arch x86_64 -X https://dl-cdn.alpinelinux.org/alpine/v3.24/main -X https://dl-cdn.alpinelinux.org/alpine/v3.24/community"
NEWER="-X https://dl-cdn.alpinelinux.org/alpine/edge/main"
BASE="alpine-base openssh e2fsprogs eudev dbus dbus-openrc modemmanager modemmanager-openrc dnsmasq dnsmasq-openrc"
chmod -R u+w a b c d 2>/dev/null || true; rm -rf a b c d; mkdir a b c
export SOURCE_DATE_EPOCH=1767225600 TZ=UTC LC_ALL=C
umask 022
versions() { grep -E '^(P|V):' $1/lib/apk/db/installed | paste - - | sed 's/P://; s/\tV:/=/'; }
listing() { (cd $1 && find . -printf '%p %u:%g %m %l\n' | sort); }
echo "== a: unpinned, scripts run, the release's index"
$A --root a --initdb add $BASE >a.log 2>&1 || { tail -5 a.log; exit 1; }
versions a > pins.txt; echo "packages: $(wc -l < pins.txt)"
echo "== b: the virtual-package way, pins sorted, index with newer releases"
$A $NEWER --root b --initdb add --virtual .osfact-pins $(sort pins.txt) >b1.log 2>&1 || { tail -5 b1.log; exit 1; }
$A $NEWER --root b add $BASE >b2.log 2>&1
$A $NEWER --root b del .osfact-pins >b3.log 2>&1
echo "== c: the base set by name and every pin, one command; then the names again; then the others out of the world"
$A $NEWER --root c --initdb add $BASE $(cat pins.txt) >c1.log 2>&1 || { tail -5 c1.log; exit 1; }
$A $NEWER --root c add $BASE >c2.log 2>&1 || { tail -5 c2.log; exit 1; }
tail -1 c2.log
OTHERS=$(sed 's/=.*//' pins.txt | grep -vxF "$(echo $BASE | tr ' ' '\n')")
$A $NEWER --root c del $OTHERS >c3.log 2>&1; echo "del status $?"; tail -3 c3.log | cut -c1-300
for t in a b c; do rm -f $t/var/log/apk.log $t/lib/apk/db/lock; listing $t > $t.listing; done
echo "-- a against b:"; diff a.listing b.listing | head -6; diff -r --no-dereference a b 2>&1 | head -6
echo "-- a against c:"; diff a.listing c.listing | head -6; diff -r --no-dereference a c 2>&1 | head -6 && echo "(end of differences)"
echo "-- c's versions against a's:"; versions c | diff pins.txt - && echo same
