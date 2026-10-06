import json,sys,ssl,urllib.request,urllib.parse,urllib.error,http.cookiejar,base64
cfg=json.load(sys.stdin)
ctx=ssl.create_default_context(cafile='work/vcenter-vmca.pem')
opener=urllib.request.build_opener(urllib.request.HTTPSHandler(context=ctx),urllib.request.HTTPCookieProcessor(http.cookiejar.CookieJar()))
page=opener.open('https://vcsa01.skygridlab.com/ui/login',timeout=30)
url=page.url.replace('passwordEntry=1','passwordSupplied=1');page.read()
data=urllib.parse.urlencode({'CastleAuthorization':'Basic '+base64.b64encode((cfg['username']+':'+cfg['password']).encode()).decode()}).encode()
try:
 response=opener.open(urllib.request.Request(url,data=data,headers={'Content-Type':'application/x-www-form-urlencoded'}),timeout=30); body=response.read().decode();print(json.dumps({'status':response.status,'saml_response_present':'SAMLResponse' in body,'body_length':len(body)}))
except urllib.error.HTTPError as e:print(json.dumps({'status':e.code,'body_length':len(e.read())}))
