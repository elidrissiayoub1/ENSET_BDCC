# Client SOAP .NET

Exécuter `dotnet run --project client-dotnet/BanqueClient.csproj` depuis la racine du TP.

Le programme utilise un proxy manuel et les enveloppes SOAP 1.1. Pour produire un proxy WCF généré depuis le WSDL, créer un projet console séparé, démarrer le serveur et exécuter :

```bash
dotnet new console -n BanqueProxy
cd BanqueProxy
dotnet tool install --global dotnet-svcutil
dotnet-svcutil http://localhost:8080/BanqueWS?wsdl
```

Le générateur crée les classes de contrat et les méthodes asynchrones. Utiliser les noms et signatures exacts indiqués dans le fichier Reference.cs généré ; ils dépendent de la version du générateur. Le client fourni n'exige pas cette génération.
