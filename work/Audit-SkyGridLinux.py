from pathlib import Path
import paramiko,json,concurrent.futures,socket
key='C:/ProgramData/SkyGrid/Keys/skygrid-edge01-automation'
def inspect(t):
 ip,user=t;c=paramiko.SSHClient();c.load_host_keys(str(Path.home()/'.ssh/known_hosts'));c.set_missing_host_key_policy(paramiko.RejectPolicy());c.connect(ip,username=user,key_filename=key,timeout=15)
 result={'ip':ip}
 for label,cmd in [('hostname','hostname -f'),('listeners','sudo ss -lntup | head -60'),('running','systemctl list-units --type=service --state=running --no-pager --no-legend'),('webnames',"sudo grep -hE '^[a-zA-Z0-9*_.-]+\\.skygridlab\\.com|server_name' /etc/caddy/Caddyfile /etc/nginx/sites-enabled/* 2>/dev/null")]:
  _,o,e=c.exec_command(cmd);result[label]=o.read().decode()
 c.close();return result
results=list(concurrent.futures.ThreadPoolExecutor(3).map(inspect,[('129.213.59.247','ubuntu'),('192.168.1.155','skygrid'),('192.168.1.157','skygrid')]))
Path('outputs/services-expansion/network-linux-audit.json').write_text(json.dumps(results,indent=2))
for r in results:print(r['ip'],r['hostname'],r['webnames'],r['listeners'])
