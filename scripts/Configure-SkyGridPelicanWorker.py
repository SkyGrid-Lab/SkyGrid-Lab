"""Configure the existing systemd worker for long modpack installations."""
import paramiko,shlex,sys
from pathlib import Path
c=paramiko.SSHClient(); c.load_host_keys(str(Path.home()/'.ssh/known_hosts')); c.set_missing_host_key_policy(paramiko.RejectPolicy()); c.connect('192.168.1.157',username='skygrid',key_filename='C:/ProgramData/SkyGrid/Keys/skygrid-edge01-automation',timeout=20)
timeout=int(sys.argv[1]) if len(sys.argv)>1 else 660
retry=int(sys.argv[2]) if len(sys.argv)>2 else 720
if retry<=timeout or timeout<60: raise ValueError('Retry must exceed worker timeout')
code='''from pathlib import Path
import re
p=Path('/var/www/pelican/.env')
text=p.read_text()
backup=Path('/var/www/pelican/.env.before-modpack-worker')
if not backup.exists():
 backup.write_text(text); backup.chmod(0o600)
if re.search(r'^DB_QUEUE_RETRY_AFTER=',text,re.M): text=re.sub(r'^DB_QUEUE_RETRY_AFTER=.*$', 'DB_QUEUE_RETRY_AFTER=720',text,flags=re.M)
else: text+='\\nDB_QUEUE_RETRY_AFTER=720\\n'
p.write_text(text)
folder=Path('/etc/systemd/system/pelican-queue.service.d'); folder.mkdir(exist_ok=True)
(folder/'modpack.conf').write_text('[Service]\\nExecStart=\\nExecStart=/usr/bin/php /var/www/pelican/artisan queue:work --sleep=3 --tries=3 --timeout=660\\n')
'''
code=code.replace('720',str(retry)).replace('660',str(timeout))
def run(cmd):
 _,o,e=c.exec_command(cmd); out=o.read().decode(); err=e.read().decode()
 if o.channel.recv_exit_status(): raise RuntimeError(err or out)
 print(out.strip())
run('sudo python3 -c '+shlex.quote(code))
run('sudo systemctl daemon-reload')
run('cd /var/www/pelican && sudo -u www-data php artisan config:cache && sudo -u www-data php artisan queue:restart')
c.close()
