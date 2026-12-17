# PowerShell

## Finding a cmdlet

Cmdlets are named after what they work with: `Get-FosTOPdesk` + the resource, in the singular.

| Request | Cmdlet |
|---|---|
| `GET /incidents`, `GET /incidents/id/{id}` | `Get-FosTOPdeskIncident`, `Get-FosTOPdeskIncident -Id <id>` |
| `GET /incidents/id/{id}/actions` | `Get-FosTOPdeskIncidentAction -IncidentId <id>` |
| `GET /persons/id/{id}/contracts` | `Get-FosTOPdeskPersonContract -PersonId <id>` |
| `POST /incidents`, `PUT /incidents/id/{id}`, `DELETE ...` | `New-`, `Set-`, `Remove-FosTOPdeskIncident...` |
| `PATCH /incidents/id/{id}` | `Update-FosTOPdeskIncident -Id <id> ...` |
| `PUT /incidents/id/{id}/archive` | `Invoke-FosTOPdeskIncidentArchive -Id <id>` |

What's under an item takes the parent's id: `-IncidentId`, `-PersonId`, `-OperatorId`. Where two APIs have the same
resource, the cmdlet has the API's name too (`Get-FosTOPdeskSupportingFilesPerson`). [reference/](../reference/) has
every cmdlet, and [coverage.md](../reference/coverage.md) every request and the cmdlet that sends it.

`Get-Help <cmdlet> -Full` shows the request a cmdlet sends, the permission it needs and what each parameter does.

## Lists

A list follows every page: TOPdesk's `next` links, the incidents' `X-Next-Page-Url` header, or the `pageStart`/`start`
parameter for the APIs that answer 206 without either. Stop it early with `Select-Object -First`: the pages after are
never requested.

```powershell
Get-FosTOPdeskIncident | Select-Object -First 50                       # the first 50, one or a few requests
Get-FosTOPdeskIncident -Query 'closed==false;caller.branch.name=="Main"' -Sort 'creationDate:desc'
Get-FosTOPdeskIncident -Fields number,briefDescription,processingStatus -PageSize 100
```

Most lists take TOPdesk's own parameters: `-Query` (a FIQL filter: `==`, `!=`, `=gt=`, `;` for and, `,` for or),
`-Fields` (only these properties), `-Sort`, `-PageSize`. Each API's documentation on
[developers.topdesk.com](https://developers.topdesk.com) says which properties they take.

**Go easy on your TOPdesk.** Filter with `-Query` rather than `Where-Object` on everything, ask for the `-Fields` you
use, and stop early with `Select-Object -First`. If TOPdesk answers 429 (too many requests), Fos.TOPdesk waits as long
as TOPdesk says and tries again.

## The objects

Each item is a PowerShell object with TOPdesk's properties, under PascalCase names: `$incident.BriefDescription`,
`$incident.Operator.Name`. PowerShell ignores case, so `$incident.briefDescription` works too. Tab completion knows the
properties before anything runs: `(Get-FosTOPdeskIncident).Operator.` then Tab.

A failed call is a warning by default, so a loop over many items goes on. Use `-ErrorAction Stop` (or
`$ErrorActionPreference = 'Stop'`) to stop on the first one.

## Files

Downloads write to `-OutFile`; uploads take `-File`.

```powershell
Get-FosTOPdeskIncidentAttachmentDownload -IncidentId $id -AttachmentId $attachment.Id -OutFile ./report.pdf
New-FosTOPdeskIncidentAttachment -IncidentId $id -File ./screenshot.png -Description 'The error'
```

## Writes

**Writes change real data.** They have been tested against a fake TOPdesk (`tests/Test-FosTOPdeskWrites.ps1`), not
against a TOPdesk environment: try them on a test environment first.

```powershell
New-FosTOPdeskIncident -BriefDescription 'Printer on floor 2' -Request 'Out of toner' -WhatIf   # shows the request
New-FosTOPdeskIncident -BriefDescription 'Printer on floor 2' -Request 'Out of toner'
Update-FosTOPdeskIncident -Id $id -ProcessingStatus @{ name = 'In progress' }
Invoke-FosTOPdeskIncidentArchive -Id $id -Name 'Duplicate'
Remove-FosTOPdeskIncidentAction -IncidentId $id -ActionId $actionId     # asks first
```

- A JSON body is a parameter per property, sent only when given. A property that is an object takes a hashtable
  (`-Caller @{ id = $personId }`).
- Where the body isn't an object with properties, the cmdlet takes `-Body`: a hashtable, an array or JSON text.
- Every write takes `-WhatIf`, which shows the request without sending it, and `-Confirm`. Removes ask before they send.

## Anything else

`Invoke-FosTOPdeskRequest` sends any request through the session, for what has no cmdlet:

```powershell
Invoke-FosTOPdeskRequest -Resource /tas/api/version -Get
Invoke-FosTOPdeskRequest -Resource /tas/api/incidents/number/I2412-001 -Get
```
