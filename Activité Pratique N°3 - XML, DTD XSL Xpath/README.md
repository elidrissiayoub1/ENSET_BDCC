# Activité Pratique N°3 - XML, DTD XSL Xpath

**Gestion des mandats**

## Travail réalisé

1. Arbre XML : `arbre.xml.txt` et `arbre.svg`.
2. DTD : `rapport.dtd` et `rapport-dtd.xml`.
3. Schéma XML : `rapport.xsd`.
4. XML valide : `rapport-xsd.xml`.
5. Transformation HTML : `rapport.xsl`, `rapport-affichage.xml` et `rapport.html`.

## Choix de modélisation

Un rapport contient au moins un mandat. Chaque mandat contient exactement un expéditeur puis un destinataire. Tous les attributs sont obligatoires. Les identifiants sont des chaînes. L'état est CDATA dans la DTD et une énumération dans le XSD. Les dates sont normalisées en AAAA-MM-JJ dans le XML associé au XSD. Le saut de ligne de « non reçu » est remplacé par une espace. L'énoncé fourni est tronqué à la question 5 ; une transformation HTML est proposée. Les données sont celles de l'exemple pédagogique, sans devise précisée.

Ouvrir `rapport.html` dans un navigateur. Pour valider et régénérer : `pip install lxml` puis `python test_tp.py`.

Totaux attendus : 3 mandats, montant total 4700, reçus 1500, non reçus 3200.
