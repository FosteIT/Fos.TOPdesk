<#
.SYNOPSIS
    Tests every write cmdlet of Fos.TOPdesk against a fake TOPdesk on this machine - never a real one.
.DESCRIPTION
    Starts a small HTTP server on localhost that answers every request with a made-up item and records what it got,
    connects the module to it, and calls each New, Set, Remove and operation cmdlet (Invoke-..., Approve-...,
    uploads, ...) of the build made with ./build.ps1: once with -WhatIf, which must send nothing, then for
    real. Each request is checked against the drafted config (out/ResourceConfig): the method, the path with
    every placeholder filled, and the body - the JSON property given, -Body, or the uploaded file and form field.

    There is no -BaseUrl: the server is the script's own, so nothing reaches a TOPdesk environment.
.PARAMETER Name
    Only cmdlets matching these wildcards, e.g. *Incident*.
.PARAMETER Path
    The build: out in the repository (modules/ and ResourceConfig/ in it).
.EXAMPLE
    ./build.ps1; ./tests/Test-FosTOPdeskWrites.ps1
.EXAMPLE
    ./tests/Test-FosTOPdeskWrites.ps1 -Name *Incident* -Verbose
#>
[CmdletBinding()]
param(
    [string[]]$Name = @('*'),
    [string]$Path = (Join-Path $PSScriptRoot '..' 'out')
)

$ErrorActionPreference = 'Stop'
$configFile = Join-Path $Path 'ResourceConfig/Fos.TOPdesk.json'
if (-not (Test-Path $configFile)) { throw "No build at '$Path' - run ./build.ps1 first." }
$configs = Get-Content $configFile -Raw | ConvertFrom-Json

# The fake TOPdesk: a free port on localhost, a listener on a runspace of its own, every request recorded.
$probe = [System.Net.Sockets.TcpListener]::new([System.Net.IPAddress]::Loopback, 0)
$probe.Start(); $port = $probe.LocalEndpoint.Port; $probe.Stop()
$listener = [System.Net.HttpListener]::new()
$listener.Prefixes.Add("http://localhost:$port/")
$listener.Start()
$requests = [System.Collections.Concurrent.ConcurrentQueue[object]]::new()
$server = [powershell]::Create()
$null = $server.AddScript({
    param($Listener, $Requests)
    while ($Listener.IsListening) {
        try { $context = $Listener.GetContext() } catch { break }
        $request = $context.Request
        $body = [System.IO.StreamReader]::new($request.InputStream, [System.Text.Encoding]::UTF8).ReadToEnd()
        $Requests.Enqueue([pscustomobject]@{
            Method = $request.HttpMethod; Path = $request.Url.AbsolutePath; ContentType = $request.ContentType
            Body = $body; Authorization = $request.Headers['Authorization']
        })
        $bytes = [System.Text.Encoding]::UTF8.GetBytes('{"id":"x1","number":"N1","name":"one"}')
        $context.Response.ContentType = 'application/json'
        $context.Response.OutputStream.Write($bytes, 0, $bytes.Length)
        $context.Response.Close()
    }
}).AddArgument($listener).AddArgument($requests)
$null = $server.BeginInvoke()

function Take-Requests { $all = @(); $item = $null; while ($requests.TryDequeue([ref]$item)) { $all += $item }; $all }

# A value of each property type, and how it reads back from the JSON body.
function Test-Value([string]$Type) {
    switch ($Type) {
        'bool' { $true } 'int' { 7 } 'long' { 7 } 'decimal' { 1.5 }
        'hashtable' { @{ id = 'h1' } } 'array' { , @('a1') }
        default { 'fosrest-test' }
    }
}

$upload = Join-Path ([System.IO.Path]::GetTempPath()) "fosrest-upload-$PID.txt"
Set-Content -Path $upload -Value 'fosrest upload test' -NoNewline

