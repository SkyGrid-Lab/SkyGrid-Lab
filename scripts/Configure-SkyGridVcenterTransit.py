"""Private EDGE-to-VCSA HTTPS transit; no public appliance port."""
import subprocess
def run(args):subprocess.run(args,check=True)
nat=['-s','10.90.0.1/32','-d','192.168.1.135/32','-o','ens192','-p','tcp','--dport','443','-j','MASQUERADE']
if subprocess.run(['iptables','-t','nat','-C','POSTROUTING']+nat,stderr=subprocess.DEVNULL).returncode:run(['iptables','-t','nat','-A','POSTROUTING']+nat)
rules=[['-i','wg0','-o','ens192','-s','10.90.0.1/32','-d','192.168.1.135/32','-p','tcp','--dport','443','-j','ACCEPT'],['-i','ens192','-o','wg0','-s','192.168.1.135/32','-d','10.90.0.1/32','-m','conntrack','--ctstate','ESTABLISHED,RELATED','-j','ACCEPT']]
for r in rules:
 if subprocess.run(['iptables','-C','DOCKER-USER']+r,stderr=subprocess.DEVNULL).returncode:run(['iptables','-I','DOCKER-USER','1']+r)
print('Scoped private HTTPS transit applied')
