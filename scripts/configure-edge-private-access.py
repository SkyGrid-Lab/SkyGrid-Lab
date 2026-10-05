import subprocess,re
from pathlib import Path
root=Path('/etc/wireguard/wg0.conf');text=root.read_text();backup=root.with_name('wg0.before-private-access.conf')
if not backup.exists():backup.write_text(text);backup.chmod(0o600)
app='5IDtUVmYA+CDULi9kIhEK3spzHNyTKUMGATiPOkfFGM='
public=Path('/tmp/skygrid-client-public.key').read_text().strip()
blocks=text.split('[Peer]')
for i,b in enumerate(blocks):
 if app in b:blocks[i]=re.sub(r'(?m)^AllowedIPs\s*=.*$', 'AllowedIPs = 10.90.0.3/32, 192.168.1.0/24',b)
text='[Peer]'.join(blocks)
if public not in text:text+='\n[Peer]\n# SkyGrid laptop private management\nPublicKey = '+public+'\nAllowedIPs = 10.90.0.10/32\n'
root.write_text(text);root.chmod(0o600)
subprocess.run(['wg','set','wg0','peer',app,'allowed-ips','10.90.0.3/32,192.168.1.0/24'],check=True)
subprocess.run(['wg','set','wg0','peer',public,'allowed-ips','10.90.0.10/32'],check=True)
subprocess.run(['ip','route','replace','192.168.1.0/24','dev','wg0'],check=True)
f=Path('/etc/nftables.conf');txt=f.read_text();rule='    iifname "wg0" oifname "wg0" ip saddr 10.90.0.10 ip daddr 192.168.1.0/24 accept comment "SkyGrid private management"'
if rule not in txt:
 f.with_name('nftables.before-private-access.conf').write_text(txt)
 txt=txt.replace('    ct state established,related accept\n    iifname "wg0"', '    ct state established,related accept\n'+rule+'\n    iifname "wg0"');f.write_text(txt)
subprocess.run(['nft','-c','-f',str(f)],check=True)
live=subprocess.run(['nft','list','chain','inet','skygrid_filter','forward'],check=True,capture_output=True,text=True).stdout
if 'SkyGrid private management' not in live:
 subprocess.run(['nft','-f','-'],input='add rule inet skygrid_filter forward '+rule.strip()+'\n',text=True,check=True)
print('Oracle private routing configured; existing peers kept.')
