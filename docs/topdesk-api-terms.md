# TOPdesk's API terms

Fos.TOPdesk works through the TOPdesk API, so [TOPdesk's API terms and conditions](https://developers.topdesk.com/legal.html)
apply to everyone who uses it: by using the API, you agree to them. This page says what they ask and how Fos.TOPdesk
follows them. It is a summary for this project, not legal advice: TOPdesk's page is what counts, and TOPdesk may change
it without notice.

Fos.TOPdesk is made by Foste IT. It is not made, endorsed or supported by TOPdesk. TOPdesk is a trademark of TOPdesk.

## Mentioning the origin

The terms ask an application to say, where its users can easily see it, what it is for and that it "is developed with
the TOPdesk API". Fos.TOPdesk says so:

- in the module's and the package's description, which `Get-Module`, the PowerShell Gallery and nuget.org show;
- at the top of the [README](../README.md);
- in each cmdlet's help (`Get-Help`), which says it was generated from TOPdesk's API description.

An application you build on Fos.TOPdesk is an application using the TOPdesk API too: say it in your application.

## TOPdesk's API descriptions

The terms don't allow copying, changing, spreading or making derivative works of TOPdesk's solutions or parts of them.
TOPdesk's OpenAPI descriptions are not in this repository and are not redistributed by it: `build.ps1` downloads them
from developers.topdesk.com for each build, into `api-docs/`, which git ignores. What the repository has is Fos.TOPdesk's
own:

- [`product.json`](../product.json): how the APIs become cmdlets;
- [`api-lock.json`](../api-lock.json): the file name, API version and hash of each description a build read;
- [`reference/`](../reference/): the cmdlets and their parameters, and which request each cmdlet sends.

## Fair use

The terms ask you not to use the API for obscene or hurtful purposes, and to respect your TOPdesk's server capacity.
TOPdesk may limit the requests it takes, or deny access, at any time. Fos.TOPdesk helps:

- Lists are read a page at a time and stop when you stop reading (`Select-Object -First`, or `break` in .NET).
- `-Query`, `-Fields` and `-PageSize` let TOPdesk filter, and send only what you use.
- A throttled request (429) waits as long as TOPdesk asks before it is tried again.

Run large jobs outside office hours, and test on a test environment.

## Support, changes and liability

TOPdesk supplies the API "as is" and "as available". It may change the API, or end it or its support, without notice,
and isn't liable for damage that comes from using it. Fos.TOPdesk is supplied as is too, under the [MIT license](../LICENSE):
it is built again when TOPdesk changes its APIs, but a TOPdesk change can break a cmdlet until it is.

Questions about Fos.TOPdesk go to this repository's issues, not to TOPdesk's support.
