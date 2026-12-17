# Fos.TOPdesk Blazor Server sample

A Blazor Server app on the generated `Fos.TOPdesk` client: the open incidents of every customer side by side, one
customer's in full, and an incident's details on a click. Each customer is a named connection - its own TOPdesk and
TOPdesk API account - through `FosRest.Extensions.DependencyInjection`.

## Run it

```powershell
..\..\build.ps1      # the Fos.TOPdesk client, into ..\..\out
dotnet run           # http://localhost:5280
```

In Development it calls three fake TOPdesks it serves itself (`FakeTOPdesk.cs`, switched on in
`appsettings.Development.json`) - no real TOPdesk is called. Acme and Contoso answer with made-up incidents; Initech's
connection has an outdated password, to show one customer failing beside the others.

## What to look at

- `Program.cs` - the registration: `AddFosRest().AddClient<TOPdeskClient>().AddConnections(...)`.
- `Components/Pages/Incidents.razor` - `IFosRestClientFactory<TOPdeskClient>.For(customer)`, typed `Incident` models,
  every customer loaded at once, paging stopped early with `break`, cancellation when the page changes or closes.
- `CustomerDirectory.cs` - the customers from configuration. In a real app this is also where you decide which customers
  the signed-in user may see: FosRest only turns a name into that customer's TOPdesk.

## Your own TOPdesks

Put the customers in `appsettings.json` (or wherever your configuration lives) and the passwords in user secrets or
Key Vault:

```json
"TOPdesk": { "Customers": { "acme": { "DisplayName": "Acme A/S", "BaseUrl": "https://acme.topdesk.net", "Username": "api-account" } } }
```

```powershell
dotnet user-secrets init
dotnet user-secrets set "TOPdesk:Customers:acme:Password" "<application password>"
```

The app only reads: it calls `ListAsync` and `GetAsync`, never a write, though the Fos.TOPdesk client has them.
