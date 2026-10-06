"""Enable bounded Caddy request logs; Caddy redacts credential headers by default."""
from pathlib import Path
import paramiko
c=paramiko.SSHClient(); c.load_host_keys(str(Path.home()/'.ssh/known_hosts')); c.set_missing_host_key_policy(paramiko.RejectPolicy()); c.connect('129.213.59.247',username='ubuntu',key_filename='C:/ProgramData/SkyGrid/Keys/skygrid-edge01-automation',timeout=20)
def run(cmd):
 _,o,e=c.exec_command(cmd); result=o.read().decode(); error=e.read().decode()
 if o.channel.recv_exit_status(): raise RuntimeError(error or result)
 return result
original=run('sudo cat /etc/caddy/Caddyfile')
marker='vcsa01.skygridlab.com {\n'
if original.count(marker)!=1: raise RuntimeError('Expected one auth endpoint')
if '/var/log/caddy/skygrid-vcenter-login.log' not in original:
 updated=original.replace(marker,marker+' log {\n  output file /var/log/caddy/skygrid-vcenter-login.log {\n   roll_size 5MiB\n   roll_keep 2\n  }\n  format json\n }\n',1)
 run('sudo install -d -o caddy -g caddy -m 750 /var/log/caddy')
 ch=c.get_transport().open_session(); ch.exec_command('sudo tee /etc/caddy/Caddyfile.vcenter-diagnostics >/dev/null'); ch.sendall(updated.encode()); ch.shutdown_write()
 if ch.recv_exit_status(): raise RuntimeError('Write failed')
 run('sudo caddy validate --config /etc/caddy/Caddyfile.vcenter-diagnostics --adapter caddyfile')
 run('sudo cp /etc/caddy/Caddyfile /etc/caddy/Caddyfile.before-vcenter-diagnostics && sudo cp /etc/caddy/Caddyfile.vcenter-diagnostics /etc/caddy/Caddyfile && sudo systemctl reload caddy')
print(run('curl -fsS -o /dev/null -w "Sign-in HTTPS %{http_code}\\n" https://auth.skygridlab.com'))
c.close()

