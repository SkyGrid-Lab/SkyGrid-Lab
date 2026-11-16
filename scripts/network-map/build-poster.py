"""Build a standalone, precisely labelled SVG poster from a private snapshot."""
import json,pathlib,html,textwrap,collections,csv
R=pathlib.Path(__file__).resolve().parent;D=json.loads((R/'inventory.json').read_text());O=R/'picture';O.mkdir(exist_ok=True)
W=3000;parts=[];BG='#0a111a';BOX='#111f2d';TEAL='#64ddc5';BLUE='#7cabff';ORANGE='#ffad76';MUTED='#9cb1c8'
def esc(s):return html.escape(str(s))
def rect(x,y,w,h,fill=BOX,stroke='#2b4359',rx=12):parts.append(f'<rect x="{x}" y="{y}" width="{w}" height="{h}" rx="{rx}" fill="{fill}" stroke="{stroke}"/>')
def text(x,y,s,size=20,color='#e7eff8',weight=400,mono=False):parts.append(f'<text x="{x}" y="{y}" font-family="{esc("Consolas, monospace" if mono else "Segoe UI, Arial, sans-serif")}" font-size="{size}" font-weight="{weight}" fill="{color}">{esc(s)}</text>')
def wrap(x,y,s,width=74,size=18,color=MUTED,step=25):
 for l in textwrap.wrap(str(s),width=width,break_long_words=True,break_on_hyphens=False) or ['']:
  text(x,y,l,size,color);y+=step
 return y
def cable(x1,y1,x2,y2,color=TEAL,speed=None):
 width=10 if speed and speed>=10000 else 6 if speed and speed>=1000 else 2
 parts.append(f'<path d="M{x1} {y1} L{x2} {y2}" fill="none" stroke="{color}" stroke-width="{width}"'+(' stroke-dasharray="8 8"' if not speed else '')+'/>')
def card(x,y,w,h,title,subtitle='',accent=TEAL):
 rect(x,y,w,h);rect(x+1,y+1,5,h-2,accent,accent,2);text(x+24,y+40,title,27,'#e7eff8',700)
 if subtitle:text(x+24,y+72,subtitle,18,MUTED)
def ranges(vals):
 vals=sorted(set(vals));runs=[]
 if not vals:return ''
 start=last=vals[0]
 for n in vals[1:]:
  if n==last+1:last=n
  else:runs.append(str(start) if start==last else f'{start}–{last}');start=last=n
 runs.append(str(start) if start==last else f'{start}–{last}');return ', '.join(runs)
roles={'APP01':'Applications · identity · WireGuard transit','GAME01':'Pelican · Wings · Minecraft','TWITCH01':'Twitch Drops Miner × 2','DC01':'Active Directory · DNS · global catalog','DC02':'Active Directory · DNS · global catalog','EX01':'Exchange · mailbox and mail transport','UTIL01':'Veeam · monitoring · administration','SEC01':'Wazuh manager · indexer · dashboard','CA01':'Private issuing certificate authority','ROOTCA01':'Offline root certificate authority','ChatGPT01':'Administration workstation'}
names={22:'SSH',25:'SMTP',53:'DNS',80:'HTTP',88:'Kerberos',111:'RPC / NFS',123:'NTP',135:'RPC mapper',139:'NetBIOS',389:'LDAP',443:'HTTPS',445:'SMB',464:'Kerberos password',587:'SMTP submission',636:'LDAPS',2022:'Wings SFTP',3268:'Global catalog',3269:'Global catalog TLS',3389:'RDP',5985:'WinRM HTTP',5986:'WinRM TLS',8080:'Wings / HTTP app',8081:'Miner dashboard 2',8091:'Monitoring API',9389:'AD Web Services',9443:'step-ca HTTPS',1514:'Wazuh agent traffic',1515:'Wazuh enrollment',55000:'Wazuh API',9200:'Indexer',25565:'ATM10 8.5 · Minecraft Java',25566:'BRC 1-27 · vanilla Minecraft',13000:'Gitea',13080:'Nextcloud',13082:'Guacamole remote console',13083:'Remote session broker',13091:'Maintenance broker',19091:'Authelia',8090:'Miner maintenance'}
def external(l):return not l['address'].startswith('127.') and l['address'] not in ('::1','localhost')
def portlabel(h,p):
 if h['id']=='TWITCH01' and p==8080:return 'Miner dashboard 1'
 if h['id']=='GAME01' and p==80:return 'Pelican Panel'
 if h['id']=='GAME01' and p==8080:return 'Wings API'
 if h['id']=='SEC01' and p==443:return 'Wazuh dashboard HTTPS'
 if p in names:return names[p]
 for c in h.get('containers',[]):
  if any(int(b['HostPort'])==p for bs in c.get('ports',{}).values() for b in bs or []):return c['name']
 return next((l.get('process') or 'listener' for l in h.get('listeners',[]) if l['port']==p),'listener')
