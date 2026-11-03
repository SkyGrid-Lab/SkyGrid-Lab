# Mailbox connectivity failure — 3 November 2026

**Latest status:** mailbox access and all four queued deliveries recovered at 06:36 UTC. Registry mitigation is staged; vendor-prescribed reboot remains pending storage/recovery readiness. See Recovery below. Earlier findings describe the outage.

Detected during post-certificate dependency checks. The domain certificate rollout and four real automatic-renewal tests completed; mailbox delivery is **not healthy**.

## Verified findings

- EX01 queue SKYGRID-EX01\3 has **four messages in Retry**, next hop mailboxdatabase01. Submission is Ready with zero messages.
- Last delivery error: 432 4.3.2 STOREDRV, MailboxOfflineException / MapiExceptionMdbOffline.
- MailboxDatabase01 is the non-recovery production database for **six mailboxes**. Get-MailboxDatabase -Status reports Mounted=true but cannot retrieve backup/size/worker details.
- Test-MAPIConnectivity for that database returns FAILURE: unable to open the System Attendant mailbox, hr=0x80004005, ec=1142, with RPC/network diagnostic codes. The mounted flag must not be used as proof of usable mailbox service.
- EDB: F:\ExchangeDatabases\MailboxDatabase01.edb; logs: F:\ExchangeDatabases\MailboxDatabase01-Logs. F: reported 248.4 GB free of 250 GB; C: 87.5 GB free of 149.9 GB. Lack of guest free space was not demonstrated.
- Information Store, its worker process, RPC Client Access, transport, delivery/submission and other required automatic Exchange services are running. KeyIso/RpcSs/RpcEptMapper also run; no obvious stopped required service was found.
- Recent sampled Exchange Application errors include Mitigation/Flighting signature-verification reports. Windows key-storage-provider initialization/PFX import and new-task activation errors were also observed during enrollment. A common cause has **not** been established.
- No active Veeam VM backup session was returned during the check. Last database backup metadata was unavailable, not evidence that no backup exists.
- Host SSD counters remain 23 failed commands /20 failed reads /one failed write. The Veeam repository shares the affected datastore; independent current mailbox recovery is not verified.

## Certificate / mail configuration checks

The transport internal certificate remains the existing public leaf **AD05169BEC79CDD40233E41E5597ED9CCA7BD2CF**. Default Frontend's TLS name remains its existing Let's Encrypt mail.skygridlab.com identity. Public IIS 443 uses that same public certificate; backend 444 remains 9C78B66F0D5A113B52E19459109CFD1999770863. Public HTTPS validation passed.

The delivery failure is reported by the Store/MAPI path rather than a TLS error. Its cause and start time are not established; no causal claim about the certificate deployment or SSD is made.

## Actions and next boundary

Read-only Exchange status, queue, MAPI, service/process, disk-space and event checks only. No database dismount/remount, eseutil repair, message deletion/resubmission, forced power operation, credential/DNS/mail-routing change or Exchange restart was performed.

Validate a usable recovery path and investigate Store/RPC health/registration and underlying Windows errors before choosing service/database recovery. Preserve the EDB/logs and retired EX02 recovery evidence. Do not treat successful service state, a mounted flag or an OWA login page as end-to-end mail-delivery proof.


## Recovery — 3 November 2026, 06:33–06:36 UTC

**Immediate mailbox service and queued delivery restored; vendor mitigation activation remains pending a controlled reboot.**

### Diagnosis

Live EX01 is Windows Server 2022 with KB5126655 installed on 22 October. EpmapSavedContextCap was absent. MAPI failures contained ec=1142 and StoreEc=0x6D8, with Mailbox Replication event 1006. This combination matches Microsoft's documented October Windows Server RPC Endpoint Mapper issue. Endpoint context counts were not read directly, so saturation is a strongly supported diagnosis rather than independently measured proof.

Microsoft's [Exchange advisory](https://support.microsoft.com/en-us/servicing/exchange/server/update/2026/5133432) prescribes REG_DWORD EpmapSavedContextCap=65536 under HKLM\SOFTWARE\Microsoft\Rpc, followed by a server restart. Keep the Windows security update installed.

### Changes and evidence

- Exported the existing RPC registry key and recorded the previous value's absence under EX01's restricted C:\ProgramData\SkyGrid\Maintenance\ExchangeRPC-20261103 directory.
- Set the documented DWORD to decimal 65536. **No reboot occurred, so do not assume the running Endpoint Mapper has adopted the higher limit.**
- Gracefully stopped/started only MSExchangeHM (Health Manager), which had no running service dependents. It returned Running; Information Store and Transport stayed running. Mailbox connectivity changed from failure to Success immediately afterward.
- Saved the original four queued message IDs in a restricted local evidence file. Retried only queue SKYGRID-EX01\3; three messages delivered. Resubmitted the single remaining original message through Retry-Queue -Resubmit, after rechecking MAPI and matching its identity to the original set.
- At 06:35:47 UTC, all **four original message IDs** had DELIVER records; both delivery and Submission queues contained **zero messages**, Ready, with no LastError.
- Repeated Test-MAPIConnectivity passed (about 4 ms); Test-Mailflow passed (14.62 seconds). Database size/backup metadata became readable again. All automatic Exchange services were running.
- No database dismount/remount/repair, Store/Transport restart, Windows reboot, update removal, credential change, DNS/mail-routing or certificate-binding change.
- Public HTTPS certificates still validate. The separate ChatGPT01-to-UTIL01 TCP8091 timeout remains an access-path limitation, not a demonstrated TLS failure.

The targeted Health Manager restart is a recovery action, **not a claim that Microsoft's full reboot-based mitigation is complete or recurrence is prevented**. Do not introduce a blind periodic service-restart task.

### Remaining activation / recovery prerequisites

A controlled EX01 reboot is deferred under the existing storage/recovery hold. The user authorized fixing mail; this is a concrete precondition failure rather than a request for repeated permission. Protect the workload and validate a usable independent recovery path before rebooting; then verify the registry value, MAPI, Test-Mailflow, queues, delivery records, OWA and monitoring after startup. Watch for event 1006, ec=1142/0x6D8 and queue growth; successful short-term tests do not establish long-term stability.

The latest Veeam session (Retry 3, 2 November) is Failed, with unavailable-VM/skipped-processing messages; the cause has not yet been established. The preceding listed incremental completed successfully, but no independent current restore was verified. G: remains unavailable.

Live ESXi counters were 23/20/1 on SSD ...1EH; other extent counters ...06C=3/0/1, ...0CQ=4/2/0, ...0E6=2/0/0 (failed commands/reads/writes). The vmkernel tail also contains 2 November host-status 0x5 write failures on ...06C and 3 November datastore TXN FULL records. Do not equate those records with confirmed new hardware failure or guest data loss; storage diagnosis/replacement/protection remains required. FailedBlocksRead/Written were zero.

### Rollback

rpc-before.json records whether the value existed and its type/value; rpc-before.reg is the key export. Restore only this value's prior state if rollback is needed (originally absent), rather than overwriting unrelated RPC changes. Registry rollback also needs an appropriately planned restart to affect the running mapper. Health Manager is already restored Running. Do not delete/resend already DELIVER-confirmed messages.
