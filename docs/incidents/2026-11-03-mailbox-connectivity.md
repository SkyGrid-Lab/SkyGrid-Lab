# Mailbox connectivity failure — 3 November 2026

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
