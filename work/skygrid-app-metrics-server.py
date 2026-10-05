from http.server import BaseHTTPRequestHandler,HTTPServer
from pathlib import Path
class Handler(BaseHTTPRequestHandler):
 def do_GET(self):
  if self.client_address[0]!='10.90.0.1' or self.path!='/metrics': self.send_error(403);return
  try: data=Path('/opt/skygrid/metrics.json').read_bytes()
  except FileNotFoundError: self.send_error(503);return
  self.send_response(200);self.send_header('Content-Type','application/json');self.send_header('Cache-Control','no-store');self.send_header('Content-Length',str(len(data)));self.end_headers();self.wfile.write(data)
 def log_message(self,*args): pass
HTTPServer(('10.90.0.3',13091),Handler).serve_forever()
