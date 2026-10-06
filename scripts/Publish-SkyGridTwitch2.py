from pathlib import Path
import paramiko,json
key='C:/ProgramData/SkyGrid/Keys/skygrid-edge01-automation'
def connect(ip,user):
 c=paramiko.SSHClient();c.load_host_keys(str(Path.home()/'.ssh/known_hosts'));c.set_missing_host_key_policy(paramiko.RejectPolicy());c.connect(ip,username=user,key_filename=key,timeout=20);return c
def run(c,cmd):
 _,o,e=c.exec_command(cmd);r=o.read().decode();err=e.read().decode()
 if o.channel.recv_exit_status():raise RuntimeError(err or r)
 return r
def write(c,p,data):
 ch=c.get_transport().open_session();ch.exec_command('sudo tee '+p+' >/dev/null');ch.sendall(data.encode());ch.shutdown_write()
 if ch.recv_exit_status():raise RuntimeError('write failed')
a=connect('192.168.1.155','skygrid')
source=Path('scripts/Configure-SkyGridVcenterTransit.py').read_text().replace('192.168.1.135','192.168.1.35').replace("'443'","'8081'")
write(a,'/usr/local/sbin/skygrid-twitch2-transit.py',source)
unit='[Unit]\nDescription=SkyGrid private Twitch transit\nAfter=docker.service wg-quick@wg0.service\n[Service]\nType=oneshot\nExecStart=/usr/bin/python3 /usr/local/sbin/skygrid-twitch2-transit.py\nRemainAfterExit=yes\n[Install]\nWantedBy=multi-user.target\n'
write(a,'/etc/systemd/system/skygrid-twitch2-transit.service',unit);run(a,'sudo systemctl daemon-reload && sudo systemctl enable --now skygrid-twitch2-transit.service')
script="""import json,shutil,os,subprocess
p='/opt/skygrid-access/configuration.yml';d=json.load(open(p));rules=d['access_control']['rules']; template=next(r for r in rules if 'vcsa01.skygridlab.com' in r.get('domain',[]))
if not any('twitch2.skygridlab.com' in r.get('domain',[]) for r in rules):
 shutil.copy2(p,p+'.before-twitch2');r=dict(template);r['domain']=['twitch2.skygridlab.com'];rules.insert(0,r);json.dump(d,open(p,'w'),indent=2);os.chmod(p,0o600)
 result=subprocess.run(['docker','exec','skygrid-access','authelia','validate-config','--config','/config/configuration.yml'],capture_output=True)
 if result.returncode:shutil.copy2(p+'.before-twitch2',p);raise RuntimeError('Auth validation failed, restored')
 subprocess.run(['docker','restart','skygrid-access'],check=True,stdout=subprocess.DEVNULL)
print('Twitch inherits existing Domain Admin two-factor access policy')
"""
ch=a.get_transport().open_session();ch.exec_command('sudo python3 -');ch.sendall(script.encode());ch.shutdown_write();print(ch.makefile('r').read().decode())
if ch.recv_exit_status():raise RuntimeError('auth configuration failed')
a.close()
e=connect('129.213.59.247','ubuntu');print(run(e,'curl --connect-timeout 10 --max-time 20 -fsS -o /dev/null -w "Private miner HTTP %{http_code}\\n" http://192.168.1.35:8081/'))
s=run(e,'sudo cat /etc/caddy/Caddyfile')
block='''
twitch2.skygridlab.com {
 header Strict-Transport-Security "max-age=31536000"
 route {
  forward_auth 10.90.0.3:19091 {
   uri /api/authz/forward-auth
  }
  reverse_proxy 192.168.1.35:8081
 }
}
'''
if 'twitch2.skygridlab.com {' not in s:
 write(e,'/etc/caddy/Caddyfile.twitch2-candidate',s+block);run(e,'sudo chown root:caddy /etc/caddy/Caddyfile.twitch2-candidate && sudo chmod 640 /etc/caddy/Caddyfile.twitch2-candidate');run(e,'sudo caddy validate --config /etc/caddy/Caddyfile.twitch2-candidate --adapter caddyfile');run(e,'sudo cp /etc/caddy/Caddyfile /etc/caddy/Caddyfile.before-twitch2 && sudo cp /etc/caddy/Caddyfile.twitch2-candidate /etc/caddy/Caddyfile && sudo chown root:caddy /etc/caddy/Caddyfile && sudo chmod 640 /etc/caddy/Caddyfile && sudo systemctl reload caddy')
print('Protected HTTPS miner route installed');e.close()
