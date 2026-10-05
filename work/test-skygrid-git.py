import json,sys,urllib.request,urllib.parse,base64,re,uuid,ssl,xml.etree.ElementTree as ET,http.cookiejar
credential=json.load(sys.stdin)
username=credential['username'];password=credential['password'];uid=username.split('@')[0].split('\\')[-1]
basic='Basic '+base64.b64encode((username+':'+password).encode()).decode()
jar=http.cookiejar.CookieJar();opener=urllib.request.build_opener(urllib.request.HTTPCookieProcessor(jar))
page=opener.open('https://git.skygridlab.com/user/login',timeout=30).read().decode()
match=re.search(r'name="_csrf"\s+value="([^"]+)"',page) or re.search(r'name="_csrf"\s+content="([^"]+)"',page)
payload=urllib.parse.urlencode({'_csrf':match.group(1) if match else '', 'user_name':username,'password':password,'remember':'false'}).encode()
response=opener.open(urllib.request.Request('https://git.skygridlab.com/user/login',data=payload,headers={'Origin':'https://git.skygridlab.com','Referer':'https://git.skygridlab.com/user/login'}),timeout=30)
body=response.read().decode()
if '/user/login' in response.url: raise RuntimeError('Gitea domain sign-in failed')
print('Gitea domain web sign-in verified:',response.status)
