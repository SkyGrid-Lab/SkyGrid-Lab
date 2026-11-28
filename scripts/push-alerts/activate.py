import json,pathlib,sys,time
sys.path.insert(0,'/opt/skygrid-push')
import edge_watch as w
alerts,details=w.check()
if not details.get('observedUtc'):raise RuntimeError('Protected bridge is unavailable; activation refused')
p=pathlib.Path('/etc/skygrid-push/config.json');config=json.loads(p.read_text(encoding='utf-8-sig'))
config['enabled']=True;p.write_text(json.dumps(config))
print(json.dumps({'activated':True,'monitoringUtc':details['observedUtc'],'currentIssues':len(alerts),'issues':[{'host':a.get('host'),'category':a.get('category'),'severity':a.get('severity'),'message':a.get('message')} for a in alerts]}))

