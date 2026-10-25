# Reusable SkyGrid prompts

## Resume SkyGrid administration

> Take over SkyGrid administration from this repository. Before doing anything, read `AGENTS.md`, `docs/handoff/current-state.md`, `docs/handoff/takeover-checklist.md`, `docs/services.md`, `docs/operations.md`, `docs/security-hardening.md`, and the newest entries in `docs/changes.md`. Treat documented service state as historical until verified live. Start with read-only checks of monitoring, AD replication, Exchange, public routes, backups, and ESXi storage health. Do not expose or commit secrets. Report any discrepancy between documentation and live state before making changes.

## Refresh the handoff

> Perform a read-only SkyGrid health audit. Update `docs/handoff/current-state.md`, `docs/services.md`, and `docs/changes.md` only with evidence verified during this session. Preserve historical facts, clearly date current observations, and do not include passwords, tokens, private keys, cookies, or decrypted credential material.

## Make a controlled change

> Read the repository instructions and the runbook for the target service. State the exact target, dependency risk, backup or rollback path, and verification plan. Make only the requested change. Validate the service, public route, monitoring, logs, and dependencies afterward, then update `docs/changes.md`. Never store secrets in Git.
