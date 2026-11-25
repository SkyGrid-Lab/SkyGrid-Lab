param([Parameter(Mandatory=$true)][ValidatePattern('^[a-f0-9]{64}$')][string]$ManifestSha256)
$ErrorActionPreference='Stop'
$d='C:\ProgramData\SkyGrid\Recovery\PatchSweep-20261122\Veeam'
$state=Join-Path $d 'EX-refresh-20261125'
if(Test-Path (Join-Path $state 'started.json')){throw 'Refresh already started; inspect existing PID and markers'}
New-Item -ItemType Directory -Path $state -Force|Out-Null
Add-Type -TypeDefinition 'using System; using System.Runtime.InteropServices; public class SGEXRefresh25 { [DllImport("kernel32.dll")] public static extern uint SetThreadExecutionState(uint f); }'
try{
 [void][SGEXRefresh25]::SetThreadExecutionState([uint32]2147483649)
 @{utc=[DateTime]::UtcNow.ToString('o');pid=$PID;manifest_sha256=$ManifestSha256;scope='Three newer Exchange increments plus metadata snapshot; original 21-file manifest unchanged'}|ConvertTo-Json|Set-Content (Join-Path $state 'started.json')
 $x=Unprotect-CmsMessage -Path (Join-Path $d 'transfer-credential.cms')|ConvertFrom-Json
 $credential=[PSCredential]::new($x.username,(ConvertTo-SecureString $x.password -AsPlainText -Force));$x=$null
 New-PSDrive -Name SGEX25 -PSProvider FileSystem -Root '\\192.168.1.154\SkyGridRecovery22' -Credential $credential -Scope Script|Out-Null;$credential=$null
 if(-not(Get-SmbConnection|Where-Object ShareName -eq SkyGridRecovery22).Encrypted){throw 'Encrypted SMB required'}
 $m='SGEX25:\skygrid-exchange-refresh-20261125.ndjson'
 if((Get-FileHash $m).Hash.ToLowerInvariant() -ne $ManifestSha256){throw 'Source manifest mismatch'}
 $independent=Join-Path $state 'manifest.independent.ndjson'
 Copy-Item -LiteralPath $m -Destination $independent
 if((Get-FileHash $independent).Hash.ToLowerInvariant() -ne $ManifestSha256){throw 'Independent manifest mismatch'}
 $rows=@(Get-Content $independent|ForEach-Object {$_|ConvertFrom-Json})
 $expected=@('SKYGRID-EX01.4D2026-11-23T020014_2186.vib','SKYGRID-EX01.4D2026-11-24T020002_2095.vib','SKYGRID-EX01.4D2026-11-25T020017_8127.vib','SkyGrid-EX01-Metadata-20261125.zip')
 if($rows.Count -ne 4 -or @($rows|Where-Object {$_.name -notin $expected -or $_.sha256 -notmatch '^[a-f0-9]{64}$' -or $_.vm -ne 'SKYGRID-EX01'}).Count -or @($rows.name|Sort-Object -Unique).Count -ne 4){throw 'Unexpected refresh manifest scope'}
 $remaining=($rows|ForEach-Object {[long]$_.bytes}|Measure-Object -Sum).Sum
 if([long](Get-CimInstance Win32_LogicalDisk -Filter "DeviceID='C:'").FreeSpace -lt ($remaining+30GB)){throw 'Insufficient total space with reserve'}
 $count=0
 foreach($r in $rows){
  $target=Join-Path $d $r.name;$partial=$target+'.refresh25-partial'
  if(Test-Path $target){if((Get-Item $target).Length -ne $r.bytes -or (Get-FileHash $target).Hash.ToLowerInvariant() -ne $r.sha256){throw 'Existing destination mismatch; retained'};$count++;continue}
  $source='\\192.168.1.154\SkyGridRecovery22\'+$r.name
  if((Get-Item $source).Length -ne $r.bytes){throw 'Source size changed'}
  [long]$offset=if(Test-Path $partial){(Get-Item $partial).Length}else{0}
  if($offset -gt $r.bytes){throw 'Partial exceeds expected size'}
  if([long](Get-CimInstance Win32_LogicalDisk -Filter "DeviceID='C:'").FreeSpace -lt ($r.bytes-$offset+30GB)){throw 'Reserve guard failed'}
  $src=[IO.FileStream]::new($source,[IO.FileMode]::Open,[IO.FileAccess]::Read,[IO.FileShare]::ReadWrite,4194304,[IO.FileOptions]::SequentialScan)
  $dst=[IO.FileStream]::new($partial,[IO.FileMode]::Append,[IO.FileAccess]::Write,[IO.FileShare]::Read,4194304,[IO.FileOptions]::SequentialScan)
  try{
   [void]$src.Seek($offset,[IO.SeekOrigin]::Begin);$received=$offset;$next=$offset;$buffer=New-Object byte[] (4MB)
   while(($n=$src.Read($buffer,0,$buffer.Length)) -gt 0){$dst.Write($buffer,0,$n);$received+=$n;if($received -ge $next){$dst.Flush($true);@{utc=[DateTime]::UtcNow.ToString('o');state='copying';file=$r.name;received=$received;expected=$r.bytes;verified_files=$count}|ConvertTo-Json|Set-Content (Join-Path $state 'progress.json');$next=$received+16MB}}
   $dst.Flush($true)
  }finally{$dst.Dispose();$src.Dispose()}
  @{utc=[DateTime]::UtcNow.ToString('o');state='hashing';file=$r.name;received=$received;expected=$r.bytes;verified_files=$count}|ConvertTo-Json|Set-Content (Join-Path $state 'progress.json')
  if((Get-Item $partial).Length -ne $r.bytes -or (Get-FileHash $partial).Hash.ToLowerInvariant() -ne $r.sha256){throw 'Destination hash mismatch; partial retained'}
  Move-Item -LiteralPath $partial -Destination $target
  $r|Add-Member verified_utc ([DateTime]::UtcNow.ToString('o')) -Force;$r|ConvertTo-Json -Compress|Add-Content (Join-Path $state 'verified.ndjson');$count++
 }
 @{utc=[DateTime]::UtcNow.ToString('o');files=$count;manifest_sha256=$ManifestSha256;scope='All four refresh files independently SHA256 verified; restore validation separate'}|ConvertTo-Json|Set-Content (Join-Path $state 'complete.json')
}catch{@{utc=[DateTime]::UtcNow.ToString('o');error=$_.Exception.Message}|ConvertTo-Json|Set-Content (Join-Path $state 'error.json');throw}
finally{Remove-PSDrive SGEX25 -ErrorAction SilentlyContinue;[void][SGEXRefresh25]::SetThreadExecutionState([uint32]2147483648)}

