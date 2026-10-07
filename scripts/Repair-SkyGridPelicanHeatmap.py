from pathlib import Path
import paramiko
c=paramiko.SSHClient();c.load_host_keys(str(Path.home()/'.ssh/known_hosts'));c.set_missing_host_key_policy(paramiko.RejectPolicy());c.connect('192.168.1.157',username='skygrid',key_filename='C:/ProgramData/SkyGrid/Keys/skygrid-edge01-automation',timeout=15)
import shlex
code="""from pathlib import Path
import shutil,time
p=Path('/var/www/pelican/plugins/player-heatmap-ll/src/CoolPluginPlugin.php')
s=p.read_text()
if 'function getSettingsFormData' not in s:
 b=Path('/var/backups/skygrid-pelican');b.mkdir(mode=0o700,exist_ok=True)
 shutil.copy2(p,b/('CoolPluginPlugin.php.'+str(int(time.time()))))
 method='''    public function getSettingsFormData(): array
    {
        return [
            'widget_position' => config('player-heatmap-ll.widget_position', 'below_console'),
            'show_peak_indicator' => (bool) config('player-heatmap-ll.show_peak_indicator', true),
            'show_stats_header' => (bool) config('player-heatmap-ll.show_stats_header', true),
        ];
    }

'''
 s=s.replace('    public function getSettingsForm(): array',method+'    public function getSettingsForm(): array')
 p.write_text(s)
"""
for cmd in ['sudo python3 -c '+shlex.quote(code),'php -l /var/www/pelican/plugins/player-heatmap-ll/src/CoolPluginPlugin.php','cd /var/www/pelican && sudo -u www-data php artisan view:clear','curl -s -o /dev/null -w "%{http_code}" -H "Host: games.skygridlab.com" http://127.0.0.1/auth/login']:
 _,o,e=c.exec_command(cmd);print(o.read().decode());print(e.read().decode());print('Exit',o.channel.recv_exit_status())
c.close()

