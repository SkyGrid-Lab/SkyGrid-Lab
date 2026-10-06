(() => {
 const frame=document.querySelector('[data-page="games"] [data-admin-frame]');
 function sync(){const enabled=document.getElementById('sg-proposal').dataset.admin==='true';if(enabled){if(!frame.src||frame.src==='about:blank')frame.src=frame.dataset.src;}else{frame.src='about:blank';}}
 document.addEventListener('sg:signed-in',sync);
 document.addEventListener('sg:signed-out',sync);
 new MutationObserver(sync).observe(document.getElementById('sg-proposal'),{attributes:true,attributeFilter:['data-admin']});
 sync();
})();