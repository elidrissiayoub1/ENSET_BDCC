# Activité Pratique N°1 - XML, DTD XSL Xpath

**Gestion des relevés de comptes bancaires**

Master Ingénierie Informatique, Big Data et Cloud Computing — ENSET Mohammedia

## Travail réalisé

1. Arbre : `arbre.xml.txt` et document `releve.xml`.
2. DTD : `releve.dtd`, `releve-dtd.xml`.
3. XSD : `releve.xsd`, `releve-xsd.xml`.
4. XSLT : `releve.xsl`, `releve-affichage.xml`, `releve.html`.
5. Filtre CREDIT : `credit.xsl`, `credit-affichage.xml`, `credit.html`.

Ouvrir les fichiers HTML dans un navigateur pour voir les résultats. Certains navigateurs limitent ou ne prennent plus en charge XSLT côté client. Les HTML sont déjà générés.

Vérifications effectuées avec Python/lxml : DTD valide, XSD valide, transformations XSLT réussies. Total débit : 3520 ; total crédit : 79000. Solde fourni : 14500 (conservé tel quel). Aucune devise n'est indiquée.

Choix : au moins une opération, attributs obligatoires, RIB textuel pour conserver le zéro initial. Le schéma valide les types, pas la cohérence chronologique ou comptable.

Pour regénérer les HTML : installer lxml (`pip install lxml`) puis exécuter `python test_tp.py`.
