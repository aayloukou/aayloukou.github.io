# Combien vaut une option européenne ?

À 200 pas, le trinomial approche le prix du call à moins de 0,005 € près. Le binomial conserve un écart proche de 0,010 €.

## Périmètre

Le sous-jacent et le prix d’exercice valent 100 €. Le taux continu est de 3 %, la volatilité de 20 % et la maturité de douze mois. Sans dividendes, Black-Scholes donne 9,41 € pour le call et 6,46 € pour le put.

## Méthode

Les arbres remontent des gains à maturité vers le prix actuel par espérance actualisée. Le trinomial regroupe deux demi-pas binomiaux. Le simulateur compare les résultats à 20 000 tirages lognormaux à graine fixe. La marge à 95 % mesure uniquement l’incertitude d’échantillonnage.

## Interprétation du scénario initial

Le delta initial de 0,599 indique qu’une hausse de 1 € du sous-jacent augmente localement le call d’environ 0,60 €. La volatilité constante et l’absence de frais limitent cette approximation. Les six résolutions montrent que la convergence peut osciller.

## Reproduire l’étude

Dans Excel, enregistrer une copie au format XLSM. Examiner Modele.bas puis importer le module dans l’éditeur VBA. Les macros sont livrées séparément et n’ont pas été exécutées dans Excel. ActualiserPrix recalcule les deux arbres dans Donnees après modification des hypothèses. Le prix analytique se recalcule directement. Le Monte-Carlo est disponible en ligne.

