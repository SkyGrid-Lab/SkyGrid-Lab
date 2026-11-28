import sys,pathlib,json,ssl,time,urllib.request,shlex,concurrent.futures,socket,datetime,re,collections
BASE=pathlib.Path(__file__).resolve().parent
sys.path.insert(0,str(BASE.parent/'tools-lib'))
from pyVim.connect import SmartConnect,Disconnect
from pyVmomi import vim
import paramiko
c=json.load(sys.stdin);ctx=ssl.create_default_context();si=SmartConnect(host='192.168.1.137',user=c['ESXI01']['user'],pwd=c['ESXI01']['password'],sslContext=ctx)
view=si.content.viewManager.CreateContainerView(si.content.rootFolder,[vim.VirtualMachine],True);vms={v.name:v for v in view.view};g=si.content.guestOperationsManager
alerts=[]
def alert(host,category,message,severity='critical'):return dict(host=host,category=category,message=message,severity=severity)
required={'APP01':['docker'],'GAME01':['docker','nginx','wings'],'TWITCH01':['docker'],'CA01':['nginx','skygrid-step-ca'],'SEC01':['wazuh-manager','wazuh-indexer','wazuh-dashboard']}
expected={'APP01':['skygrid-cron-1','skygrid-gitea-1','skygrid-access','skygrid-remote-web-1','skygrid-remote-guacd-1','skygrid-nextcloud-1','skygrid-db-1','skygrid-redis-1'],'TWITCH01':['twitch-drops-miner-account2-1','twitch-drops-miner-account1-1'],'GAME01':['94bae58b-8e5f-488c-9e25-8bc26872f0d4','18a8958b-210c-4551-836b-11be21b3226b']}
def program(name):
 p="""import json,subprocess,shutil,os,pathlib
def run(a):
 p=subprocess.run(a,capture_output=True,text=True,timeout=20);return p.returncode,p.stdout.strip()
o={'services':{},'containers':[]}
for unit in """+repr(required[name])+""":
 code,out=run(['systemctl','is-active',unit]);o['services'][unit]=out
code,out=run(['systemctl','--failed','--no-legend','--plain','--no-pager']);o['failedUnits']=[x.split()[0] for x in out.splitlines() if x.strip()]
u=shutil.disk_usage('/');o['rootFreeRatio']=u.free/u.total
mem={x.split(':')[0]:int(x.split()[1]) for x in pathlib.Path('/proc/meminfo').read_text().splitlines() if ':' in x and x.split()[1].isdigit()};o['availableMemoryRatio']=mem.get('MemAvailable',mem.get('MemFree',0))/max(1,mem.get('MemTotal',1));o['cpuLoadRatio']=os.getloadavg()[0]/max(1,os.cpu_count() or 1)
if 'docker' in o['services'] and o['services']['docker']=='active':
 code,out=run(['docker','ps','-a','--format','{{json .}}']);o['containers']=[json.loads(x) for x in out.splitlines() if x]
print(json.dumps(o))
"""
 if name=='GAME01':
  php=r'''require '/var/www/pelican/vendor/autoload.php';$app=require '/var/www/pelican/bootstrap/app.php';$app->make(Illuminate\Contracts\Console\Kernel::class)->bootstrap();$q=Illuminate\Support\Facades\DB::table('backups')->join('servers','servers.id','=','backups.server_id')->where('backups.created_at','>',date('Y-m-d H:i:s',time()-86400))->select('servers.name','backups.is_successful','backups.completed_at','backups.created_at')->limit(100)->get();echo json_encode($q);'''
  addition="code,out=run(['php','-r',"+repr(php)+"]);o['pelicanBackups']=json.loads(out) if code==0 else None\n"
  p=p.replace('print(json.dumps(o))',addition+'print(json.dumps(o))')
 return p
def guest(name):
 vm=vms.get('SKYGRID-'+name) or vms.get(name)
 if vm is None or str(vm.runtime.powerState)!='poweredOn':return [alert(name,'vm','Expected VM is not powered on')]
 try:
  creds=c[name];a=vim.vm.guest.NamePasswordAuthentication(username=creds['user'],password=creds['password'],interactiveSession=False)
  f=g.fileManager.CreateTemporaryFileInGuest(vm,a,'skygrid-alert-read-','.json')
  cmd='sudo -n python3 -c '+shlex.quote(program(name))+' > '+shlex.quote(f)+' 2>/dev/null'
  pid=g.processManager.StartProgramInGuest(vm,a,vim.vm.guest.ProcessManager.ProgramSpec(programPath='/bin/sh',arguments='-c '+shlex.quote(cmd)))
  for _ in range(45):
   p=g.processManager.ListProcessesInGuest(vm,a,[pid])[0]
   if p.endTime:break
   time.sleep(1)
  else:raise RuntimeError('Guest observer timeout')
  u=g.fileManager.InitiateFileTransferFromGuest(vm,a,f).url.replace('://*:', '://192.168.1.137:')
  result=json.loads(urllib.request.urlopen(u,context=ctx,timeout=20).read());g.fileManager.DeleteFileInGuest(vm,a,f)
  return interpret(name,result)
 except Exception:return [alert(name,'coverage','Host health observation could not complete','warning')]
