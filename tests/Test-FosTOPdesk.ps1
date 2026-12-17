<#
.SYNOPSIS
    Read-only smoke test of Fos.TOPdesk against a real TOPdesk: lists and gets a few incidents and changes.
.DESCRIPTION
    Nothing is written - only Get cmdlets are called. Lists are cut off after -Count items, so only the first
    page or so is ever requested. Prints what came back and the URLs requested (with -Verbose); never the password.

    The credential is the TOPdesk operator's login name and an application password (TOPdesk: My Settings ->
    Application passwords). The operator needs REST API access and read rights on incidents and changes.
.PARAMETER BaseUrl
    The TOPdesk environment, e.g. https://yourcompany.topdesk.net
.PARAMETER Credential
    Login name and application password. Prompted for when not given.
.PARAMETER Count
    How many incidents and changes to read. Default 5.
.EXAMPLE
    ./build.ps1; ./tests/Test-FosTOPdesk.ps1 -BaseUrl https://yourcompany.topdesk.net -Verbose
#>
[CmdletBinding()]
param(
    [Parameter(Mandatory)]
    [string]$BaseUrl,

    [pscredential]$Credential = (Get-Credential -Message 'TOPdesk operator login name and application password'),

    [ValidateRange(1, 100)]
    [int]$Count = 5
)

$ErrorActionPreference = 'Stop'
$modules = Join-Path $PSScriptRoot '..' 'out' 'modules'
# One engine per session: an earlier test may have imported it already.
if (-not (Get-Module FosRest.Engine)) { Import-Module (Join-Path $modules 'FosRest.Engine') }
Import-Module (Join-Path $modules 'Fos.TOPdesk') -Force

function Step([string]$Title, [scriptblock]$Body) {
    Write-Host "`n== $Title" -ForegroundColor Cyan
    try { & $Body } catch { Write-Host "FAILED: $($_.Exception.Message)" -ForegroundColor Red }
}

Step 'Connect' {
    Connect-FosTOPdesk -BaseUrl $BaseUrl -Credential $Credential -PassThru | Format-List Engine, AuthScheme, BaseUrl | Out-Host
}

$incidents = @()
Step "First $Count incidents" {
    $script:incidents = @(Get-FosTOPdeskIncident -PageSize $Count | Select-Object -First $Count)
    $script:incidents | Select-Object number, briefDescription, @{ n = 'status'; e = { $_.processingStatus.name } }, callDate | Format-Table -AutoSize | Out-Host
}

Step 'One incident by id' {
    if (-not $incidents) { Write-Host 'No incidents to look up.'; return }
    $one = Get-FosTOPdeskIncident -Id $incidents[0].id
    "{0}: {1} ({2} properties)" -f $one.number, $one.briefDescription, @($one.PSObject.Properties).Count | Out-Host
}

Step "Open incidents with a FIQL query, numbers only (-Query 'closed==false' -Fields number)" {
    Get-FosTOPdeskIncident -Query 'closed==false' -Fields number -PageSize $Count | Select-Object -First $Count | ForEach-Object number | Out-Host
}

Step 'Incident statuses' {
    Get-FosTOPdeskIncidentStatus | Select-Object -First 10 | Format-Table id, name -AutoSize | Out-Host
}

$changes = @()
Step "First $Count changes" {
    $script:changes = @(Get-FosTOPdeskOperatorChange -PageSize $Count | Select-Object -First $Count)
    $script:changes | Select-Object number, briefDescription, @{ n = 'status'; e = { $_.status.name } } | Format-Table -AutoSize | Out-Host
}

Step 'One change by id' {
    if (-not $changes) { Write-Host 'No changes to look up.'; return }
    $one = Get-FosTOPdeskOperatorChange -Identifier $changes[0].id
    "{0}: {1} ({2} properties)" -f $one.number, $one.briefDescription, @($one.PSObject.Properties).Count | Out-Host
}

Step 'Disconnect' { Disconnect-FosTOPdesk; 'Done.' | Out-Host }
