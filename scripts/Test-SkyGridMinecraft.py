import socket,struct,time,json,sys
def varint(value):
 out=b''
 while True:
  part=value&127;value>>=7;out+=bytes([part|(128 if value else 0)])
  if not value:return out
def receive_varint(sock):
 result=0
 for i in range(5):
  byte=sock.recv(1)
  if not byte:raise EOFError('Minecraft closed connection')
  result|=(byte[0]&127)<<(7*i)
  if not byte[0]&128:return result
 raise ValueError('Invalid varint')
host=sys.argv[1] if len(sys.argv)>1 else '129.213.59.247'
with socket.create_connection((host,25565),timeout=12) as connection:
 name=b'skygridlab.com'
 handshake=b'\0'+b'\xff\xff\xff\xff\x0f'+varint(len(name))+name+struct.pack('>H',25565)+b'\x01'
 connection.sendall(varint(len(handshake))+handshake+b'\x01\x00')
 receive_varint(connection);receive_varint(connection)
 size=receive_varint(connection);raw=b''
 while len(raw)<size:raw+=connection.recv(size-len(raw))
 status=json.loads(raw)
 print(json.dumps({'edition':'Java','version':status['version'],'players':status['players'],'description':status.get('description')}))
magic=bytes.fromhex('00ffff00fefefefefdfdfdfd12345678')
with socket.socket(socket.AF_INET,socket.SOCK_DGRAM) as udp:
 udp.settimeout(12)
 udp.sendto(b'\x01'+struct.pack('>Q',int(time.time()*1000))+magic+struct.pack('>Q',12345),(host,19132))
 reply,source=udp.recvfrom(4096)
 if reply[0]!=0x1c:raise ValueError('Unexpected Bedrock response')
 print(json.dumps({'edition':'Bedrock','source':source,'status':reply[35:].decode(errors='replace')}))
