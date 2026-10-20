# Credentials and prerequisites

## Secrets

The original Windows scripts commonly use DPAPI-encrypted credentials under `C:\ProgramData\SkyGrid\Credentials`. Recreate these on the account/machine that will execute the script; copied DPAPI files are not a portable secret store. Keep the folder restricted to the intended operator, SYSTEM and Administrators.

Credential roles include domain bootstrap, personal Domain Admin validation, vCenter management, read-only vCenter monitoring, Veeam vCenter access, local VBR administration, application LDAP bind, SMTP2GO reporting and backup reporting. Do not use a single administrative account for every service.

Linux collectors read protected configuration outside this source tree. Guacamole's JSON signing key, SMTP credentials, Govee API key, Cloudflare API/tunnel tokens, WireGuard/SSH private keys and database secrets must be generated or supplied separately. Never commit runtime `config.json`, `.env`, WireGuard configuration or unattended installation output.

## Tools and media

- PowerShell with the required Windows modules: ActiveDirectory, DnsServer, GroupPolicy and Veeam PowerShell where applicable.
- VMware govc at the path expected by guest-operation scripts; TLS trust material must be provided and verified separately.
- Windows Server, Exchange, VMware Tools and Veeam installation media obtained under their respective licenses.
- Python, Node.js/npm, Git, SSH, Docker/Compose, Caddy, WireGuard and nftables/UFW where the relevant script requires them.
- The `work/vcenter-sso-trust` Go helper includes its module files; the C# SSO client is source only.

Historical Veeam work selected build 12.3.2.4854 rather than Veeam 13 because the former environment used vSphere 6.7. This is not a statement of current backup coverage or a current installation recommendation. Some scripts document failed prerequisites, filename-case fixes or earlier installer attempts; their presence is not a recommendation to rerun them.

## Running scripts

Paths and addressing reflect the original workspace and lab. Inspect each script before changing targets. Several entrypoints resolve sibling scripts through `$PSScriptRoot`; that is why `scripts/` and `work/` keep their original layout. Generated media, current-state observation JSON and approved artwork are intentionally absent.

This export preserves source history rather than asserting every historical script is idempotent or can build the entire environment from scratch. Use read-only inspection first and avoid duplicating active backup jobs, deleting active snapshots or blindly resetting VMs.
