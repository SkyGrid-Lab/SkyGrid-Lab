from pathlib import Path
import subprocess
p=Path('/etc/caddy/Caddyfile')
s=p.read_text()
if 'games.skygridlab.com {' in s: raise SystemExit('Game routes already exist; inspect instead of duplicating')
p.with_name('Caddyfile.before-pelican').write_text(s)
s+='''

games.skygridlab.com {
 encode zstd gzip
 header {
  Strict-Transport-Security "max-age=31536000"
  X-Content-Type-Options nosniff
  Referrer-Policy strict-origin-when-cross-origin
 }
 reverse_proxy 192.168.1.157:80 {
  header_down -X-Frame-Options
  header_down Content-Security-Policy "frame-ancestors[^;]*" "frame-ancestors 'self' https://skygridlab.com https://skygrid-lab-portal.hunter-adams-0112.chatgpt.site"
 }
}

game-node.skygridlab.com {
 header Strict-Transport-Security "max-age=31536000"
 reverse_proxy 192.168.1.157:8080
}
'''
candidate=p.with_name('Caddyfile.pelican-candidate')
candidate.write_text(s)
subprocess.run(['caddy','validate','--config',str(candidate),'--adapter','caddyfile'],check=True)
p.write_text(s)
subprocess.run(['systemctl','reload','caddy'],check=True)
print('Pelican and Wings HTTPS routes published')
