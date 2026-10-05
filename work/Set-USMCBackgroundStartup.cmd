@echo off
setlocal

set "DEST=C:\ProgramData\USMC\Branding"
if not exist "%DEST%" mkdir "%DEST%"

copy /y "%~dp0DoD_SHB_1920x1200.jpg" "%DEST%\DoD_SHB_1920x1200.jpg" >nul
copy /y "%~dp0Apply-USMCBackground.ps1" "%DEST%\Apply-USMCBackground.ps1" >nul

exit /b 0

