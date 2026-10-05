import sys,json,urllib.request,urllib.error
c=json.load(sys.stdin); base='https://starlink.skygridlab.com/monitoring'
request=urllib.request.Request(base+'/login',data=json.dumps(c).encode(),headers={'Content-Type':'application/json'})
with urllib.request.urlopen(request,timeout=20) as response: token=json.load(response)['token']
try:
 with urllib.request.urlopen(urllib.request.Request(base+'/admin',headers={'Authorization':'Bearer '+token}),timeout=20) as response: data=json.load(response)
 backups=data.get('backups'); assert backups,'No Veeam report'
 assert len(backups['vms'])==6
 assert all(vm['latestRestoreUtc'] for vm in backups['vms'])
 assert not any('Independent VM backups are not configured' in alert['message'] for alert in data['alerts'])
 print(json.dumps({'observedUtc':backups['observedUtc'],'receivedUtc':backups['receivedUtc'],'jobs':backups['jobs'],'protectedVMs':len(backups['vms']),'offclusterCopyConfigured':backups['repository']['offclusterCopyConfigured']}))
 with open('outputs/services-expansion/backup-report-observation.json','w') as f:json.dump(backups,f,indent=2)
finally:
 urllib.request.urlopen(urllib.request.Request(base+'/logout',data=b'',headers={'Authorization':'Bearer '+token}),timeout=20).close()
try:urllib.request.urlopen(base+'/admin',timeout=20);raise AssertionError('Anonymous admin access')
except urllib.error.HTTPError as e:assert e.code==401
print('Protected live backup reporting verified; anonymous access rejected.')
