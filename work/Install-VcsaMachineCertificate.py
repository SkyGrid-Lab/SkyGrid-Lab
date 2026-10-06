import json,sys,time,paramiko,re
cfg=json.load(sys.stdin)
c=paramiko.SSHClient(); c.load_host_keys('work/vcsa-known-hosts')
c.connect('192.168.1.135',username='root',password=cfg['password'],look_for_keys=False,allow_agent=False,timeout=20)
s=c.invoke_shell(width=200,height=60); time.sleep(.5); s.send('shell\n'); time.sleep(.5)
while s.recv_ready(): s.recv(65536)
s.send('/usr/lib/vmware-vmca/bin/certificate-manager\n')
certdir=cfg.get('certdir','/storage/core/skygrid-tls-20261005')
steps=[('Option[1 to 8]:','1'),('Enter username',cfg['ssoUser']),('Enter password:',cfg['ssoPassword']),('Option [1 or 2]:','2'),('File :',certdir+'/machine.crt'),('File :',certdir+'/machine.key'),('File :',certdir+'/vmca-root.crt'),('Continue operation : Option[Y/N] ?','Y')]
idx=0; buf=''; deadline=time.time()+1200
while time.time()<deadline:
 if s.recv_ready():
  t=s.recv(65536).decode(); buf+=t
  for secret in (cfg['password'],cfg['ssoPassword']): t=t.replace(secret,'[REDACTED]')
  print(t,flush=True)
  if idx<len(steps) and steps[idx][0] in buf:
   s.send(steps[idx][1]+'\n'); idx+=1; buf=''
  elif idx==len(steps) and ('root@photon-machine' in buf or 'root@vcsa01' in buf or 'completed successfully' in buf): break
 else: time.sleep(.5)
c.close()
print('PROMPTS_COMPLETED',idx,flush=True)

