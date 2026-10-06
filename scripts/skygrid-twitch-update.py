"""Fixed Docker Compose maintenance worker. Invoke as root, never through a shell command supplied by a client."""
import argparse,fcntl,json,os,subprocess,time,tarfile
from pathlib import Path
ROOT=Path('/opt/twitch-drops-miner')
STATE=Path('/var/lib/skygrid-twitch-updater')
NAMES={'account1':'twitch-drops-miner-account1-1','account2':'twitch-drops-miner-account2-1'}
def run(args):
    return subprocess.check_output(args,cwd=ROOT,stderr=subprocess.STDOUT,text=True,timeout=900)
def main():
    parser=argparse.ArgumentParser();parser.add_argument('account',choices=['account1','account2','both']);args=parser.parse_args()
    if os.geteuid()!=0:raise SystemExit('Root required')
    STATE.mkdir(mode=0o700,exist_ok=True)
    with (STATE/'lock').open('w') as lock:
        try:fcntl.flock(lock,fcntl.LOCK_EX|fcntl.LOCK_NB)
        except BlockingIOError:raise SystemExit('An update is already running')
        accounts=list(NAMES) if args.account=='both' else [args.account]
        status={'state':'preparing','accounts':accounts,'startedUtc':time.strftime('%Y-%m-%dT%H:%M:%SZ',time.gmtime())}
        def save():
            tmp=STATE/'status.tmp';tmp.write_text(json.dumps(status));os.chmod(tmp,0o600);tmp.replace(STATE/'status.json')
        save();stopped=False
        try:
            containers=json.loads(run(['docker','inspect',*[NAMES[a] for a in accounts]]))
            # Refuse unexpected paths/images before any update.
            for c in containers:
                if c['Config']['Image']!='rangermix/twitch-drops-miner:latest':raise RuntimeError('Unexpected image')
                mount=next(m for m in c['Mounts'] if m['Destination']=='/app/data')
                if mount['Type']!='volume' or not mount['Source'].startswith('/var/lib/docker/volumes/'):raise RuntimeError('Unexpected data mount')
            status['state']='downloading';save()
            run(['docker','compose','pull',*accounts])
            run(['docker','compose','stop',*accounts]);stopped=True
            backup=STATE/('data-'+str(int(time.time()))+'.tar.gz')
            with tarfile.open(backup,'w:gz') as archive:
                for a,c in zip(accounts,containers):
                    mount=next(m for m in c['Mounts'] if m['Destination']=='/app/data')
                    archive.add(mount['Source'],arcname=a)
            os.chmod(backup,0o600)
            status['state']='restarting';status['backupFile']=backup.name;save()
            run(['docker','compose','up','-d','--no-deps',*accounts]);stopped=False
            deadline=time.monotonic()+180
            while time.monotonic()<deadline:
                current=json.loads(run(['docker','inspect',*[NAMES[a] for a in accounts]]))
                if all(c['State'].get('Health',{}).get('Status')=='healthy' for c in current):break
                time.sleep(5)
            else:raise RuntimeError('Updated miners did not become healthy; inspect containers before retrying')
            status['state']='success';status['message']='Updated; persistent data retained. Twitch may still require sign-in.'
        except Exception:
            if stopped:
                try:run(['docker','compose','start',*accounts])
                except Exception:pass
            status['state']='failed';status['message']='Update failed. Inspect local maintenance logs; do not delete data volumes.'
            raise
        finally:status['finishedUtc']=time.strftime('%Y-%m-%dT%H:%M:%SZ',time.gmtime());save()
if __name__=='__main__':main()
