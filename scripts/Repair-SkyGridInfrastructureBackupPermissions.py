"""Grant the existing backup role only to the two approved infrastructure VMs.
Accept vCenter administrator credentials as JSON on stdin; never log credentials.
"""
import json,sys,ssl
from pyVim.connect import SmartConnect,Disconnect
from pyVmomi import vim
c=json.load(sys.stdin)
s=SmartConnect(host='192.168.1.135',user=c['username'],pwd=c['password'],sslContext=ssl.create_default_context(cafile='work/vcenter-vmca.pem'))
try:
 a=s.content.authorizationManager
 role=next(r for r in a.roleList if r.name=='SkyGrid-Veeam-Backup')
 principal='VSPHERE.LOCAL\\svc-veeam'
 v=s.content.viewManager.CreateContainerView(s.content.rootFolder,[vim.VirtualMachine],True)
 for name in ['TWITCH01','VCSA01']:
  matches=[vm for vm in v.view if vm.name==name]
  if len(matches)!=1:raise RuntimeError('Expected exactly one VM: '+name)
  vm=matches[0]
  a.SetEntityPermissions(vm,[vim.AuthorizationManager.Permission(principal=principal,group=False,roleId=role.roleId,propagate=False)])
  assert any(p.principal==principal and p.roleId==role.roleId for p in a.RetrieveEntityPermissions(vm,False))
  print(json.dumps({'vm':name,'role':role.name,'verified':True}))
 v.Destroy()
finally:Disconnect(s)
