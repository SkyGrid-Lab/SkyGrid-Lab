#!/bin/bash
set -euo pipefail
root=/var/tmp/skygrid-veeam
for attempt in $(seq 1 480); do
 if curl -fsS http://10.90.0.1:8095/Supplement.tar.sha256 -o "$root/Supplement.tar.sha256"; then break; fi
 sleep 15
done
grep -Eq '^[a-f0-9]{64}  Supplement.tar$' "$root/Supplement.tar.sha256"
curl -f --retry 5 --connect-timeout 15 http://10.90.0.1:8095/Supplement.tar -o "$root/Supplement.tar"
cd "$root"
sha256sum -c Supplement.tar.sha256
ufw allow from 192.168.1.156 to 192.168.1.155 port 8096 proto tcp
systemd-run --unit=skygrid-veeam-supplement-lan --property=User=skygrid /usr/bin/python3 "$root/serve.py" --bind 192.168.1.155 --port 8096 --directory "$root" --allow 192.168.1.156
