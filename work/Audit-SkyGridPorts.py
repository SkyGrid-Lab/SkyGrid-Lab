import socket,concurrent.futures,json
from pathlib import Path
ports=[22,80,443,8080,8443,5480,9090,8006,9443,5000,8123,32400,8096,3389]
def probe(t):
 ip,port=t
 try:
  s=socket.create_connection((ip,port),timeout=.45);s.close();return {'ip':ip,'port':port}
 except:return None
with concurrent.futures.ThreadPoolExecutor(100) as pool:r=[v for v in pool.map(probe,[(f'192.168.1.{i}',p) for i in range(1,255) for p in ports]) if v]
Path('outputs/services-expansion/network-port-audit.json').write_text(json.dumps(r,indent=2));print(json.dumps(r))
