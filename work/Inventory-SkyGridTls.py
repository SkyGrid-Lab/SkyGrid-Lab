import ssl,socket,json,concurrent.futures
from cryptography import x509
hosts=[('vcsa01.skygridlab.com','192.168.1.135',443),('esxi01.skygridlab.com','192.168.1.132',443),('esxi02.skygridlab.com','192.168.1.133',443),('esxi03.skygridlab.com','192.168.1.134',443),('skygrid-dc01.ad.skygridlab.com','192.168.1.150',636),('skygrid-dc02.ad.skygridlab.com','192.168.1.151',636),('mail.skygridlab.com','192.168.1.152',443),('mail.skygridlab.com','192.168.1.153',443),('files.skygridlab.com','192.168.1.154',8091)]+[(n+'.skygridlab.com','129.213.59.247',443) for n in ['edge01','drive','git','starlink','vcsa']]
def inspect(t):
 name,ip,port=t
 try:
  with socket.create_connection((ip,port),timeout=8) as s:
   with ssl._create_unverified_context().wrap_socket(s,server_hostname=name) as tls:c=x509.load_der_x509_certificate(tls.getpeercert(binary_form=True))
  try:san=c.extensions.get_extension_for_class(x509.SubjectAlternativeName).value;names=san.get_values_for_type(x509.DNSName)
  except x509.ExtensionNotFound:names=[]
  return {'name':name,'ip':ip,'port':port,'subject':c.subject.rfc4514_string(),'issuer':c.issuer.rfc4514_string(),'dnsNames':names,'expires':c.not_valid_after_utc.isoformat(),'matchesName':name.lower() in [n.lower() for n in names]}
 except Exception as e:return {'name':name,'ip':ip,'port':port,'error':str(e)}
results=list(concurrent.futures.ThreadPoolExecutor(8).map(inspect,hosts));open('outputs/services-expansion/certificate-inventory.json','w').write(json.dumps(results,indent=2));print(json.dumps(results,indent=2))
