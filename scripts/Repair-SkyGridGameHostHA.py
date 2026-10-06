import json,sys,ssl,time
from pyVim.connect import SmartConnect, Disconnect
from pyVmomi import vim
credentials=json.load(sys.stdin)
ctx=ssl.create_default_context(cafile='work/vcenter-leaf-utf8.pem')
ctx.verify_flags |= ssl.VERIFY_X509_PARTIAL_CHAIN
service=SmartConnect(host='192.168.1.135',user=credentials['username'],pwd=credentials['password'],sslContext=ctx)
try:
    content=service.RetrieveContent()
    view=content.viewManager.CreateContainerView(content.rootFolder,[vim.HostSystem],True)
    hosts={host.name:host for host in view.view}
    for name,host in hosts.items(): print(name,host.runtime.dasHostState.state)
    host=hosts['192.168.1.134']
    if host.runtime.dasHostState.state=='fdmUnreachable':
        task=host.ReconfigureHostForDAS_Task()
        print('Reconfigure HA task',task._moId,flush=True)
        while task.info.state in ('queued','running'): time.sleep(3)
        if task.info.state!='success': raise RuntimeError(str(task.info.error))
        print('HA reconfiguration succeeded')
    print('Final host HA state:',host.runtime.dasHostState.state)
finally: Disconnect(service)

