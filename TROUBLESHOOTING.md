# Diagnose the failed update

## 1. Match the error to the game

Read [Check-Errors.ps1](Check-Errors.ps1) and run it from the extracted directory with Windows PowerShell using `.\Check-Errors.ps1`. Alternatively open Event Viewer and browse Applications and Services Logs > Microsoft > Windows > AppXDeployment-Server > Operational. Match the timestamp, package and inner error. Do not post raw logs.

## 2. Compare a failed retry with the resource mappings

Use Microsoft's [Process Monitor](https://learn.microsoft.com/en-us/sysinternals/downloads/procmon) and [Process Explorer](https://learn.microsoft.com/en-us/sysinternals/downloads/process-explorer).

1. In Process Monitor use Ctrl+L to include Result containing USER MAPPED. Clear old events and capture only the retry. Stop capture immediately afterward.
2. Open the matching event and inspect the full path. The process receiving the error may be the writer. To identify a service, substitute its current PID in `tasklist /svc /fi "PID eq 1234"`. Do not terminate the deployment service.
3. In Process Explorer use Ctrl+F with the package identifier. For this installation it was `198377053870B`. Compare the version and path. Registry key matches alone do not demonstrate a mapped file.
4. Only if the [README conditions](README.md) match, consider the brief workaround. If unsuccessful, avoid further forced retries and report the error through Windows Feedback Hub.

## Observations from one PC

| Observation | Failed retry | Successful retry |
|---|---|---|
| USER MAPPED FILE in package resources | Three visible events | None visible in captured rows |
| Gaming Services sharing violations | Present | Present |
| Account registration | Numeric state 5, SYSTEM paused | Installed, paused entry gone |
| Package version | 1.117.4353.0 | 1.117.4353.0 |

The target was J: and the resource directory was on C:. AppXSvc encountered the failure. The screenshot truncated the filename. Process Explorer separately showed both shell processes mapping resources.pri in that directory. This supports a possible conflict but does not establish the exact target file or causality. Manual registration while paused failed with event 763. The package Status field read Ok even before the successful retry.

For this Halo package, a read-only check in elevated Windows PowerShell was:

~~~powershell
Get-AppxPackage -AllUsers -Name Microsoft.198377053870B |
    Format-List Version,PackageUserInformation,Status
~~~

Keep account IDs private. Confirm the update in Xbox and test launch separately.

---

## Supporting diagnostic evidence

The following screenshots were captured during troubleshooting
on the affected computer. Personal information has been redacted.

### 1. Failed update — Process Monitor

![Failed update](screenshots/01-failed-update.png)

Three USER MAPPED FILE events were observed during the failed
deployment operation involving the affected package resource
directory.

The responsible deployment service was identified as AppXSvc
using its process ID.

### 2. Resource mapping — Process Explorer

![Resource mapping](screenshots/02-resource-mapping.png)

Process Explorer identified two Windows shell processes mapping
the corresponding package resource file.

- SearchHost.exe
- StartMenuExperienceHost.exe

Both processes were observed restarting after manual termination.

### 3. Successful update — Process Monitor

![Successful update](screenshots/03-successful-update.png)

The update completed while the temporary PowerShell workaround
was running.

The previously observed USER MAPPED FILE failures were absent
from the visible capture results.

Other sharing violations remained present during the successful
installation.

### Interpretation

The observations support a potential resource mapping conflict
during AppX deployment.

Because both Windows processes were terminated simultaneously,
the individual contribution of each process remains unknown.

These findings represent one computer and one successful
workaround attempt. Independent reproduction and technical
review are encouraged.
