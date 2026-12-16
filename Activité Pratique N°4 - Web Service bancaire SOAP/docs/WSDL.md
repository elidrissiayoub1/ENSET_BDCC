# Analyse du WSDL

Adresse : http://localhost:8080/BanqueWS?wsdl (8081 sous Spring Boot).

Le contrat généré comporte :
- definitions / targetNamespace : http://ws.banque.tp4/
- types : schéma XSD des paramètres, réponses et type compte (code xs:int, solde xs:double).
- message : messages d'entrée et de sortie des trois opérations.
- portType BanquePortType : conversion, getCompte, getComptes.
- binding : SOAP 1.1, document/literal wrapped, actions urn:banque:conversion, urn:banque:getCompte et urn:banque:getComptes.
- service BanqueWS / port BanquePort : adresse HTTP du service.

WSDL décrit le contrat ; SOAP transporte les messages XML ; JAXB réalise le mapping Java/XML. Le navigateur récupère le WSDL avec GET, les clients appellent les opérations avec POST. Le XSD peut être exposé séparément via une URL d'import générée par Metro. Ne pas confondre la description WSDL avec la réponse SOAP.
