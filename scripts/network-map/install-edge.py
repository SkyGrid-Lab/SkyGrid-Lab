from pathlib import Path
import shutil,os
source=Path('/tmp/skygrid-network-map-20261116')
target=Path('/srv/skygrid/telemetry/network-map')
backup=Path('/var/backups/skygrid/network-map-20261116')
backup.mkdir(mode=0o700,parents=True,exist_ok=True)
target.mkdir(mode=0o755,parents=True,exist_ok=True)
for name in ['index.html','map.css','map.js']:
 p=target/name
 if p.exists() and not (backup/(name+'.before')).exists():shutil.copy2(p,backup/(name+'.before'))
 shutil.copy2(source/name,p.with_suffix(p.suffix+'.new'));os.chmod(p.with_suffix(p.suffix+'.new'),0o644);p.with_suffix(p.suffix+'.new').replace(p)
print('EDGE static shell installed; no inventory file, new listener, DNS or Caddy change')
