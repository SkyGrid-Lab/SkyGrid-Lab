import os,time,json,subprocess,datetime

def observe(name,role,service_names=(),state_dir=None):
    stamp=datetime.datetime.now(datetime.timezone.utc).isoformat()
    first=[int(v) for v in open('/proc/stat').readline().split()[1:]]
    time.sleep(.15)
    second=[int(v) for v in open('/proc/stat').readline().split()[1:]]
    total=sum(second)-sum(first);idle=second[3]+second[4]-first[3]-first[4]
    cpu=round(100*(1-idle/total),1) if total else 0
    memory={line.split(':')[0]:int(line.split()[1])*1024 for line in open('/proc/meminfo') if line.startswith(('MemTotal:','MemAvailable:'))}
    disk=os.statvfs('/')
    services=[]
    for service in service_names:
        status=subprocess.run(['systemctl','is-active',service],capture_output=True,text=True).stdout.strip()
        services.append({'name':service,'state':'Running' if status=='active' else status})
    return {'host':name,'role':role,'observedUtc':stamp,'cpuPercent':cpu,'memoryPercent':round(100*(1-memory['MemAvailable']/memory['MemTotal']),1),'uptimeSeconds':float(open('/proc/uptime').read().split()[0]),'disks':[{'drive':'/','sizeBytes':disk.f_blocks*disk.f_frsize,'freeBytes':disk.f_bavail*disk.f_frsize}],'services':services,'certificates':[],'metricSource':'Linux operating system'}
