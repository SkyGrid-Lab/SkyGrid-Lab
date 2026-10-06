from pathlib import Path
import subprocess

path = Path('/etc/caddy/Caddyfile')
original = path.read_text()
old = 'vcsa.skygridlab.com {'
new = 'vcsa.skygridlab.com, vcsa01.skygridlab.com {'
if new in original:
    print('Public VCSA01 route already configured')
elif original.count(old) == 1:
    path.with_name('Caddyfile.before-vcsa01-alias').write_text(original)
    updated = original.replace(old, new, 1)
    candidate = path.with_name('Caddyfile.vcsa01-candidate')
    candidate.write_text(updated)
    subprocess.run(['caddy', 'validate', '--config', str(candidate), '--adapter', 'caddyfile'], check=True)
    path.write_text(updated)
    subprocess.run(['systemctl', 'reload', 'caddy'], check=True)
    print('VCSA01 HTTPS gateway alias configured')
else:
    raise SystemExit('Expected one existing protected VCSA gateway route')
