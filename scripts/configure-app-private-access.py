import subprocess,re
from pathlib import Path
p=Path('/etc/wireguard/wg0.conf');txt=p.read_text();backup=p.with_name('wg0.before-private-access.conf')
if not backup.exists():backup.write_text(txt);backup.chmod(0o600)
edge='eLKJDAywqHXRNDIWYCzKyHp/qwPWyU3O9WukOPBpjgk='
blocks=txt.split('[Peer]')
for i,b in enumerate(blocks):
 if edge in b:blocks[i]=re.sub(r'(?m)^AllowedIPs\s*=.*$', 'AllowedIPs = 10.90.0.1/32, 10.90.0.10/32',b)
p.write_text('[Peer]'.join(blocks));p.chmod(0o600)
subprocess.run(['wg','set','wg0','peer',edge,'allowed-ips','10.90.0.1/32,10.90.0.10/32'],check=True)
subprocess.run(['ip','route','replace','10.90.0.10/32','dev','wg0'],check=True)
subprocess.run(['ufw','route','allow','in','on','wg0','out','on','ens192','from','10.90.0.10','to','192.168.1.0/24'],check=True)
subprocess.run(['ufw','allow','in','on','wg0','from','10.90.0.10','to','any','port','22','proto','tcp'],check=True)
script=Path('/usr/local/sbin/skygrid-private-routing')
script.write_text('#!/bin/sh\nset -eu\niptables -t nat -C POSTROUTING -s 10.90.0.10/32 -d 192.168.1.0/24 -o ens192 -j MASQUERADE 2>/dev/null || iptables -t nat -A POSTROUTING -s 10.90.0.10/32 -d 192.168.1.0/24 -o ens192 -j MASQUERADE\n')
script.chmod(0o700)
Path('/etc/systemd/system/skygrid-private-routing.service').write_text('[Unit]\nDescription=SkyGrid private management routing\nAfter=network-online.target wg-quick@wg0.service ufw.service docker.service\nRequires=wg-quick@wg0.service\n[Service]\nType=oneshot\nRemainAfterExit=yes\nExecStart=/usr/local/sbin/skygrid-private-routing\n[Install]\nWantedBy=multi-user.target\n')
subprocess.run(['systemctl','daemon-reload'],check=True);subprocess.run(['systemctl','enable','--now','skygrid-private-routing.service'],check=True)
print('Lab private routing configured with source-restricted forwarding and NAT.')
