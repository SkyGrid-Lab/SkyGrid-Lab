import sys,json,paramiko
from pathlib import Path
cfg=json.load(sys.stdin)
c=paramiko.SSHClient(); c.load_host_keys(str(Path.home()/'.ssh/known_hosts')); c.set_missing_host_key_policy(paramiko.RejectPolicy()); c.connect('129.213.59.247',username='ubuntu',key_filename='C:/ProgramData/SkyGrid/Keys/skygrid-edge01-automation')
ch=c.get_transport().open_session()
ch.exec_command("curl -sS -H 'Content-Type: application/json' -H 'X-Forwarded-Proto: https' -H 'X-Forwarded-Host: auth.skygridlab.com' -H 'Host: auth.skygridlab.com' --data-binary @- http://10.90.0.3:19091/api/firstfactor")
ch.sendall(json.dumps({'username':cfg.get('username','hunter.adams.da'),'password':cfg['password'],'keepMeLoggedIn':False}).encode()); ch.shutdown_write()
out=b''
while True:
 b=ch.recv(65536)
 if not b: break
 out+=b
result=json.loads(out)
print(json.dumps({'status':result.get('status'),'message':result.get('message'),'redirection':result.get('data',{}).get('redirect')}))
c.close()
