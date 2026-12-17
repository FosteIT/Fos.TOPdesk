using System.Globalization;
using System.Net.Http.Headers;
using System.Text;
using System.Text.Json.Nodes;

namespace Fos.TOPdesk.BlazorSample;

/// <summary>
/// Just enough of TOPdesk's incidents API for the sample, one per customer under /fake-topdesk/{customer}: it checks
/// the customer's API account like TOPdesk does, and pages with pageStart and 206 Partial Content.
/// </summary>
public static class FakeTOPdesk
{
    private static readonly string[] Subjects =
        ["Printer on 2nd floor offline", "VPN drops every hour", "New laptop for onboarding", "Outlook keeps asking for password",
         "Teams calls without sound", "Access to finance share", "Monitor flickering", "Password reset", "Wi-Fi slow in meeting room",
         "Licence for Visio", "Phone not syncing mail", "Badge does not open door"];
    private static readonly string[] Callers = ["Ann Berg", "Jonas Holm", "Mette Lund", "Peter Dahl", "Sara Kjær", "Ali Hassan"];
    private static readonly string[] Statuses = ["Registered", "In progress", "Waiting for user", "Waiting for supplier"];
    private static readonly string[] Priorities = ["P1 Critical", "P2 High", "P3 Normal", "P4 Low"];

    public static void MapFakeTOPdesk(this WebApplication app)
    {
        var api = app.MapGroup("/fake-topdesk/{customer}/tas/api");
        api.MapGet("/incidents", (string customer, HttpRequest request, IConfiguration configuration) =>
        {
            if (Refuse(customer, request, configuration) is { } refused) return refused;
            var open = request.Query["query"] == "closed==false";
            var all = Incidents(customer).Where(i => !open || !i["closed"]!.GetValue<bool>()).ToList();
            var start = int.TryParse(request.Query["pageStart"], out var s) ? s : 0;
            var size = int.TryParse(request.Query["pageSize"], out var n) ? n : 10;
            var page = new JsonArray(all.Skip(start).Take(size).Select(i => (JsonNode)i.DeepClone()).ToArray());
            // TOPdesk answers 206 while there is more: the client asks again from pageStart + pageSize.
            return Results.Text(page.ToJsonString(), "application/json", Encoding.UTF8, start + size < all.Count ? 206 : 200);
        });
        api.MapGet("/incidents/id/{id}", (string customer, string id, HttpRequest request, IConfiguration configuration) =>
        {
            if (Refuse(customer, request, configuration) is { } refused) return refused;
            return Incidents(customer).FirstOrDefault(i => i["id"]!.GetValue<string>() == id) is { } incident
                ? Results.Text(incident.ToJsonString(), "application/json")
                : Results.Json(new { message = $"No incident with id '{id}'." }, statusCode: 404);
        });
    }

    /// <summary>401 unless the request carries this customer's API account, as configured for the app.</summary>
    private static IResult? Refuse(string customer, HttpRequest request, IConfiguration configuration)
    {
        var account = configuration.GetSection($"FakeTOPdesk:Accounts:{customer}");
        var expected = "Basic " + Convert.ToBase64String(Encoding.UTF8.GetBytes($"{account["Username"]}:{account["Password"]}"));
        return account.Exists() && AuthenticationHeaderValue.TryParse(request.Headers.Authorization, out var given) && given.ToString() == expected
            ? null
            : Results.Json(new { message = "Wrong login name or application password." }, statusCode: 401);
    }

    /// <summary>The same made-up incidents for a customer every time.</summary>
    private static IEnumerable<JsonObject> Incidents(string customer)
    {
        var random = new Random(StableSeed(customer) & 0x7fffffff);
        var now = new DateTimeOffset(2024, 12, 6, 12, 0, 0, TimeSpan.Zero);
        var prefix = char.ToUpperInvariant(customer[0]);
        for (var n = 1; n <= 30; n++)
        {
            var created = now.AddHours(-random.Next(1, 24 * 30));
            yield return new JsonObject
            {
                ["id"] = $"{customer}-{n:000}",
                ["number"] = $"{prefix}{created:yyMM} {n:000}",
                ["briefDescription"] = Subjects[random.Next(Subjects.Length)],
                ["caller"] = new JsonObject { ["id"] = $"c{n}", ["dynamicName"] = Callers[random.Next(Callers.Length)] },
                ["processingStatus"] = new JsonObject { ["id"] = "s", ["name"] = Statuses[random.Next(Statuses.Length)] },
                ["priority"] = new JsonObject { ["id"] = "p", ["name"] = Priorities[random.Next(Priorities.Length)] },
                ["operator"] = new JsonObject { ["id"] = "o", ["name"] = "Service desk" },
                // TOPdesk's own date spelling, offset without a colon.
                ["creationDate"] = created.ToString("yyyy-MM-dd'T'HH:mm:ss.fff'+0000'", CultureInfo.InvariantCulture),
                ["targetDate"] = created.AddDays(3).ToString("yyyy-MM-dd'T'HH:mm:ss.fff'+0000'", CultureInfo.InvariantCulture),
                ["closed"] = n % 4 == 0,
            };
        }
    }

    private static int StableSeed(string text) => text.Aggregate(17, (h, c) => h * 31 + char.ToLowerInvariant(c));
}
