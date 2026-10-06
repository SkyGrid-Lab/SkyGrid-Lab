"""Publish the AD MFA enrollment endpoint without switching vCenter access."""
from pathlib import Path
import paramiko
key='C:/ProgramData/SkyGrid/Keys/skygrid-edge01-automation'
def connect(host,user):
 c=paramiko.SSHClient(); c.load_host_keys(str(Path.home()/'.ssh/known_hosts')); c.set_missing_host_key_policy(paramiko.RejectPolicy()); c.connect(host,username=user,key_filename=key,timeout=20); return c
def run(c,cmd):
 _,o,e=c.exec_command(cmd); result=o.read().decode(); error=e.read().decode()
 if o.channel.recv_exit_status(): raise RuntimeError(error)
 return result
app=connect('192.168.1.155','skygrid')
print(run(app,"sudo ufw allow in on wg0 from 10.90.0.1 to 10.90.0.3 port 19091 proto tcp"))
edge=connect('129.213.59.247','ubuntu')
original=run(edge,'sudo cat /etc/caddy/Caddyfile')
if 'auth.skygridlab.com {' not in original:
 candidate=original+'\nauth.skygridlab.com {\n header Strict-Transport-Security "max-age=31536000"\n reverse_proxy 10.90.0.3:19091\n}\n'
 channel=edge.get_transport().open_session(); channel.exec_command('sudo tee /etc/caddy/Caddyfile.access-candidate >/dev/null'); channel.sendall(candidate.encode()); channel.shutdown_write()
 if channel.recv_exit_status(): raise RuntimeError('Candidate write failed')
 run(edge,'sudo caddy validate --config /etc/caddy/Caddyfile.access-candidate --adapter caddyfile')
 run(edge,'sudo cp /etc/caddy/Caddyfile /etc/caddy/Caddyfile.before-access-gate && sudo cp /etc/caddy/Caddyfile.access-candidate /etc/caddy/Caddyfile && sudo systemctl reload caddy')
print(run(edge,'curl -fsS http://10.90.0.3:19091/api/health'))
app.close(); edge.close()