text(65,70,'SKYGRID  /  HOMELAB',20,TEAL,700);text(65,133,'The network, mapped.',64,'#eff6ff',750)
text(65,178,'Systems, link rates, running applications and public exposure',24,MUTED)
text(65,214,'Verified snapshot: '+D['completedUtc'].replace('T','  ').split('.')[0]+' UTC  ·  Private infrastructure reference',18,MUTED)
text(2110,75,'LINK LEGEND',18,TEAL,700)
for yy,speed,color,label in [(110,10000,BLUE,'10 Gb/s virtual adapter'),(147,1000,TEAL,'1 Gb/s physical / virtual'),(184,None,'#ad9bd6','Tunnel or unmeasured capacity')]:
 cable(2110,yy,2185,yy,color,speed);text(2205,yy+6,label,18,MUTED)
text(2110,228,'Line width = reported rate; dashed = unknown',17,MUTED)
# Topology. No invented switch models or port-to-cable associations.
card(65,280,550,145,'Internet / Spectrum','WAN capacity not measured')
card(760,280,650,145,'EDGE01 · Oracle Cloud','129.213.59.247 · Caddy / Postfix / WireGuard',ORANGE)
cable(615,350,760,350,'#7d8ea2');text(634,325,'WAN',17,MUTED)
card(65,515,550,145,'LAN gateway / switching','192.168.1.0/24 · physical port layout unknown')
card(760,515,650,145,'APP01 · private transit','WireGuard 10.90.0.3 → 192.168.1.155')
cable(340,425,340,515,'#7d8ea2');text(365,480,'Unknown rate',18,MUTED)
cable(1085,425,1085,515,'#ad9bd6');text(1110,480,'Encrypted WireGuard · capacity unknown',18,MUTED)
cable(615,585,760,585,'#7d8ea2')
hv=D['hypervisor'];card(65,765,1345,245,'ESXI01 · '+hv['model'],hv['name']+' · 192.168.1.137')
text(90,878,hv['cpu'],22);text(90,914,f"{hv['memoryMiB']/1024:.1f} GiB RAM · ESXi 7.0.3 build-24784741 · 11 VMs / 10 online",21,MUTED)
text(90,952,'Management API: TCP 443 · authenticated reachability verified',19,MUTED)
text(90,983,'vmnic0 / ne1000 · 1000 Mb/s · full duplex',19,TEAL)
cable(340,660,340,765,TEAL,hv['pnics'][0]['speedMbps']);text(365,720,'1 Gb/s physical host uplink',20,TEAL,600)
card(1515,515,500,145,'vSwitch0','VM Network · VLAN 0 / untagged')
cable(1410,885,2040,885,'#7d8ea2');cable(2040,885,2040,585,'#7d8ea2');cable(2015,585,2040,585,'#7d8ea2')
text(1515,745,'Virtual switching shares the host uplink.',19,MUTED)
text(1515,780,'A 10 Gb/s guest adapter does not make',19,MUTED);text(1515,810,'the physical network 10 Gb/s.',19,MUTED)
text(1515,950,'WireGuard peers: EDGE .1 · UTIL .2 · APP .3',18,'#baa9e6');text(1515,980,'Tunnel subnet: 10.90.0.0/24',18,'#baa9e6')
# Right-side exposure reference.
rx=2110;py=300;text(rx,py,'OPEN TO THE WEB / PUBLIC ROUTES',21,ORANGE,700);py+=34
py=wrap(rx,py,'Configured routes and observed responses are separate evidence. A login page does not prove anonymous access.',76,17,step=23)+20
for r in D['edge']['publicRoutes']:
 check=next((c for c in D['publicHttpChecks'] if c['hostname']==r['hostname']),{})
 text(rx,py,r['hostname']+':443',21,'#edf3fc',650);py+=28
 auth='Gateway auth' if r['authGate'] else 'Application-controlled access'
 if r.get('authScope')=='path-specific':auth='Mixed access by URL path'
 text(rx,py,auth+' · '+('HTTPS '+str(check['status']) if 'status' in check else check.get('error','not tested')),16,ORANGE if check.get('error') else MUTED);py+=26
 for u in r['upstreams']:text(rx+10,py,'→ '+u,18,'#b5c9e1',mono=True);py+=24
 if not r['upstreams']:text(rx+10,py,'Static response / redirect',17,MUTED);py+=24
 py+=17
