from pathlib import Path
import re
p=Path('/etc/caddy/Caddyfile')
s=p.read_text()
s=re.sub(r'\s*basicauth\s*\{\s*telemetry\s+[^\s]+\s*\}', '', s)
s=s.replace('@api path /api/*','@read_only path /api/status /api/update-check /api/dish/status /api/dish/history /api/dish/device-info /api/dish/obstruction-map /api/dish/get-config /api/dish/describe\n\t@api path /api/*')
s=s.replace('handle @api {','handle @read_only {')
s=s.replace('\n\thandle {','\n\thandle @api {\n\t\trespond "Remote changes are disabled on public telemetry." 403\n\t}\n\thandle {') if '\n\thandle {' in s else s.replace('\n handle {','\n handle @api {\n  respond "Remote changes are disabled on public telemetry." 403\n }\n handle {')
Path('/tmp/skygrid-caddy-no-auth').write_text(s)
