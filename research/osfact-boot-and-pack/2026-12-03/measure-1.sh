set -e
W=$PWD; A="$W/tools/sbin/apk.static --keys-dir $W/keys/usr/share/apk/keys --no-cache --no-interactive --arch aarch64 --no-scripts -X https://dl-cdn.alpinelinux.org/alpine/v3.24/main -X https://dl-cdn.alpinelinux.org/alpine/v3.24/community -X https://linux-phone-oco.github.io/lab-tools/alpine/v3.24/lab-tools"
BASE="alpine-base openssh dbus dbus-openrc lpoco-health"
rm -rf a b
export SOURCE_DATE_EPOCH=1767225600 TZ=UTC LC_ALL=C
mkdir a b
$A --root a --initdb add $BASE >a.log 2>&1 || { tail a.log; exit 1; }
grep -E '^(P|V):' a/lib/apk/db/installed | paste - - | sed 's/P://; s/\tV:/=/' > pins.txt
wc -l pins.txt; grep lpoco pins.txt
$A --root b --initdb add --virtual .osfact-pins $(cat pins.txt) >b1.log 2>&1 || { tail b1.log; exit 1; }
echo "world after 1:"; cat b/etc/apk/world
$A --root b add $BASE >b2.log 2>&1 || { tail b2.log; exit 1; }
tail -2 b2.log
$A --root b del .osfact-pins >b3.log 2>&1 || { tail b3.log; exit 1; }
tail -2 b3.log
echo "world a:"; cat a/etc/apk/world; echo "world b:"; cat b/etc/apk/world
diff -r --no-dereference a b && echo TREES-EQUAL || true
$W/tools/sbin/apk.static --root a policy lpoco-health 2>&1 | head; 
