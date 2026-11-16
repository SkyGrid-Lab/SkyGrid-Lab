import sys,pathlib,json,ssl,urllib.request,base64,time
ROOT=pathlib.Path(__file__).resolve().parent;sys.path.insert(0,str(ROOT.parent/'tools-lib'))
from pyVim.connect import SmartConnect,Disconnect
from pyVmomi import vim
c=json.load(sys.stdin);ctx=ssl.create_default_context();s=SmartConnect(host='192.168.1.137',user=c['user'],pwd=c['password'],sslContext=ctx)
v=s.content.viewManager.CreateContainerView(s.content.rootFolder,[vim.VirtualMachine],True);vm=next(x for x in v.view if x.name=='SKYGRID-UTIL01');g=s.content.guestOperationsManager;a=vim.vm.guest.NamePasswordAuthentication(username=c['guestUser'],password=c['guestPassword'],interactiveSession=False)
def run(script):
 f=g.fileManager.CreateTemporaryFileInGuest(vm,a,'skygrid-map-deploy-','.txt');script="& { $ErrorActionPreference='Stop';"+script+"\n} *>&1 | Out-String -Width 250 | Set-Content -LiteralPath '"+f+"'";p=g.processManager.StartProgramInGuest(vm,a,vim.vm.guest.ProcessManager.ProgramSpec(programPath=r'C:\Windows\System32\WindowsPowerShell\v1.0\powershell.exe',arguments='-NoProfile -NonInteractive -EncodedCommand '+base64.b64encode(script.encode('utf-16le')).decode()))
 for _ in range(90):
  try:result=g.processManager.ListProcessesInGuest(vm,a,[p])[0]
  except vim.fault.InvalidState:
   time.sleep(2);continue
  if result.endTime:break
  time.sleep(1)
 else:raise RuntimeError('Deployment command timeout')
 u=g.fileManager.InitiateFileTransferFromGuest(vm,a,f).url.replace('://*:', '://192.168.1.137:');text=urllib.request.urlopen(u,context=ctx).read().decode('utf-8-sig');print(text);g.fileManager.DeleteFileInGuest(vm,a,f)
 if result.exitCode or 'DEPLOY_ERROR' in text:raise RuntimeError('Deployment command failed')
try:
 folder=r'C:\ProgramData\SkyGrid\Maintenance\NetworkMap-20261116\source';run("New-Item -ItemType Directory -Force -Path '"+folder+"' | Out-Null")
 for name in ['index.html','map.css','map.js','install-edge.py','Install-Backend.ps1']:
  data=(ROOT/name).read_bytes();u=g.fileManager.InitiateFileTransferToGuest(vm,a,folder+'\\'+name,vim.vm.guest.FileManager.WindowsFileAttributes(),len(data),True).replace('://*:', '://192.168.1.137:');urllib.request.urlopen(urllib.request.Request(u,data=data,method='PUT'),context=ctx).read()
 script=r'''
try {
 $folder='C:\ProgramData\SkyGrid\Maintenance\NetworkMap-20261116\source'
 & "$folder\Install-Backend.ps1"
 $d='C:\ProgramData\SkyGrid\Credentials\EDGE01'
 function Invoke-MapEdge($command){& "$env:WINDIR\System32\OpenSSH\ssh.exe" -n -i "$d\id_ed25519" -o "UserKnownHostsFile=$d\known_hosts" -o StrictHostKeyChecking=yes -o IdentitiesOnly=yes -o BatchMode=yes -o ConnectTimeout=10 -o ServerAliveInterval=5 -o ServerAliveCountMax=2 skygrid-admin@129.213.59.247 $command}
 Invoke-MapEdge 'mkdir -p /tmp/skygrid-network-map-20261116'
 if($LASTEXITCODE -ne 0){throw 'EDGE staging failed'}
 foreach($name in @('index.html','map.css','map.js','install-edge.py')){
  & "$env:WINDIR\System32\OpenSSH\scp.exe" -i "$d\id_ed25519" -o "UserKnownHostsFile=$d\known_hosts" -o StrictHostKeyChecking=yes -o IdentitiesOnly=yes -o BatchMode=yes -o ConnectTimeout=10 -o ServerAliveInterval=5 -o ServerAliveCountMax=2 "$folder\$name" 'skygrid-admin@129.213.59.247:/tmp/skygrid-network-map-20261116/'
  if($LASTEXITCODE -ne 0){throw 'EDGE copy failed'}
 }
 Invoke-MapEdge 'sudo -n python3 /tmp/skygrid-network-map-20261116/install-edge.py'
 if($LASTEXITCODE -ne 0){throw 'EDGE install failed'}
 Write-Output 'DEPLOY_OK'
}catch{Write-Output ('DEPLOY_ERROR '+$_.Exception.Message)}
''';run(script)
finally:v.Destroy();Disconnect(s);c.clear()
