# Experimental. See README.md first. Save work. Ctrl+C interrupts the loop.
# Restrict process selection to the current Windows session.
$EndTime = (Get-Date).AddSeconds(30)
$Session = (Get-Process -Id $PID).SessionId

Write-Host "Retry the Halo update NOW" -ForegroundColor Green

# Windows may restart these processes during the retry.
# Errors are suppressed, so check Xbox for the actual outcome.
while ((Get-Date) -lt $EndTime) {
    Get-Process -Name SearchHost,StartMenuExperienceHost -ErrorAction SilentlyContinue |
        Where-Object { $_.SessionId -eq $Session } |
        Stop-Process -Force -ErrorAction SilentlyContinue

    Start-Sleep -Milliseconds 500
}

Write-Host "Finished. Windows can restart its processes." -ForegroundColor Green
