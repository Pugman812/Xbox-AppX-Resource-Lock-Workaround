@echo off
setlocal
cd /d "%~dp0" || exit /b 1
echo Read README.md and inspect Halo-Update.ps1 first.
echo Only for a confirmed Halo mapped resource conflict. Save work now.
echo Start and Search will be forcibly stopped repeatedly for 30 seconds.
choice /c YN /n /m "Xbox Retry ready? Run at your own risk [Y/N]? "
if not "%errorlevel%"=="1" exit /b
"%SystemRoot%\System32\WindowsPowerShell\v1.0\powershell.exe" -NoProfile -File "%~dp0Halo-Update.ps1"
if errorlevel 1 echo Script failed. Do not disable execution policy.
pause
