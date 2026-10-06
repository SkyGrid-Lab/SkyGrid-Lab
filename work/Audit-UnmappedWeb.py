import urllib.request,urllib.error,concurrent.futures,json,re,socket,ssl
from pathlib import Path
from cryptography import x509
class NoRedirect(urllib.request.HTTPRedirectHandler):
 def redirect_request(self,*args,**kwargs):return None
opener=urllib.request.build_opener(NoRedirect())
def inspect(ip):
 r={'ip':ip}
 try:
  page=opener.open('http://'+ip,timeout=5);html=page.read(20000).decode(errors='replace');m=re.search(r'<title[^>]*>(.*?)</title>',html,re.I|re.S);r.update(status=page.status,title=m.group(1).strip() if m else '',server=page.headers.get('Server'))
 except urllib.error.HTTPError as e:r.update(status=e.code,location=e.headers.get('Location'),server=e.headers.get('Server'))
 except Exception as e:r['httpError']=type(e).__name__
 # Unauthenticated certificate inventory only; no HTTPS page or credentials exchanged.
 try:
  with socket.create_connection((ip,443),timeout=4) as s:
   with ssl._create_unverified_context().wrap_socket(s,server_hostname=ip) as t: cert=x509.load_der_x509_certificate(t.getpeercert(binary_form=True))
  r['certificateSubject']=cert.subject.rfc4514_string()
  try:r['certificateDNS']=cert.extensions.get_extension_for_class(x509.SubjectAlternativeName).value.get_values_for_type(x509.DNSName)
  except:r['certificateDNS']=[]
 except:pass
 return r
ips=['192.168.1.'+str(i) for i in [1,3,4,5,123,124,137,138,140]]
r=list(concurrent.futures.ThreadPoolExecutor(9).map(inspect,ips));Path('outputs/services-expansion/network-unmapped-web-audit.json').write_text(json.dumps(r,indent=2));print(json.dumps(r,indent=2))
