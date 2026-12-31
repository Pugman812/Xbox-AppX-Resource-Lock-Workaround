# Xbox AppX resource lock workaround
[![Release](https://img.shields.io/github/v/release/Pugman812/Xbox-AppX-Resource-Lock-Workaround?include_prereleases&label=Release&color=blue)](https://github.com/Pugman812/Xbox-AppX-Resource-Lock-Workaround/releases/tag/v0.1.0)
[![License](https://img.shields.io/badge/License-MIT-green)](LICENSE)
[![Platform](https://img.shields.io/badge/Platform-Windows_11-blue)](https://www.microsoft.com/windows)
[![PowerShell](https://img.shields.io/badge/PowerShell-5.1+-5391FE)](Halo-Update.ps1)
[![Status](https://img.shields.io/badge/Status-Experimental-orange)](CHANGELOG.md)

## Downloads and source code

| Resource | Description |
|---|---|
| [Download v0.1.0](https://github.com/Pugman812/Xbox-AppX-Resource-Lock-Workaround/releases/download/v0.1.0/Xbox-AppX-v0.1.0.zip) | Complete experimental package |
| [View PowerShell Source](Halo-Update.ps1) | Review the workaround before running |
| [View Diagnostic Script](Check-Errors.ps1) | Read-only deployment diagnostics |
| [Troubleshooting Guide](TROUBLESHOOTING.md) | Verify that your symptoms match |
| [Release Notes](https://github.com/Pugman812/Xbox-AppX-Resource-Lock-Workaround/releases/tag/v0.1.0) | Testing status and known limitations |
| [Report an Issue](https://github.com/Pugman812/Xbox-AppX-Resource-Lock-Workaround/issues) | Report problems and unexpected behavior |
| [Community Discussions](https://github.com/Pugman812/Xbox-AppX-Resource-Lock-Workaround/discussions) | Suggestions and technical feedback |

> [!WARNING]
> This is an experimental, unofficial workaround.
> Review the source code and diagnostic requirements before
> executing any scripts. Use at your own risk.

---

**v0.1.0 | Experimental | One successful retry on one Windows PC**

My Halo: Campaign Evolved update in the Xbox PC app failed again a few days after a reinstall. The update finished while I repeatedly stopped the Windows Search and Start menu processes for about 30 seconds. I did not have to reinstall the game again.

**Use at your own risk.** This interrupts Start and Search and may lose active searches. It may not work for you. Both processes were stopped together, so I cannot tell which one mattered. This is an unofficial workaround. Independent review is welcome.

## Does your failure match?

Only consider this after a normal restart and a failed retry. Check **all three** signs using the [diagnostic guide](TROUBLESHOOTING.md).

1. The same failed update shows Xbox error `0x80073CF6` and deployment error `0x800704C8`.
2. Process Monitor shows `USER MAPPED FILE` in the affected package's resource folder at failure time.
3. Process Explorer shows SearchHost or StartMenuExperienceHost mapping the matching package resource.

Skip this if the evidence differs. A generic installation failure alone is insufficient.

## Review before running

- [Check-Errors.ps1](Check-Errors.ps1) reads the latest 20 deployment errors across all apps. Keep the output private.
- [Halo-Update.ps1](Halo-Update.ps1) forcibly stops both named processes in your current session every half second for about 30 seconds. It does not check mappings or detect whether the update succeeded.
- [Run-Halo-Update.cmd](Run-Halo-Update.cmd) is an optional confirmation prompt that launches the adjacent script without changing execution policy or requesting elevation.

The original loop ran in elevated Windows PowerShell. These packaged files and launcher have not been separately tested on Windows. Process errors are suppressed, including access failures. ChatGPT assisted with troubleshooting, code and documentation.

## Try once

1. Save your work. Keep the Xbox Retry button visible. Read the source first.
2. Extract the files together. In Windows PowerShell opened in that folder, run `.\Halo-Update.ps1` or double-click the launcher and press Y. Use only one method. If policy blocks the script, leave policy intact.
3. Click Retry immediately at the green prompt. Avoid using Start or Search. Press Ctrl+C to interrupt the loop if needed.
4. Check Xbox and launch the game. The final script message only reports timer completion. If Start or Search fails to recover, save work and sign out and back in.

If the retry fails, stop and collect fresh diagnostics. Do not schedule the loop or run it continuously.

[Evidence and recovery](TROUBLESHOOTING.md) | [Review and reporting](CONTRIBUTING.md) | [Changes](CHANGELOG.md) | [Checksums](SHA256SUMS.txt)
