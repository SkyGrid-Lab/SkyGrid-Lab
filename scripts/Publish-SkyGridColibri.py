"""Publish Colibri only once the verified model and private dashboard are running."""
from pathlib import Path
import paramiko,json
key='C:/ProgramData/SkyGrid/Keys/skygrid-edge01-automation'
def connect(ip,user):
 c=paramiko.SSHClient();c.load_host_keys(str(Path.home()/'.ssh/known_hosts'));c.set_missing_host_key_policy(paramiko.RejectPolicy());c.connect(ip,username=user,key_filename=key);return c
def run(c,cmd):
 _,o,e=c.exec_command(cmd);r=o.read().decode();err=e.read().decode()
 if o.channel.recv_exit_status():raise RuntimeError(err or r)
 return r
def write(c,path,data):
 ch=c.get_transport().open_session();ch.exec_command('sudo tee '+path+' >/dev/null');ch.sendall(data.encode());ch.shutdown_write()
 if ch.recv_exit_status():raise RuntimeError('write failed')
a=connect('192.168.1.155','skygrid')
state=json.loads(run(a,'sudo cat /var/lib/skygrid-colibri/download-status.json'))
if state.get('state')!='verified':raise RuntimeError('Model download/checksum validation incomplete; do not publish')
run(a,'systemctl is-active --quiet skygrid-colibri.service')
api_key=run(a,'sudo cat /etc/skygrid-colibri.env').strip().split('=',1)[1]
if not json.loads(run(a,'sudo cat /var/lib/skygrid-colibri/inference-test.json')).get('choices'):raise RuntimeError('Inference not validated')
script="""import json,shutil,os,subprocess
p='/opt/skygrid-access/configuration.yml';d=json.load(open(p));rules=d['access_control']['rules'];template=next(r for r in rules if 'vcsa01.skygridlab.com' in r.get('domain',[]))
if not any('ai.skygridlab.com' in r.get('domain',[]) for r in rules):
 shutil.copy2(p,p+'.before-colibri');r=dict(template);r['domain']=['ai.skygridlab.com'];rules.insert(0,r);json.dump(d,open(p,'w'),indent=2);os.chmod(p,0o600)
 v=subprocess.run(['docker','exec','skygrid-access','authelia','validate-config','--config','/config/configuration.yml'],capture_output=True)
 if v.returncode:shutil.copy2(p+'.before-colibri',p);raise RuntimeError('Auth validation failed')
 subprocess.run(['docker','restart','skygrid-access'],check=True,stdout=subprocess.DEVNULL)
print('Domain Admin MFA policy ready')
"""
ch=a.get_transport().open_session();ch.exec_command('sudo python3 -');ch.sendall(script.encode());ch.shutdown_write();print(ch.makefile('r').read().decode())
if ch.recv_exit_status():raise RuntimeError('Access policy failed')
a.close();e=connect('129.213.59.247','ubuntu')
# Private inference validated on APP; key remains server-side.
s=run(e,'sudo cat /etc/caddy/Caddyfile')
block='''
ai.skygridlab.com {
 header Strict-Transport-Security "max-age=31536000"
 route {
  forward_auth 10.90.0.3:19091 {
   uri /api/authz/forward-auth
  }
  reverse_proxy 10.90.0.3:18088 {
   header_up Authorization "Bearer COLIBRI_PRIVATE_KEY"
  }
 }
}
'''
block=block.replace('COLIBRI_PRIVATE_KEY',api_key)
if 'ai.skygridlab.com {' not in s:
 write(e,'/etc/caddy/Caddyfile.colibri-candidate',s+block);run(e,'sudo chown root:caddy /etc/caddy/Caddyfile.colibri-candidate && sudo chmod 640 /etc/caddy/Caddyfile.colibri-candidate');run(e,'sudo caddy validate --config /etc/caddy/Caddyfile.colibri-candidate --adapter caddyfile');run(e,'sudo cp /etc/caddy/Caddyfile /etc/caddy/Caddyfile.before-colibri && sudo cp /etc/caddy/Caddyfile.colibri-candidate /etc/caddy/Caddyfile && sudo systemctl reload caddy')
print('Protected Colibri route installed');e.close()
