import sys,json,ssl,urllib.request,http.cookiejar,time,socket
cfg=json.load(sys.stdin)
jar=http.cookiejar.CookieJar()
opener=urllib.request.build_opener(urllib.request.HTTPCookieProcessor(jar),urllib.request.HTTPSHandler(context=ssl.create_default_context()))
base='https://auth.skygridlab.com'
req=urllib.request.Request(base+'/api/firstfactor',data=json.dumps({'username':'hunter.adams.da','password':cfg['password'],'keepMeLoggedIn':cfg.get('remember',False)}).encode(),headers={'Content-Type':'application/json'},method='POST')
try:
 result=json.load(opener.open(req)); print('Login status:',result.get('status'))
 print('Cookie metadata:',[(c.name,c.domain,c.path,c.secure,c.expires) for c in jar])
 for path in ['/api/state','/api/configuration','/api/user/info']:
  try:
   r=opener.open(base+path); data=json.load(r); print(path,r.status,json.dumps(data))
  except urllib.error.HTTPError as e: print(path,e.code)
 if cfg.get('testVcenterGate'):
  class NoRedirect(urllib.request.HTTPRedirectHandler):
   def redirect_request(self,*args,**kwargs): return None
  original=socket.getaddrinfo
  socket.getaddrinfo=lambda host,*a,**kw:original('129.213.59.247' if host=='vcsa01.skygridlab.com' else host,*a,**kw)
  probe=urllib.request.build_opener(urllib.request.HTTPCookieProcessor(jar),urllib.request.HTTPSHandler(context=ssl.create_default_context()),NoRedirect())
  try:
   probe.open('https://vcsa01.skygridlab.com/ui/');raise RuntimeError('Password-only session unexpectedly reached vCenter')
  except urllib.error.HTTPError as e:
   location=e.headers.get('Location','');print('Password-only vCenter gate:',e.code,'redirected to MFA:',location.startswith('https://auth.skygridlab.com/'))
   if e.code not in (302,401) or not location.startswith('https://auth.skygridlab.com/'):raise
  finally:socket.getaddrinfo=original
 if cfg.get('testEnrollment'):
  start=time.time()
  req=urllib.request.Request(base+'/api/user/session/elevation',data=b'{}',headers={'Content-Type':'application/json'},method='POST')
  try:
   response=opener.open(req,timeout=20); result=json.load(response); print('Enrollment notification:',response.status,result.get('status'),'seconds',round(time.time()-start,2))
   for path in ['/api/state','/api/configuration','/api/user/info','/api/user/session/elevation']:
    try:
     r=opener.open(base+path); print('After renewal:',path,r.status,json.dumps(json.load(r)))
    except urllib.error.HTTPError as e: print('After renewal:',path,e.code)
  except Exception as e: print('Enrollment notification error:',type(e).__name__,str(e),'seconds',round(time.time()-start,2))
finally:
 try: opener.open(urllib.request.Request(base+'/api/logout',data=b'{}',headers={'Content-Type':'application/json'},method='POST')).close()
 except Exception: pass

