import paramiko
from pathlib import Path
from pyVim.connect import SmartConnect,Disconnect
from pyVmomi import vim
import json,sys,ssl
cfg=json.load(sys.stdin);si=SmartConnect(host='192.168.1.135',user=cfg['username'],pwd=cfg['password'],sslContext=ssl.create_default_context(cafile='work/vcenter-vmca.pem'))
v=si.content.viewManager.CreateContainerView(si.content.rootFolder,[vim.HostSystem],True);print([(h.name,str(h.runtime.connectionState)) for h in v.view]);v.Destroy();Disconnect(si)
c=paramiko.SSHClient();c.load_host_keys(str(Path.home()/'.ssh/known_hosts'));c.set_missing_host_key_policy(paramiko.RejectPolicy());c.connect('192.168.1.155',username='skygrid',key_filename='C:/ProgramData/SkyGrid/Keys/skygrid-edge01-automation');_,o,e=c.exec_command('systemctl list-timers --all --no-pager | grep -i skygrid');print(o.read().decode());c.close()