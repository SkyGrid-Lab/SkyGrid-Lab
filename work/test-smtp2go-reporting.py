import json,urllib.request,urllib.error
key=json.load(open('/opt/skygrid-operations/smtp2go.json'))['api_key']
for endpoint in ('stats/email_summary','stats/email_cycle','users/smtp/view'):
 req=urllib.request.Request('https://api.smtp2go.com/v3/'+endpoint,data=json.dumps({'api_key':key}).encode(),headers={'Content-Type':'application/json'})
 try:
  with urllib.request.urlopen(req,timeout=20) as r: data=json.load(r)
  print(endpoint,json.dumps(data))
 except urllib.error.HTTPError as e:
  print(endpoint,'HTTP',e.code,e.read().decode())
