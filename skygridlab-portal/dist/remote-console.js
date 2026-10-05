(()=>{
 const connections=[];
 for(const target of ['veeam','vcenter']){
 const open=document.querySelector('#sg-'+target+'-open'),close=document.querySelector('#sg-'+target+'-close'),frame=document.querySelector('#sg-'+target+'-frame'),message=document.querySelector('#sg-'+target+'-message');
 let generation=0,timer;
 function disconnect(){generation++;clearTimeout(timer);frame.src='about:blank';frame.hidden=true;close.hidden=true;open.disabled=false;message.textContent='Console disconnected.';}
 connections.push(disconnect);
 open.addEventListener('click',async()=>{connections.forEach(fn=>fn());const current=++generation;open.disabled=true;message.textContent='Authorizing your administrator session…';try{const result=await window.skyGridRemoteRequest(target);if(current!==generation)return;const url=new URL(result.url);if(url.origin!=='https://starlink.skygridlab.com'||url.pathname!=='/remote/')throw new Error('Invalid console address.');frame.src=url.href;frame.hidden=false;close.hidden=false;message.textContent=target==='vcenter'?'Select vCenter management desktop, sign in to Windows, then open the vCenter shortcut. Ctrl+Alt+Shift opens the console menu.':'Select Veeam - SKYGRID-VBR01, then sign in to Windows. Ctrl+Alt+Shift opens the console menu.';timer=setTimeout(disconnect,30*60*1000);}catch(error){message.textContent=error.message;open.disabled=false;}});
 close.addEventListener('click',disconnect);
 document.addEventListener('sg:signed-out',disconnect);
 }
})();
