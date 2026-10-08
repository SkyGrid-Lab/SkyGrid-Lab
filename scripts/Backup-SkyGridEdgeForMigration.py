"""Stream a configuration-only EDGE archive over trusted SSH and encrypt locally.
stdin JSON: password (the separately retained Veeam configuration recovery password).
Does not include live mail queue, Redis database, OCI boot volume or cloud policies.
"""
import json,sys,os,hashlib,tarfile,io
from pathlib import Path
import paramiko
from cryptography.hazmat.primitives.ciphers import Cipher,algorithms,modes
from cryptography.hazmat.primitives.kdf.pbkdf2 import PBKDF2HMAC
from cryptography.hazmat.primitives import hashes
cfg=json.load(sys.stdin);dest=Path(sys.argv[1]);dest.parent.mkdir(parents=True,exist_ok=True)
if dest.exists():raise RuntimeError('Destination already exists; use a new filename')
c=paramiko.SSHClient();c.load_host_keys(str(Path.home()/'.ssh/known_hosts'));c.set_missing_host_key_policy(paramiko.RejectPolicy())
c.connect('129.213.59.247',username='ubuntu',key_filename='C:/ProgramData/SkyGrid/Keys/skygrid-edge01-automation',timeout=20)
paths=['etc/caddy','etc/wireguard','etc/postfix','etc/rspamd','etc/redis','etc/fail2ban','etc/ssh','etc/systemd/system','etc/netplan','etc/ufw','etc/letsencrypt','opt/skygrid-operations','opt/unified-monitoring-agent','var/lib/skygrid-govee','srv/skygrid']
existing=[]
for p in paths:
 _,o,e=c.exec_command('sudo test -e /'+p)
 if o.channel.recv_exit_status()==0:existing.append(p)
_,o,e=c.exec_command('sudo tar -czf - -C / '+' '.join(existing))
data=o.read();err=e.read().decode();code=o.channel.recv_exit_status();c.close()
if code!=0:raise RuntimeError('Configuration archive failed: '+err)
# Ensure the tar is readable before storing it encrypted.
with tarfile.open(fileobj=io.BytesIO(data),mode='r:gz') as t:members=len(t.getmembers())
salt=os.urandom(16);iv=os.urandom(12)
key=PBKDF2HMAC(algorithm=hashes.SHA256(),length=32,salt=salt,iterations=600000).derive(cfg['password'].encode())
header=b'SGARCH01'+salt+iv
enc=Cipher(algorithms.AES(key),modes.GCM(iv)).encryptor();enc.authenticate_additional_data(header)
payload=header+enc.update(data)+enc.finalize()+enc.tag
dest.write_bytes(payload)
print(json.dumps({'archive':str(dest),'bytes':len(payload),'members':members,'sha256':hashlib.sha256(payload).hexdigest(),'scope':'EDGE configuration only; live queue/database and OCI infrastructure excluded'}))
