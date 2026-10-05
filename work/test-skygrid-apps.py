import json,sys,urllib.request,urllib.parse,base64,re,uuid,ssl,xml.etree.ElementTree as ET,http.cookiejar
credential=json.load(sys.stdin)
username=credential['username'];password=credential['password'];uid=username.split('@')[0].split('\\')[-1]
basic='Basic '+base64.b64encode((username+':'+password).encode()).decode()
url='https://drive.skygridlab.com/remote.php/dav/files/'+urllib.parse.quote(uid)+'/Share%20Drive/'
def dav(path,method,body=None):
 req=urllib.request.Request(path,data=body,method=method,headers={'Authorization':basic,'Depth':'1','Content-Type':'application/octet-stream'})
 return urllib.request.urlopen(req,timeout=30)
with dav(url,'PROPFIND') as r:
 tree=ET.fromstring(r.read());print('Share Drive PROPFIND:',r.status,'entries:',len(tree.findall('{DAV:}response')))
test=url+'skygrid-portal-check-'+uuid.uuid4().hex+'.txt'
created=False
try:
 with dav(test,'PUT',b'SkyGrid portal file verification\n') as r: created=True;print('Share upload:',r.status)
 with dav(test,'GET') as r:
  assert r.read()==b'SkyGrid portal file verification\n';print('Share download content verified')
finally:
 if created:
  with dav(test,'DELETE') as r: print('Temporary check file removed:',r.status)
jar=http.cookiejar.CookieJar();opener=urllib.request.build_opener(urllib.request.HTTPCookieProcessor(jar))
page=opener.open('https://git.skygridlab.com/user/login',timeout=30).read().decode()
match=re.search(r'name="_csrf"\s+value="([^"]+)"',page) or re.search(r'name="_csrf"\s+content="([^"]+)"',page)
payload=urllib.parse.urlencode({'_csrf':match.group(1) if match else '', 'user_name':username,'password':password,'remember':'false'}).encode()
response=opener.open(urllib.request.Request('https://git.skygridlab.com/user/login',data=payload,headers={'Origin':'https://git.skygridlab.com','Referer':'https://git.skygridlab.com/user/login'}),timeout=30)
body=response.read().decode()
if '/user/login' in response.url: raise RuntimeError('Gitea domain sign-in failed')
print('Gitea domain web sign-in verified:',response.status)