def interpret(name,d):
 out=[]
 for unit,status in d['services'].items():
  if status!='active':out.append(alert(name,'service',unit+' is '+status))
 for unit in d.get('failedUnits',[]):out.append(alert(name,'systemd','Failed unit '+unit,'warning'))
 if d['rootFreeRatio']<.15:out.append(alert(name,'storage','Root filesystem has less than 15% free space','warning'))
 if d.get('availableMemoryRatio',1)<.05:out.append(alert(name,'memory','Available memory is below 5%','warning'))
 if d.get('cpuLoadRatio',0)>2:out.append(alert(name,'cpu','Sustained CPU load is over twice the vCPU count','warning'))
 if name=='GAME01':
  backups=d.get('pelicanBackups')
  if backups is None:out.append(alert(name,'coverage','Pelican backup results could not be checked','warning'))
  else:
   for b in backups:
    if b.get('completed_at') and not b.get('is_successful'):out.append(alert(name,'backup','A recent Pelican backup failed for '+b.get('name','Minecraft')))
    elif not b.get('completed_at'):
     try:
      if (datetime.datetime.now(datetime.timezone.utc)-datetime.datetime.fromisoformat(b['created_at']).replace(tzinfo=datetime.timezone.utc)).total_seconds()>7200:out.append(alert(name,'backup','Pelican backup has been pending for over two hours','warning'))
     except (ValueError,KeyError):pass
 containers={x['Names']:x for x in d.get('containers',[])}
 for cname in expected.get(name,[]):
  item=containers.get(cname)
  if not item or item.get('State')!='running':out.append(alert(name,'container',cname+' is not running'))
  elif '(unhealthy)' in item.get('Status',''):out.append(alert(name,'container',cname+' health check failed'))
 return out
try:
 alerts.append(alert('ESXI01','storage-hardware','Recorded SATA/AHCI storage fault needs hardware assessment; disruptive maintenance remains on hold'))
 try:
  req=urllib.request.Request('https://192.168.1.137/host/vmkernel.log',headers={'Cookie':si._stub.cookie})
  with urllib.request.urlopen(req,context=ctx,timeout=20) as response:tail=collections.deque((x.decode(errors='replace') for x in response),maxlen=5000)
  cutoff=datetime.datetime.now(datetime.timezone.utc)-datetime.timedelta(minutes=15)
  faults=[]
  for line in tail:
   if re.search(r'vmw_ahci.*(reset|FAIL|Error)|ScsiDeviceIO.*PHYM816201EH1P9DGN.*failed',line):
    try:
     if datetime.datetime.fromisoformat(line.split()[0].replace('Z','+00:00'))>cutoff:faults.append(line.split()[0])
    except ValueError:pass
  if faults:alerts.append(alert('ESXI01','storage-hardware','Recent storage-path failures at '+faults[-1]))
 except Exception:alerts.append(alert('ESXI01','coverage','Recent storage error log could not be checked','warning'))
 for name in ['SKYGRID-DC01','SKYGRID-DC02','SKYGRID-UTIL01','SKYGRID-EX01','SKYGRID-SEC01','SKYGRID-CA01','SKYGRID-GAME01','SKYGRID-APP01','TWITCH01','ChatGPT01']:
  if name not in vms or str(vms[name].runtime.powerState)!='poweredOn':alerts.append(alert(name,'vm','Expected VM is not powered on'))
 with concurrent.futures.ThreadPoolExecutor(max_workers=3) as pool:
  for rows in pool.map(guest,['APP01','GAME01','TWITCH01','CA01']):alerts.extend(rows)
 ssh=paramiko.SSHClient();ssh.load_host_keys(str(BASE/'known_hosts'));ssh.set_missing_host_key_policy(paramiko.RejectPolicy())
 try:
  ssh.connect('192.168.1.158',username='skygrid',key_filename=r'C:\ProgramData\SkyGrid\CredentialVault\SEC01_ed25519',allow_agent=False,look_for_keys=False,timeout=12)
  _,o,e=ssh.exec_command('sudo -n python3 -c '+shlex.quote(program('SEC01')),timeout=45);alerts.extend(interpret('SEC01',json.loads(o.read())))
 finally:ssh.close()
 for port in (25565,25566):
  try:
   with socket.create_connection(('192.168.1.157',port),5):pass
  except OSError:alerts.append(alert('GAME01','game','Minecraft server port '+str(port)+' is unavailable'))
except Exception:alerts.append(alert('SkyGrid','coverage','Extended host observation failed','warning'))
finally:view.Destroy();Disconnect(si);c.clear()
o={'observedUtc':__import__('datetime').datetime.now(__import__('datetime').timezone.utc).isoformat(),'alerts':alerts}
(BASE/'observations.local.json').write_text(json.dumps(o));print(json.dumps({'hostAlerts':len(alerts)}))


