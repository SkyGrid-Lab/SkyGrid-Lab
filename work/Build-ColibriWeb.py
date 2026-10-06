from pathlib import Path
import paramiko
c=paramiko.SSHClient();c.load_host_keys(str(Path.home()/'.ssh/known_hosts'));c.set_missing_host_key_policy(paramiko.RejectPolicy());c.connect('192.168.1.155',username='skygrid',key_filename='C:/ProgramData/SkyGrid/Keys/skygrid-edge01-automation')
script='''import urllib.request,json,hashlib,tarfile,os,subprocess
base='https://nodejs.org/dist/'
versions=json.load(urllib.request.urlopen(base+'index.json'));version=next(v['version'] for v in versions if v['version'].startswith('v22.'))
name='node-'+version+'-linux-x64.tar.xz';archive='/home/skygrid/'+name
urllib.request.urlretrieve(base+version+'/'+name,archive)
checks=urllib.request.urlopen(base+version+'/SHASUMS256.txt').read().decode();expected=next(l.split()[0] for l in checks.splitlines() if l.split()[-1]==name)
if hashlib.sha256(open(archive,'rb').read()).hexdigest()!=expected:raise RuntimeError('Node checksum mismatch')
with tarfile.open(archive) as tar:tar.extractall('/home/skygrid',filter='data')
bin='/home/skygrid/node-'+version+'-linux-x64/bin';env=dict(os.environ,PATH=bin+':'+os.environ['PATH'])
print('Verified Node',version,flush=True)
subprocess.run([bin+'/npm','ci','--ignore-scripts','--no-audit','--no-fund'],cwd='/home/skygrid/colibri-stage/web',env=env,check=True)
subprocess.run([bin+'/npm','run','build'],cwd='/home/skygrid/colibri-stage/web',env=env,check=True)
subprocess.run(['sudo','cp','-a','/home/skygrid/colibri-stage/web/dist','/opt/skygrid-colibri/web/dist'],check=True)
subprocess.run(['sudo','chown','-R','root:root','/opt/skygrid-colibri/web/dist'],check=True)
print('Colibri web dashboard built',flush=True)
'''
ch=c.get_transport().open_session();ch.exec_command('python3 -');ch.sendall(script.encode());ch.shutdown_write();print(ch.makefile('r').read().decode());print(ch.makefile_stderr('r').read().decode());print('exit',ch.recv_exit_status());c.close()
