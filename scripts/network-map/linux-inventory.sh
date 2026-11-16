sudo -n python3 - <<'PY'
import json,subprocess,pathlib,datetime,re,socket
def run(a):
 p=subprocess.run(a,capture_output=True,text=True,timeout=15);return p.stdout.strip()
o={'observedUtc':datetime.datetime.now(datetime.timezone.utc).isoformat(),'hostname':socket.gethostname(),'interfaces':[],'listeners':[],'services':[],'containers':[],'disks':[]}
for i in json.loads(run(['ip','-j','address'])):
 n=i['ifname']
 if n=='lo' or n.startswith(('veth','br-','docker')):continue
 p=pathlib.Path('/sys/class/net')/n
 try:speed=int((p/'speed').read_text());speed=speed if speed>0 else None
 except:speed=None
 o['interfaces'].append({'name':n,'addresses':[a['local'] for a in i.get('addr_info',[]) if a.get('scope')=='global'],'state':i['operstate'],'speedMbps':speed,'kind':'tunnel' if n.startswith(('wg','tun')) else 'virtual NIC'})
for proto,args in [('tcp',['ss','-H','-lntp']),('udp',['ss','-H','-lnup'])]:
 for l in run(args).splitlines():
  a=l.split();endpoint=a[3];addr,_,port=endpoint.rpartition(':')
  if not port.isdigit():continue
  names=re.findall(r'\("([^"\n]+)"',l)
  o['listeners'].append({'protocol':proto,'address':addr.strip('[]'),'port':int(port),'process':', '.join(sorted(set(names))) or 'kernel/unknown'})
for l in run(['systemctl','list-units','--type=service','--state=running','--no-legend','--no-pager']).splitlines():
 a=l.split(None,4)
 if len(a)>=4:o['services'].append({'name':a[0],'state':'running','description':a[4] if len(a)>4 else ''})
if run(['systemctl','is-active','docker'])=='active':
 ids=run(['docker','ps','-q']).split()
 if ids:
  for c in json.loads(run(['docker','inspect',*ids])):
   o['containers'].append({'name':c['Name'].lstrip('/'),'image':c['Config']['Image'],'state':c['State']['Status'],'health':c['State'].get('Health',{}).get('Status'),'ports':c['NetworkSettings'].get('Ports',{}),'addresses':{n:v.get('IPAddress') for n,v in c['NetworkSettings']['Networks'].items()}})
for l in run(['df','-B1','--output=source,size,avail,target','/']).splitlines()[1:]:
 a=l.split();o['disks'].append({'name':a[0],'sizeBytes':int(a[1]),'freeBytes':int(a[2]),'mount':a[3]})
o['routes']=json.loads(run(['ip','-j','route']))
print(json.dumps(o))
PY
