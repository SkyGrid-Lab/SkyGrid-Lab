import json,socket,subprocess,sys,time
credentials=json.load(sys.stdin)
ip=subprocess.check_output(['docker','inspect','-f','{{range .NetworkSettings.Networks}}{{.IPAddress}}{{end}}','skygrid-remote-guacd-1'],text=True).strip()
sock=socket.create_connection((ip,4822),10);sock.settimeout(30);buffer=b''
def send(*values):
    sock.sendall((','.join(str(len(str(x)))+'.'+str(x) for x in values)+';').encode())
def receive():
    global buffer
    while b';' not in buffer:buffer+=sock.recv(65536)
    raw,buffer=buffer.split(b';',1);parts=[]
    while raw:
        length,raw=raw.split(b'.',1);length=int(length);parts.append(raw[:length].decode());raw=raw[length+1:]
    return parts
send('select','rdp');args=receive()
assert args[0]=='args'
values={'hostname':'192.168.1.156','port':'3389','username':credentials['username'],'password':credentials['password'],'domain':'SKYGRID-VBR01','security':'nla','cert-tofu':'true','width':'1280','height':'800','dpi':'96','resize-method':'display-update'}
send('size','1280','800','96');send('audio');send('video');send('image','image/png','image/jpeg');send('connect',*[values.get(name,'') for name in args[1:]])
deadline=time.time()+45;ready=False
while time.time()<deadline:
    message=receive()
    if message[0]=='error':raise RuntimeError(message[1])
    if message[0]=='ready':ready=True
    if message[0]=='sync':send('sync',message[1])
    if ready and message[0] in ('img','png','jpeg'):
        print('NLA authenticated; Windows desktop image received.');break
else:raise RuntimeError('No desktop image within timeout')
send('disconnect');sock.close()
