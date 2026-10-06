import json,sys,base64,os,subprocess,urllib.request
from pathlib import Path
c=json.load(sys.stdin);auth='Basic '+base64.b64encode((c['username']+':'+c['password']).encode()).decode();env=os.environ.copy();env.update(GIT_CONFIG_COUNT='1',GIT_CONFIG_KEY_0='http.https://git.skygridlab.com/.extraHeader',GIT_CONFIG_VALUE_0='Authorization: '+auth,GIT_TERMINAL_PROMPT='0')
p='repositories/SkyGrid-Lab'
subprocess.run(['git','-C',p,'push','-u','origin','main'],env=env,check=True)
sha=subprocess.check_output(['git','-C',p,'rev-parse','HEAD'],text=True).strip()
remote=subprocess.check_output(['git','-C',p,'ls-remote','origin','refs/heads/main'],env=env,text=True).split()[0]
assert remote==sha,'Remote branch does not match exported commit'
r=json.load(urllib.request.urlopen(urllib.request.Request('https://git.skygridlab.com/api/v1/repos/SkyGrid-Lab/SkyGrid-Lab/branches/main',headers={'Authorization':auth})))
assert r['commit']['id']==sha,'Gitea branch verification failed'
count=len(subprocess.check_output(['git','-C',p,'ls-tree','-r','--name-only','HEAD'],text=True).splitlines())
print(json.dumps({'pushed_commit':sha,'verified_remote_main':True,'tracked_files':count,'repository':'https://git.skygridlab.com/SkyGrid-Lab/SkyGrid-Lab'}))
