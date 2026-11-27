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

## Q1. Combien de jobs sont générés ? Donnez la liste des combinaisons.

La matrice génère 6 jobs (2 systèmes d'exploitation × 3 versions de Python).

Les combinaisons sont :

- ubuntu-latest / Python 3.11
- ubuntu-latest / Python 3.12
- ubuntu-latest / Python 3.13
- windows-latest / Python 3.11
- windows-latest / Python 3.12
- windows-latest / Python 3.13

Les 6 jobs ont été exécutés avec succès.

![Matrix Success](screenshots/matrix-success.png)

## Q2. Combien de jobs au total ?

La matrice génère toujours 6 jobs :

- 6 combinaisons initiales.
- 1 combinaison supprimée : Windows avec Python 3.11.
- 1 combinaison ajoutée : Ubuntu avec Python 3.14 (expérimentale).

Total : 6 - 1 + 1 = 6 jobs.

La propriété continue-on-error permet à la version expérimentale de ne pas bloquer le pipeline en cas d'échec.

## Q3. Que se passerait-il si vous tentiez d'exclure la combinaison 3.14 ? Pourquoi ?

La combinaison Ubuntu avec Python 3.14 serait toujours présente dans la matrice.

En effet, GitHub Actions applique exclude avant include. La combinaison expérimentale est donc ajoutée après les exclusions.

Pour la supprimer, il faut retirer son entrée de la section include.

## Q4. Quelle est la différence observée ? Dans quel cas choisiriez-vous true ? false ?

### Avec fail-fast: true

Résultats observés :

- 4 jobs réussis : Ubuntu 3.11, 3.12, 3.13 et 3.14.
- 1 job échoué : Windows 3.13.
- 1 job annulé : Windows 3.12.
- Durée totale : 35 secondes.

![Fail Fast True](screenshots/fail-fast-true.png)

### Avec fail-fast: false

Résultats observés :

- 4 jobs réussis : Ubuntu 3.11, 3.12, 3.13 et 3.14.
- 2 jobs échoués : Windows 3.12 et 3.13.
- Aucun job annulé.
- Durée totale : 50 secondes.

![Fail Fast False](screenshots/fail-fast-false.png)

### Comparaison

| Critère | fail-fast: true | fail-fast: false |
|---|---|---|
| Jobs réussis | 4 | 4 |
| Jobs échoués | 1 | 2 |
| Jobs annulés | 1 | 0 |
| Durée | 35 secondes | 50 secondes |

On choisit fail-fast: true pour arrêter rapidement les jobs restants en cas d'échec et économiser les ressources.

On choisit fail-fast: false pour exécuter toutes les combinaisons malgré les échecs et obtenir un diagnostic complet.

## Q5. Donnez deux raisons d'utiliser max-parallel en entreprise.

1. Limiter la consommation simultanée des ressources et éviter la saturation des runners.

2. Éviter la surcharge des services externes utilisés par les tests, comme les bases de données et les API.

Avec max-parallel: 2, GitHub Actions exécute au maximum deux jobs de la matrice simultanément.
