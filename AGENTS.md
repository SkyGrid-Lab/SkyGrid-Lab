# SkyGrid agent operating instructions

This repository is the durable operational knowledge base for the SkyGrid Lab domain. These instructions apply to the entire repository.

## Start every administration session here

1. Read `docs/handoff/current-state.md` and `docs/handoff/takeover-checklist.md`.
2. Read `docs/services.md`, `docs/operations.md`, and the newest entry in `docs/changes.md` for the area being changed.
3. Verify live state before acting. A documented state may be stale; a stale collector report means unknown, not healthy or failed.
4. Record material verified changes in `docs/changes.md` and update the handoff when the current state changes.

## Safety and authority

- Never commit passwords, access tokens, API keys, private keys, cookies, runtime `.env` files, decrypted archives, or credential exports.
- Administrative secrets belong in the approved protected store on UTIL01 or must be entered interactively by the administrator.
- ChatGPT01 stores its enrolled credentials under `C:\ProgramData\SkyGrid\CredentialVault`. Use `Get-SkyGridCredential.ps1` to obtain a `PSCredential` in memory; never print, serialize, or copy its password into chat, logs, scripts, or Git.
- DPAPI-protected records are tied to the creating Windows account or machine. Do not treat them as portable backups.
- Begin with read-only checks. Before a material change, identify the exact target, backup or rollback path, and dependent services.
- Do not delete, rebuild, force-power-off, rotate credentials, change public DNS, or alter mail flow unless the user clearly authorizes that action.
- Do not infer success from a task status alone. Validate the service, its public route, monitoring, logs, and important dependencies.
- Preserve existing user changes and unrelated work. Avoid destructive Git commands.

## Environment invariants

- ESXI01 is the primary virtualization host at `192.168.1.137`.
- UTIL01 is the administrative, monitoring, backup, and credential-routing host.
- DC01 and DC02 provide Active Directory and DNS. Verify replication after identity, DNS, or policy changes.
- EX01 is the only active Exchange server. EX02 is retired and must not be restored to mail flow or force-deleted from Active Directory.
- Colibri AI and `ai.skygridlab.com` are retired.
- The monitoring API on UTIL01 uses HTTPS on port `8091`; plain HTTP resets by design.
- ChatGPT01 has machine/user-bound records for APP01, GAME01, TWITCH01, ESXI01, Gitea, and Cloudflare, plus a restricted SEC01 SSH key. Their presence is not proof that the remote password or key remains valid; verify authentication when needed without displaying the secret.
- GitHub is the canonical repository. The internal Gitea repository is a fallback mirror. Confirm both refs before and after a deliberate dual push.
- The affected SSD baseline is 22 failed commands and 20 failed reads for serial `PHYM816201EH1P9DGN`. Any increase or matching new ESXi errors requires protection of workloads and replacement planning.

## Repository interpretation

- Treat `README.md`, `AGENTS.md`, `docs/handoff/`, `docs/services.md`, `docs/architecture.md`, `docs/operations.md`, `docs/security-hardening.md`, and the newest part of `docs/changes.md` as current guidance.
- Treat `scripts/`, `work/`, `config/`, `docs/migration/`, and portal snapshots as implementation history unless a current runbook explicitly references them.
- Inspect a script before running it. Historical scripts are not an ordered deployment plan.
- Keep documentation concise, dated, evidence-based, and free of secrets.

## Change completion standard

A change is complete only when the implementation is verified, dependent services are checked, documentation is updated, no secrets were introduced, and the intended Git remote or remotes contain the resulting commit.
