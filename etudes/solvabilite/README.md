# Quel capital face à une baisse des taux ?

Une baisse de 100 points de base augmente les engagements de 3,84 M€. La couverture passe de 146,0 % à 127,3 % quand le choc double.

## Périmètre

Les dix flux nets annuels décroissent de 12 à 6,6 M€. Leur valeur actualisée au taux plat de 3 % atteint 80,58 M€. Le modèle garde les actifs fixes à 105 M€ pour isoler le risque de passif.

## Méthode

Le modèle combine la hausse des engagements, 12 % du passif et 9 % des actifs. Avec une corrélation commune de 0,25, la racine de la somme des carrés et des covariances donne 16,73 M€ de capital, soit 6,23 M€ de diversification. Une corrélation de 1 ramène la couverture à 106,4 %.

## Interprétation du scénario initial

Comparer la sensibilité des actifs à celle des engagements avant toute décision de couverture. Cette illustration inspirée de Solvabilité II ne calcule pas le SCR réglementaire. Elle omet notamment la marge de risque et les impôts. La VaR du classeur (12,88 M€) illustre séparément un quantile normal à 99,5 %, avec une perte centrée et un écart type de 5 M€.

## Reproduire l’étude

Dans Excel, enregistrer une copie au format XLSM. Examiner Modele.bas puis importer le module dans l’éditeur VBA. Les macros sont livrées séparément et n’ont pas été exécutées dans Excel. TesterChocs inscrit neuf scénarios de taux dans Analyse, colonnes E et F, puis restaure le paramètre initial.

