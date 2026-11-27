# TP 6 — Réponses

**Q1 :** GITHUB_ENV rend les variables disponibles uniquement
dans les steps suivantes, pas dans celle qui les définit.

**Q2 :** APP_NAME est vide dans verify-env, car GITHUB_ENV
a une portée limitée au job dans lequel il est utilisé.

**Q3 :** Le symbole > écrase le contenu précédent,
tandis que >> ajoute une nouvelle ligne.

**Q4 :** GITHUB_ENV fonctionne uniquement dans un job.
GITHUB_OUTPUT permet de transmettre des valeurs entre
jobs grâce à outputs et needs.

**Q5 :** Sans needs: build, deploy peut s'exécuter
avant build et ne peut pas récupérer correctement
son output.

# TP 8 – Stratégies GitHub Actions

## Q1. Combien de jobs sont générés ?

La matrice génère 6 jobs (2 systèmes × 3 versions de Python) :

- Ubuntu – Python 3.11
- Ubuntu – Python 3.12
- Ubuntu – Python 3.13
- Windows – Python 3.11
- Windows – Python 3.12
- Windows – Python 3.13

## Q2. Combien de jobs au total ?

Il reste 6 jobs : 6 combinaisons initiales, moins une combinaison exclue, plus une combinaison expérimentale ajoutée.

## Q3. Que se passerait-il si on excluait Python 3.14 ?

La combinaison Ubuntu avec Python 3.14 serait toujours ajoutée. En effet, GitHub Actions applique exclude avant include. La version 3.14 est donc ajoutée après les exclusions.

## Q4. Quelle est la différence entre fail-fast: true et false ?

- **true** : lorsqu'un job non expérimental échoue, les jobs restants qui ne sont pas terminés sont annulés. Cette option permet de détecter rapidement les erreurs et d'économiser les ressources.
- **false** : tous les jobs poursuivent leur exécution malgré les échecs. Cette option permet d'obtenir un diagnostic complet sur toutes les configurations.

## Q5. Donnez deux raisons d'utiliser max-parallel en entreprise.

1. Limiter la consommation simultanée des ressources et éviter la saturation des runners.
2. Éviter de surcharger les services externes utilisés par les tests, comme les bases de données et les API.