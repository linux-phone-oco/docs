. $V/first.sh
. $V/after.sh
say "health, our own package"; scp -q $O $V/lpoco-health_0.62.2_arm64.deb root@172.16.44.1:/root/ && g 'dpkg -i /root/lpoco-health_0.62.2_arm64.deb 2>&1 | tail -n 3; systemctl is-enabled lpoco-health.timer; systemctl enable lpoco-health.timer 2>&1; timeout 300 systemctl start lpoco-health; systemctl show lpoco-health -p Result; find /var/lib/lpoco-health /var/log/lpoco* -type f 2>/dev/null | head; f=$(find /var/lib/lpoco-health -type f | head -1); cut -d" " -f1 $f 2>/dev/null | sort | uniq -c | sort -rn | head; grep -h "^fail" $f | cut -c1-150 | head -30'
