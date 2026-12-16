# Activité Pratique N°2 - XML, DTD XSL Xpath SVG

**Exemple Météo — Gestion des mesures météorologiques**

## Travail réalisé

1. Arbre XML : `arbre.xml.txt`.
2. DTD : `meteo.dtd`.
3. XML associé : `meteo-dtd.xml`.
4. Schéma XML : `meteo.xsd`.
5. XML associé : `meteo-xsd.xml`.
6. Transformation HTML : `meteo.xsl`, `meteo-affichage.xml`, `meteo.html`.
7. Histogrammes SVG animés : `meteo-svg.xsl`, `meteo-svg.xml`, `meteo.svg`.

Les dates d'origine sont conservées sauf dans la version XSD, qui exige AAAA-MM-JJ. Les noms et températures restent identiques. Les graphiques utilisent une échelle de 0 à 30 °C et huit villes par mesure, adaptée aux données de l'exercice (pas de températures négatives ni supérieures à 30 dans cet exemple). Les barres sont animées par SVG SMIL, sans JavaScript.

## Exécution

Ouvrir `meteo.html` ou `meteo.svg` dans un navigateur. Pour valider et régénérer : `pip install lxml` puis `python test_tp.py`.

Vidéo de référence de l'énoncé : https://www.youtube.com/watch?v=HQ57ZUkWD8w (non consultable ici).
