(()=>{
 const host=document.querySelector('#sg-ops-content');
 const panel=document.createElement('div');panel.className='sg-panel';panel.style.marginTop='20px';
 const heading=document.createElement('h2');heading.textContent='Shelf temperature & humidity';panel.append(heading);
 const note=document.createElement('p');note.className='sg-small';note.textContent='Govee sensors · 24-hour history · sampled every 5 minutes · history starts when monitoring is enabled';panel.append(note);
 const content=document.createElement('div');panel.append(content);host.insertBefore(panel,host.querySelector('.sg-split'));
 const colors=['#62d5ff','#a8a1ff','#54dfb2'];
 const el=(tag,text,cls)=>{const e=document.createElement(tag);if(text!==undefined)e.textContent=text;if(cls)e.className=cls;return e;};
 function chart(devices,field,label,unit){
  const box=el('div',undefined,'sg-panel');box.append(el('h3',label));
  const ns='http://www.w3.org/2000/svg',svg=document.createElementNS(ns,'svg');svg.setAttribute('viewBox','0 0 650 230');svg.setAttribute('class','sg-ops-chart');svg.setAttribute('role','img');svg.setAttribute('aria-label',label+' for all three shelves during the last 24 hours');
  const all=devices.flatMap(d=>d.history||[]).filter(p=>Number.isFinite(p[field]));
  if(!all.length){box.append(el('p','Waiting for sensor history.'));return box;}
  const end=Date.now(),start=end-86400000;let low=Math.floor(Math.min(...all.map(p=>p[field]))-1),high=Math.ceil(Math.max(...all.map(p=>p[field]))+1);if(field==='humidityPercent'){low=Math.max(0,low);high=Math.min(100,high);}if(high<=low)high=low+2;
  const x=p=>54+(Date.parse(p.at)-start)/86400000*575,y=p=>183-(p[field]-low)/(high-low)*153;
  for(let i=0;i<4;i++){const yy=30+i*51,line=document.createElementNS(ns,'line');for(const[k,v]of Object.entries({x1:54,x2:629,y1:yy,y2:yy,stroke:'#263b51'}))line.setAttribute(k,v);svg.append(line);const text=document.createElementNS(ns,'text');text.setAttribute('x',2);text.setAttribute('y',yy+5);text.setAttribute('fill','#99afc5');text.setAttribute('font-size',12);text.textContent=(high-i*(high-low)/3).toFixed(1)+unit;svg.append(text);}
  devices.forEach((d,i)=>{let previous=null,segment=[];const flush=()=>{if(!segment.length)return;const path=document.createElementNS(ns,'polyline');path.setAttribute('points',segment.join(' '));path.setAttribute('fill','none');path.setAttribute('stroke',colors[i%3]);path.setAttribute('stroke-width',2.5);svg.append(path);segment=[];};for(const p of d.history||[]){if(!Number.isFinite(p[field])||Date.parse(p.at)<start)continue;if(previous&&Date.parse(p.at)-Date.parse(previous.at)>900000)flush();segment.push(x(p)+','+y(p));const dot=document.createElementNS(ns,'circle');dot.setAttribute('cx',x(p));dot.setAttribute('cy',y(p));dot.setAttribute('r',3);dot.setAttribute('fill',colors[i%3]);const tip=document.createElementNS(ns,'title');tip.textContent=d.name+' · '+new Date(p.at).toLocaleString()+' · '+p[field]+unit;dot.append(tip);svg.append(dot);previous=p;}flush();});
  const footer=document.createElementNS(ns,'text');footer.setAttribute('x',54);footer.setAttribute('y',216);footer.setAttribute('fill','#99afc5');footer.setAttribute('font-size',12);footer.textContent='24 hours ago                                                        Now';svg.append(footer);box.append(svg);return box;
 }
 document.addEventListener('sg:signed-out',()=>content.replaceChildren());
 document.addEventListener('sg:monitoring',e=>{content.replaceChildren();const report=e.detail.operations?.environment;if(!report||report.state!=='connected'){content.append(el('p','Sensor readings are currently unavailable.'));return;}const stale=Date.now()-Date.parse(report.observedUtc)>180000;content.append(el('p',(stale?'Stale observations · ':'Checked ')+new Date(report.observedUtc).toLocaleString(),'sg-small'));
  const cards=el('div',undefined,'sg-grid');(report.devices||[]).forEach((d,i)=>{const card=el('div',undefined,'sg-panel');card.append(el('h3',d.name));card.style.borderTop='2px solid '+colors[i%3];card.append(el('p',d.online?'Online':'Offline · current readings unavailable','sg-small'),el('div',d.online&&Number.isFinite(d.temperatureF)?d.temperatureF.toFixed(1)+' °F':'—','sg-num'),el('p',d.online&&Number.isFinite(d.humidityPercent)?d.humidityPercent.toFixed(1)+'% humidity':'—'));cards.append(card);});content.append(cards);const charts=el('div',undefined,'sg-split');charts.append(chart(report.devices||[],'temperatureF','Temperature','°F'),chart(report.devices||[],'humidityPercent','Relative humidity','%'));content.append(charts);
 });
})();