py+=20;text(rx,py,'CLOUDFLARE / OTHER HTTPS',19,ORANGE,700);py+=32
knownhosts={r['hostname'] for r in D['edge']['publicRoutes']}
for c in D['publicHttpChecks']:
 if c['hostname'] in knownhosts:continue
 text(rx,py,c['hostname']+':443',20);py+=27;text(rx,py,'HTTPS '+str(c.get('status','unknown'))+' · public DNS address used',17,MUTED);py+=40
py+=15;text(rx,py,'EDGE PORT FORWARDS',19,ORANGE,700);py+=34
for f in D['edge']['forwards']:text(rx,py,f"{f['protocol'].upper()} {f['publicPort']} → {f['destination']}",18,'#bad0ed',mono=True);py+=30
py+=25;text(rx,py,'OBSERVED PUBLIC TCP',19,ORANGE,700);py+=32
for p in D['publicPortChecks']:text(rx,py,f"{p['port']}/tcp · {p['state']}",19,ORANGE if p['state']=='reachable' else MUTED);py+=29
py+=15;py=wrap(rx,py,'Source: administration workstation using public DNS/IPs. This is not an independent external vantage point. UDP forwards are configured, not externally tested.',74,17,step=24)
# Guests. Main poster lists all non-loopback fixed TCP listeners and key UDP services.
order=['APP01','GAME01','TWITCH01','DC01','DC02','EX01','UTIL01','SEC01','CA01','ChatGPT01','ROOTCA01']
hosts=sorted(D['hosts'],key=lambda h:order.index(h['id']))
rowY=1190;cards=[];firstBus=rowY-45
cable(2040,885,2040,firstBus,'#7d8ea2')
for row in range(4):
 rowhosts=hosts[row*3:row*3+3];spec=[]
 cable(35,rowY-45,2040 if row==0 else 1697,rowY-45,'#7d8ea2')
 if row>0:cable(35,firstBus,35,rowY-45,'#7d8ea2')
 for h in rowhosts:
  ports=sorted({l['port'] for l in h.get('listeners',[]) if l['protocol']=='tcp' and l['port']<49152 and external(l)})
  # Exact names/ports are retained in the accompanying reference CSV as well.
  entries=[]
  for p in ports:
   if p in names:entries.append((f'{p}/tcp',portlabel(h,p)))
  udp=sorted({l['port'] for l in h.get('listeners',[]) if l['protocol']=='udp' and l['port'] in (53,67,68,88,123,137,138,389,443,19132,51820) and external(l)})
  for p in udp:entries.append((f'{p}/udp',('SMB over QUIC' if h['id']=='UTIL01' and p==443 else {137:'NetBIOS name service',138:'NetBIOS datagram'}.get(p,names.get(p,next((l.get('process','') for l in h['listeners'] if l['port']==p),'listener'))))))
  other=ranges([p for p in ports if p not in names]);extra=len(textwrap.wrap('Other TCP <49152: '+other,62)) if other else 0
  containerlines=len(textwrap.wrap('Containers: '+', '.join(c['name'] for c in h.get('containers',[])),62)) if h.get('containers') else 0
  height=max(300,185+len(entries)*27+extra*23+containerlines*23+80)
  spec.append((h,entries,height))
 rowH=max(s[2] for s in spec)
 for col,(h,entries,height) in enumerate(spec):
  x=65+col*660;y=rowY;w=625;state=h['state']=='poweredOn'
  iface=next((i for i in h.get('interfaces',[]) if h.get('ip') in i.get('addresses',[])),{});speed=iface.get('speedMbps')
  cable(x+w/2,y-45,x+w/2,y,BLUE if speed and speed>=10000 else TEAL,speed)
  text(x+w/2+15,y-18,f'{speed/1000:g} Gb/s virtual' if speed else 'Offline / unknown rate',17,MUTED)
  card(x,y,w,rowH,h['id']+('  ●' if state else '  ○'),h.get('ip') or 'Powered off · no current address',TEAL if state else '#6e8096')
  text(x+24,y+105,roles[h['id']],18,MUTED)
  text(x+24,y+136,f"{h['vcpus']} vCPU · {h['memoryMiB']/1024:g} GiB RAM · "+('online' if state else 'offline'),18,MUTED)
  ly=y+179
  for port,label in entries:
   text(x+24,ly,port,18,'#b5c9e1',mono=True)
   text(x+172,ly,label[:43],18);ly+=27
  other=ranges(sorted({l['port'] for l in h.get('listeners',[]) if l['protocol']=='tcp' and l['port']<49152 and external(l) and l['port'] not in names}))
  if other:ly=wrap(x+24,ly+10,'Other TCP <49152: '+other,62,16,MUTED,step=23)
  if h.get('containers'):
   ly=wrap(x+24,ly+12,'Containers: '+', '.join(c['name'] for c in h['containers']),62,16,MUTED,step=23)
  if not state:text(x+24,ly+10,'Offline root kept disconnected; no live listeners.',18,MUTED)
  text(x+24,y+rowH-23,(f"{len(h.get('services',[]))} running services · {len(h.get('listeners',[]))} listener bindings" if state else 'Offline · live service inventory unavailable'),16,TEAL if state else MUTED)
 rowY+=rowH+85
 # All guest rows join the same conceptual virtual fabric, not invented switch ports.
 # Conceptual shared virtual bus; physical switch port assignments remain unknown.
