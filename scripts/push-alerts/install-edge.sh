set -eu
stage=/home/skygrid-admin/skygrid-push-stage
install -d -m 0700 /etc/skygrid-push /var/lib/skygrid-push
install -d -m 0755 /opt/skygrid-push
install -m 0600 "$stage/edge-transfer.json" /etc/skygrid-push/config.json
install -m 0644 "$stage/edge_watch.py" /opt/skygrid-push/edge_watch.py
python3 -m py_compile /opt/skygrid-push/edge_watch.py
cat > /etc/systemd/system/skygrid-push.service <<'UNIT'
[Unit]
Description=SkyGrid actionable error push watchdog
After=network-online.target
Wants=network-online.target
[Service]
Type=oneshot
ExecStart=/usr/bin/python3 /opt/skygrid-push/edge_watch.py
TimeoutStartSec=240
NoNewPrivileges=true
PrivateTmp=true
ProtectSystem=strict
ProtectHome=true
ReadWritePaths=/var/lib/skygrid-push
CapabilityBoundingSet=
RestrictAddressFamilies=AF_INET AF_INET6 AF_UNIX
UNIT
cat > /etc/systemd/system/skygrid-push.timer <<'UNIT'
[Unit]
Description=Check SkyGrid errors every minute
[Timer]
OnBootSec=90
OnUnitActiveSec=60
Persistent=true
[Install]
WantedBy=timers.target
UNIT
systemctl daemon-reload
systemctl enable --now skygrid-push.timer
systemctl start skygrid-push.service
systemctl show skygrid-push.service -p Result -p ExecMainStatus
python3 /opt/skygrid-push/edge_watch.py --test
rm -f "$stage/edge-transfer.json"


