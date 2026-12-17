using Fos.TOPdesk;
using Fos.TOPdesk.BlazorSample;
using Fos.TOPdesk.BlazorSample.Components;

var builder = WebApplication.CreateBuilder(args);
builder.Services.AddRazorComponents().AddInteractiveServerComponents();

// Every customer is a named connection: its TOPdesk's URL and an API account (TOPdesk:Customers:<name>:BaseUrl,
// :Username, :Password). Keep the passwords in user secrets or Key Vault, not appsettings.json.
var customers = builder.Configuration.GetSection("TOPdesk:Customers");
builder.Services.AddFosRest().AddClient<TOPdeskClient>().AddConnections(customers);
builder.Services.AddSingleton<CustomerDirectory>();

var app = builder.Build();
if (!app.Environment.IsDevelopment())
{
    app.UseExceptionHandler("/Error", createScopeForErrors: true);
    app.UseHsts();
}
app.UseAntiforgery();
app.MapStaticAssets();

// Fake TOPdesks for trying the app without one - Development only, and only when switched on.
if (app.Environment.IsDevelopment() && app.Configuration.GetValue<bool>("FakeTOPdesk:Enabled")) app.MapFakeTOPdesk();

app.MapRazorComponents<App>().AddInteractiveServerRenderMode();
app.Run();
