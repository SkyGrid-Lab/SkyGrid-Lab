$shortcut=(New-Object -ComObject WScript.Shell).CreateShortcut('C:\Users\Public\Desktop\vCenter.lnk')
$shortcut.Arguments='--new-window https://vcsa01.skygridlab.com/ui/'
$shortcut.Save()
(Invoke-WebRequest https://vcsa01.skygridlab.com/ui/ -UseBasicParsing).StatusCode | Set-Content C:\ProgramData\SkyGrid\VeeamSetup\vcenter-dns-browser-result.txt

