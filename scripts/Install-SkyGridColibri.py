from pathlib import Path
import paramiko
key='C:/ProgramData/SkyGrid/Keys/skygrid-edge01-automation'
c=paramiko.SSHClient();c.load_host_keys(str(Path.home()/'.ssh/known_hosts'));c.set_missing_host_key_policy(paramiko.RejectPolicy());c.connect('192.168.1.155',username='skygrid',key_filename=key)
def run(cmd):
 _,o,e=c.exec_command(cmd);out=o.read().decode();err=e.read().decode()
 if o.channel.recv_exit_status():raise RuntimeError(err or out)
 return out
def write(path,data):
 ch=c.get_transport().open_session();ch.exec_command('sudo tee '+path+' >/dev/null');ch.sendall(data.encode());ch.shutdown_write()
 if ch.recv_exit_status():raise RuntimeError('write failed')
run('id colibri >/dev/null 2>&1 || sudo useradd --system --home /var/lib/skygrid-colibri --shell /usr/sbin/nologin colibri')
run('sudo install -d -m 755 /opt/skygrid-colibri; sudo cp -a /home/skygrid/colibri-stage/. /opt/skygrid-colibri/; sudo chown -R root:root /opt/skygrid-colibri; sudo install -d -o colibri -g colibri -m 750 /var/lib/skygrid-colibri; sudo cp -a /home/skygrid/colibri-download-venv /opt/skygrid-colibri/download-venv; sudo chown -R root:root /opt/skygrid-colibri/download-venv')
downloader='''import json,hashlib,os
from pathlib import Path
from huggingface_hub import HfApi,snapshot_download
repo='Kreuzzelg/qwen36-35b-a3b-colibri-i4-gs64';root=Path('/var/lib/skygrid-colibri');target=root/'model';status=root/'download-status.json'
info=HfApi().model_info(repo,files_metadata=True)
manifest={'repo':repo,'revision':info.sha,'files':[{'name':f.rfilename,'size':f.size,'sha256':getattr(f.lfs,'sha256',None) if f.lfs else None} for f in info.siblings]}
(root/'model-manifest.json').write_text(json.dumps(manifest,indent=2))
status.write_text(json.dumps({'state':'downloading','revision':info.sha,'bytes':sum(f.size or 0 for f in info.siblings)}))
print('Pinned revision',info.sha,'total bytes',sum(f.size or 0 for f in info.siblings),flush=True)
snapshot_download(repo_id=repo,revision=info.sha,local_dir=target,max_workers=2)
status.write_text(json.dumps({'state':'verifying','revision':info.sha}))
for f in manifest['files']:
 p=target/f['name']
 if f['size'] is not None and p.stat().st_size!=f['size']:raise RuntimeError('Size mismatch '+f['name'])
 if f['sha256']:
  h=hashlib.sha256()
  with p.open('rb') as stream:
   for block in iter(lambda:stream.read(8*1024*1024),b''):h.update(block)
  if h.hexdigest()!=f['sha256']:raise RuntimeError('SHA256 mismatch '+f['name'])
status.write_text(json.dumps({'state':'verified','revision':info.sha}))
print('Model download and published SHA256 verification complete',flush=True)
'''
write('/opt/skygrid-colibri/download-model.py',downloader)
downloadunit='''[Unit]
Description=Download and verify pinned Colibri Qwen model
After=network-online.target
[Service]
Type=oneshot
User=colibri
Group=colibri
Environment=HOME=/var/lib/skygrid-colibri
Environment=HF_HOME=/var/lib/skygrid-colibri/huggingface
Environment=HF_HUB_DISABLE_XET=1
ExecStart=/opt/skygrid-colibri/download-venv/bin/python /opt/skygrid-colibri/download-model.py
TimeoutStartSec=infinity
CPUQuota=100%
MemoryMax=2G
Nice=15
UMask=0027
NoNewPrivileges=true
ProtectSystem=strict
ProtectHome=true
ReadWritePaths=/var/lib/skygrid-colibri
PrivateTmp=true
RemainAfterExit=yes
[Install]
WantedBy=multi-user.target
'''
write('/etc/systemd/system/skygrid-colibri-download.service',downloadunit)
serveunit='''[Unit]
Description=SkyGrid Colibri local AI
Requires=skygrid-colibri-download.service
After=skygrid-colibri-download.service network-online.target
[Service]
User=colibri
Group=colibri
WorkingDirectory=/var/lib/skygrid-colibri
Environment=HOME=/var/lib/skygrid-colibri
Environment=OMP_NUM_THREADS=2
Environment=COLI_NO_BROWSER=1
ExecStart=/usr/bin/python3 /opt/skygrid-colibri/c/coli serve --model /var/lib/skygrid-colibri/model --ram 8 --ctx 2048 --gpu none --host 10.90.0.3 --port 18088 --allowed-host ai.skygridlab.com --ngen 256 --max-queue 2 --queue-timeout 600
Restart=on-failure
RestartSec=15
TimeoutStopSec=30
CPUQuota=200%
MemoryHigh=9G
MemoryMax=10G
TasksMax=64
Nice=10
UMask=0027
NoNewPrivileges=true
ProtectSystem=strict
ProtectHome=true
ReadWritePaths=/var/lib/skygrid-colibri
PrivateTmp=true
[Install]
WantedBy=multi-user.target
'''
write('/etc/systemd/system/skygrid-colibri.service',serveunit)
run('sudo systemctl daemon-reload && sudo systemctl enable skygrid-colibri.service && sudo systemctl start --no-block skygrid-colibri.service')
print(run('sudo systemctl show skygrid-colibri-download.service -p ActiveState -p SubState; sudo systemctl show skygrid-colibri.service -p ActiveState -p SubState'))
c.close()
