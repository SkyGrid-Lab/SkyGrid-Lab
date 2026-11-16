"""Emit allowlisted network metadata only. Never emit Caddy headers or WireGuard keys."""
import pathlib,re,json,subprocess,datetime
def run(a):return subprocess.run(a,capture_output=True,text=True,timeout=15).stdout.strip()
text=pathlib.Path('/etc/caddy/Caddyfile').read_text();routes=[]
for host,block in re.findall(r'(?m)^([a-z0-9.-]+\.skygridlab\.com)\s*\{(.*?)(?=^[a-z0-9.-]+\.skygridlab\.com\s*\{|\Z)',text,re.S):
 routes.append({'hostname':host,'listenPort':443,'protocol':'https','authGate':'forward_auth' in block,'authScope':'path-specific' if host=='starlink.skygridlab.com' else 'site','upstreams':sorted(set(re.findall(r'reverse_proxy\s+((?:https?://)?[a-zA-Z0-9.:-]+)',block))),'configured':True})
nft=run(['nft','list','ruleset']);forwards=[]
for l in nft.splitlines():
 if 'dnat to' in l:
  m=re.search(r'(tcp|udp) dport (\d+).*dnat to ([0-9.:]+)',l)
  if m:forwards.append({'protocol':m[1],'publicPort':int(m[2]),'destination':m[3]})
interfaces=[]
for i in json.loads(run(['ip','-j','address'])):
 n=i['ifname']
 if n=='lo':continue
 try:s=int((pathlib.Path('/sys/class/net')/n/'speed').read_text());s=s if s>0 else None
 except:s=None
 interfaces.append({'name':n,'addresses':[a['local'] for a in i.get('addr_info',[]) if a.get('scope')=='global'],'speedMbps':s,'state':i['operstate'],'kind':'tunnel' if n.startswith('wg') else 'cloud virtual NIC'})
listeners=[]
for proto,args in [('tcp',['ss','-H','-lntp']),('udp',['ss','-H','-lnup'])]:
 for l in run(args).splitlines():
  a=l.split();addr,_,port=a[3].rpartition(':')
  if port.isdigit():listeners.append({'protocol':proto,'address':addr.strip('[]'),'port':int(port),'process':', '.join(sorted(set(re.findall(r'\("([^"\n]+)"',l)))) or 'kernel/unknown'})
services=[]
for l in run(['systemctl','list-units','--type=service','--state=running','--no-legend','--no-pager']).splitlines():
 a=l.split(None,4)
 if len(a)>=4:services.append({'name':a[0],'state':'running','description':a[4] if len(a)>4 else ''})
print(json.dumps({'id':'EDGE01','name':'EDGE01','ip':'129.213.59.247','state':'poweredOn','guestOS':'Oracle Cloud Ubuntu','observedUtc':datetime.datetime.now(datetime.timezone.utc).isoformat(),'hostname':'EDGE01','interfaces':interfaces,'publicRoutes':routes,'forwards':forwards,'listeners':listeners,'services':services}))
