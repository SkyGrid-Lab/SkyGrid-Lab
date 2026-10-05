import socket,ssl,json
results=[]
for host,port,label in [('192.168.1.135',443,'vCenter'),('192.168.1.156',3389,'Veeam RDP'),('192.168.1.155',22,'APP SSH'),('192.168.1.150',636,'AD LDAPS'),('192.168.1.132',443,'ESXi01')]:
 try:
  s=socket.socket();s.settimeout(12);s.bind(('10.90.0.10',0));s.connect((host,port));s.close();results.append({'service':label,'result':'Connected','source':'10.90.0.10'})
 except Exception as e:results.append({'service':label,'result':type(e).__name__+': '+str(e)})
print(json.dumps(results))
if any(r['result']!='Connected' for r in results):raise SystemExit(1)
