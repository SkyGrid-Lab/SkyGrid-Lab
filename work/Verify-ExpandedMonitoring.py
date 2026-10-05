import json,sys,urllib.request
c=json.load(sys.stdin);base='https://starlink.skygridlab.com/monitoring'
def req(path,data=None,token=None):
 r=urllib.request.Request(base+path,data=json.dumps(data).encode() if data else None,headers={'Content-Type':'application/json',**({'Authorization':'Bearer '+token} if token else {})})
 with urllib.request.urlopen(r,timeout=20) as f:return json.load(f)
t=req('/login',c)['token']
try:
 d=req('/admin',token=t);e=d['operations']['environment'];print(json.dumps({'servers':[{k:s.get(k) for k in ('host','cpuPercent','memoryPercent','receivedUtc','metricSource')} for s in d['servers']],'environment':{'state':e['state'],'observedUtc':e['observedUtc'],'sensors':[{'name':x['name'],'online':x['online'],'historyPoints':len(x['history'])} for x in e['devices']]}}))
 with open('outputs/services-expansion/expanded-monitoring-observation.json','w') as f:json.dump(d,f,indent=2)
finally:req('/logout',{},t)
