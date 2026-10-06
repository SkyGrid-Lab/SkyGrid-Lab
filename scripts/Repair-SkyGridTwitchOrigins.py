from pathlib import Path
import subprocess,json,time
root=Path('/opt/twitch-drops-miner');override=root/'compose.override.yaml'
text='services:\n  account1:\n    environment:\n      PUBLIC_BASE_URL: https://twitch.skygridlab.com\n  account2:\n    environment:\n      PUBLIC_BASE_URL: https://twitch2.skygridlab.com\n'
if override.exists() and override.read_text()!=text:raise RuntimeError('Existing override needs preservation')
if not override.exists():override.write_text(text);override.chmod(0o600)
config=json.loads(subprocess.check_output(['docker','compose','config','--format','json'],cwd=root))
for name,url in [('account1','https://twitch.skygridlab.com'),('account2','https://twitch2.skygridlab.com')]:
 assert config['services'][name]['environment']['PUBLIC_BASE_URL']==url
subprocess.run(['docker','compose','up','-d','--no-deps','account1','account2'],cwd=root,check=True)
print('Configured exact public origins for both miners; persistent volumes unchanged')
