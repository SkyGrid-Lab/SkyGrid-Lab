from pathlib import Path
import base64
from cryptography.hazmat.primitives.asymmetric.x25519 import X25519PrivateKey
from cryptography.hazmat.primitives import serialization
key=X25519PrivateKey.generate()
private=base64.b64encode(key.private_bytes(serialization.Encoding.Raw,serialization.PrivateFormat.Raw,serialization.NoEncryption())).decode()
public=base64.b64encode(key.public_key().public_bytes(serialization.Encoding.Raw,serialization.PublicFormat.Raw)).decode()
root=Path(r'C:\Users\hunte\.codex\private\skygrid-wireguard')
root.joinpath('SkyGridLab.conf').write_text('[Interface]\nPrivateKey = '+private+'\nAddress = 10.90.0.10/32\nDNS = 192.168.1.150, 192.168.1.151\n\n[Peer]\nPublicKey = eLKJDAywqHXRNDIWYCzKyHp/qwPWyU3O9WukOPBpjgk=\nEndpoint = edge01.skygridlab.com:51820\nAllowedIPs = 192.168.1.0/24, 10.90.0.0/24\nPersistentKeepalive = 25\n')
root.joinpath('public.key').write_text(public+'\n')
print('Client key and private configuration created; private key was not printed.')
