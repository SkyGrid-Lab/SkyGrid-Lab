import json,subprocess,datetime,urllib.request,ssl,http.client,socket,os,re,time
root='/opt/skygrid-operations'
config=json.load(open(root+'/config.json'))
now=datetime.datetime.now(datetime.timezone.utc)
services=[]
for name in ['postfix','rspamd','redis-server','caddy','wg-quick@wg0']:
 result=subprocess.run(['systemctl','is-active',name],capture_output=True,text=True)
 services.append({'name':name,'state':result.stdout.strip()})
queue=[json.loads(line) for line in subprocess.check_output(['postqueue','-j'],text=True).splitlines() if line]
hours=[{'hourUtc':(now.replace(minute=0,second=0,microsecond=0)-datetime.timedelta(hours=23-i)).isoformat(),'delivered':0,'deferred':0,'rejected':0} for i in range(24)]
for path in ['/var/log/postfix.log.1','/var/log/postfix.log']:
 try:
  with open(path,errors='replace') as f:
   for line in f:
    try:
     at=datetime.datetime.strptime(str(now.year)+' '+line[:15],'%Y %b %d %H:%M:%S').replace(tzinfo=datetime.timezone.utc)
    except ValueError: continue
    index=23-int((now.replace(minute=0,second=0,microsecond=0)-at.replace(minute=0,second=0,microsecond=0)).total_seconds()/3600)
    if not 0<=index<24: continue
    if 'postfix/relay[' in line and 'status=sent' in line: hours[index]['delivered']+=1
    elif 'status=deferred' in line: hours[index]['deferred']+=1
    elif 'NOQUEUE: reject:' in line: hours[index]['rejected']+=1
 except FileNotFoundError: pass
mail={'queued':len(queue),'deferred':sum(q.get('queue_name')=='deferred' for q in queue),'oldestSeconds':max([int(time.time()-q['arrival_time']) for q in queue] or [0]),'services':services,'hours':hours,'smtp2go':{'state':'awaiting reporting API key'}}
if os.path.exists(root+'/smtp2go.json'):
 try:
  key=json.load(open(root+'/smtp2go.json'))['api_key']
  request=urllib.request.Request('https://api.smtp2go.com/v3/stats/email_summary',data=json.dumps({'api_key':key}).encode(),headers={'Content-Type':'application/json'})
  with urllib.request.urlopen(request,timeout=15) as response: mail['smtp2go']={'state':'connected','summary':json.load(response)}
 except Exception: mail['smtp2go']={'state':'reporting unavailable'}
try:
 with urllib.request.urlopen('http://10.90.0.3:13091/metrics',timeout=10) as response: apps=json.load(response)
except Exception: apps={'error':'App collector cannot be reached'}
try:
 request=urllib.request.Request('https://starlink.skygridlab.com/api/dish/status',data=b'{}',headers={'Content-Type':'application/json'})
 with urllib.request.urlopen(request,timeout=15) as response: dish=json.load(response)['data']['dishGetStatus']
 starlink={'reachable':True,'dropRate':dish.get('popPingDropRate'),'latencyMs':dish.get('popPingLatencyMs'),'downlinkBps':dish.get('downlinkThroughputBps'),'uplinkBps':dish.get('uplinkThroughputBps'),'alerts':[name for name,state in dish.get('alerts',{}).items() if state is True]}
except Exception: starlink={'error':'Telemetry cannot be reached'}
from skygrid_govee import collect as collect_govee
data={'observedUtc':now.isoformat(),'mail':mail,'applications':apps,'starlink':starlink,'environment':collect_govee()}
from skygrid_linux_metrics import observe
data['servers']=[observe('SKYGRID-EDGE01','Public gateway',['postfix','rspamd','redis-server','caddy','wg-quick@wg0'])]
# The bridge IP is private; certificate verification remains against the public certificate name.
class Bridge(http.client.HTTPSConnection):
 def connect(self):
  self.sock=self._context.wrap_socket(socket.create_connection(('10.90.0.2',8091),timeout=15),server_hostname='files.skygridlab.com')
connection=Bridge('files.skygridlab.com',context=ssl.create_default_context(),timeout=15)
connection.request('POST','/operations',json.dumps(data),{'Content-Type':'application/json','X-SkyGrid-Agent':config['token']})
response=connection.getresponse();response.read();connection.close()
if response.status!=200: raise RuntimeError('Operations ingestion failed: '+str(response.status))
print('Mail, app, snapshot and telemetry observations submitted')

