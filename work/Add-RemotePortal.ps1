$p='skygridlab-portal/dist/index.html'
$html=Get-Content $p -Raw
$panel=@'
<div class="sg-panel" style="margin-top:20px"><h2>Veeam browser console</h2><p>Open the backup server desktop here. Enter the local Windows account for VBR01 when prompted.</p><button type="button" id="sg-veeam-open">Connect to Veeam</button> <button type="button" id="sg-veeam-close" hidden>Close console</button><p id="sg-veeam-message" class="sg-small" role="status"></p><iframe id="sg-veeam-frame" title="Veeam backup server desktop" hidden style="width:100%;height:75vh;min-height:540px;border:1px solid #21394d;margin-top:16px" referrerpolicy="no-referrer" allow="fullscreen"></iframe></div>
'@
$html=$html.Replace('<div class="sg-panel" style="margin-top:20px"><h2>Server monitoring</h2>',$panel+'<div class="sg-panel" style="margin-top:20px"><h2>Server monitoring</h2>')
$fn=@'
window.skyGridRemoteRequest=async()=>{if(!token)throw new Error("Sign in as a Domain Admin first.");const response=await fetch("https://starlink.skygridlab.com/remote/session",{method:"POST",credentials:"include",cache:"no-store",headers:{Authorization:"Bearer "+token},signal:AbortSignal.timeout(15000)});const data=await response.json();if(!response.ok)throw new Error(data.error||"Remote console is unavailable.");return data;};
'@
$html=$html.Replace('window.skyGridAccountRequest=',$fn+'window.skyGridAccountRequest=')
$html=$html.Replace('</body>','<script src="remote-console.js"></script></body>')
[IO.File]::WriteAllText((Join-Path $PWD $p),$html,[Text.UTF8Encoding]::new($false))
Copy-Item work/Caddyfile.remote outputs/service-migration/Caddyfile.current
