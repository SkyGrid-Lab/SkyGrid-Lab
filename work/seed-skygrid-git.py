import sys,json,urllib.request,urllib.error,base64
c=json.load(sys.stdin);name=c['username'].split('@')[0]
auth='Basic '+base64.b64encode((c['username']+':'+c['password']).encode()).decode()
def request(path,data=None):
 req=urllib.request.Request('https://git.skygridlab.com/api/v1'+path,data=json.dumps(data).encode() if data is not None else None,headers={'Authorization':auth,'Content-Type':'application/json'})
 with urllib.request.urlopen(req,timeout=30) as r: return json.load(r) if r.status!=204 else None
user=request('/user');assert user['is_admin'],'Domain admin group did not grant Git administration'
repositories={
'lab-runbooks':{'README.md':'# SkyGrid Lab runbooks\n\nPrivate operational documentation for SkyGrid Lab.\n\n- [Service map](service-map.md)\n- [Mail operations](mail-operations.md)\n- [Recovery and snapshots](recovery.md)\n\nKeep passwords, tokens, and private keys outside Git.\n','service-map.md':'# Service map\n\nThe portal at https://skygridlab.com embeds Nextcloud and Gitea, links webmail, and provides Starlink and administrative monitoring.\n\nAPP01 runs Nextcloud, PostgreSQL, Redis, and Gitea. EDGE01 provides HTTPS, incoming SMTP, spam filtering, and WireGuard connectivity. UTIL01 hosts the Windows Share Drive and monitoring API. DC01/DC02 provide the directory and DNS; EX01/EX02 host Exchange.\n\nFiles preserve user SMB permissions. Public telemetry is read-only; operational details require Domain Admin sign-in.\n','mail-operations.md':'# Mail operations\n\nIncoming SMTP is accepted only for known recipients, filtered by Rspamd, and forwarded over verified TLS to Exchange. Exchange and gateway bounces use SMTP2GO.\n\nReview queue age and service state in the portal Operations page. Update the gateway recipient allowlist when mailboxes or aliases change. Preserve certificate name verification during renewal.\n\nConfirmed inbound and outbound tests completed on 2026-10-03. Messages previously forwarded to Gmail remain there.\n','recovery.md':'# Recovery status\n\nIndependent VM backups are not configured. vCenter snapshots are rollback points that depend on the original VM and datastore. Review snapshots older than 72 hours and consolidation warnings. Never treat snapshot monitoring as backup success.\n\nA recovery plan should protect directory/system state, Exchange databases, the Windows share, and application databases/configurations on independent storage, with a tested restore.\n'},
'lab-automation':{'README.md':'# SkyGrid Lab automation\n\nPrivate, reviewed automation for SkyGrid Lab. Start with the read-only health check. Store credentials outside this repository.\n','Get-SkyGridPublicHealth.ps1':"$ErrorActionPreference='Stop'\n$health=Invoke-RestMethod 'https://starlink.skygridlab.com/monitoring/status' -TimeoutSec 15\n$health.services | Select-Object service,state,reporting,expected\n"}}
for repo,files in repositories.items():
 try: request('/repos/'+name+'/'+repo)
 except urllib.error.HTTPError as e:
  if e.code!=404: raise
  request('/user/repos',{'name':repo,'private':True,'auto_init':False,'description':'SkyGrid Lab '+('operational guides' if repo=='lab-runbooks' else 'reviewed automation')})
 for path,content in files.items():
  try: request('/repos/'+name+'/'+repo+'/contents/'+path);continue
  except urllib.error.HTTPError as e:
   if e.code!=404: raise
  request('/repos/'+name+'/'+repo+'/contents/'+path,{'message':'Add initial SkyGrid Lab documentation','content':base64.b64encode(content.encode()).decode(),'branch':'main'})
 print('Private repository initialized:',repo)
