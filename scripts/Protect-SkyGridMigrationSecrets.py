"""Create portable encrypted credential escrow; stdin JSON never logged.
Same SGARCH01 authenticated format as EDGE archive. Recovery password is separate.
"""
import sys,json,os,io,tarfile,hashlib
from pathlib import Path
from cryptography.hazmat.primitives.ciphers import Cipher,algorithms,modes
from cryptography.hazmat.primitives.kdf.pbkdf2 import PBKDF2HMAC
from cryptography.hazmat.primitives import hashes
c=json.load(sys.stdin);out=Path(sys.argv[1]);out.parent.mkdir(parents=True,exist_ok=True)
if out.exists():raise RuntimeError('Output already exists')
buf=io.BytesIO()
with tarfile.open(fileobj=buf,mode='w:gz') as tar:
 b=json.dumps(c['credentials'],indent=2).encode();info=tarfile.TarInfo('credentials.json');info.size=len(b);info.mode=0o600;tar.addfile(info,io.BytesIO(b))
 keys=Path('C:/ProgramData/SkyGrid/Keys')
 for p in keys.iterdir():
  if p.is_file():tar.add(p,arcname='keys/'+p.name,recursive=False)
salt=os.urandom(16);iv=os.urandom(12);header=b'SGARCH01'+salt+iv
key=PBKDF2HMAC(algorithm=hashes.SHA256(),length=32,salt=salt,iterations=600000).derive(c['password'].encode())
e=Cipher(algorithms.AES(key),modes.GCM(iv)).encryptor();e.authenticate_additional_data(header)
blob=header+e.update(buf.getvalue())+e.finalize()+e.tag
# Authentication check before committing the encrypted artifact.
d=Cipher(algorithms.AES(key),modes.GCM(iv,e.tag)).decryptor()
d.authenticate_additional_data(header)
assert d.update(blob[36:-16])+d.finalize()==buf.getvalue()
out.write_bytes(blob)
print(json.dumps({'file':str(out),'credentialRecords':len(c['credentials']),'sha256':hashlib.sha256(blob).hexdigest(),'authenticatedRoundtrip':True}))
