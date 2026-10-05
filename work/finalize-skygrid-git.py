from pathlib import Path
import re, subprocess
p=Path('/opt/skygrid/gitea/gitea/conf/app.ini')
s=p.read_text()
s=re.sub(r'^APP_NAME\s*=.*$', 'APP_NAME = SkyGrid Git', s, count=1, flags=re.M)
if not re.search(r'^APP_NAME\s*=',s,re.M):
    s='APP_NAME = SkyGrid Git\n'+s
p.write_text(s)
subprocess.run(['docker','compose','restart','gitea'],cwd='/opt/skygrid',check=True)