$results = [System.Collections.Generic.List[object]]::new()
try {
    Import-Module (Join-Path $Path 'modules/FosRest.Engine') -Force
    Import-Module (Join-Path $Path 'modules/Fos.TOPdesk') -Force
    $credential = [pscredential]::new('fosrest-test', (ConvertTo-SecureString 'not-a-password' -AsPlainText -Force))
    Connect-FosTOPdesk -BaseUrl "http://localhost:$port" -Credential $credential
    # -WhatIf calls go to a runspace without a host, so their "What if:" lines don't bury the results. The session is
    # the process's, so it is connected there too.
    $quiet = [powershell]::Create()
    $null = $quiet.AddCommand('Import-Module').AddParameter('Name', @((Join-Path $Path 'modules/FosRest.Engine'), (Join-Path $Path 'modules/Fos.TOPdesk'))).Invoke()

    # What to call: every write - operations, and the resources' New, Set and Remove - with the request each must send.
    $cases = foreach ($c in $configs) {
        if ($c.operation) {
            $o = $c.operation
            # A file download (Get-FosTOPdeskPicture) is a read: no -WhatIf, and fosrest test calls it.
            if ($o.method -eq 'GET') { continue }
            [pscustomobject]@{ Cmdlet = "$($o.verb)-Fos$($c.noun)"; Method = $o.method; Template = $o.pathTemplate; Body = $o.body
                Properties = @($c.properties); Fields = @($o.formFields); Required = @() }
            continue
        }
        foreach ($verb in $c.verbs | Where-Object { $_ -ne 'Get' }) {
            $item = $c.resourcePathTemplate; $list = $c.listPathTemplate
            $case = switch ($verb) {
                'New' { if ($c.createVerb -eq 'Put') { @('PUT', $item) } else { @('POST', $list) } }
                'Set' { @($c.updateVerb.ToUpperInvariant(), $item) }
                'Remove' { @('DELETE', $item) }
            }
            $props = @($c.properties | Where-Object { $verb -eq 'New' -or ($verb -eq 'Set' -and -not $_.excludeFromSet) })
            [pscustomobject]@{ Cmdlet = "$verb-Fos$($c.noun)"; Method = $case[0]; Template = $case[1]
                Body = if ($verb -eq 'Remove') { 'None' } else { 'Properties' }
                Properties = $props; Fields = @(); Required = @(if ($verb -eq 'New') { $props | Where-Object requiredForNew }) }
        }
    }
    $cases = @($cases | Where-Object { $cmdlet = $_.Cmdlet; $Name | Where-Object { $cmdlet -like $_ } } | Sort-Object Cmdlet)

    foreach ($case in $cases) {
        $command = Get-Command $case.Cmdlet -ErrorAction SilentlyContinue
        $problems = [System.Collections.Generic.List[string]]::new()
        if (-not $command) {
            $results.Add([pscustomobject]@{ Cmdlet = $case.Cmdlet; Status = 'Failed'; Request = ''; Problems = 'no such cmdlet' })
            Write-Host ("{0,-6} {1,-62} no such cmdlet" -f 'FAIL', $case.Cmdlet) -ForegroundColor Red
            continue
        }

        # Path parameters p1, p2, ...; the expected path is the template filled with them.
        $arguments = @{}; $expected = $case.Template; $i = 0
        foreach ($m in [regex]::Matches($case.Template, '\{(\w+)\}')) {
            $value = "p$((++$i))"
            $arguments[$m.Groups[1].Value] = $value
            $expected = $expected.Replace($m.Value, $value)
        }
        # The body: the required properties and one more, -Body, or every file and the first value field.
        $sent = @()
        switch ($case.Body) {
            'Properties' {
                $props = @($case.Required) + @($case.Properties | Where-Object { $command.Parameters.ContainsKey($_.param) } | Select-Object -First 1)
                foreach ($p in $props | Where-Object { $_ } | Sort-Object param -Unique) {
                    $arguments[$p.param] = Test-Value $p.type
                    $sent += $p.jsonName
                }
            }
            'Json' { $arguments['Body'] = @{ fosrestTest = 'value' }; $sent += 'fosrestTest' }
            'Multipart' {
                foreach ($f in $case.Fields | Where-Object file) { $arguments[$f.param] = if ($f.multiple) { , @($upload) } else { $upload } }
                $value = $case.Fields | Where-Object { -not $_.file } | Select-Object -First 1
                if ($value) { $arguments[$value.param] = if ($value.type -eq 'bool') { [switch]$true } elseif ($value.type -eq 'string') { 'fosrest-field' } else { 3 } }
            }
        }

        # -WhatIf first: nothing may reach the server.
        $null = Take-Requests
        $quiet.Commands.Clear(); $quiet.Streams.ClearStreams()
        try { $null = $quiet.AddCommand($case.Cmdlet).AddParameters($arguments).AddParameter('WhatIf').Invoke() }
        catch { $problems.Add("-WhatIf threw: $($_.Exception.Message)") }
        if ($quiet.Streams.Error.Count) { $problems.Add("-WhatIf failed: $($quiet.Streams.Error[0])") }
        Start-Sleep -Milliseconds 20
        if (@(Take-Requests).Count -gt 0) { $problems.Add('-WhatIf sent a request') }

        $output = $null
        try { $output = & $case.Cmdlet @arguments -Confirm:$false -WarningVariable warned 3>$null }
        catch { $problems.Add("threw: $($_.Exception.Message)") }
        $got = @(Take-Requests)
        if ($got.Count -ne 1) { $problems.Add("$($got.Count) requests, not 1") }
        $request = $got | Select-Object -First 1
        if ($request) {
            if ($request.Method -ne $case.Method) { $problems.Add("method $($request.Method), not $($case.Method)") }
            if ($request.Path -ne $expected) { $problems.Add("path $($request.Path), not $expected") }
            if ($request.Path -match '[{}]') { $problems.Add('a placeholder left in the path') }
            if ($request.Authorization -notlike 'Basic *') { $problems.Add('no credential') }
            switch ($case.Body) {
                'None' { if ($request.Body) { $problems.Add('a body where there should be none') } }
                'Multipart' {
                    if ($request.ContentType -notlike 'multipart/form-data; boundary=*') { $problems.Add("content type $($request.ContentType)") }
                    foreach ($f in $case.Fields | Where-Object file) {
                        if ($request.Body -notmatch "name=`"?$([regex]::Escape($f.name))`"?; filename=`"?fosrest-upload") { $problems.Add("no file part '$($f.name)'") }
                    }
                    if ($request.Body -notmatch 'fosrest upload test') { $problems.Add('the file content is missing') }
                    if ($value -and $request.Body -notmatch "name=`"?$([regex]::Escape($value.name))`"?") { $problems.Add("no field '$($value.name)'") }
                }
                default {
                    try {
                        $json = $request.Body | ConvertFrom-Json -AsHashtable
                        foreach ($property in $sent) { if (-not $json.ContainsKey($property)) { $problems.Add("'$property' not in the body: $($request.Body)") } }
                    }
                    catch { $problems.Add("the body isn't JSON: $($request.Body)") }
                }
            }
        }
        if ($output -is [bool] -and -not $output) { $problems.Add('wrote $false') }

        $status = if ($problems.Count) { 'Failed' } else { 'Passed' }
        $line = "{0,-6} {1,-62} {2} {3}" -f $(if ($status -eq 'Passed') { 'OK' } else { 'FAIL' }), $case.Cmdlet, $case.Method, $expected
        if ($problems.Count) { Write-Host "$line`n       $($problems -join '; ')" -ForegroundColor Red } else { Write-Verbose $line }
        $results.Add([pscustomobject]@{ Cmdlet = $case.Cmdlet; Status = $status; Request = "$($case.Method) $expected"; Problems = $problems -join '; ' })
    }
}
finally {
    Disconnect-FosTOPdesk -ErrorAction SilentlyContinue
    $listener.Stop(); $listener.Close()
    $server.Dispose()
    if ($quiet) { $quiet.Dispose() }
    Remove-Item $upload -ErrorAction SilentlyContinue
}

$failed = @($results | Where-Object Status -eq 'Failed')
Write-Host ("{0} write cmdlet(s): {1} passed, {2} failed." -f $results.Count, ($results.Count - $failed.Count), $failed.Count) -ForegroundColor $(if ($failed.Count) { 'Red' } else { 'Green' })
$results
# For a workflow: a failed write fails the script.
if ($failed.Count) { exit 1 }
