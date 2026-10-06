import json,sys,os,paramiko,time,base64
cfg=json.load(sys.stdin)
c=paramiko.SSHClient()
known=os.path.join(os.path.dirname(__file__),'vcsa-known-hosts')
if os.path.exists(known): c.load_host_keys(known)
c.set_missing_host_key_policy(paramiko.AutoAddPolicy())
c.connect('192.168.1.135',username='root',password=cfg['password'],look_for_keys=False,allow_agent=False,timeout=20)
c.save_host_keys(known)
s=c.invoke_shell(width=240,height=60)
time.sleep(0.5); s.send('shell\n'); time.sleep(0.5)
while s.recv_ready(): s.recv(65536)
for cmd in cfg['commands']:
 payload=base64.b64encode(cmd.encode()).decode()
 s.send('echo '+payload+' | base64 -d | bash; echo SKYGRID_COMMAND_DONE:$?\n')
 output=''; deadline=time.time()+cfg.get('timeout',60)
 while time.time()<deadline:
  if s.recv_ready():
   output+=s.recv(65536).decode()
   if '\r\nSKYGRID_COMMAND_DONE:' in output: break
  else: time.sleep(0.2)
 print(output,flush=True)
c.close()
