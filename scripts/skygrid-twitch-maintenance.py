"""Fixed maintenance UI/API; private Bearer key is injected by the MFA gateway."""
from http.server import BaseHTTPRequestHandler,ThreadingHTTPServer
from pathlib import Path
import hmac,json,subprocess,os
KEY=Path('/etc/skygrid-twitch-maintenance.key').read_text().strip()
HTML='''<!doctype html><meta name="viewport" content="width=device-width"><title>Twitch miner updates</title><style>body{background:#07121f;color:#eef6ff;font:16px system-ui;max-width:750px;margin:50px auto;padding:20px}button{padding:14px;background:#62d5ff;border:0;border-radius:8px}pre{white-space:pre-wrap}</style><h1>Twitch miner updates</h1><p>Update both miners together. Saved account volumes are retained and backed up before restart. Both miners will briefly stop. Twitch may still require a new sign-in.</p><button id="update">Update both miners</button><pre id="status">Loading status…</pre><script>
const status=document.querySelector('#status'),button=document.querySelector('#update');async function refresh(){try{const r=await fetch('status',{cache:'no-store'});if(!r.ok)throw Error('Sign in again to view status.');const d=await r.json();status.textContent=d.active?'Update running · '+(d.state||'starting'):d.message||'No update running.';button.disabled=d.active;}catch(e){status.textContent=e.message;button.disabled=true;}}button.onclick=async()=>{if(!confirm('Update both miners? Their streams will pause during restart. Saved data will be retained.'))return;button.disabled=true;try{const r=await fetch('update',{method:'POST',headers:{'Content-Type':'application/json','X-SkyGrid-Confirm':'update-both'},body:JSON.stringify({confirm:'update-both'})});if(!r.ok)throw Error('Update not started. Refresh status or sign in again.');await refresh();}catch(e){status.textContent=e.message;}};refresh();setInterval(refresh,5000);
</script>'''
class Handler(BaseHTTPRequestHandler):
    def log_message(self,*args):pass
    def authorized(self):return hmac.compare_digest(self.headers.get('Authorization',''),'Bearer '+KEY)
    def send(self,code,data,kind='application/json'):
        body=data.encode() if isinstance(data,str) else json.dumps(data).encode();self.send_response(code);self.send_header('Content-Type',kind);self.send_header('Cache-Control','no-store');self.send_header('X-Content-Type-Options','nosniff');self.end_headers();self.wfile.write(body)
    def do_GET(self):
        if not self.authorized():return self.send(401,{'error':'Unauthorized'})
        if self.path=='/maintenance/':return self.send(200,HTML,'text/html; charset=utf-8')
        if self.path!='/maintenance/status':return self.send(404,{})
        active=subprocess.run(['systemctl','is-active','--quiet','skygrid-twitch-update.service']).returncode==0
        p=Path('/var/lib/skygrid-twitch-updater/status.json');d=json.loads(p.read_text()) if p.exists() else {'state':'ready','message':'Ready to update both miners.'};d['active']=active;self.send(200,d)
    def do_POST(self):
        if not self.authorized():return self.send(401,{'error':'Unauthorized'})
        if self.path!='/maintenance/update':return self.send(404,{})
        if self.headers.get('Origin')!='https://twitch.skygridlab.com' or self.headers.get('X-SkyGrid-Confirm')!='update-both':return self.send(403,{'error':'Confirmation required'})
        try:
            length=int(self.headers.get('Content-Length','0'))
            if not 0<length<128:raise ValueError()
            if json.loads(self.rfile.read(length)).get('confirm')!='update-both':raise ValueError()
        except Exception:return self.send(400,{'error':'Invalid confirmation'})
        if subprocess.run(['systemctl','is-active','--quiet','skygrid-twitch-update.service']).returncode==0:return self.send(409,{'error':'Already running'})
        subprocess.run(['systemctl','start','--no-block','skygrid-twitch-update.service'],check=True);self.send(202,{'state':'starting'})
ThreadingHTTPServer(('192.168.1.35',8090),Handler).serve_forever()
