#!/bin/bash
set -euo pipefail
root=/var/tmp/skygrid-veeam
expected=d5a784c3e0b9c7d3075d15556f21250a1fe9becf2d915428c9e749fa17a896fe
deadline=$((SECONDS+14400))
while [ "$(stat -c %s "$root/Veeam.tar" 2>/dev/null || echo 0)" != 8247951360 ]; do
  if ((SECONDS>deadline)); then echo 'Media transfer timed out'; exit 1; fi
  sleep 30
done
actual=$(sha256sum "$root/Veeam.tar" | cut -d' ' -f1)
if [ "$actual" != "$expected" ]; then echo 'Installer hash mismatch'; exit 1; fi
printf '%s\n' "$actual" > "$root/verified.sha256"
# One dedicated server address; no public listener or broad firewall rule.
ufw allow from 192.168.1.156 to 192.168.1.155 port 8096 proto tcp
systemd-run --unit=skygrid-veeam-media-lan --property=User=skygrid /usr/bin/python3 "$root/serve.py" --bind 192.168.1.155 --port 8096 --directory "$root" --allow 192.168.1.156
