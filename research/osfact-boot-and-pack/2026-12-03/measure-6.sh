set -e
W=$PWD; A="$W/tools/sbin/apk.static --keys-dir $W/keys/usr/share/apk/keys --no-cache --no-interactive --arch x86_64 -X https://dl-cdn.alpinelinux.org/alpine/v3.24/main -X https://dl-cdn.alpinelinux.org/alpine/v3.24/community"
NEWER="-X https://dl-cdn.alpinelinux.org/alpine/edge/main"
BASE="alpine-base openssh e2fsprogs eudev dbus dbus-openrc modemmanager modemmanager-openrc dnsmasq dnsmasq-openrc"
rm -rf a j k; cp -a a.kept a; rm -f a/var/log/apk.log a/etc/machine-id; mkdir j k
export SOURCE_DATE_EPOCH=1767225600 TZ=UTC LC_ALL=C
umask 022
order() { grep -o 'Installing [^ ]*' $1 | grep -v osfact-pins; }
same() { rm -f $2/var/log/apk.log $2/lib/apk/db/lock $2/etc/machine-id; (cd $1 && find . -printf '%p %u:%g %m %l\n' | sort) > l1; (cd $2 && find . -printf '%p %u:%g %m %l\n' | sort) > l2; if diff -r --no-dereference $1 $2 >/dev/null 2>&1 && diff l1 l2 > ldiff; then echo "the same tree (contents, owners, modes, links)"; else echo DIFFERENT; diff -rq --no-dereference $1 $2 2>&1 | head -5; head -5 ldiff; fi; }
for t in j; do
  echo "== $t: apk's database made empty, the world written ($([ $t = j ] && echo "the order of the arguments" || echo "sorted by name")), every pin on a virtual package, the virtual package removed; index with newer releases"
  $A $NEWER --root $t --initdb add >$t.0.log 2>&1 || { tail -5 $t.0.log; exit 1; }
  echo "world after the empty add: $(wc -c < $t/etc/apk/world) bytes"
  if [ $t = j ]; then printf '%s\n' $BASE > $t/etc/apk/world; else printf '%s\n' $BASE | sort > $t/etc/apk/world; fi
  $A $NEWER --root $t add --virtual zz-osfact-pins $(sort pins.txt) >$t.1.log 2>&1 || { tail -5 $t.1.log; exit 1; }
  order a.log > oa; order $t.1.log > o$t; diff oa o$t >/dev/null && echo "install order: the unpinned install's" || { echo "install order: differs"; diff oa o$t | head -4; }
  $A $NEWER --root $t del zz-osfact-pins >$t.2.log 2>&1 || { tail -5 $t.2.log; exit 1; }
  tail -1 $t.2.log
  echo "world: $(tr '\n' ' ' < $t/etc/apk/world)"
  same a $t
done
echo "a's world: $(tr '\n' ' ' < a/etc/apk/world)"
