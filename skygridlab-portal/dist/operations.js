(()=>{
 const root=document.getElementById('sg-proposal');
 const el=(tag,text,cls)=>{const x=document.createElement(tag);if(text!==undefined)x.textContent=text;if(cls)x.className=cls;return x;};
 const row=(title,value,cls)=>{const x=el('div',undefined,'sg-row');x.append(el('span',title),el('strong',value,cls));return x;};
 function activate(){for(const frame of root.querySelectorAll('iframe[data-lazy-src]'))if(!frame.closest('[data-page]').hidden&&!frame.src){frame.src=frame.dataset.lazySrc;}}
 root.querySelectorAll('[data-view],[data-goto]').forEach(x=>x.addEventListener('click',activate));activate();
 const docs=el('div',undefined,'sg-doc-list');
 for(const [title,body] of [
 ['Browser files','Open Files and sign in using your SkyGrid domain username or email address. Share Drive uses your Windows permissions. Keep the session signed in while accessing that share; it does not store your share password for background access.'],
 ['Git workflow','Open Git and sign in using your domain account. Create a private repository for scripts or configurations. Never commit passwords, API keys, exported credentials, or certificate private keys. Use HTTPS clone URLs; Git SSH access is not published.'],
 ['Lab architecture','The public portal brings together files, source control, mail, and Starlink telemetry. The edge gateway provides HTTPS and incoming SMTP. Applications and Windows services remain inside the lab, linked to the edge through an encrypted tunnel.'],
 ['Mail access','Open Webmail from Services. Incoming mail arrives in Exchange through the edge gateway. Sending uses SMTP2GO. Your administrator can review delivery queues in Operations.'],
 ['Maintenance checklist','Check Operations for current alerts, queue age, certificate expiry, and old snapshots. Check service health after a restart. Keep independent backups outside the VM datastore before relying on recovery from a storage failure.']
 ]){const card=el('details',undefined,'sg-panel');card.append(el('summary',title),el('p',body));docs.append(card);}
 root.querySelector('[data-page="help"]').append(docs);
 function graph(points){const svg=document.createElementNS('http://www.w3.org/2000/svg','svg');svg.setAttribute('viewBox','0 0 650 190');svg.setAttribute('class','sg-ops-chart');svg.setAttribute('role','img');svg.setAttribute('aria-label','Confirmed mail forwarding per UTC hour in the last 24 hours');const max=Math.max(1,...points.map(x=>x.delivered));for(let i=0;i<points.length;i++){const p=points[i],bar=document.createElementNS(svg.namespaceURI,'rect');bar.setAttribute('x',15+i*26);bar.setAttribute('y',155-p.delivered/max*130);bar.setAttribute('width',18);bar.setAttribute('height',Math.max(1,p.delivered/max*130));bar.setAttribute('fill','#62d5ff');const title=document.createElementNS(svg.namespaceURI,'title');title.textContent=new Date(p.hourUtc).toLocaleString()+' · '+p.delivered+' deliveries';bar.append(title);svg.append(bar);}const t=document.createElementNS(svg.namespaceURI,'text');t.setAttribute('x',15);t.setAttribute('y',181);t.setAttribute('fill','#99afc5');t.setAttribute('font-size',14);t.textContent='24 hours ago                                               Current hour · UTC';svg.append(t);return svg;}
 document.addEventListener('sg:signed-out',()=>{root.querySelector('#sg-ops-content').hidden=true;root.querySelector('#sg-ops-locked').hidden=false;for(const id of ['sg-ops-summary','sg-alerts','sg-mail-graph','sg-mail-health','sg-smtp-report','sg-app-health','sg-snapshot-list','sg-backup-list'])root.querySelector('#'+id).replaceChildren();});
 document.addEventListener('sg:monitoring',event=>{
  const d=event.detail,o=d.operations,b=d.backups,backupFresh=!!b&&Date.now()-Date.parse(b.receivedUtc)<600000,protectedCount=backupFresh?(b.vms||[]).filter(v=>v.latestRestoreUtc&&Date.now()-Date.parse(v.latestRestoreUtc)<129600000).length:0;root.querySelector('#sg-ops-content').hidden=false;root.querySelector('#sg-ops-locked').hidden=true;
  root.querySelector('#sg-ops-time').textContent='Checked '+new Date(d.observedUtc).toLocaleString();
  const alerts=(d.alerts||[]).filter(a=>!(a.category==='backup'&&a.message==='Veeam backups use the same vSAN cluster. A separate backup copy is not configured.'));const summary=root.querySelector('#sg-ops-summary');summary.replaceChildren();
  for(const [label,value] of [['Alerts needing attention',alerts.length],['Gateway queue',o?o.mail.queued:'No data'],['VM backup protection',backupFresh?protectedCount+'/'+(b.vms||[]).length:'No recent report'],['Environment sensors',o?.environment?.state==='connected'&&Date.now()-Date.parse(o.environment.observedUtc)<180000?o.environment.devices.filter(x=>x.online).length+'/'+o.environment.devices.length:'No recent readings']]){const card=el('div',undefined,'sg-panel');card.append(el('span',label,'sg-small'),el('div',String(value),'sg-num'));summary.append(card);}
  const area=root.querySelector('#sg-alerts');area.replaceChildren();if(!alerts.length)area.append(el('p','No active infrastructure alerts.'));
  for(const a of alerts)area.append(row(a.host+' · '+a.category,a.message,a.severity==='critical'?'sg-ops-critical':'sg-ops-warning'));
  const backupArea=root.querySelector('#sg-backup-list');backupArea.replaceChildren();
  const age=time=>{const n=Date.now()-Date.parse(time);return Number.isFinite(n)&&n>=0?Math.round(n/60000):null;};
  const when=time=>time&&Number.isFinite(Date.parse(time))?new Date(time).toLocaleString():'Unknown';
  if(!b){backupArea.append(el('p','Backup status unknown: no Veeam report has arrived. This does not by itself prove that a backup failed.','sg-ops-warning'));}
  else{
   backupArea.append(el('p',backupFresh?'Reporting is current. Latest report: '+when(b.receivedUtc):'Reporting is stale. Latest report: '+when(b.receivedUtc)+'. Backup results below are last known, not current.','sg-small'));
   const problems=(b.vms||[]).filter(v=>age(v.latestRestoreUtc)===null||age(v.latestRestoreUtc)>2160);
   backupArea.append(row('Recent restore points',backupFresh?protectedCount+' of '+(b.vms||[]).length+' VMs within the daily backup window (36 hours)':'Unknown until reporting resumes',backupFresh&&problems.length?'sg-ops-warning':''));
   for(const job of b.jobs||[]){
    const running=job.state==='Working',result=job.result||'Unknown';
    const description=running?'Backup is running; final result pending':result==='Success'?'Latest job succeeded':result==='Failed'?'Latest job failed � review the Veeam job log':result==='Warning'?'Completed with warnings � review the Veeam job log':'No completed result available';
    backupArea.append(row(job.name,description+(!running&&job.endedUtc?' � '+when(job.endedUtc):''),!running&&result==='Failed'?'sg-ops-critical':!running&&result==='Warning'?'sg-ops-warning':''));
    if(job.enabled===false)backupArea.append(row(job.name+' schedule','Disabled � automatic nightly backups will not run','sg-ops-warning'));
   }
   for(const vm of b.vms||[]){const minutes=age(vm.latestRestoreUtc);backupArea.append(row(vm.host,minutes===null?'No verified restore point reported':when(vm.latestRestoreUtc)+' � '+Math.floor(minutes/60)+'h '+minutes%60+'m ago � '+vm.restorePoints+' restore points',backupFresh?(minutes!==null&&minutes>2880?'sg-ops-critical':minutes===null||minutes>2160?'sg-ops-warning':''):''));}
   if(b.repository){backupArea.append(row('Repository free space',(b.repository.freeBytes/1073741824).toFixed(1)+' GiB'));
    backupArea.append(el('p',b.repository.offclusterCopyConfigured?'Separate backup copy reported configured.':'Storage limitation � Backups are on the same vSAN cluster. A separate copy is deferred; cluster loss could also lose these backups. This is not a failed backup job.','sg-small'));}
   if(b.validation)backupArea.append(el('p','Recovery check: '+b.validation.host+' � '+b.validation.result+' � '+b.validation.scope+' � '+when(b.validation.time)+'. File recovery validation does not prove full VM, AD or Exchange recovery.','sg-small'));
  }
  if(!o){root.querySelector('#sg-mail-health').textContent='Waiting for the first operations report.';return;}
  const fresh=Date.now()-Date.parse(o.receivedUtc)<180000;root.querySelector('#sg-ops-time').textContent+=' · '+(fresh?'Live collector':'Collector data is stale');
  const mail=root.querySelector('#sg-mail-health');mail.replaceChildren(row('Queued',String(o.mail.queued)),row('Deferred queue',String(o.mail.deferred)),row('Oldest queued message',Math.round(o.mail.oldestSeconds/60)+' minutes'));
  for(const svc of o.mail.services||[])mail.append(row(svc.name,svc.state));
  root.querySelector('#sg-mail-graph').replaceChildren(graph(o.mail.hours||[]));
  const smtp=root.querySelector('#sg-smtp-report');smtp.replaceChildren(el('p',o.mail.smtp2go.state));
  if(o.mail.smtp2go.summary){const data=o.mail.smtp2go.summary.data||{};for(const [key,value] of Object.entries(data))if(typeof value==='number'||typeof value==='string')smtp.append(row(key.replaceAll('_',' '),String(value)));}
  const apps=root.querySelector('#sg-app-health');apps.replaceChildren();const report=o.applications;
  if(!report||report.error){apps.append(el('p','Application observations are unavailable.'));}else{for(const app of report.applications||[])apps.append(row(app.name,app.state+(app.health?' · '+app.health:'')));}
  const snapshots=root.querySelector('#sg-snapshot-list');snapshots.replaceChildren();
  if(!report||report.error){snapshots.append(el('p','Snapshot observations are unavailable.'));return;}
  snapshots.append(el('p','Read-only vCenter observation · '+new Date(report.observedUtc).toLocaleString(),'sg-small'));
  for(const vm of report.snapshots||[]){const block=el('div',undefined,'sg-panel');block.style.marginTop='12px';block.append(el('h3',vm.host),el('p',vm.powerState+(vm.consolidationNeeded?' · consolidation required':''),'sg-small'));if(!vm.snapshots.length)block.append(el('p','No current snapshot.'));for(const snap of vm.snapshots){const age=Math.max(0,Math.floor((Date.now()-Date.parse(snap.createdUtc))/3600000));block.append(row(snap.name,age+' hours old',age>72?'sg-ops-warning':''),el('p',new Date(snap.createdUtc).toLocaleString()+' · '+(snap.quiesced?'quiesced':'not quiesced'),'sg-small'));}snapshots.append(block);}
 });
})();

