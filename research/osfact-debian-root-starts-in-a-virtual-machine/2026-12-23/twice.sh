say() { printf '\n## %s\n' "$*"; }
. $V/after.sh
say "failed units"; timeout 300 ssh $O root@172.16.44.1 'systemctl is-system-running --wait'; g 'systemctl --failed --no-legend --plain | cut -d" " -f1 | tr "\n" " "; echo; systemctl is-active surya-call-uplink q6voiced dnsmasq ssh NetworkManager ModemManager | tr "\n" " "'
say "health reports"; g 'n=0; while [ $n -lt 40 ] && [ $(find /var/lib/lpoco-health -type f | wc -l) -lt 2 ]; do sleep 5; n=$((n+1)); done; cut -d. -f1 /proc/uptime; ls -la --time-style=full-iso /var/lib/lpoco-health; journalctl --list-boots --no-pager | tail -n 3'
say "what the reports say"; g 'cd /var/lib/lpoco-health; for f in *.jsonl; do echo "$f"; grep -o "\"\(result\|outcome\|status\)\": *\"[a-z_ -]*\"" $f | sort | uniq -c; done; f=$(ls *.jsonl | tail -n 1); head -c 400 $f; echo; grep -i "\"fail" $f | cut -c1-220'
say "the cable, from the journal"; g 'journalctl -b --no-pager -o short-monotonic | grep -E "usb0: (Conf|Gained c)|Started dnsmasq|DHCPACK|Finished NetworkManager-wait|Reached target network-online|Listening on 0.0.0.0|Server listening on 0"'
