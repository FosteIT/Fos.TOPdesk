<#
.SYNOPSIS
    Read-only test of every Fos.TOPdesk cmdlet against a real TOPdesk: lists a few items each, then gets the first by id.
.DESCRIPTION
    Calls each Get-FosTOPdesk* cmdlet in list mode, cut off after -Count items so only the first page is ever requested,
    and - for cmdlets with a get-by-id mode - again with the first item's id. Nested cmdlets come after the top-level
    ones and take their parent from those: Get-FosTOPdeskIncidentAction -IncidentId gets the id of the first item
    Get-FosTOPdeskIncident listed. Nothing is written: only Get cmdlets are called. Prints one line per call, and
    saves the results (counts, timings, error messages - no data) to out/test-results.json.

    With -Name, include the parents of the nested cmdlets you pick (-Name *Incident* covers both).

    The credential is the TOPdesk operator's login name and an application password. Expect some failures that are
    about the operator, not the module: APIs your licence or the operator's permissions don't cover answer 401/403,
    and some APIs need a module TOPdesk sells separately.
.PARAMETER BaseUrl
    The TOPdesk environment, e.g. https://yourcompany.topdesk.net
.PARAMETER Credential
    Login name and application password. Prompted for when not given.
.PARAMETER Count
    How many items each list call reads. Default 3.
.PARAMETER Name
    Only cmdlets matching these wildcards, e.g. *Incident*.
.EXAMPLE
    ./tests/Test-FosTOPdeskAll.ps1 -BaseUrl https://yourcompany.topdesk.net
.EXAMPLE
    ./tests/Test-FosTOPdeskAll.ps1 -BaseUrl https://yourcompany.topdesk.net -Name *Change*, *Incident* -Verbose
#>
[CmdletBinding()]
param(
    [Parameter(Mandatory)]
    [string]$BaseUrl,

    [pscredential]$Credential = (Get-Credential -Message 'TOPdesk operator login name and application password'),

    [ValidateRange(1, 50)]
    [int]$Count = 3,

    [string[]]$Name = @('*'),

    # Where the built modules are. Default: out/modules in the repository.
    [string]$ModulesPath = (Join-Path $PSScriptRoot '..' 'out' 'modules')
)

$ErrorActionPreference = 'Stop'
$modules = $ModulesPath
# One engine per session: an earlier test may have imported it already.
if (-not (Get-Module FosRest.Engine)) { Import-Module (Join-Path $modules 'FosRest.Engine') }
Import-Module (Join-Path $modules 'Fos.TOPdesk') -Force
Connect-FosTOPdesk -BaseUrl $BaseUrl -Credential $Credential

$common = [System.Management.Automation.PSCmdlet]::CommonParameters + [System.Management.Automation.PSCmdlet]::OptionalCommonParameters
function MandatoryParameters($Set) { @($Set.Parameters | Where-Object { $_.IsMandatory -and $_.Name -notin $common } | ForEach-Object Name) }

function Skip([string]$Cmdlet, [string]$Mode, [string]$Why) {
    Write-Host ("{0,-6} {1,-52} {2,-4} {3}" -f 'Skip', $Cmdlet, $Mode, $Why) -ForegroundColor DarkGray
    [pscustomobject]@{ Cmdlet = $Cmdlet; Mode = $Mode; Status = 'Skipped'; Items = 0; Ms = 0; Message = $Why }
}

