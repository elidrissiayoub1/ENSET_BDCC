# Tests des opérations

## SoapUI
1. File > New SOAP Project.
2. Initial WSDL : http://localhost:8080/BanqueWS?wsdl.
3. Ouvrir une requête par opération et utiliser les fichiers XML du dossier soap-requests.
4. Envoyer la requête (POST), vérifier HTTP 200, absence de SOAP Fault et valeurs attendues.
5. Répéter sur le port 8081 pour Spring Boot.

Exemple curl (depuis la racine du TP) :

```bash
curl -H 'Content-Type: text/xml; charset=utf-8' -H 'SOAPAction: "urn:banque:conversion"' --data-binary @soap-requests/conversion.xml http://localhost:8080/BanqueWS
```

Résultats attendus :
| Opération | Résultat |
|---|---|
| conversion(100) | return = 1100.0 |
| getCompte() | code=1, solde=5000.0 |
| getComptes() | 3 éléments return : codes 1,2,3 et soldes 5000,12500,3000 |

Tests automatisés : mvn test (JUnit et HTTP SOAP) ; python tests/smoke_test.py (WSDL et SOAP en HTTP). Ajouter une URL en argument du script pour tester Spring Boot. Les captures SoapUI doivent être produites après exécution réelle, elles ne sont pas simulées.
