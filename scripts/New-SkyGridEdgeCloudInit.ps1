[CmdletBinding()]
param(
    [string]$KeyDirectory = 'C:\ProgramData\SkyGrid\Keys',
    [string]$OutputPath = 'C:\ProgramData\SkyGrid\edge01-cloud-init.yaml'
)

$ErrorActionPreference = 'Stop'
$sshPublic = (Get-Content -LiteralPath (Join-Path $KeyDirectory 'skygrid-edge01-ed25519.pub') -Raw).Trim()
$edgePrivate = (Get-Content -LiteralPath (Join-Path $KeyDirectory 'skygrid-edge01-wg.private') -Raw).Trim()
$utilPublic = (Get-Content -LiteralPath (Join-Path $KeyDirectory 'skygrid-util01-wg.public') -Raw).Trim()

$template = @'
#cloud-config
hostname: skygrid-edge01
fqdn: edge01.skygridlab.com
manage_etc_hosts: true
package_update: true
package_upgrade: true
packages:
  - wireguard
  - nftables
  - caddy
  - fail2ban
  - unattended-upgrades
users:
  - default
  - name: skygrid
    groups: [sudo]
    shell: /bin/bash
    sudo: ALL=(ALL) NOPASSWD:ALL
    lock_passwd: true
    ssh_authorized_keys:
      - {{SSH_PUBLIC_KEY}}
ssh_pwauth: false
disable_root: true
write_files:
  - path: /etc/sysctl.d/90-skygrid-edge.conf
    owner: root:root
    permissions: '0644'
    content: |
      net.ipv4.ip_forward=1
      net.ipv6.conf.all.forwarding=1
  - path: /etc/wireguard/wg0.conf
    owner: root:root
    permissions: '0600'
    content: |
      [Interface]
      Address = 10.90.0.1/24
      ListenPort = 51820
      PrivateKey = {{EDGE_WG_PRIVATE_KEY}}

      [Peer]
      PublicKey = {{UTIL_WG_PUBLIC_KEY}}
      AllowedIPs = 10.90.0.2/32
  - path: /etc/nftables.conf
    owner: root:root
    permissions: '0644'
    content: |
      #!/usr/sbin/nft -f
      flush ruleset
      table inet filter {
        chain input {
          type filter hook input priority 0; policy drop;
          iifname "lo" accept
          ct state established,related accept
          ip protocol icmp accept
          ip6 nexthdr ipv6-icmp accept
          tcp dport { 22, 80, 443 } accept
          udp dport 51820 accept
        }
        chain forward {
          type filter hook forward priority 0; policy drop;
          ct state established,related accept
          oifname "wg0" ip daddr 10.90.0.2 udp dport 443 accept
        }
        chain output {
          type filter hook output priority 0; policy accept;
        }
      }
      table ip nat {
        chain prerouting {
          type nat hook prerouting priority dstnat; policy accept;
          udp dport 443 dnat to 10.90.0.2:443
        }
        chain postrouting {
          type nat hook postrouting priority srcnat; policy accept;
          oifname "wg0" ip daddr 10.90.0.2 udp dport 443 masquerade
        }
      }
  - path: /etc/caddy/Caddyfile
    owner: root:root
    permissions: '0644'
    content: |
      {
        servers {
          protocols h1 h2
        }
      }
      edge01.skygridlab.com {
        respond /health "SkyGrid Edge healthy" 200
        respond "SkyGrid Edge" 200
      }
runcmd:
  - [sysctl, --system]
  - [systemctl, enable, --now, wg-quick@wg0]
  - [systemctl, enable, --now, nftables]
  - [systemctl, enable, --now, fail2ban]
  - [systemctl, enable, --now, caddy]
final_message: SkyGrid EDGE01 provisioning complete
'@

$content = $template.Replace('{{SSH_PUBLIC_KEY}}', $sshPublic).Replace('{{EDGE_WG_PRIVATE_KEY}}', $edgePrivate).Replace('{{UTIL_WG_PUBLIC_KEY}}', $utilPublic)
Set-Content -LiteralPath $OutputPath -Value $content -Encoding UTF8
Write-Output $OutputPath
