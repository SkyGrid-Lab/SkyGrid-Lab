import paramiko,shlex
from pathlib import Path
c=paramiko.SSHClient(); c.load_host_keys(str(Path.home()/'.ssh/known_hosts')); c.set_missing_host_key_policy(paramiko.RejectPolicy()); c.connect('192.168.1.157',username='skygrid',key_filename='C:/ProgramData/SkyGrid/Keys/skygrid-edge01-automation')
php="require 'vendor/autoload.php'; $app=require 'bootstrap/app.php'; $app->make(Illuminate\\Contracts\\Console\\Kernel::class)->bootstrap(); echo 'Job class loaded: '.(class_exists('Cosmii02\\ModpackManager\\Jobs\\InstallModpackJob') ? 'yes' : 'no').PHP_EOL;"
_,o,e=c.exec_command('cd /var/www/pelican && sudo -u www-data php -r '+shlex.quote(php)); print(o.read().decode()); print(e.read().decode()); c.close()
