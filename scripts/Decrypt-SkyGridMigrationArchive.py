"""Decrypt SGARCH01 into a tar.gz; password JSON on stdin, never in arguments.
Usage: python Decrypt-SkyGridMigrationArchive.py archive.sgenc output.tar.gz
Authentication is verified before any plaintext is written. Does not extract files.
"""
import sys,json
from pathlib import Path
from cryptography.hazmat.primitives.ciphers import Cipher,algorithms,modes
from cryptography.hazmat.primitives.kdf.pbkdf2 import PBKDF2HMAC
from cryptography.hazmat.primitives import hashes
c=json.load(sys.stdin);b=Path(sys.argv[1]).read_bytes();out=Path(sys.argv[2])
if out.exists():raise RuntimeError('Output exists')
if b[:8]!=b'SGARCH01':raise RuntimeError('Unrecognized archive format')
key=PBKDF2HMAC(algorithm=hashes.SHA256(),length=32,salt=b[8:24],iterations=600000).derive(c['password'].encode())
d=Cipher(algorithms.AES(key),modes.GCM(b[24:36],b[-16:])).decryptor();d.authenticate_additional_data(b[:36])
plaintext=d.update(b[36:-16])+d.finalize();out.write_bytes(plaintext)
print('Authenticated archive decrypted; review tar entries before restoring.')
