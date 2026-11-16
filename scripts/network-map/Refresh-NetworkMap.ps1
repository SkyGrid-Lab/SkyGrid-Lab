$ErrorActionPreference='Stop'
try {& "$PSScriptRoot\Collect-NetworkMap.ps1" *> "$PSScriptRoot\refresh.log";if($LASTEXITCODE -ne 0){throw 'Collector exit failure'}}catch{Write-Error 'Network map refresh failed; see protected local refresh.log';exit 1}
