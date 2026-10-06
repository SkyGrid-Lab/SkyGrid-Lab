# Completed changes through 6 October 2026

- Portal v23: Colibri link under Administration, following Twitch access in v22.
- Colibri engine/dashboard built; pinned Qwen3.6 model verified; real inference returned successfully. Public/internal AI DNS and Domain Admin MFA proxy configured.
- Twitch remote HTTPS proxy and portal link added; legacy miner remains private.
- Direct VCSA UI replaced the shared-desktop workaround. Supported PNID migration, encrypted native backup, new VMCA trust, custom certificates and dependent pins completed. Long SAML headers and Remember me session issues corrected; user confirmed access works.
- Pelican Java and Bedrock deployment and protocol checks completed. GAME01 included in nightly Services job; first restore point still unverified.
- Grid theme/support-facing portal changes are retained in current portal source. Consult the service directory for verified backend state rather than assuming each visible feature proves a backend integration.
- Existing monitoring, Govee, mail, AD account tooling, Files/Git, Veeam reporting and file recovery validation retained.

This document records outcomes, not commands to replay. See operations for maintenance and services for remaining limits.

- Portal v24: expanded searchable Services directory with public and administrator-only groups, current service descriptions, same-tab navigation and updated support categories.
`n- Portal v25: separate Twitch miner links, first port8080 and second8081, each behind Domain Admin MFA.
Portal v26 clarifies live backup status, actionable alerts and deferred storage limitations.
