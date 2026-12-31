Get-WinEvent -FilterHashtable @{
    LogName = 'Microsoft-Windows-AppXDeploymentServer/Operational'
    Level = 2
} -MaxEvents 20 | Format-List TimeCreated,Message
