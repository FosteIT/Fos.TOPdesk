<#
.SYNOPSIS
    Downloads the newest OpenAPI description of every TOPdesk API listed on developers.topdesk.com into api-docs/specs/.
.DESCRIPTION
    The developer site lists its APIs as explorer pages (explorer/?page=incident, ...). The explorer's own scripts carry
    the catalog behind them: per page a title and its versions, newest first, each with its spec file under /swagger/.
    This reads that catalog, so a new TOPdesk API or version is picked up without editing anything here.

    Writes api-docs/specs/<page>.<yaml|json>, and api-docs/topdesk-apis.json listing page, title and spec file. Pages that aren't
    REST APIs FosRest can generate from are skipped: knowledgebase-graphql (GraphQL) - and OData, which isn't an
    explorer page at all.
.PARAMETER Exclude
    Explorer pages to skip.
.PARAMETER Force
    Download again even when a spec is already there.
#>
[CmdletBinding()]
param(
    [string[]]$Exclude = @('knowledgebase-graphql'),
    [switch]$Force
)

$ErrorActionPreference = 'Stop'
$site = 'https://developers.topdesk.com'
$specsDir = Join-Path $PSScriptRoot 'api-docs/specs'
New-Item -ItemType Directory -Force -Path $specsDir | Out-Null
# Beside the specs, not among them: the build reads every file in specs/.
$indexPath = Join-Path $PSScriptRoot 'api-docs/topdesk-apis.json'

# The pages, from the home page's script; the catalog, from the explorer's script and the chunks it loads.
$homeScript = (Invoke-WebRequest "$site/js/home.js").Content
$pages = [regex]::Matches($homeScript, 'page=([a-z0-9-]+)') | ForEach-Object { $_.Groups[1].Value } | Sort-Object -Unique
$explorer = (Invoke-WebRequest "$site/js/explorer.js").Content
$chunkIds = [regex]::Matches($explorer, '(\d+):"[0-9a-f]{20}"') | ForEach-Object { $_.Groups[1].Value } | Sort-Object -Unique
$catalog = ($chunkIds | ForEach-Object { (Invoke-WebRequest "$site/js/$_.js").Content }) -join "`n"
Write-Host "developers.topdesk.com lists $($pages.Count) API page(s)." -ForegroundColor Cyan

$index = foreach ($page in $pages) {
    if ($page -in $Exclude) { Write-Host "  skip  $page" -ForegroundColor DarkGray; continue }
    $entry = [regex]::Match($catalog, '"' + [regex]::Escape($page) + '":\{[^{]*?"title":"(?<title>[^"]+)"[^{]*?"versions":\[\{[^}]*?"fileName":"(?<file>[^"]+)"')
    if (-not $entry.Success) { Write-Warning "No spec found in the explorer catalog for page '$page' - skipped."; continue }

    $file = $entry.Groups['file'].Value
    $target = Join-Path $specsDir ($page + [System.IO.Path]::GetExtension($file))
    if ($Force -or -not (Test-Path $target) -or (Get-Content $indexPath -Raw -ErrorAction SilentlyContinue) -notmatch [regex]::Escape($file)) {
        Invoke-WebRequest "$site/swagger/$file" -OutFile $target
        Write-Host ("  got   {0,-24} {1}" -f $page, $file) -ForegroundColor Green
    }
    else {
        Write-Host ("  have  {0,-24} {1}" -f $page, $file)
    }
    [pscustomobject]@{ Page = $page; Title = $entry.Groups['title'].Value; Spec = $file; File = Split-Path $target -Leaf }
}

$index | ConvertTo-Json | Set-Content $indexPath -Encoding utf8NoBOM
Write-Host "$(@($index).Count) spec(s) in $specsDir" -ForegroundColor Cyan
