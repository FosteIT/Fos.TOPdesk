# Getting started

## Install

```powershell
Install-PSResource Fos.TOPdesk
```

This installs `Fos.TOPdesk` and the `FosRest.Engine` module it runs on, from the PowerShell Gallery. It needs
PowerShell 7.6 or later, on Windows, Linux or macOS. Until the first release is on the Gallery, build it
([Building](building.md)) and install the build with `./build.ps1 -Install`.

## An application password

Fos.TOPdesk signs in as a TOPdesk operator, with the operator's login name and an application password, the way
TOPdesk's REST API expects:

1. In TOPdesk, open the operator's **My settings** and create an **application password**. Copy it: TOPdesk shows it
   once.
2. The operator's permission groups decide what the API may do, as for the operator in TOPdesk itself. They must allow
   the REST API, and the reading (and, for writes, the changing) of what you work with. The help for each cmdlet says
   which permission its request needs.

Use an operator account for scripts, not your own, with only the permissions the scripts need. Keep its application
password in a secret store (for example `Microsoft.PowerShell.SecretManagement`), not in the script.

## Connect

```powershell
Import-Module Fos.TOPdesk
Connect-FosTOPdesk -BaseUrl https://yourcompany.topdesk.net -Credential (Get-Credential)   # login name + application password
```

`-BaseUrl` is your TOPdesk environment, without `/tas`. A test environment has its own URL: connect to it to try
writes first. `-SkipCertificateCheck` is for an on-premises TOPdesk with a certificate your machine doesn't trust.

The session lasts until `Disconnect-FosTOPdesk` or the end of the PowerShell session. Every Fos.TOPdesk cmdlet uses it.

## First commands

```powershell
Get-Command -Module Fos.TOPdesk                    # every cmdlet
Get-Command -Module Fos.TOPdesk -Noun *Incident*   # the incident ones
Get-Help Get-FosTOPdeskIncident -Full              # parameters, and the permission the request needs

Get-FosTOPdeskIncident -Query 'closed==false' -Fields number,briefDescription,caller -PageSize 100 | Select-Object -First 20
Get-FosTOPdeskIncident -Id $id
Get-FosTOPdeskOperator | Select-Object -First 10 FirstName, SurName, Email

Disconnect-FosTOPdesk
```

Next: [PowerShell](powershell.md) for lists, queries, files and writes, or [.NET](dotnet.md) for the client library.
