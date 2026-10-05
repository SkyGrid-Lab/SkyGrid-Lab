from pathlib import Path
import subprocess
p=Path('/etc/caddy/Caddyfile');s=p.read_text()
assert '/monitoring/accounts' not in s
s=s.replace('/monitoring/admin /monitoring/logout','/monitoring/admin /monitoring/logout /monitoring/accounts')
candidate=Path('/etc/caddy/Caddyfile.accounts');candidate.write_text(s)
subprocess.run(['caddy','validate','--config',str(candidate),'--adapter','caddyfile'],check=True)
p.with_name('Caddyfile.before-accounts').write_text(p.read_text());p.write_text(s)
subprocess.run(['systemctl','reload','caddy'],check=True)
