# Updating and releasing

TOPdesk publishes new versions of its APIs often. Fos.TOPdesk follows them: build from the new descriptions, see what
changed for callers, and release with a version number that says so.

## The files that record a build

| File | What |
|---|---|
| [`api-lock.json`](../api-lock.json) | Every API description the build read: its file, its API version and a hash of its content. |
| [`reference/`](../reference/) | Every cmdlet and its parameters (`Fos.TOPdesk.md`, and `Fos.TOPdesk.json` for comparing), and `coverage.md`. |
| [`CHANGELOG.md`](../CHANGELOG.md) | What changed in each version. |
| [`product.json`](../product.json) | `version`: the version the next build gets. |

Commit them with every update: the next update is compared with them.

## An update

```powershell
./build.ps1 -Update                                       # the newest descriptions, and a build from them
./fosrest.ps1 test ./out                                   # every cmdlet against a fake API
./tests/Test-FosTOPdeskWrites.ps1                          # every write against a fake TOPdesk
./fosrest.ps1 specs ./product.json                         # what changed since api-lock.json, and the lock written
./fosrest.ps1 docs ./product.json                          # reference/ and the README's table
./fosrest.ps1 diff ./product.json --changelog --set-version
```

`fosrest specs` lists the descriptions added, removed or changed, with the API versions:

```
Specs: 16; 1 changed, 0 added, 0 removed since api-lock.json.
  changed api-docs/specs/change.yaml (1.42.0 -> 1.43.0)
```

`fosrest diff` compares `reference/` and `api-lock.json` with the last commit, says what changed for callers, sets the
next version in `product.json`, and puts an entry on top of `CHANGELOG.md`. Read both before you commit: the entry
lists every removed cmdlet and parameter, which is what breaks scripts.

## Version numbers

| Change | Before 1.0.0 | From 1.0.0 |
|---|---|---|
| A cmdlet, parameter or valid value removed; a parameter's type changed; a parameter mandatory where it wasn't | minor: 0.1.0 → 0.2.0 | major: 1.2.0 → 2.0.0 |
| A cmdlet, parameter or valid value added; a parameter no longer mandatory | patch: 0.1.0 → 0.1.1 | minor: 1.2.0 → 1.3.0 |
| Only a synopsis or a description changed | patch | patch |

A prerelease counts up its last number: `0.2.0-preview.1` → `0.2.0-preview.2`.

## Releasing

A release is a tag `v<version>` on the commit whose `product.json` has that version. A release workflow is still to
come: one that builds and tests the tagged commit, publishes the module to the PowerShell Gallery and the client to
nuget.org, and makes a GitHub release with the changelog entry. A scheduled workflow will run the update above and open
a pull request when TOPdesk changes an API. This page will say how they work when they are in place.

Versions on the PowerShell Gallery and nuget.org can be unlisted but never deleted or replaced.

## The fosrest tool

[`.config/dotnet-tools.json`](../.config/dotnet-tools.json) pins the FosRest version builds use. After a FosRest
release, raise it, build, and run the tests and `fosrest diff`: a new generator can change cmdlets too.
