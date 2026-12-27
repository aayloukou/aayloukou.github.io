# Où se creuse l’écart au budget ?

Le réseau termine à 97,1 % du budget. Le Nord explique 120 604 € des 147 126 € de manque à gagner net.

## Périmètre

Douze fichiers mensuels couvrent 20 points de vente fictifs en 2025. Les ventes hors taxes atteignent 4 896 474 € pour un budget de 5 043 600 €. Après coûts directs, la marge s’élève à 1 672 739 €, soit 34,2 % des ventes.

## Méthode

La requête Power Query consolide les 240 lignes et contrôle les doublons et valeurs nulles. Le classeur contient déjà les données consolidées. Chaque ligne calcule ventes moins budget et ventes moins coûts. Le taux global rapporte la somme des marges à la somme des ventes.

## Interprétation du scénario initial

L’Ouest dépasse son budget de 57 538 €, mais sa marge relative est plus faible que celle du Nord. Examiner le trafic et les volumes au Nord et les coûts directs à l’Ouest. Le modèle ne permet pas de séparer les effets prix et quantité.

## Reproduire l’étude

Dans Excel, enregistrer une copie au format XLSM. Examiner Modele.bas puis importer le module dans l’éditeur VBA. Les macros sont livrées séparément et n’ont pas été exécutées dans Excel. Dans Power Query, créer un paramètre texte Dossier pointant sur le dossier mois et coller Consolidation.pq dans une requête vide nommée Budget. Charger le résultat dans le modèle de données et créer les mesures du fichier DAX une à une. Pour renouveler la synthèse, reporter les 240 lignes triées dans Donnees, colonnes A à F. PublierPDF contrôle la marge et exporte Pilotage dans le dossier du classeur.

