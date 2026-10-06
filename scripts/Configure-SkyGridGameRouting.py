from pathlib import Path
import subprocess
import sys
def run(args): subprocess.run(args,check=True)
if sys.argv[1]=='app':
    rules=[['-s','10.90.0.1/32','-d','192.168.1.157/32','-o','ens192','-j','MASQUERADE']]
    for r in rules:
        if subprocess.run(['iptables','-t','nat','-C','POSTROUTING']+r,stdout=subprocess.DEVNULL,stderr=subprocess.DEVNULL).returncode:run(['iptables','-t','nat','-A','POSTROUTING']+r)
    for proto,ports in [('tcp','80,8080,25565'),('udp','19132')]:
        r=['-i','wg0','-o','ens192','-s','10.90.0.1/32','-d','192.168.1.157/32','-p',proto,'-m','multiport','--dports',ports,'-j','ACCEPT']
        if subprocess.run(['iptables','-C','DOCKER-USER']+r,stdout=subprocess.DEVNULL,stderr=subprocess.DEVNULL).returncode:run(['iptables','-I','DOCKER-USER','1']+r)
    r=['-i','ens192','-o','wg0','-s','192.168.1.157/32','-d','10.90.0.1/32','-m','conntrack','--ctstate','ESTABLISHED,RELATED','-j','ACCEPT']
    if subprocess.run(['iptables','-C','DOCKER-USER']+r,stdout=subprocess.DEVNULL,stderr=subprocess.DEVNULL).returncode:run(['iptables','-I','DOCKER-USER','1']+r)
else:
    p=Path('/etc/nftables.conf');s=p.read_text()
    if 'SkyGrid Minecraft Java' in s:sys.exit('Game rules already configured; inspect before rerun')
    p.with_name('nftables.before-games.conf').write_text(s)
    f='    iifname "enp0s6" oifname "wg0" ip daddr 192.168.1.157 tcp dport 25565 accept comment "SkyGrid Minecraft Java"\n    iifname "enp0s6" oifname "wg0" ip daddr 192.168.1.157 udp dport 19132 accept comment "SkyGrid Minecraft Bedrock"\n'
    s=s.replace('    ct state established,related accept\n    iifname "wg0"', '    ct state established,related accept\n'+f+'    iifname "wg0"')
    s=s.replace('    iifname "enp0s6" udp dport 443 dnat', '    iifname "enp0s6" tcp dport 25565 dnat to 192.168.1.157:25565\n    iifname "enp0s6" udp dport 19132 dnat to 192.168.1.157:19132\n    iifname "enp0s6" udp dport 443 dnat')
    s=s.replace('    oifname "wg0" udp dport 443 ip daddr', '    oifname "wg0" ip daddr 192.168.1.157 tcp dport 25565 masquerade\n    oifname "wg0" ip daddr 192.168.1.157 udp dport 19132 masquerade\n    oifname "wg0" udp dport 443 ip daddr')
    candidate=p.with_name('nftables.games-candidate.conf');candidate.write_text(s)
    run(['nft','-c','-f',str(candidate)])
    p.write_text(s)
    # Add only the new rules live, preserving all existing dynamic tables.
    for line in [
     'add rule inet skygrid_filter forward iifname "enp0s6" oifname "wg0" ip daddr 192.168.1.157 tcp dport 25565 accept comment "SkyGrid Minecraft Java"',
     'add rule inet skygrid_filter forward iifname "enp0s6" oifname "wg0" ip daddr 192.168.1.157 udp dport 19132 accept comment "SkyGrid Minecraft Bedrock"',
     'add rule ip skygrid_nat prerouting iifname "enp0s6" tcp dport 25565 dnat to 192.168.1.157:25565',
     'add rule ip skygrid_nat prerouting iifname "enp0s6" udp dport 19132 dnat to 192.168.1.157:19132',
     'add rule ip skygrid_nat postrouting oifname "wg0" ip daddr 192.168.1.157 tcp dport 25565 masquerade',
     'add rule ip skygrid_nat postrouting oifname "wg0" ip daddr 192.168.1.157 udp dport 19132 masquerade']:
        subprocess.run(['nft','-f','-'],input=line+'\n',text=True,check=True)
print('Scoped game routing configured; existing rules retained.')
