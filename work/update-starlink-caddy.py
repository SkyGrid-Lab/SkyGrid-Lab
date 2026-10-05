from pathlib import Path
import subprocess
p=Path('/etc/caddy/Caddyfile')
s=p.read_text()
s=s.replace('/monitoring/logout /monitoring/accounts','/monitoring/logout /monitoring/accounts /monitoring/starlink/control')
needle=' @read_only path '
if ' @diagnostics path ' not in s:
 block=''' @diagnostics path /api/dish/diagnostics
 handle @diagnostics {
  rewrite * /starlink/diagnostics
  reverse_proxy https://10.90.0.2:8091 {
   transport http {
    tls_server_name files.skygridlab.com
   }
  }
 }
'''
 s=s.replace(needle,block+needle)
candidate=Path('/etc/caddy/Caddyfile.starlink-candidate')
candidate.write_text(s)
subprocess.run(['caddy','validate','--config',str(candidate)],check=True)
Path('/etc/caddy/Caddyfile.before-starlink-admin').write_text(p.read_text())
p.write_text(s)
subprocess.run(['systemctl','reload','caddy'],check=True)
