from pathlib import Path
import sys,json,paramiko
cfg=json.load(sys.stdin)
def connect(ip,user):
 c=paramiko.SSHClient();c.load_host_keys(str(Path.home()/'.ssh/known_hosts'));c.set_missing_host_key_policy(paramiko.RejectPolicy());c.connect(ip,username=user,key_filename='C:/ProgramData/SkyGrid/Keys/skygrid-edge01-automation');return c
def run(c,cmd):
 _,o,e=c.exec_command(cmd);out=o.read().decode();err=e.read().decode()
 if o.channel.recv_exit_status():raise RuntimeError('Remote operation failed')
 return out
def put(c,p,s):
 ch=c.get_transport().open_session();ch.exec_command('sudo tee '+p+' >/dev/null');ch.sendall(s.encode());ch.shutdown_write()
 if ch.recv_exit_status():raise RuntimeError('Write failed')
a=connect('192.168.1.155','skygrid');s=Path('scripts/Configure-SkyGridVcenterTransit.py').read_text().replace('192.168.1.135','192.168.1.35').replace("'443'","'8090'");put(a,'/usr/local/sbin/skygrid-twitch-update-transit.py',s)
put(a,'/etc/systemd/system/skygrid-twitch-update-transit.service','[Unit]\nDescription=Private Twitch maintenance transit\nAfter=docker.service wg-quick@wg0.service\n[Service]\nType=oneshot\nExecStart=/usr/bin/python3 /usr/local/sbin/skygrid-twitch-update-transit.py\nRemainAfterExit=yes\n[Install]\nWantedBy=multi-user.target\n');run(a,'sudo systemctl daemon-reload && sudo systemctl enable --now skygrid-twitch-update-transit.service');a.close()
e=connect('129.213.59.247','ubuntu');s=run(e,'sudo cat /etc/caddy/Caddyfile');needle='  reverse_proxy 192.168.1.35:8080'
block='  handle /maintenance/* {\n   reverse_proxy 192.168.1.35:8090 {\n    header_up Authorization "Bearer '+cfg['token']+'"\n   }\n  }\n'+needle
if 'handle /maintenance/*' not in s:
 if s.count(needle)!=1:raise RuntimeError('Unexpected miner route')
 put(e,'/etc/caddy/Caddyfile.maintenance-candidate',s.replace(needle,block));run(e,'sudo chown root:caddy /etc/caddy/Caddyfile.maintenance-candidate && sudo chmod 640 /etc/caddy/Caddyfile.maintenance-candidate && sudo caddy validate --config /etc/caddy/Caddyfile.maintenance-candidate --adapter caddyfile');run(e,'sudo cp /etc/caddy/Caddyfile /etc/caddy/Caddyfile.before-maintenance && sudo cp /etc/caddy/Caddyfile.maintenance-candidate /etc/caddy/Caddyfile && sudo chmod 640 /etc/caddy/Caddyfile && sudo systemctl reload caddy')
print('Maintenance route published behind existing Domain Admin MFA');e.close()
