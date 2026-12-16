# Activité Pratique N°5 - Tableau de bord RH avec Tableau Public

**Objectif :** créer un tableau de bord interactif RH, 3 KPI et 5 visualisations.

## Résultats obtenus à partir de HR_dataset.xlsx

- Effectif : 22 211 ID distincts.
- Employés actifs : 19 987.
- Employés sortis : 2 224.
- Départements : 13.
- États américains : 7.
- Noms de villes : 77.
- Recrutements : 2000–2020.

Les fichiers CSV de ce dépôt contiennent uniquement des statistiques globales. Le fichier RH individuel et le CSV croisant plusieurs caractéristiques ne sont pas publiés sur ce dépôt public.

## Connexion et préparation

Ouvrir HR_dataset.xlsx dans Tableau Public. Feuille Employees. Renommer Id → ID, Complete Name → Name, Employement Status → Employment Status, Location City → City, Location State → State. Affecter les rôles géographiques State/Province et City, pays United States. Vérifier Hire Date (date), Age (entier), ID (dimension texte).

## KPI (champs calculés Tableau)

```
Employee Count = COUNTD([ID])
Active Employees = COUNTD(IF [Employment Status] = "Active" THEN [ID] END)
Department Count = COUNTD([Department])
```

Créer une feuille par KPI avec le champ correspondant sur Text, Fit Width et alignement gauche.

## Visualisations

| Feuille | Construction |
|---|---|
| Département | Department sur Rows, Employee Count sur Columns, barres triées décroissant, labels |
| Carte | State sur Detail, Filled Map, Employee Count sur Color |
| Villes | City et State sur Detail, City sur Label, Employee Count sur Size et Color, Treemap |
| Recrutements | YEAR(Hire Date) continu sur Columns, Employee Count sur Rows, Line, Analytics > Trend Line > Linear |
| Âges | Créer Age (bin) de taille 10, Age (bin) sur Columns, Employee Count sur Rows, Bar |

## Dashboard et interactivité

Créer un Dashboard, Size Automatic. KPI en haut, département/carte/treemap au milieu, recrutements/histogramme en bas. Dashboard > Actions > Add Action > Filter. Source Department, cibles les 3 KPI et les autres visuels, Select, Selected Fields Department → Department, Clearing selection = Show all values. Répéter pour State. Le filtre Active reste propre au KPI actif. Tester Engineering (6686), puis Engineering + Ohio (5433), puis reset (22211).

## Publication et export

Enregistrer le classeur localement, puis Server > Tableau Public > Save to Tableau Public As après autorisation de publication des données. Récupérer l'URL publique, puis Download > PDF ou PowerPoint si disponible.

Un aperçu HTML indépendant et un PDF ont été préparés et vérifiés localement, avec une carte schématique en tuiles. Ils ne constituent pas un classeur Tableau. Le classeur natif et la carte choroplèthe doivent être réalisés dans Tableau Public ; aucune publication Tableau Public n'a été effectuée. La vidéo de référence n'a pas pu être ouverte, le travail repose sur l'énoncé écrit.

## Références
- https://www.youtube.com/watch?v=VPPsNjbvkC4
- https://help.tableau.com/current/pro/desktop/en-us/dashboards_create.htm
- https://help.tableau.com/current/pro/desktop/en-us/actions_filter.htm
- https://help.tableau.com/current/pro/desktop/en-us/publish_workbooks_tableaupublic.htm
