from pathlib import Path
import paramiko
c=paramiko.SSHClient(); c.load_host_keys(str(Path.home()/'.ssh/known_hosts')); c.set_missing_host_key_policy(paramiko.RejectPolicy()); c.connect('129.213.59.247',username='ubuntu',key_filename='C:/ProgramData/SkyGrid/Keys/skygrid-edge01-automation')
code='''import urllib.request,time
for size in [0,1500,3000,6000]:
 h={"Host":"auth.skygridlab.com","X-Forwarded-Proto":"https","Cookie":"test="+"x"*size}
 t=time.time()
 try:
  r=urllib.request.urlopen(urllib.request.Request("http://10.90.0.3:19091/api/state",headers=h),timeout=8); print(size,r.status,round(time.time()-t,2),flush=True)
 except Exception as e: print(size,type(e).__name__,str(e),round(time.time()-t,2),flush=True)
'''
_,o,e=c.exec_command("python3 - <<'PY'\n"+code+'\nPY'); print(o.read().decode()); print(e.read().decode()); c.close()
