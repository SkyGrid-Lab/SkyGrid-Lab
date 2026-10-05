(()=>{
 const root=document.querySelector('#sg-proposal');
 const privateItems=root.querySelectorAll('[data-admin-only]');
 const label=root.querySelector('#sg-session-label'),signin=root.querySelector('#sg-site-signin'),signout=root.querySelector('#sg-site-signout');
 function reset(){root.dataset.admin='false';privateItems.forEach(x=>x.hidden=true);signin.hidden=false;signout.hidden=true;label.textContent='Public access';if(['admin','operations'].includes(location.hash.slice(1)))root.querySelector('[data-view="overview"]').click();}
 document.addEventListener('sg:monitoring',()=>{const first=root.dataset.admin!=='true';root.dataset.admin='true';privateItems.forEach(x=>x.hidden=false);signin.hidden=true;signout.hidden=false;label.textContent='Administrator session';if(first&&location.hash==='#login')root.querySelector(new URLSearchParams(location.search).get('management')==='vcenter'?'[data-view="admin"]':'[data-view="operations"]').click();});
 document.addEventListener('sg:signed-out',reset);
 signout.addEventListener('click',()=>root.querySelector('#sg-admin-logout').click());
 reset();
})();
