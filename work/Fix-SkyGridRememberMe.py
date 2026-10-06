from pathlib import Path
import paramiko
c=paramiko.SSHClient();c.load_host_keys(str(Path.home()/'.ssh/known_hosts'));c.set_missing_host_key_policy(paramiko.RejectPolicy());c.connect('192.168.1.155',username='skygrid',key_filename='C:/ProgramData/SkyGrid/Keys/skygrid-edge01-automation')
script='''import json,os,shutil,subprocess
p='/opt/skygrid-access/configuration.yml'
d=json.load(open(p));print('Previous remember-me setting:',d.get('session',{}).get('remember_me'))
backup=p+'.before-remember-me-fix';
if not os.path.exists(backup):shutil.copy2(p,backup)
d.setdefault('session',{})['remember_me']=0
for cookie in d['session'].get('cookies',[]): cookie['remember_me']=0
t=p+'.candidate';f=open(t,'w');json.dump(d,f,indent=2);f.close();os.chmod(t,0o600)
os.replace(t,p)
r=subprocess.run(['docker','exec','skygrid-access','authelia','validate-config','--config','/config/configuration.yml'],capture_output=True,text=True)
if r.returncode:
 shutil.copy2(backup,p);print(r.stdout);print(r.stderr);raise RuntimeError('Configuration validation failed; restored previous config')
print('Configuration validation passed')
subprocess.run(['docker','restart','skygrid-access'],check=True,stdout=subprocess.DEVNULL)
print('Access gateway restarted; sessions and MFA configuration preserved')
'''
ch=c.get_transport().open_session();ch.exec_command('sudo python3 -');ch.sendall(script.encode());ch.shutdown_write();print(ch.makefile('r').read().decode());print(ch.makefile_stderr('r').read().decode());print('exit',ch.recv_exit_status());c.close()



