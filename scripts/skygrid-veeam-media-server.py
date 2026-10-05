"""Temporary, source-restricted installer distribution over trusted private links."""
import argparse
import http.server
from functools import partial
from pathlib import Path

p=argparse.ArgumentParser()
p.add_argument('--bind',required=True)
p.add_argument('--port',type=int,required=True)
p.add_argument('--directory',required=True)
p.add_argument('--allow',required=True)
a=p.parse_args()
class Restricted(http.server.SimpleHTTPRequestHandler):
    def do_HEAD(self):
        if self.client_address[0] != a.allow or self.path not in ('/Veeam.tar','/Veeam.tar.sha256','/Supplement.tar','/Supplement.tar.sha256'):
            self.send_error(403)
            return
        super().do_HEAD()
    def do_GET(self):
        if self.client_address[0] != a.allow or self.path not in ('/Veeam.tar','/Veeam.tar.sha256','/Supplement.tar','/Supplement.tar.sha256'):
            self.send_error(403)
            return
        super().do_GET()
http.server.ThreadingHTTPServer((a.bind,a.port),partial(Restricted,directory=str(Path(a.directory).resolve()))).serve_forever()

