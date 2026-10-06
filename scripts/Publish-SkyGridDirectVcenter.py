"""Publish canonical vCenter behind the existing Domain Admin MFA gateway."""
from pathlib import Path
import paramiko
c=paramiko.SSHClient();c.load_host_keys(str(Path.home()/'.ssh/known_hosts'));c.set_missing_host_key_policy(paramiko.RejectPolicy())
c.connect('129.213.59.247',username='ubuntu',key_filename='C:/ProgramData/SkyGrid/Keys/skygrid-edge01-automation',timeout=20)
def run(cmd):
 _,o,e=c.exec_command(cmd);r=o.read().decode();err=e.read().decode()
 if o.channel.recv_exit_status():raise RuntimeError(err or r)
 return r
def write(path,data):
 ch=c.get_transport().open_session();ch.exec_command('sudo tee '+path+' >/dev/null');ch.sendall(data.encode());ch.shutdown_write()
 if ch.recv_exit_status():raise RuntimeError('Write failed')
run('sudo install -d -m 755 /etc/caddy/trust')
write('/etc/caddy/trust/skygrid-vmca.pem',Path('work/vcenter-vmca.pem').read_text(encoding='utf-8-sig'))
run('sudo chmod 644 /etc/caddy/trust/skygrid-vmca.pem')
print(run('curl --connect-timeout 10 --max-time 30 --cacert /etc/caddy/trust/skygrid-vmca.pem --resolve vcsa01.skygridlab.com:443:192.168.1.135 -fsS -o /dev/null -w "Upstream UI %{http_code}\n" https://vcsa01.skygridlab.com/ui/'))
original=run('sudo cat /etc/caddy/Caddyfile')
old='vcsa.skygridlab.com, vcsa01.skygridlab.com {\n header Strict-Transport-Security "max-age=31536000"\n redir https://skygridlab.com/?management=vcenter#login 302\n}'
new='''vcsa.skygridlab.com {
 header Strict-Transport-Security "max-age=31536000"
 redir https://vcsa01.skygridlab.com{uri} 302
}
vcsa01.skygridlab.com {
 header Strict-Transport-Security "max-age=31536000"
 route {
  forward_auth 10.90.0.3:19091 {
   uri /api/authz/forward-auth
  }
  reverse_proxy https://192.168.1.135 {
   header_up Host vcsa01.skygridlab.com
   transport http {
    tls_server_name vcsa01.skygridlab.com
    tls_trusted_ca_certs /etc/caddy/trust/skygrid-vmca.pem
   }
  }
 }
}'''
if original.count(old)!=1:raise RuntimeError('Expected unchanged desktop fallback route')
write('/etc/caddy/Caddyfile.direct-vcenter-candidate',original.replace(old,new,1))
print(run('sudo caddy validate --config /etc/caddy/Caddyfile.direct-vcenter-candidate --adapter caddyfile'))
run('sudo cp /etc/caddy/Caddyfile /etc/caddy/Caddyfile.before-direct-vcenter && sudo cp /etc/caddy/Caddyfile.direct-vcenter-candidate /etc/caddy/Caddyfile && sudo systemctl reload caddy')
print('Direct MFA-protected vCenter route published')
c.close()
