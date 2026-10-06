$ErrorActionPreference='Stop'
$base=Split-Path $PSScriptRoot
$public=(Get-Content 'C:\ProgramData\SkyGrid\Keys\skygrid-edge01-automation.pub' -Raw).Trim()
$cloud=@'
#cloud-config
hostname: skygrid-game01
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
          addresses: [192.168.1.157/24]
          routes:
            - to: default
              via: 192.168.1.1
          nameservers:
            addresses: [192.168.1.150,192.168.1.151]
 - path: /etc/cloud/cloud.cfg.d/99-disable-network-config.cfg
   content: 'network: {config: disabled}'
runcmd:
 - [netplan, apply]
 - [apt-get, update]
 - [apt-get, install, -y, open-vm-tools, docker.io, docker-compose-v2, wireguard, unattended-upgrades, fail2ban, nginx, php8.3-fpm, php8.3-cli, php8.3-gd, php8.3-mysql, php8.3-mbstring, php8.3-bcmath, php8.3-xml, php8.3-curl, php8.3-zip, php8.3-intl, php8.3-sqlite3, curl, unzip, composer]
 - [systemctl, enable, --now, docker]
'@
$cloud=$cloud.Replace('SSH_PUBLIC',$public)
$spec=Get-Content "$base\work\app01-import-options.json" -Raw|ConvertFrom-Json
$spec.Name='SKYGRID-GAME01'
foreach($p in $spec.PropertyMapping){switch($p.Key){'hostname'{$p.Value='skygrid-game01'};'instance-id'{$p.Value='skygrid-game01-20261005'};'public-keys'{$p.Value=$public};'user-data'{$p.Value=[Convert]::ToBase64String([Text.Encoding]::UTF8.GetBytes($cloud))}}}
$spec|ConvertTo-Json -Depth 8|Set-Content "$base\work\game01-import-options.json"
$vc=Import-Clixml 'C:\ProgramData\SkyGrid\Credentials\skygridlab-vcenter.clixml'
$env:GOVC_URL='https://192.168.1.135';$env:GOVC_USERNAME=$vc.UserName;$env:GOVC_PASSWORD=$vc.GetNetworkCredential().Password;$env:GOVC_INSECURE='false';$env:GOVC_TLS_CA_CERTS="$base\work\vcenter-leaf.pem";$env:GOVC_PERSIST_SESSION='false'
$g="$base\tools\govc\govc.exe"
try{
 $existing=& $g find / -type m -name SKYGRID-GAME01
 if($existing){throw 'GAME01 already exists; do not recreate'}
 & $g host.info 192.168.1.134
 & $g import.ova -ds vsanDatastore -host 192.168.1.134 -folder '/LIVE LAUGH COMM/vm/skygridlab.com' -options "$base\work\game01-import-options.json" "$base\tools\ubuntu\noble-server-cloudimg-amd64.ova"
 if($LASTEXITCODE){throw 'Import failed'}
 & $g vm.change -vm SKYGRID-GAME01 -c 4 -m 16384
 & $g vm.disk.change -vm SKYGRID-GAME01 '-disk.label' 'Hard disk 1' -size 200G
 & $g vm.power -on SKYGRID-GAME01
}finally{Remove-Item Env:\GOVC_PASSWORD -ErrorAction SilentlyContinue}
