#!/bin/bash
set -euo pipefail
if [ -d /opt/skygrid ]; then
 install -m 700 /home/skygrid/skygrid-app-metrics.py /opt/skygrid/collect.py
 install -m 700 /home/skygrid/skygrid-app-metrics-server.py /opt/skygrid/metrics-server.py
 cat > /etc/systemd/system/skygrid-app-collector.service <<'EOF'
[Unit]
Description=SkyGrid read-only vCenter and app observations
After=docker.service wg-quick@wg0.service
[Service]
Type=oneshot
ExecStart=/opt/skygrid/venv/bin/python /opt/skygrid/collect.py
WorkingDirectory=/opt/skygrid
ProtectSystem=strict
ReadWritePaths=/opt/skygrid
ProtectHome=true
PrivateTmp=true
NoNewPrivileges=true
EOF
 cat > /etc/systemd/system/skygrid-app-collector.timer <<'EOF'
[Unit]
Description=Refresh SkyGrid app observations every minute
[Timer]
OnBootSec=45
OnUnitActiveSec=60
AccuracySec=5
[Install]
WantedBy=timers.target
EOF
 cat > /etc/systemd/system/skygrid-app-metrics.service <<'EOF'
[Unit]
Description=WireGuard-only SkyGrid app observation endpoint
After=wg-quick@wg0.service
Requires=wg-quick@wg0.service
[Service]
ExecStart=/usr/bin/python3 /opt/skygrid/metrics-server.py
Restart=always
RestartSec=5
ProtectSystem=strict
ProtectHome=true
PrivateTmp=true
NoNewPrivileges=true
[Install]
WantedBy=multi-user.target
EOF
 systemctl daemon-reload
 systemctl enable --now skygrid-app-metrics skygrid-app-collector.timer
 systemctl start skygrid-app-collector.service
else
 cat > /etc/systemd/system/skygrid-edge-operations.service <<'EOF'
[Unit]
Description=SkyGrid mail and infrastructure observation collector
After=network-online.target wg-quick@wg0.service postfix.service
[Service]
Type=oneshot
ExecStart=/usr/bin/python3 /opt/skygrid-operations/collector.py
ProtectSystem=strict
ProtectHome=true
PrivateTmp=true
NoNewPrivileges=true
EOF
 cat > /etc/systemd/system/skygrid-edge-operations.timer <<'EOF'
[Unit]
Description=Refresh SkyGrid operations every minute
[Timer]
OnBootSec=45
OnUnitActiveSec=60
AccuracySec=5
[Install]
WantedBy=timers.target
EOF
 systemctl daemon-reload
 systemctl enable --now skygrid-edge-operations.timer
 systemctl start skygrid-edge-operations.service
fi
echo 'Collectors enabled and first observations completed'