text(65,1090,'MANAGED VIRTUAL MACHINES',22,TEAL,700)
text(65,1120,'Non-loopback TCP ports below49152 and key UDP ports · exact process/bind details in companion inventory',17,MUTED)
# Storage and coverage footers.
bottom=max(rowY,py+80);card(65,bottom,1950,250,'SHARED STORAGE · ESXi DATASTORE','Capacity inventory only; the previously recorded physical SSD fault is unresolved')
for i,d in enumerate(hv['disks']):
 x=90+i*380;text(x,bottom+117,d['model'].strip(),20);text(x,bottom+151,f"{d['capacityGiB']:g} GiB",21,TEAL)
ds=hv['datastores'][0];text(90,bottom+212,f"{ds['name']} · {ds['capacityBytes']/1099511627776:.2f} TiB total · {ds['freeBytes']/1099511627776:.2f} TiB free",20,MUTED)
fy=bottom+315;text(65,fy,'HOW TO READ THIS PICTURE',20,TEAL,700)
fy=wrap(65,fy+35,'Physical switch/router hardware and cable ports are unverified. Virtual NIC rates are not measured end-to-end throughput. Public exposure comes from Caddy/NAT configuration plus observed HTTP/TCP results; local listeners alone do not establish Internet access.',205,18,step=26)
fy=wrap(65,fy+18,'Dynamic RPC ports, DNS ephemeral UDP sockets, loopback bindings and exact running service/process names are preserved in the companion CSV files. This picture is a point-in-time snapshot, not a live service. Personal/home devices were not scanned.',205,18,step=26)
text(65,fy+48,'SKYGRID LAB  ·  '+D['completedUtc'][:10]+'  ·  Visual layout inspired by Goblinmine/homelab-diagram',17,MUTED)
H=fy+100
svg=f'<svg xmlns="http://www.w3.org/2000/svg" width="{W}" height="{H}" viewBox="0 0 {W} {H}"><title>SkyGrid Lab network topology and services</title><rect width="{W}" height="{H}" fill="{BG}"/>'+''.join(parts)+'</svg>'
(O/'SkyGrid-Network-Map.svg').write_text(svg,encoding='utf-8')
# Full fidelity companion tables: no hidden omissions, credentials or environment values.
with (O/'SkyGrid-Listening-Ports.csv').open('w',newline='',encoding='utf-8-sig') as f:
 w=csv.writer(f);w.writerow(['Host','IP','Protocol','Port','Bound address','Exact process','Services in process'])
 for h in D['hosts']+[D['edge'],hv]:
  for l in h.get('listeners',[]):w.writerow([h.get('id'),h.get('ip'),l['protocol'],l['port'],l['address'],l.get('process'),'; '.join(l.get('services',[]))])
with (O/'SkyGrid-Running-Services.csv').open('w',newline='',encoding='utf-8-sig') as f:
 w=csv.writer(f);w.writerow(['Host','Exact service name','Description','State'])
 for h in D['hosts']+[D['edge'],hv]:
  for s in h.get('services',[]):w.writerow([h['id'],s['name'],s.get('description'),s['state']])
print(json.dumps({'svg':str(O/'SkyGrid-Network-Map.svg'),'width':W,'height':H,'snapshot':D['completedUtc']}))
