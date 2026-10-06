import json,sys,ssl
from pyVim.connect import SmartConnect,Disconnect
from pyVmomi import vim
cfg=json.load(sys.stdin)
ctx=ssl.create_default_context(cafile='work/vcenter-vmca.pem')
si=SmartConnect(host='192.168.1.135',user=cfg['username'],pwd=cfg['password'],sslContext=ctx)
try:
 c=si.RetrieveContent()
 print('Extensions:',json.dumps([x.key for x in c.extensionManager.extensionList]))
 view=c.viewManager.CreateContainerView(c.rootFolder,[vim.VirtualMachine],True)
 for v in view.view:
  if 'VCSA' in v.name.upper():
   snaps=[]
   def collect(nodes):
    for n in nodes: snaps.append({'name':n.name,'time':str(n.createTime)}); collect(n.childSnapshotList)
   if v.snapshot: collect(v.snapshot.rootSnapshotList)
   print(json.dumps({'vm':v.name,'power':str(v.runtime.powerState),'host':v.runtime.host.name,'snapshots':snaps,'activeTasks':[t.info.name for t in v.recentTask if t.info.state in ('running','queued')]}))
 view.Destroy()
finally: Disconnect(si)
