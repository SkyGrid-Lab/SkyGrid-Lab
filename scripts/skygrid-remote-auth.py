#!/usr/bin/python3
"""Fixed VBR desktop tickets, authorized by the existing portal session."""
import base64, hashlib, hmac, http.client, json, secrets, ssl, threading, time
from http.server import BaseHTTPRequestHandler, ThreadingHTTPServer
from http.cookies import SimpleCookie
from urllib.parse import quote, urlsplit
from cryptography.hazmat.primitives.ciphers import Cipher, algorithms, modes
from cryptography.hazmat.primitives import padding

KEY = bytes.fromhex(open('/opt/skygrid-remote/json.key').read().strip())
sessions = {}
lock = threading.Lock()

def authorized(token):
    conn = http.client.HTTPSConnection('starlink.skygridlab.com',443,context=ssl.create_default_context(),timeout=10)
    try:
        # Directory endpoint performs a fresh AD Domain Admin group check before validating id.
        conn.request('GET','/monitoring/accounts?id=invalid',headers={'Authorization':'Bearer '+token})
        response=conn.getresponse(); response.read()
        return response.status==400
    finally: conn.close()

def ticket(actor,target='veeam',expires=None):
    label={'veeam':'Veeam - SKYGRID-VBR01','vcenter':'vCenter management desktop'}[target]
    data=json.dumps({'username':actor,'expires':int((expires if expires is not None else time.time()+1800)*1000),'connections':{label:{'protocol':'rdp','parameters':{'hostname':'192.168.1.156','port':'3389','security':'nla','cert-tofu':'true','resize-method':'display-update','enable-drive':'false','disable-copy':'true','disable-paste':'true'}}}},separators=(',',':')).encode()
    signed=hmac.new(KEY,data,hashlib.sha256).digest()+data
    padder=padding.PKCS7(128).padder(); padded=padder.update(signed)+padder.finalize()
    encryptor=Cipher(algorithms.AES(KEY),modes.CBC(bytes(16))).encryptor()
    return base64.b64encode(encryptor.update(padded)+encryptor.finalize()).decode()

class Handler(BaseHTTPRequestHandler):
    def log_message(self,*args): pass # Never log bearer tokens, cookies, or tickets.
    def reply(self,status,data=None,cookie=None):
        self.send_response(status); self.send_header('Cache-Control','no-store')
        if cookie:self.send_header('Set-Cookie',cookie)
        self.send_header('Content-Type','application/json'); self.end_headers()
        if data is not None:self.wfile.write(json.dumps(data).encode())
    def do_POST(self):
        if self.client_address[0]!='10.90.0.1' or urlsplit(self.path).path!='/session':return self.reply(403)
        auth=self.headers.get('Authorization','')
        if not auth.startswith('Bearer '):return self.reply(401)
        token=auth[7:]
        try:
            length=int(self.headers.get('Content-Length','0'))
            if length<0 or length>1024:return self.reply(400,{'error':'Invalid request.'})
            payload=json.loads(self.rfile.read(length)) if length else {}
            target=payload.get('target','veeam')
            if target not in ('veeam','vcenter'):return self.reply(400,{'error':'Unknown management service.'})
            if not authorized(token):return self.reply(403,{'error':'A current Domain Admin sign-in is required.'})
            remote=secrets.token_urlsafe(32)
            expires=time.time()+1800
            with lock:
                for old in list(sessions):
                    if sessions[old][1]<time.time():sessions.pop(old,None)
                sessions[remote]=(token,expires)
            self.reply(200,{'url':'https://starlink.skygridlab.com/remote/?data='+quote(ticket(remote,target,expires),safe='')},'SkyGridRemote='+remote+'; Path=/remote/; Max-Age=1800; HttpOnly; Secure; SameSite=None')
        except Exception:self.reply(503,{'error':'Remote authorization is unavailable.'})
    def do_GET(self):
        if self.client_address[0]!='10.90.0.1' or urlsplit(self.path).path!='/check':return self.reply(403)
        try:
            cookie=SimpleCookie();cookie.load(self.headers.get('Cookie','')); remote=cookie['SkyGridRemote'].value
            with lock: info=sessions.get(remote)
            if not info or info[1]<time.time() or not authorized(info[0]):return self.reply(401)
            self.reply(204)
        except Exception:self.reply(401)

ThreadingHTTPServer(('10.90.0.3',13083),Handler).serve_forever()
