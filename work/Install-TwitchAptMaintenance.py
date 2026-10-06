import pathlib,subprocess
script=pathlib.Path('/tmp/skygrid-twitch-apt-upgrade.sh').read_text().replace('\r\n','\n')
p=pathlib.Path('/usr/local/sbin/skygrid-apt-maintenance');p.write_text(script);p.chmod(0o750)
pathlib.Path('/etc/systemd/system/skygrid-apt-maintenance.service').write_text('''[Unit]
Description=SkyGrid automatic Ubuntu package maintenance
Wants=network-online.target
After=network-online.target
[Service]
Type=oneshot
ExecStart=/usr/local/sbin/skygrid-apt-maintenance
TimeoutStartSec=2h
Nice=10
''')
pathlib.Path('/etc/systemd/system/skygrid-apt-maintenance.timer').write_text('''[Unit]
Description=Daily SkyGrid Ubuntu package maintenance
[Timer]
OnCalendar=*-*-* 03:30:00 America/New_York
RandomizedDelaySec=10m
Persistent=true
Unit=skygrid-apt-maintenance.service
[Install]
WantedBy=timers.target
''')
subprocess.run(['systemd-analyze','verify','/etc/systemd/system/skygrid-apt-maintenance.service','/etc/systemd/system/skygrid-apt-maintenance.timer'],check=True)
subprocess.run(['systemctl','daemon-reload'],check=True)
subprocess.run(['systemctl','enable','--now','skygrid-apt-maintenance.timer'],check=True)
subprocess.run(['systemctl','list-timers','skygrid-apt-maintenance.timer','--no-pager'],check=True)
