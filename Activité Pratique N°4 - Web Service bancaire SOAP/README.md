# Activité Pratique N°4 - Web Service bancaire SOAP

Service SOAP bancaire avec Java, Metro JAX-WS 4.0.5, JAXB et Spring Boot.

## Prérequis

- JDK 17 ou 21, Maven 3.6.3+, SoapUI ou Oxygen.
- Facultatif : .NET SDK 8+, PHP avec extension SOAP, Apache ou serveur PHP intégré.
- Les données et le taux fixe 1 EUR = 11 DH sont fictifs, à usage pédagogique. Aucune base de données ni authentification n'est demandée. Le serveur écoute uniquement en local.

## 1. Création du service

- `Compte.java` : code et solde, constructeur sans argument pour JAXB.
- `BanquePort.java` : contrat SOAP ; trois opérations conversion(mt), getCompte(), getComptes().
- `BanqueService.java` : implémentation.
- La méthode getCompte() renvoie le premier compte, sans paramètre conformément au diagramme de l'énoncé.

## 2. Déploiement JAX-WS autonome

Depuis ce dossier :

```bash
mvn compile exec:java -Dexec.mainClass=ma.enset.banque.ServeurJaxWs
```

Service : http://localhost:8080/BanqueWS

## 3. WSDL

Ouvrir http://localhost:8080/BanqueWS?wsdl dans un navigateur.

Voir [Analyse WSDL](docs/WSDL.md). Le WSDL réel et son XSD sont générés par Metro au démarrage.

## 4. SoapUI / Oxygen

Importer l'adresse WSDL dans un nouveau projet SOAP. Exécuter les trois opérations avec les requêtes de `soap-requests/`. Pour conversion, utiliser mt=100.

Résultats attendus :
- conversion(100) = 1100 DH.
- getCompte() = code 1, solde 5000.
- getComptes() = trois comptes (1, 5000), (2, 12500), (3, 3000).

Voir [Tests SOAP](docs/TESTS.md).

## 5. Client Java

Garder le serveur actif et lancer dans un autre terminal :

```bash
mvn compile exec:java -Dexec.mainClass=ma.enset.banque.ClientJava
```

Le client construit un proxy typé à partir du WSDL avec Service.create et getPort. Il invoque les trois opérations via SOAP.

## 6. Client .NET

```bash
dotnet run --project client-dotnet/BanqueClient.csproj
```

Le client C# contient un proxy SOAP manuel (HttpClient + XML) sans paquet tiers. Pour générer un proxy WCF à partir du WSDL, suivre `client-dotnet/README.md`.

## 7. Client PHP

Vérifier que l'extension SOAP est activée (`php -m`). Démarrer le serveur PHP :

```bash
php -S localhost:8000 -t client-php
```

Ouvrir http://localhost:8000/ ; le client utilise SoapClient et affiche les résultats en HTML. Le même dossier peut être placé sous Apache avec PHP SOAP.

## 8. Déploiement Spring Boot

Arrêter le serveur autonome si nécessaire (les deux modes peuvent aussi fonctionner ensemble sur des ports distincts).

```bash
mvn spring-boot:run
```

Le service est publié en tant que bean Spring, via Metro, sur http://localhost:8081/BanqueWS?wsdl. Spring Boot utilise ici le serveur HTTP JAX-WS autonome, géré par le cycle de vie Spring, et non un servlet Tomcat.

Tester le client Java sur ce port :

```bash
mvn compile exec:java -Dexec.mainClass=ma.enset.banque.ClientJava -Dexec.args=http://localhost:8081/BanqueWS
```

## Vérifications

`mvn test` exécute un test JUnit de l'implémentation et un test d'intégration SOAP sur un port local éphémère. `python tests/smoke_test.py` vérifie les trois appels SOAP et le WSDL d'un serveur démarré (Python 3, bibliothèque standard).

Ce projet est fourni avec les tests et les résultats attendus. Les tests Maven, .NET et SoapUI doivent être exécutés sur une machine équipée des outils nécessaires ; ils n'ont pas été exécutés ici.

## Références

- https://central.sonatype.com/artifact/com.sun.xml.ws/jaxws-rt/4.0.5
- https://jakarta.ee/specifications/xml-web-services/4.0/
