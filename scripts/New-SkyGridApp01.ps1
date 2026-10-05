$ErrorActionPreference='Stop'
$base=Split-Path $PSScriptRoot
$public=(Get-Content 'C:\ProgramData\SkyGrid\Keys\skygrid-edge01-automation.pub' -Raw).Trim()
$cloud=@'
#cloud-config
hostname: skygrid-app01
fqdn: skygrid-app01.ad.skygridlab.com
manage_etc_hosts: true
ssh_pwauth: false
disable_root: true
users:
 - default
 - name: skygrid
   groups: [sudo]
   shell: /bin/bash
   sudo: ALL=(ALL) NOPASSWD:ALL
   lock_passwd: true
   ssh_authorized_keys:
    - SSH_PUBLIC
write_files:
 - path: /etc/netplan/60-skygrid.yaml
   permissions: '0600'
   content: |
    network:
      version: 2
      ethernets:
        skygridlan:
          match:
            name: "en*"
          dhcp4: false
          addresses: [192.168.1.155/24]
          routes:
            - to: default
              via: 192.168.1.1
          nameservers:
            addresses: [192.168.1.150,192.168.1.151]
            search: [ad.skygridlab.com]
 - path: /etc/cloud/cloud.cfg.d/99-disable-network-config.cfg
   content: 'network: {config: disabled}'
runcmd:
 - [netplan, apply]
 - [apt-get, update]
 - [apt-get, install, -y, open-vm-tools, docker.io, docker-compose-v2, wireguard, unattended-upgrades, fail2ban, smbclient, python3-venv, ldap-utils]
 - [systemctl, enable, --now, docker]
final_message: SkyGrid APP01 ready
'@
$cloud=$cloud.Replace('SSH_PUBLIC',$public)
$spec=Get-Content "$base\work\app01-import-options.json" -Raw | ConvertFrom-Json
$spec.Name='SKYGRID-APP01';$spec.DiskProvisioning='thin';$spec.InjectOvfEnv=$true
$spec.NetworkMapping[0].Network='VM Network'
foreach($property in $spec.PropertyMapping){switch($property.Key){'hostname'{$property.Value='skygrid-app01'};'instance-id'{$property.Value='skygrid-app01-20261003'};'public-keys'{$property.Value=$public};'user-data'{$property.Value=[Convert]::ToBase64String([Text.Encoding]::UTF8.GetBytes($cloud))}}}
$spec|ConvertTo-Json -Depth 8|Set-Content "$base\work\app01-import-options.json"
$vc=Import-Clixml 'C:\ProgramData\SkyGrid\Credentials\skygridlab-vcenter.clixml'
$env:GOVC_URL='https://192.168.1.135';$env:GOVC_USERNAME=$vc.UserName;$env:GOVC_PASSWORD=$vc.GetNetworkCredential().Password;$env:GOVC_INSECURE='true';$env:GOVC_PERSIST_SESSION='false'
$govc="$base\tools\govc\govc.exe"
try{
 & $govc import.ova -ds vsanDatastore -host 192.168.1.134 -folder '/LIVE LAUGH COMM/vm/skygridlab.com' -options "$base\work\app01-import-options.json" "$base\tools\ubuntu\noble-server-cloudimg-amd64.ova"
 if($LASTEXITCODE){throw 'APP01 import failed'}
 & $govc vm.change -vm SKYGRID-APP01 -c 4 -m 16384
 if($LASTEXITCODE){throw 'APP01 sizing failed'}
 & $govc vm.disk.change -vm SKYGRID-APP01 '-disk.label' 'Hard disk 1' -size 200G
 if($LASTEXITCODE){throw 'APP01 disk sizing failed'}
 & $govc vm.power -on SKYGRID-APP01
}finally{Remove-Item Env:\GOVC_PASSWORD -ErrorAction SilentlyContinue}
