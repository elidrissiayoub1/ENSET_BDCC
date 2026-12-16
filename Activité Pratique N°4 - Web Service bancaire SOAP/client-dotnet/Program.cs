using System.Globalization;
using System.Text;
using System.Xml.Linq;

var address = args.Length > 0 ? args[0] : "http://localhost:8080/BanqueWS";
using var http = new HttpClient();
var proxy = new BanqueSoapProxy(http, address);
Console.WriteLine($"100 EUR = {await proxy.ConversionAsync(100)} DH");
Console.WriteLine(await proxy.GetCompteAsync());
foreach (var compte in await proxy.GetComptesAsync()) Console.WriteLine(compte);

record Compte(int Code, double Solde);

class BanqueSoapProxy(HttpClient http, string address)
{
    static readonly XNamespace Soap = "http://schemas.xmlsoap.org/soap/envelope/";
    static readonly XNamespace Banque = "http://ws.banque.tp4/";

    async Task<XElement> CallAsync(string operation, params XElement[] parameters)
    {
        var envelope = new XElement(Soap + "Envelope",
            new XElement(Soap + "Body", new XElement(Banque + operation, parameters)));
        using var request = new HttpRequestMessage(HttpMethod.Post, address);
        request.Content = new StringContent(envelope.ToString(SaveOptions.DisableFormatting), Encoding.UTF8, "text/xml");
        request.Headers.TryAddWithoutValidation("SOAPAction", "\"urn:banque:" + operation + "\"");
        using var response = await http.SendAsync(request);
        var xml = XDocument.Parse(await response.Content.ReadAsStringAsync());
        var body = xml.Root?.Element(Soap + "Body") ?? throw new InvalidOperationException("SOAP Body absent");
        var fault = body.Element(Soap + "Fault");
        if (fault != null) throw new InvalidOperationException(fault.Value);
        response.EnsureSuccessStatusCode();
        return body.Element(Banque + (operation + "Response")) ?? throw new InvalidOperationException("Réponse absente");
    }

    static XElement Child(XElement e, string name) => e.Elements().First(x => x.Name.LocalName == name);
    static Compte ParseCompte(XElement e) => new(
        int.Parse(Child(e, "code").Value, CultureInfo.InvariantCulture),
        double.Parse(Child(e, "solde").Value, CultureInfo.InvariantCulture));

    public async Task<double> ConversionAsync(double mt) =>
        double.Parse(Child(await CallAsync("conversion", new XElement("mt", mt.ToString(CultureInfo.InvariantCulture))), "return").Value, CultureInfo.InvariantCulture);

    public async Task<Compte> GetCompteAsync() => ParseCompte(Child(await CallAsync("getCompte"), "return"));

    public async Task<Compte[]> GetComptesAsync() =>
        (await CallAsync("getComptes")).Elements().Where(x => x.Name.LocalName == "return").Select(ParseCompte).ToArray();
}
