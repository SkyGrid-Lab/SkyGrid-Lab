const fs=require('fs'),assert=require('assert');const {JSDOM,VirtualConsole}=require('../starlink-telemetry-service/node_modules/jsdom');
const html=fs.readFileSync(require('path').resolve(__dirname,'../skygridlab-portal/dist/index.html'),'utf8');const errors=[];const vc=new VirtualConsole();vc.on('jsdomError',e=>errors.push(e));
const dom=new JSDOM(html,{url:'https://skygridlab.com',runScripts:'dangerously',virtualConsole:vc,beforeParse(w){w.TextEncoder=TextEncoder;w.AbortSignal.timeout=()=>undefined;w.fetch=async()=>({ok:true,status:200});}});
const d=dom.window.document;
assert.equal(errors.length,0,errors.map(e=>e.message).join(';'));
assert.equal(d.querySelectorAll('a[target="_blank"]').length,0);
for(const button of d.querySelectorAll('[data-view]')){button.click();assert.equal(d.querySelector(`[data-page="${button.dataset.view}"]`).hidden,false);}
d.querySelector('[data-view="network"]').click();
d.querySelector('#sg-telemetry-password').value='test-only';d.querySelector('#sg-telemetry-login').dispatchEvent(new dom.window.Event('submit',{bubbles:true,cancelable:true}));
setTimeout(()=>{try{assert(d.querySelector('#sg-telemetry-login').hidden);assert.equal(d.querySelector('#sg-service-frame').src,'https://starlink.skygridlab.com/');assert.equal(d.querySelector('#sg-telemetry-password').value,'');d.querySelector('#sg-telemetry-logout').click();assert(!d.querySelector('#sg-telemetry-login').hidden);assert.equal(d.querySelector('#sg-service-frame').src,'about:blank');assert.equal(errors.length,0);console.log('PASS: five menus, same-tab links, login, password clearing, iframe launch, and logout.');}finally{dom.window.close();}},20);
