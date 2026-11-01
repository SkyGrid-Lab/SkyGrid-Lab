# GAME01 / APP01 kernel rollout — 1 November 2026

The user explicitly instructed proceeding without the off-host-backup precaution after its shared-datastore risk was explained. This exception applies to the GAME01 then APP01 kernel batches; it does not establish backup recoverability or waive other checks.

Before package changes: both hosts run 7.0.0-38, package databases are clean, no failed services, sufficient disk space, independent VMware guest administrator access verified. The SEC01 patch runner is inactive. SSD counters remain at 22 failed commands / 20 failed reads / zero failed writes. Running/stopped container states and images were observed for comparison. The validated 7.0.0-42 pilot on TWITCH01 is healthy.

Execution in progress. Preserve local configuration/GRUB/package manifests and 7.0.0-38 fallback, install only the reviewed Ubuntu kernel package transaction, gracefully quiesce applications, reboot one guest at a time, and verify service/data-dependent routes before the next host. Residual vendor kernel CVEs remain open; upgrading alone is not a claim of CVE closure.
