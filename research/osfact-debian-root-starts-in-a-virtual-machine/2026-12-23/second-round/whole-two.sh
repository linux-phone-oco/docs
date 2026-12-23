say() { printf '\n## %s\n' "$*"; }
. $V/after.sh
say "state"; timeout 300 ssh $O root@172.16.44.1 'systemctl is-system-running --wait'; g 'systemctl --failed --no-legend --plain | cut -d" " -f1 | tr "\n" " "; echo; cat /var/lib/hexagonrpcd-sensors/sensors/persist/registry/registry/kept; find /var/lib/hexagonrpcd-sensors ! -user fastrpc'
