set -e
W=$PWD; A0="$W/tools/sbin/apk.static --keys-dir $W/keys/usr/share/apk/keys --no-cache --no-interactive --arch aarch64 --no-scripts -X https://dl-cdn.alpinelinux.org/alpine/v3.24/main -X https://dl-cdn.alpinelinux.org/alpine/v3.24/community"
NEWER="-X https://dl-cdn.alpinelinux.org/alpine/edge/main"
BASE="alpine-base openssh"
rm -rf a b c; mkdir a b c
export SOURCE_DATE_EPOCH=1767225600 TZ=UTC LC_ALL=C
echo "== a: unpinned, the release's index"
$A0 --root a --initdb add $BASE >a.log 2>&1
grep -E '^(P|V):' a/lib/apk/db/installed | paste - - | sed 's/P://; s/\tV:/=/' > pins.txt
echo "packages: $(wc -l < pins.txt)"
echo "== c: unpinned, the index gained newer releases (edge/main added)"
$A0 $NEWER --root c --initdb add $BASE >c.log 2>&1
grep -E '^(P|V):' c/lib/apk/db/installed | paste - - | sed 's/P://; s/\tV:/=/' > c.txt
echo "versions that moved without pins: $(diff pins.txt c.txt | grep -c '^>')"; diff pins.txt c.txt | grep '^[<>] musl=\|^[<>] busybox=' || true
echo "== b: pinned to a's versions, same newer index"
$A0 $NEWER --root b --initdb add --virtual .osfact-pins $(cat pins.txt) >b1.log 2>&1
$A0 $NEWER --root b add $BASE >b2.log 2>&1
$A0 $NEWER --root b del .osfact-pins >b3.log 2>&1
rm -f a/var/log/apk.log b/var/log/apk.log b/lib/apk/db/lock
diff -r --no-dereference a b && echo "a and b: the same tree"
echo "== d: a pin the index does not hold"
mkdir d; $A0 --root d --initdb add --virtual .osfact-pins musl=0.0.1-r0 2>&1 | tail -4; echo "status $?"
