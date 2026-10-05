from pathlib import Path
p=Path('/etc/caddy/Caddyfile')
s=p.read_text()
route=''' @monitoring path /monitoring/status /monitoring/login /monitoring/admin /monitoring/logout
 handle @monitoring {
  uri strip_prefix /monitoring
  reverse_proxy https://10.90.0.2:8091 {
   header_up X-SkyGrid-Client-IP {remote_host}
   transport http {
    tls_server_name files.skygridlab.com
   }
  }
 }
 @private_monitoring path /monitoring/*
 handle @private_monitoring {
  respond "Not available" 403
 }
'''
s=s.replace(' @options method OPTIONS',route+' @options method OPTIONS')
Path('/tmp/skygrid-caddy-monitoring').write_text(s)
