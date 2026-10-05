from pathlib import Path
p=Path('skygridlab-portal/dist/operations.js');s=p.read_text()
s=s.replace("'sg-app-health','sg-snapshot-list'","'sg-app-health','sg-snapshot-list','sg-backup-list'")
s=s.replace("const d=event.detail,o=d.operations;","const d=event.detail,o=d.operations,b=d.backups,backupFresh=!!b&&Date.now()-Date.parse(b.receivedUtc)<600000,protectedCount=backupFresh?(b.vms||[]).filter(v=>v.latestRestoreUtc&&Date.now()-Date.parse(v.latestRestoreUtc)<100800000).length:0;")
s=s.replace("['VM backup protection','Not configured']","['VM backup protection',backupFresh?protectedCount+'/'+(b.vms||[]).length:'No recent report']")
needle="  if(!o){root.querySelector('#sg-mail-health')"
insert="""  const backupArea=root.querySelector('#sg-backup-list');backupArea.replaceChildren();
  if(!b){backupArea.append(el('p','Waiting for a Veeam backup report.'));}
  else{
   backupArea.append(el('p',(backupFresh?'Live Veeam report':'Veeam report is stale')+' · '+new Date(b.observedUtc).toLocaleString(),'sg-small'));
   for(const job of b.jobs||[])backupArea.append(row(job.name,job.state==='Working'?'Running':job.result,job.result==='Failed'?'sg-ops-critical':''));
   for(const vm of b.vms||[])backupArea.append(row(vm.host,vm.latestRestoreUtc?new Date(vm.latestRestoreUtc).toLocaleString()+' · '+vm.restorePoints+' restore point(s)':'No restore point',!vm.latestRestoreUtc?'sg-ops-critical':''));
   if(b.repository){backupArea.append(row('Repository free space',(b.repository.freeBytes/1073741824).toFixed(1)+' GiB'),el('p','Stored on the same vSAN cluster. Separate backup copy: '+(b.repository.offclusterCopyConfigured?'configured':'not configured')+'.','sg-small'));}
   if(b.validation)backupArea.append(el('p','Latest recovery validation: '+b.validation.host+' · '+b.validation.result+' · '+b.validation.scope+' · '+new Date(b.validation.time).toLocaleString(),'sg-small'));
  }
"""
assert needle in s;s=s.replace(needle,insert+needle);p.write_text(s)
p=Path('skygridlab-portal/dist/index.html');s=p.read_text();s=s.replace('Mail delivery, application health, vCenter snapshots, and infrastructure alerts','Mail delivery, application health, Veeam backups, vCenter snapshots, and infrastructure alerts');s=s.replace('<h2>Snapshots & backup coverage</h2><p>vCenter snapshots are rollback points on the same VM storage. Independent VM backups are not configured.</p>','<h2>Veeam backup coverage</h2><p>Live results refresh every five minutes. Backups currently share the vSAN cluster with the protected VMs; a separate copy is not configured.</p><div id="sg-backup-list"></div><h2 style="margin-top:24px">vCenter snapshots</h2><p>Snapshots are rollback points and are monitored separately from Veeam backups.</p>');p.write_text(s)
