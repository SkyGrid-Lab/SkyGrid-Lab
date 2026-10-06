from pathlib import Path
p=Path('skygridlab-portal/dist/index.html')
s=p.read_text(encoding='utf-8')
marker='<button type="button" data-view="support" aria-pressed="false">Support</button>'
assert marker in s and 'data-page="games"' not in s
s=s.replace(marker,'<button type="button" data-view="games" aria-pressed="false">Games</button>'+marker)
section='''<section data-page="games" hidden><span class="sg-tag">SkyGrid Games · Minecraft</span><h1>Build your next world.</h1><p>Java and Bedrock survival servers hosted by SkyGrid Lab. Connect from your Minecraft client using the addresses below.</p><div class="sg-split"><div class="sg-panel"><h2>Minecraft Java</h2><p>Add a server in Multiplayer and enter:</p><code>skygridlab.com</code><p class="sg-small">The game address uses a DNS SRV record. The website stays at this same domain.</p></div><div class="sg-panel"><h2>Minecraft Bedrock</h2><p>Choose Play → Servers → Add Server.</p><div class="sg-row"><span>Address</span><strong>play.skygridlab.com</strong></div><div class="sg-row"><span>Port</span><strong>19132</strong></div><p class="sg-small">Custom-server entry depends on your platform; some consoles restrict it.</p></div></div><div class="sg-panel" style="margin-top:20px"><h2>Before you join</h2><p>Use the current release for your edition and your normal Minecraft account. Java and Bedrock have separate worlds. Keep your creations respectful and contact support if you cannot connect.</p><button type="button" data-goto="support">Get game support</button></div><div data-admin-only hidden class="sg-panel" style="margin-top:20px"><h2>Game server management</h2><p>Sign in to Pelican with your game-management account to create servers, manage files, and use the console.</p><iframe data-admin-frame data-src="https://games.skygridlab.com/" loading="lazy" title="SkyGrid Pelican game management" referrerpolicy="strict-origin-when-cross-origin" sandbox="allow-scripts allow-same-origin allow-forms allow-downloads" style="width:100%;height:850px;border:1px solid #203449;border-radius:12px;background:#060e19"></iframe></div></section>'''
s=s.replace('<section data-page="support"',section+'<section data-page="support"',1)
s=s.replace('"help","support","admin"','"help","support","games","admin"')
s=s.replace("'help','support','admin'","'help','support','games','admin'")
p.write_text(s,encoding='utf-8')
q=Path('skygridlab-portal/dist/games.js')
q.write_text('''(() => {
 const frame=document.querySelector('[data-page="games"] [data-admin-frame]');
 function sync(){const enabled=document.getElementById('sg-proposal').dataset.admin==='true';if(enabled){if(!frame.src||frame.src==='about:blank')frame.src=frame.dataset.src;}else{frame.src='about:blank';}}
 document.addEventListener('sg:signed-in',sync);
 document.addEventListener('sg:signed-out',sync);
 new MutationObserver(sync).observe(document.getElementById('sg-proposal'),{attributes:true,attributeFilter:['data-admin']});
 sync();
})();''')
s=p.read_text(encoding='utf-8').replace('</body>','<script src="/games.js" defer></script></body>')
p.write_text(s,encoding='utf-8')
print('Games page added; management frame starts only after portal administrator sign-in.')
