# Building

## What you need

- The .NET 10 SDK.
- PowerShell 7.6 or later.

The `fosrest` tool that generates the module comes with `dotnet tool restore`, at the version
[`.config/dotnet-tools.json`](../.config/dotnet-tools.json) pins.

## Build

```powershell
./build.ps1              # the module and the client into out/
./build.ps1 -Update      # first look for new TOPdesk APIs and versions
./build.ps1 -Pack        # also the Fos.TOPdesk NuGet package, into out/packages
./build.ps1 -Install     # then install the module, with FosRest.Engine, into your PowerShell module folder
```

`build.ps1`:

1. Downloads the newest OpenAPI description of every REST API on developers.topdesk.com into `api-docs/specs/`
   (`Get-TOPdeskApis.ps1`), when there are none yet or with `-Update`. They are TOPdesk's, so they're never committed
   ([TOPdesk's API terms](topdesk-api-terms.md)).
2. Runs `fosrest build` on [`product.json`](../product.json), which says how the APIs become cmdlets: names, paging,
   files, what is left out. `out/` then has:

| Folder | What |
|---|---|
| `out/modules/` | `Fos.TOPdesk` and `FosRest.Engine`, ready to import. |
| `out/src/` | The generated C# projects: the client and the module. |
| `out/ResourceConfig/` | What was drafted from the specs, and `coverage.md`: every request and its cmdlet. |
| `out/packages/` | With `-Pack`, the client's NuGet package. |

Close PowerShell sessions that have `out/modules/Fos.TOPdesk` imported before building again: a loaded binary module
can't be overwritten.

To try the build without installing it:

```powershell
$env:PSModulePath = "$PWD/out/modules$([IO.Path]::PathSeparator)$env:PSModulePath"
Import-Module Fos.TOPdesk
```

## Working on FosRest

[`fosrest.ps1`](../fosrest.ps1) runs the tool. With a FosRest checkout beside this repository (`C:\Dev\FosRest` for
`C:\Dev\Fos.TOPdesk`), or `$env:FOSREST_ROOT` pointing to one, it runs the checkout's generator, so a change there is in
the next build. `$env:FOSREST_ROOT = 'tool'` uses the pinned version even then.

## Tests

| | Talks to | |
|---|---|---|
| `./fosrest.ps1 test ./out` | A fake API on localhost | Every cmdlet: each `Get` as a list and by id, each write with `-WhatIf` and then for real. |
| `./tests/Test-FosTOPdeskWrites.ps1` | A fake TOPdesk on localhost | Every write cmdlet, checking the method, path and body of the request it sends. |
| `./tests/Test-FosTOPdesk.ps1 -BaseUrl <url>` | Your TOPdesk | Reads a few incidents and changes. Writes nothing. |
| `./tests/Test-FosTOPdeskAll.ps1 -BaseUrl <url>` | Your TOPdesk | Every `Get` cmdlet, a few items each, and the first by id. Writes nothing. |

The tests against your TOPdesk only read, and stop each list after a few items, so they send one or two requests per
cmdlet. Expect some 401 and 403 answers: APIs the operator's permissions or your TOPdesk licence don't cover.
`Test-FosTOPdeskAll.ps1` saves counts and timings, but no data, to `out/test-results.json`.

## The sample

```powershell
./build.ps1
cd samples/BlazorServer
dotnet run
```

The sample uses FosRest's DI package from the checkout beside this repository when there is one, else from nuget.org,
the same way `fosrest.ps1` chooses.
