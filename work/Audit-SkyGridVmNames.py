import json,sys,ssl
from pyVim.connect import SmartConnect,Disconnect
from pyVmomi import vim
cfg=json.load(sys.stdin);si=SmartConnect(host='192.168.1.135',user=cfg['username'],pwd=cfg['password'],sslContext=ssl.create_default_context(cafile='work/vcenter-vmca.pem'))
c=si.RetrieveContent();view=c.viewManager.CreateContainerView(c.rootFolder,[vim.VirtualMachine],True)
data=[{'vm':v.name,'power':str(v.runtime.powerState),'guestHostname':v.guest.hostName,'ip':v.guest.ipAddress} for v in view.view];view.Destroy();Disconnect(si)
open('outputs/services-expansion/network-vm-audit.json','w').write(json.dumps(data,indent=2));print(json.dumps(data))
