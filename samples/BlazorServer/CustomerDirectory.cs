namespace Fos.TOPdesk.BlazorSample;

/// <summary>A customer the app serves: its connection name and what to call it.</summary>
public sealed record Customer(string Name, string DisplayName);

/// <summary>
/// The customers in configuration (TOPdesk:Customers), without their credentials. In a real app this is also where
/// you decide which customers the signed-in user may see - FosRest only resolves a name to its TOPdesk.
/// </summary>
public sealed class CustomerDirectory(IConfiguration configuration)
{
    public IReadOnlyList<Customer> All => configuration.GetSection("TOPdesk:Customers").GetChildren()
        .Select(c => new Customer(c.Key, c["DisplayName"] ?? c.Key))
        .OrderBy(c => c.DisplayName, StringComparer.CurrentCultureIgnoreCase)
        .ToList();

    public Customer? Find(string name) => All.FirstOrDefault(c => string.Equals(c.Name, name, StringComparison.OrdinalIgnoreCase));
}
