from pathlib import Path
import subprocess
p=Path('/etc/caddy/Caddyfile')
s=p.read_text()
if 'drive.skygridlab.com {' not in s:
 s+='''
drive.skygridlab.com {
 encode zstd gzip
 header {
  Strict-Transport-Security "max-age=31536000"
  X-Content-Type-Options nosniff
  Referrer-Policy strict-origin-when-cross-origin
 }
 redir /.well-known/carddav /remote.php/dav/ 301
 redir /.well-known/caldav /remote.php/dav/ 301
 reverse_proxy 10.90.0.3:13080 {
  header_down -X-Frame-Options
  header_down Content-Security-Policy "frame-ancestors[^;]*" "frame-ancestors 'self' https://skygridlab.com https://skygrid-lab-portal.hunter-adams-0112.chatgpt.site"
 }
}
git.skygridlab.com {
 encode zstd gzip
 header {
  Strict-Transport-Security "max-age=31536000"
  X-Content-Type-Options nosniff
  Content-Security-Policy "frame-ancestors 'self' https://skygridlab.com https://skygrid-lab-portal.hunter-adams-0112.chatgpt.site"
  Referrer-Policy strict-origin-when-cross-origin
 }
 reverse_proxy 10.90.0.3:13000 {
  header_down -X-Frame-Options
 }
}
'''
 candidate=Path('/etc/caddy/Caddyfile.next')
 candidate.write_text(s)
 subprocess.run(['caddy','validate','--config',str(candidate),'--adapter','caddyfile'],check=True)
 Path('/etc/caddy/Caddyfile.before-apps').write_text(p.read_text())
 candidate.replace(p)
 subprocess.run(['systemctl','reload','caddy'],check=True)
 print('Nextcloud and Git HTTPS routes installed with portal-only framing')
