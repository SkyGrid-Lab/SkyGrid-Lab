import json,sys,time,paramiko
cfg=json.load(sys.stdin)
client=paramiko.SSHClient()
client.load_host_keys(cfg['known_hosts']) if __import__('os').path.exists(cfg['known_hosts']) else None
client.set_missing_host_key_policy(paramiko.AutoAddPolicy())
client.connect('192.168.1.133',username=cfg['username'],password=cfg['password'],timeout=15,look_for_keys=False,allow_agent=False)
client.save_host_keys(cfg['known_hosts'])
for command in ['/etc/init.d/hostd restart','/etc/init.d/vpxa restart']:
 print(command,flush=True)
 stdin,stdout,stderr=client.exec_command(command,timeout=90)
 print(stdout.read().decode(),flush=True)
 print(stderr.read().decode(),flush=True)
 rc=stdout.channel.recv_exit_status()
 if rc: raise RuntimeError('Management service restart failed: '+str(rc))
 time.sleep(5)
client.close()
