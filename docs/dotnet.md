# .NET

The `Fos.TOPdesk` package is the client the PowerShell module is built on, for .NET 10 applications: every TOPdesk
REST API as typed methods, on `FosRest.Engine` (sessions, paging, retries).

```powershell
dotnet add package Fos.TOPdesk
dotnet add package FosRest.Extensions.DependencyInjection   # for ASP.NET Core and other hosts
```

Until the first release is on nuget.org, build the package with `./build.ps1 -Pack` (it lands in `out/packages`), or
reference the generated project in `out/src` as the [sample](../samples/BlazorServer) does.

## The client

```csharp
using FosRest.Engine;
using Fos.TOPdesk;

var context = new FosRestContext();
await context.Sessions.ConnectAsync("TOPdesk", new ConnectOptions
{
    BaseUrl = "https://yourcompany.topdesk.net",
    Username = login,        // an operator's login name
    Password = appPassword,  // and an application password (Getting started)
});
var topdesk = new TOPdeskClient(context);

await foreach (var incident in topdesk.Incident.ListAsync(new TOPdeskIncidentListQuery { Query = "closed==false", PageSize = 100 }))
    Console.WriteLine($"{incident.Number} {incident.Caller?.DynamicName} {incident.CreationDate:d}");

var one = await topdesk.Incident.GetAsync(id);
```

- Each API is a property of the client: `topdesk.Incident`, `topdesk.Person`, `topdesk.OperatorChange`, ...
- Lists are `IAsyncEnumerable<T>` and follow every page. `break` stops them, and the pages after are never requested.
- Answers are typed models drafted from TOPdesk's schemas (`Fos.TOPdesk.Models.Incident`, `Caller`, ...). Every
  property is nullable, and anything the spec doesn't describe is in `AdditionalProperties`.
- Where an answer doesn't match its spec, the `...JsonAsync` methods (`ListJsonAsync`, `GetJsonAsync`) return it as JSON.
- A throttled request (429) waits as long as TOPdesk says, and is tried again.

## ASP.NET Core

With `FosRest.Extensions.DependencyInjection`, each TOPdesk is a named connection: a TOPdesk operator account and its
application password, from configuration, user secrets or Key Vault.

```csharp
// appsettings.json: "TOPdesk": { "Customers": { "acme": { "BaseUrl": "https://acme.topdesk.net", "Username": "api-account" } } }
// The password, "TOPdesk:Customers:acme:Password", in user secrets or Key Vault.
builder.Services.AddFosRest().AddClient<TOPdeskClient>().AddConnections(builder.Configuration.GetSection("TOPdesk:Customers"));

// In a component or service:
@inject IFosRestClientFactory<TOPdeskClient> TOPdesk
var incidents = TOPdesk.For("acme").Incident.ListAsync(new TOPdeskIncidentListQuery { Query = "closed==false" });
```

With one TOPdesk, register `AddClient<TOPdeskClient>(builder.Configuration.GetSection("TOPdesk"))` and inject
`TOPdeskClient` itself.

## The sample

[samples/BlazorServer](../samples/BlazorServer) is a Blazor Server app on the client: every customer's open incidents
side by side, each customer its own TOPdesk. In Development it runs against fake TOPdesks it serves itself, so it calls
no real TOPdesk.
