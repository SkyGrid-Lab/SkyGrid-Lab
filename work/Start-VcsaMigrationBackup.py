"""Create a private encrypted appliance backup before the identity migration."""
import json,sys,ssl,urllib.request,base64,paramiko,shlex
from pathlib import Path
cfg=json.load(sys.stdin)
c=paramiko.SSHClient(); c.load_host_keys(str(Path.home()/'.ssh/known_hosts')); c.set_missing_host_key_policy(paramiko.RejectPolicy()); c.connect('192.168.1.155',username='skygrid',key_filename='C:/ProgramData/SkyGrid/Keys/skygrid-edge01-automation')
def run(cmd):
 _,o,e=c.exec_command(cmd); result=o.read().decode(); err=e.read().decode()
 if o.channel.recv_exit_status(): raise RuntimeError(err or result)
 return result
run('id vcsa-backup >/dev/null 2>&1 || sudo useradd -m -d /var/lib/skygrid-vcsa-backup -s /bin/sh vcsa-backup')
ch=c.get_transport().open_session(); ch.exec_command('sudo chpasswd'); ch.sendall(('vcsa-backup:'+cfg['backupPassword']+'\n').encode()); ch.shutdown_write()
if ch.recv_exit_status(): raise RuntimeError('Backup account configuration failed')
config='Match User vcsa-backup\n PasswordAuthentication yes\n AuthenticationMethods password\n AllowUsers vcsa-backup@192.168.1.135\n DisableForwarding yes\n PermitTTY no\nMatch all\n'
run('printf %s '+shlex.quote(config)+' | sudo tee /etc/ssh/sshd_config.d/skygrid-vcsa-backup.conf >/dev/null && sudo sshd -t && sudo systemctl reload ssh')
folder='/var/lib/skygrid-vcsa-backup/pre-pnid-20261005'
run('sudo install -d -m 700 -o vcsa-backup -g vcsa-backup '+folder)
c.close()
ctx=ssl.create_default_context(cafile='work/vcenter-vmca.pem'); base='https://192.168.1.135'
auth=base64.b64encode((cfg['username']+':'+cfg['password']).encode()).decode()
token=json.load(urllib.request.urlopen(urllib.request.Request(base+'/rest/com/vmware/cis/session',data=b'',headers={'Authorization':'Basic '+auth},method='POST'),context=ctx))['value']
def call(path,body=None):
 req=urllib.request.Request(base+path,data=json.dumps(body).encode() if body is not None else None,headers={'vmware-api-session-id':token,'Content-Type':'application/json'})
 return json.load(urllib.request.urlopen(req,context=ctx,timeout=40))['value']
try:
 jobs=call('/rest/appliance/recovery/backup/job')
 if jobs: print('Existing backup jobs:',jobs)
 else:
  piece={'parts':['common','seat'],'backup_password':cfg['backupPassword'],'location_type':'SCP','location':'scp://192.168.1.155'+folder,'location_user':'vcsa-backup','location_password':cfg['backupPassword'],'comment':'Before authorized SkyGrid VCSA identity migration'}
  validated=call('/rest/appliance/recovery/backup/validate',{'piece':piece}); print('Validation:',json.dumps(validated))
  if validated.get('status') != 'OK': raise RuntimeError('Backup target did not validate')
  job=call('/rest/appliance/recovery/backup/job',{'piece':piece}); print('Backup started:',json.dumps(job))
finally:
 urllib.request.urlopen(urllib.request.Request(base+'/rest/com/vmware/cis/session',headers={'vmware-api-session-id':token},method='DELETE'),context=ctx).close()
