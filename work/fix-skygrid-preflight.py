from pathlib import Path
import subprocess
p=Path('/etc/caddy/Caddyfile');s=p.read_text()
block=''' @options method OPTIONS
 handle @options {
  header Access-Control-Allow-Methods "GET, POST, OPTIONS"
  header Access-Control-Allow-Headers "Authorization, Content-Type"
  respond "" 204
 }
'''
assert block in s
s=s.replace(block,'').replace(' @monitoring path ',block+' @monitoring path ',1)
candidate=Path('/etc/caddy/Caddyfile.preflight');candidate.write_text(s)
subprocess.run(['caddy','validate','--config',str(candidate),'--adapter','caddyfile'],check=True)
candidate.replace(p);subprocess.run(['systemctl','reload','caddy'],check=True)
print('Browser preflight handled before monitoring proxy routes')
