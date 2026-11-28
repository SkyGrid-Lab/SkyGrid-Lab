import json,pathlib,time,hashlib,urllib.request,urllib.error,datetime,socket,sys,subprocess
ROOT=pathlib.Path('/var/lib/skygrid-push');ROOT.mkdir(mode=0o700,parents=True,exist_ok=True)
CONFIG=json.loads(pathlib.Path('/etc/skygrid-push/config.json').read_text(encoding='utf-8-sig'))
STATE=ROOT/'state.json'
def utc():return datetime.datetime.now(datetime.timezone.utc).isoformat()
def fetch(url,headers=None,method='GET',body=None):
 with urllib.request.urlopen(urllib.request.Request(url,data=body,headers=headers or {},method=method),timeout=15) as r:return r.status,r.read(2*1024*1024)
def notify(title,message,priority=3):
 payload={'topic':CONFIG['topic'],'title':title,'message':message,'priority':priority,'click':CONFIG['dashboard'],'tags':['warning' if priority>=4 else 'information_source']}
 status,raw=fetch('https://ntfy.sh',{'Content-Type':'application/json'},'POST',json.dumps(payload).encode())
 r=json.loads(raw)
 if status!=200 or r.get('event')!='message':raise RuntimeError('Push delivery was not accepted')
 return r['id']
def evaluate(current,state,now):
 tracking=state.setdefault('tracking',{});active={}
 for a in current:
  key=hashlib.sha256(json.dumps([a.get('host'),a.get('category'),a.get('message')],separators=(',',':')).encode()).hexdigest()
  rec=tracking.setdefault(key,{'first':now,'checks':0});rec['checks']+=1;rec['last']=now;rec['alert']=a;rec['clearChecks']=0
  delay=60 if a.get('severity')=='critical' else 600
  if rec['checks']>=2 and now-rec['first']>=delay:active[key]=rec
 for key in list(tracking):
  if tracking[key].get('last')!=now:
   tracking[key]['clearChecks']=tracking[key].get('clearChecks',0)+1
   if tracking[key]['clearChecks']>=2:del tracking[key]
 return active
def check():
 alerts=[];details={}
 try:
  _,raw=fetch(CONFIG['endpoint'],{'X-SkyGrid-Push':CONFIG['readToken']});d=json.loads(raw)
  if time.time()-datetime.datetime.fromisoformat(d['observedUtc'].replace('Z','+00:00')).timestamp()>180:raise RuntimeError('Stale bridge')
  alerts.extend(d.get('alerts',[]));details=d
 except Exception:alerts.append({'host':'UTIL01','severity':'critical','category':'monitoring','message':'Protected monitoring cannot be reached from EDGE01'})
 for name,url in [('Portal','https://skygridlab.com/'),('Mail','https://mail.skygridlab.com/owa/'),('Files','https://drive.skygridlab.com/'),('Git','https://git.skygridlab.com/'),('Pelican','https://games.skygridlab.com/'),('Twitch 1','https://twitch.skygridlab.com/'),('Twitch 2','https://twitch2.skygridlab.com/'),('Security','https://security.skygridlab.com/')]:
  try:
   try:fetch(url,method='HEAD')
   except urllib.error.HTTPError as e:
    if e.code not in (401,403):raise
  except Exception:alerts.append({'host':name,'severity':'critical','category':'public-route','message':'HTTPS service unavailable or TLS check failed'})
 for unit in ('caddy','postfix','rspamd','redis-server','wg-quick@wg0'):
  if subprocess.run(['systemctl','is-active','--quiet',unit],timeout=10).returncode:
   alerts.append({'host':'EDGE01','severity':'critical','category':'service','message':unit+' is not active'})
 return alerts,details
def main():
 if '--test' in sys.argv:
  print(json.dumps({'testAccepted':True,'messageId':notify('SkyGrid notification test','Your SkyGrid push sender is working. Open the dashboard for server details.')}));return
 try:state=json.loads(STATE.read_text())
 except (OSError,ValueError):state={}
 now=time.time();alerts,details=check();active=evaluate(alerts,state,now);old=set(state.get('announced',[]));ids=set(active)
 # Cleared incidents require two successful observations; never claim recovery on stale/missing data.
 unresolved=set(state['tracking']);clear=bool(old) and not(old&unresolved)
 day=datetime.datetime.now(datetime.timezone.utc).strftime('%Y-%m-%d')
 if state.get('day')!=day:state['day']=day;state['sentToday']=0
 try:
  if CONFIG.get('enabled',False) and state.get('sentToday',0)<60 and now-state.get('lastPush',0)>=120:
   if ids and (ids-old or now-state.get('lastReminder',0)>=21600):
    critical=any(x['alert'].get('severity')=='critical' for x in active.values())
    notify('SkyGrid action required',str(len(ids))+' persistent server issue(s) need attention. Open the dashboard for private details.',4 if critical else 3)
    state.update(announced=list(ids),lastPush=now,lastReminder=now,sentToday=state.get('sentToday',0)+1)
   elif clear and not ids:
    notify('SkyGrid recovered','Previously reported server issues have cleared in two checks. Open the dashboard for details.')
    state.update(announced=[],lastPush=now,sentToday=state.get('sentToday',0)+1)
  state['lastDeliveryError']=None
 except Exception as e:state['lastDeliveryError']={'utc':utc(),'type':type(e).__name__}
 state['lastCheckUtc']=utc();state['currentAlertCount']=len(alerts);state['confirmedAlertCount']=len(ids)
 (ROOT/'private-details.json.new').write_text(json.dumps({'observedUtc':utc(),'alerts':alerts,'monitoring':details}));(ROOT/'private-details.json.new').replace(ROOT/'private-details.json')
 STATE.with_suffix('.new').write_text(json.dumps(state));STATE.with_suffix('.new').replace(STATE)
 print(json.dumps({'observedUtc':utc(),'currentIssues':len(alerts),'confirmedIssues':len(ids),'pushError':state.get('lastDeliveryError')}))
if __name__=='__main__':main()

