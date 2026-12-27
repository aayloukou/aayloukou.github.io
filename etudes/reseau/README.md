# Où le réseau transforme-t-il ses prospects ?

L’Ouest convertit 29,1 % des prospects contre 20,1 % au Nord. Il enregistre aussi 1 128 résiliations, plus du double du Nord.

## Périmètre

Le jeu fictif suit 20 agents chaque mois en 2025. Les 31 170 prospects donnent 7 653 contrats. Après 3 285 départs, le solde atteint 4 368 contrats pour 3,82 M€ de primes nouvelles. Ces chiffres ne proviennent pas de Generali.

## Méthode

La clé agent-mois doit être unique. Le SQL rapproche ouverture, entrées, sorties et clôture. Les dimensions Agents et Calendrier filtrent la table Activite. Les douze mesures DAX utilisent les totaux du périmètre sélectionné, notamment pour le rapport affaires sur prospects.

## Interprétation du scénario initial

Comparer les taux de sortie plutôt que les seuls volumes. Le taux mensuel pondéré atteint 2,71 % à l’Ouest contre 1,81 % au Nord. Examiner les motifs de départ avant de reprendre les pratiques commerciales d’une autre zone. Les écarts sont construits pour cette simulation.

## Reproduire l’étude

Décompresser le dossier puis ouvrir Reseau.pbip dans Power BI Desktop récent sous Windows. Conserver les dossiers Report et SemanticModel ensemble. Les trois pages portent sur les mois, les zones et les agents. Les données sont intégrées en Power Query. Le script SQLite reproduit le modèle séparément. Ouverture Desktop non vérifiée.