function Invoke-Check([string]$Cmdlet, [string]$Mode, [hashtable]$Arguments) {
    $warnings = $null
    $watch = [System.Diagnostics.Stopwatch]::StartNew()
    try {
        $items = @(& $Cmdlet @Arguments -WarningVariable warnings -WarningAction SilentlyContinue | Select-Object -First $Count)
        $status = if ($warnings) { 'Failed' } elseif ($items.Count -eq 0) { 'Empty' } else { 'OK' }
        $message = if ($warnings) { [string]$warnings[0] } else { '' }
    }
    catch {
        $items = @(); $status = 'Failed'; $message = $_.Exception.Message
    }
    $result = [pscustomobject]@{ Cmdlet = $Cmdlet; Mode = $Mode; Status = $status; Items = $items.Count; Ms = $watch.ElapsedMilliseconds; Message = $message }
    $color = @{ OK = 'Green'; Empty = 'DarkYellow'; Failed = 'Red' }[$status]
    Write-Host ("{0,-6} {1,-52} {2,-4} {3,3} item(s) {4,6} ms  {5}" -f $status, $Cmdlet, $Mode, $items.Count, $result.Ms, $message) -ForegroundColor $color
    [pscustomobject]@{ Result = $result; Items = $items }
}

function ItemKey($Item, [string]$Key = 'Id') {
    if ($null -eq $Item) { return $null }
    $names = if ($Key -eq 'Number') { @('number') } else { @('id', 'unid', 'identifier') }
    foreach ($p in $names) { if ($Item.PSObject.Properties[$p] -and $Item.$p) { return [string]$Item.$p } }
}

# The first item each cmdlet listed, for the nested cmdlets after it: -IncidentId comes from Get-FosTOPdeskIncident's.
$firstItems = @{}
function ParentValue([string]$Parameter) {
    foreach ($key in 'Identifier', 'Number', 'Id') {
        if ($Parameter -cmatch "^(.+)$key`$") { return ItemKey $firstItems["Get-FosTOPdesk$($Matches[1])"] $key }
    }
}

$commands = Get-Command -Module Fos.TOPdesk -Verb Get | Where-Object { $n = $_.Name; @($Name | Where-Object { $n -like $_ }).Count }
$listSetOf = { param($command) $command.ParameterSets | Where-Object { $_.Name -in 'List', '__AllParameterSets' } | Select-Object -First 1 }
# Top-level cmdlets first, so the nested ones find their parents.
$ordered = $commands | Sort-Object { (MandatoryParameters (& $listSetOf $_)).Count -gt 0 }, Name

$results = foreach ($command in $ordered) {
    $listSet = & $listSetOf $command
    $getSet = $command.ParameterSets | Where-Object Name -eq 'Get' | Select-Object -First 1

    $listed = @()
    $parents = @{}
    if ($listSet) {
        $missing = foreach ($p in MandatoryParameters $listSet) {
            $value = ParentValue $p
            if ($value) { $parents[$p] = $value } else { $p }
        }
        if ($missing) {
            Skip $command.Name 'List' "needs -$($missing -join ', -')"
        }
        else {
            $arguments = $parents.Clone()
            if ($listSet.Parameters.Name -contains 'PageSize') { $arguments.PageSize = $Count }
            $check = Invoke-Check $command.Name 'List' $arguments
            $check.Result
            $listed = $check.Items
            $firstItems[$command.Name] = $listed | Select-Object -First 1
        }
    }

    if ($getSet) {
        $idParameter = MandatoryParameters $getSet | Where-Object { -not $parents.ContainsKey($_) } | Select-Object -First 1
        $id = ItemKey ($listed | Select-Object -First 1)
        if ($id -and $idParameter) {
            $arguments = $parents.Clone()
            $arguments[$idParameter] = $id
            (Invoke-Check $command.Name 'Get' $arguments).Result
        }
        else {
            Skip $command.Name 'Get' 'no listed item with an id to get'
        }
    }
}

Disconnect-FosTOPdesk
$summary = $results | Group-Object Status | ForEach-Object { "$($_.Count) $($_.Name)" }
Write-Host "`n$($results.Count) call(s): $($summary -join ', ')." -ForegroundColor Cyan
$path = Join-Path $PSScriptRoot '..' 'out' 'test-results.json'
$results | ConvertTo-Json | Set-Content $path -Encoding utf8NoBOM
Write-Host "Results (no data, just counts and messages): $path"
