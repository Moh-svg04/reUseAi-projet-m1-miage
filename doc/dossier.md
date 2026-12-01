---
title: "Revive"
subtitle: "Dossier de projet — M1 MIAGE Apprentissage — v0.1.0 (à jour du 01/12/2026)"
author:
  - Jorys KANCEL, SALEKHA FALL, SARAH METREF, CAMILIA SABA, MOHAMED GUEYE
date: 1er décembre 2026
---

<!--
  Dossier de projet : il s'enrichit à chaque livraison.
  Compilation : make -C doc (pandoc + WeasyPrint ; mise en page dans style.css).
  Les commentaires HTML comme celui-ci n'apparaissent pas dans le PDF.

  RÈGLES D'ÉCRITURE (remarque de l'enseignant sur les dossiers peu lisibles) :
  - une idée par phrase, des phrases courtes ;
  - toujours un exemple concret (une zone, une catégorie, des chiffres) ;
  - expliquer chaque mot technique la première fois qu'il apparaît ;
  - d'abord ce que voit l'utilisateur, ensuite comment ça marche.
-->

# L'équipe

| Membre | Compte GitHub | Email des commits |
|---|---|---|
| Jorys KANCEL | [`@Sinie-Kun`](https://github.com/Sinie-Kun) | jorys.kancel@gmail.com |
| Salekha FALL | [`@salekhaf`](https://github.com/salekhaf) | zulekhfall@gmail.com |
| Sarah METREF | [`@SarahMETREF`](https://github.com/SarahMETREF) | metrefsarah@gmail.com |
| Camilia SABA | [`@fromwonderland`](https://github.com/fromwonderland) | camilia200@outlook.fr |
| Mohamed GUEYE | [`@Moh-svg04`](https://github.com/Moh-svg04) | gueyemoe04@gmail.com |

**Dépôt** : <https://github.com/Moh-svg04/reUseAi-projet-m1-miage> · **Page de projet** : <https://Moh-svg04.github.io/reUseAi-projet-m1-miage/>

# Le projet

## Le problème

Des particuliers donnent des objets : un canapé, des vêtements ou un vieil ordinateur. Des associations en ont besoin. Entre les deux, il faut tout organiser :

- aller chercher les objets chez les donateurs ;
- remplir les camions sans dépasser leur capacité ;
- donner chaque objet à l'association qui en a le plus besoin.

Aujourd'hui, cette organisation se fait souvent à la main, avec des tableurs et des appels téléphoniques. On perd du temps et on fait des trajets inutiles. On collecte aussi parfois des objets dont personne n'a besoin.

## Ce que fait Revive

Revive est une application web qui aide une structure de réemploi à organiser ses collectes et à redistribuer les objets.

**Exemple.** Le responsable logistique ouvre Revive le lundi matin. Il voit les 18 collectes prévues dans Paris cette semaine. L'application lui indique que les vêtements vont être très demandés à Paris Nord dans les prochaines semaines. Il programme donc en priorité les collectes de vêtements dans cette zone.

## Ce qui est nouveau

- **Revive propose des solutions, pas seulement des listes.** L'application ne se contente pas d'enregistrer des objets et des adresses. Elle calcule quelles catégories collecter en priorité ou comment remplir un camion.
- **Revive anticipe.** Elle estime les besoins futurs des associations à partir de leurs demandes passées.
- **Les fonctionnalités se complètent.** Regrouper les adresses proches aide à organiser les tournées. Connaître les besoins aide à répartir les objets.
- **Le projet est utile.** Mieux organiser le réemploi réduit le gaspillage et permet à plus d'objets de servir.

## Les utilisateurs et ce qu'ils peuvent faire

| Utilisateur | Ce qu'il fait dans Revive |
|---|---|
| Responsable de collecte | enregistre les objets à récupérer et leurs adresses ; regroupe les adresses proches |
| Responsable logistique | prépare les chargements des camions ; organise les tournées ; compare plusieurs plans |
| Responsable d'association | indique les besoins de son association ; consulte l'estimation de ses besoins futurs |

# Les features

Une **feature** est une fonctionnalité complète. Elle touche les quatre parties de l'application : la base de données, le serveur (le « back »), l'API (la porte d'entrée du serveur) et l'écran (le « front »). Chaque feature est développée par **une seule personne** et repose sur **un algorithme identifié**.

| Version | Jorys KANCEL | Salekha FALL | Sarah METREF | Camilia SABA | Mohamed GUEYE |
|---|---|---|---|---|---|
| **v0.1.0** (24/11) | **F03** Regroupement géographique des collectes — *DBSCAN* | **F05** Répartition des objets dans les véhicules — *First Fit Decreasing* | **F04** Plus court itinéraire entre deux lieux — *Dijkstra / A\** | **F02** Correspondance entre objets et demandes — *algorithme hongrois* | **F01** Prévision de la demande par zone — *régression linéaire* |
| **v0.2.0** (08/12) | *À venir* | *À venir* | *À venir* | *À venir* | *À venir* |
| **v1.0.0** (19/01) | *À venir* | *À venir* | *À venir* | *À venir* | *À venir* |

Chaque feature possède sa fiche détaillée dans [`doc/features/`](https://github.com/Moh-svg04/reUseAi-projet-m1-miage/tree/main/doc/features).

# Comment l'application est construite

```text
  Écran (navigateur)  ──►  API  ──►  Serveur  ──►  Base de données
     HTML, JavaScript      /api/v1    Java 21        PostgreSQL
```

- **L'écran** affiche les données et envoie les demandes de l'utilisateur.
- **L'API** reçoit ces demandes. Par exemple, `GET /api/v1/previsions?zoneId=1&horizon=4` demande la prévision de la zone 1 pour 4 semaines.
- **Le serveur** exécute les calculs (les algorithmes).
- **La base de données** conserve les informations : collectes, objets, associations et besoins.

| Partie | Technologie |
|---|---|
| Écran | HTML, CSS, JavaScript, sans outil supplémentaire |
| API | Spring Boot 4, documentée dans Swagger (une page web pour tester chaque route) |
| Serveur | Java 21, organisé en « architecture hexagonale » : les calculs sont séparés de la base de données et de l'API, ce qui permet de les tester seuls |
| Base de données | PostgreSQL ; chaque changement de structure est un script numéroté (Flyway) |
| Qualité | tests automatiques (JUnit), vérifiés à chaque envoi de code (intégration continue GitHub) |

## Le socle commun

Avant de coder les features, nous avons construit un **socle commun**. C'est la partie de l'application que toutes les features partagent.

**Pourquoi ?** Sans socle, chacun aurait créé sa propre table « objets » ou sa propre classe « véhicule ». Les features n'auraient pas pu fonctionner ensemble.

**Ce qu'il contient.** L'élément central est le **lot d'objets** : un groupe d'objets identiques, par exemple « 4 chaises en bois en bon état, 16 kg ». Autour de lui gravitent :

- les **collectes** : où et quand aller chercher les lots (« 12 rue Ordener, lundi 8 décembre, entre 9 h et 11 h ») ;
- les **associations** et leurs **besoins** (« La Maison Solidaire a besoin de 5 meubles, urgent ») ;
- les **véhicules** (« fourgon de 12 m³, 1 200 kg maximum ») et les **équipes** ;
- les **tournées** : l'ordre de passage chez les donateurs.

![La base de données du socle commun (tables principales). En vert : les tables lues par F01.](diagrammes/base-de-donnees.svg){width=100%}

::: lecture
**Comment lire ce schéma :** chaque boîte représente une table de données. Les lignes montrent comment elles sont reliées. Par exemple, entre `zone` et `association`, le lien « 1 — n » signifie qu'une zone regroupe plusieurs associations, mais qu'une association n'appartient qu'à une seule zone (comme « La Maison Solidaire » dans Paris Nord). Le lot d'objets, au centre, est le point commun utilisé par toutes les features.
:::

**Les règles pour brancher une feature.** Chaque feature possède son propre dossier de code, ses propres tables et son propre écran. Elle lit les données communes, mais ne modifie jamais la structure du socle. Un test automatique vérifie cette règle. Ainsi, cinq personnes peuvent travailler en même temps sans se gêner.

# Comment nous travaillons

Chaque feature suit cinq étapes, dans cet ordre :

| Étape | Ce qu'on fait | C'est fini quand… |
|---|---|---|
| 1. Idée | on décrit le besoin, l'algorithme et les résultats attendus dans une fiche | un autre membre a relu et validé la fiche |
| 2. Serveur | on code l'algorithme et le lien avec les données | le code compile |
| 3. Tests | on vérifie automatiquement chaque règle et chaque cas particulier | tous les tests passent |
| 4. API | on rend la feature accessible par une adresse web | elle fonctionne dans Swagger |
| 5. Écran | on construit l'écran pour l'utilisateur | on peut jouer le scénario du début à la fin |

Chaque feature est développée sur sa propre branche Git. Elle est ensuite relue par un autre membre avant d'être intégrée.

# Ce que chacun a livré en v0.1.0 {#livraison}

<!-- Chaque membre remplit SA partie avec le même plan :
     le besoin (avec un exemple), ce que voit l'utilisateur, comment ça marche (avec un exemple chiffré),
     la complexité, est-ce que ça marche (résultats), les cas particuliers, les tests, les limites, la part de l'IA.
     Phrases courtes, exemples concrets. La part de l'IA doit être la même que dans la fiche. -->

## Le socle commun

Nous avons mis en place la base commune sur laquelle se branchent toutes les features :

- le modèle de données et la base PostgreSQL ;
- l'API de lecture des données et un jeu de démonstration ;
- l'écran de consultation et un espace réservé pour chaque feature ;
- un guide technique pour permettre à toute l'équipe de reprendre ce travail facilement.

## F01 — Prévision de la demande par zone — Mohamed GUEYE

**Le besoin.** Les associations ne demandent pas les mêmes objets toute l'année. En hiver, elles veulent des vêtements chauds. Au printemps, elles cherchent des vélos. Sans anticipation, on collecte de la vaisselle alors que tout le monde attend des manteaux. F01 répond à une question simple : **quelles catégories d'objets seront les plus demandées dans une zone ces prochaines semaines ?**

**Ce que voit l'utilisateur.** Il choisit une zone (par exemple Paris Nord) et un horizon en semaines (par exemple 4). Revive affiche :

- un classement des catégories à collecter en priorité, avec le volume total prévu (mobilier : 33 objets, vêtements : 29…) ;
- le détail semaine par semaine (vêtements : 6,8 puis 7,1 puis 7,3 puis 7,5 objets) ;
- un indicateur précisant, pour chaque catégorie, si la prévision est fiable.

**Comment ça marche, en quatre étapes.**

1. **Reconstituer l'historique.** On additionne toutes les demandes passées des associations de la zone, semaine par semaine. Exemple : « Paris Nord, vêtements : 5 objets la semaine du 2 novembre, 6 la semaine suivante… ».
2. **Détecter la tendance et la saison.** L'algorithme cherche la formule mathématique qui colle le mieux à cet historique. Elle combine un niveau de base, une tendance (hausse ou baisse régulière) et un effet saisonnier (un pic annuel au même moment). C'est une **régression linéaire** : on cherche les paramètres qui minimisent les erreurs de calcul.
3. **Calculer les paramètres.** Cela revient à résoudre un petit système de 4 équations à 4 inconnues avec la méthode du **pivot de Gauss** (vue au lycée, ici automatisée).
4. **Prolonger la formule** sur les semaines à venir. Si le calcul donne un nombre négatif, il est ramené à 0.

**Ce qui se passe quand l'utilisateur clique sur « Prévoir ».**

![Le trajet d'une demande de prévision, de l'écran à la base de données.](diagrammes/f01-parcours.svg){width=70%}

::: lecture
**En résumé :** ce diagramme montre le chemin de la demande (flèches pleines) puis de la réponse (flèches en pointillés). Le **service** joue le rôle de chef d'orchestre : il récupère l'historique dans la base de données (étapes 3 et 4), le transmet à l'algorithme (étape 5), puis renvoie le résultat à l'écran (étapes 7 et 8). L'algorithme est totalement isolé : il ne connaît ni l'écran ni la base de données, ce qui permet de le tester indépendamment.
:::

**Organisation du code (architecture UML).**

Pour garder un code clair et évolutif, la feature sépare d'un côté les **outils de calcul** et de l'autre les **données manipulées**.

![Diagramme de classes UML de F01 : les classes de l'algorithme.](diagrammes/f01-classes.svg){width=85%}

::: lecture
**Ce qu'il faut retenir de ce schéma :**
- Le service pilote l'évaluation de la prévision et le calcul des erreurs (`Metriques`).
- L'interface `Previseur` définit une règle commune : « savoir calculer une prévision ».
- Deux méthodes respectent cette règle (flèches pointillées) : la `RegressionLineaire` et la `MoyenneMobile`. Cette organisation (appelée *patron Stratégie*) permet d'ajouter facilement une nouvelle méthode de calcul plus tard sans modifier le reste du code.
:::

![Diagramme de classes UML de F01 : les données manipulées.](diagrammes/f01-donnees.svg){width=60%}

::: lecture
**Ce qu'il faut retenir de ce schéma :**
- Une `SerieTemporelle` (l'historique semaine par semaine d'une catégorie) sert de point de départ pour produire une `Prevision`.
- Chaque prévision regroupe entre 1 et 12 semaines estimées ainsi qu'un indicateur de fiabilité (symbolisé par le losange noir, qui indique que ces éléments font partie intégrante de la prévision).
- La prévision précise toujours quelle méthode a été retenue parmi les trois possibles (régression, règle simple ou moyenne des autres zones).
:::

**Un exemple à la main.** Prenons un historique de 4 semaines : 10, 12, 14, 16 objets. La demande augmente de 2 objets chaque semaine. L'algorithme trouve la formule « 10 + 2 × numéro de semaine » et prévoit donc **18** pour la semaine suivante. Une règle simple, comme « la moyenne des 4 dernières semaines », aurait prévu 13 : elle prend du retard dès que la demande évolue.

**Comment savoir si la prévision est fiable ?** On réalise un test à l'aveugle. On masque les semaines les plus récentes (20 % de l'historique) et on demande à l'algorithme de les deviner. On compare ensuite sa prévision à la réalité, et on fait le même test avec la règle simple. L'écart moyen s'appelle la **MAE** (*Mean Absolute Error*) : une MAE de 0,5 signifie que l'on se trompe en moyenne d'un demi-objet par semaine.

**Les résultats sur nos données (Paris Nord).**

| Catégorie | Erreur de l'algorithme | Erreur de la règle simple | Conclusion |
|---|---|---|---|
| Vêtements | **0,50** | 2,07 | l'algorithme est 4 fois plus précis : il a anticipé la hausse hivernale |
| Linge de maison | **1,28** | 2,43 | l'algorithme est plus précis |
| Vaisselle | 0,82 | **0,75** | la règle simple suffit : la demande est stable, il n'y a pas de tendance à prévoir |

Ces résultats confirment l'intérêt de l'approche : l'algorithme apporte un vrai gain lorsqu'il existe une tendance ou un effet saisonnier. Quand la demande est stable, la règle simple suffit. L'écran l'indique clairement à l'utilisateur.

**La complexité.** La complexité mesure comment le temps de calcul évolue quand le volume de données augmente. On note $n$ le nombre de semaines d'historique (environ 105), $d$ le nombre d'inconnues de la formule (4), $h$ le nombre de semaines à prévoir et $k$ la fenêtre de la règle simple (4).

| Méthode (écrite par l'étudiant) | Ce qu'elle fait | Complexité |
|---|---|---|
| `Metriques.mae` | calcule l'erreur moyenne | $O(n)$ : une simple boucle sur les semaines |
| `Metriques.rmse` | calcule l'erreur quadratique moyenne | $O(n)$ |
| `MoyenneMobile.prevoir` | applique la règle simple | $O(k)$ : lit uniquement les 4 dernières semaines |
| `SystemeLineaire.resoudre` | résout le pivot de Gauss | $O(d^3)$ : trois boucles imbriquées sur les 4 inconnues |
| `RegressionLineaire.coefficients` | trouve les paramètres de la formule | $O(n \cdot d^2)$ pour cumuler les données, puis $O(d^3)$ pour résoudre |
| `RegressionLineaire.prevoir` | prolonge la formule dans le futur | $O(n \cdot d^2 + d^3)$ pour apprendre, puis $O(d)$ par semaine prévue |
| `EvaluateurTemporel.evaluer` | teste la fiabilité sur les semaines masquées | $O(n \cdot d^2 + d^3)$ : lance une régression, une règle simple, puis compare les erreurs |

**En chiffres :** pour une catégorie, le calcul de la formule demande environ $105 \times 4^2 \approx 1\,700$ opérations, plus $4^3 = 64$ opérations pour le pivot de Gauss. Pour une zone de 5 catégories, cela représente moins de $10\,000$ opérations : la réponse est instantanée. C'est pourquoi la prévision est recalculée à la demande sans avoir besoin d'être stockée en base.

**Les cas particuliers.**

- **Une zone sans historique** (comme Paris Centre, qui n'a aucune association) : on applique la moyenne des prévisions des autres zones.
- **Un historique trop court** (moins de 12 semaines, comme le sport à Paris Sud) : on bascule sur la règle simple, car 12 semaines ne suffisent pas à détecter un cycle annuel.
- **La semaine en cours** : elle est ignorée car elle est incomplète. Le lundi, elle ne contient qu'une seule journée de demandes, ce qui fausserait la tendance.

**Les données utilisées.** Les données de démonstration initiales ne couvraient que quelques jours, ce qui empêchait d'observer des saisons. Nous avons donc **généré deux ans d'historique synthétique** (2 043 demandes) avec des cycles réalistes : plus de vêtements en hiver, plus de vélos au printemps. Ces données sont **simulées** : elles prouvent que l'algorithme fonctionne correctement, mais ne reflètent pas encore la demande réelle du terrain.

**Les tests.** 64 tests automatiques vérifient le bon fonctionnement de F01. Par exemple :
- la série `10, 12, 14, 16` donne bien `18` ;
- une prévision n'est jamais négative, même sur 200 séries aléatoires ;
- une zone inconnue renvoie un message d'erreur explicite ;
- les semaines masquées lors de l'évaluation ne sont jamais visibles par l'algorithme pendant son apprentissage.

**Les limites.**

- Les données sont simulées : on ne peut pas encore garantir la précision sur des données réelles.
- Le modèle ne gère qu'un seul pic saisonnier par an : une catégorie ayant deux pics (printemps et automne) sera moins bien anticipée.
- L'algorithme prévoit uniquement les demandes déclarées par les associations, pas les besoins non exprimés.

**Part de l'IA.** 

| Compétence | Part IA | Plafond | Commentaire |
|---|---|---|---|
| Idéation | 30 % | 30 % | L'idée, l'approche (régression comparée à une baseline), la mesure et les cas limites viennent de la proposition de l'équipe. J'ai décidé d'utiliser les besoins du socle comme historique. L'IA a proposé la modélisation de la saison par sinus et cosinus. |
| Conception | 25 % | 30 % | Respect de l'architecture hexagonale proposée par le template du professeur. L'IA a présenté plusieurs design patterns avec leurs avantages et inconvénients, et j'ai choisi le pattern Strategy. |
| Spécification | 40 % | 40 % | Critères d'acceptation rédigés avec l'aide de l'IA, puis relus, ajustés et validés selon les règles et cas limites de F01. |
| Algorithmique | 25 % | 30 % | Algorithmes déjà étudiés lors de ma licence en informatique ; l'IA a surtout servi à traduire le pseudo-code/Python vers Java. |
| Validation | 30 % | 20 % | Scénario joué de bout en bout et vérifications effectuées ; l'IA a aidé à structurer les jeux de test et contrôles. |
| Code | 75 % | 70 % | Implémentation réalisée avec l'assistance de l'IA, puis relue et adaptée au socle. |
| Tests | 55 % | 60 % | Cas de test définis par moi-même pour cibler les failles et limites du code ; exécution et relecture assurées (avec appui de l'IA pour la mise en forme). |
| CI/CD | 0 % | 80 % | Aucun changement apporté à la chaîne existante. |
| Rédaction | 70 % | 70 % | L'IA a aidé à la rédaction de la Javadoc et des commentaires de code pour faciliter la relecture par l'équipe. |
| Débogage | 60 % | 70 % | Import manquant signalé par l'IA ; builds, échecs et lancement diagnostiqués par moi-même. |

## F02 — Correspondance entre objets et demandes — Camilia SABA

*Section en cours de rédaction (prévue pour la prochaine livraison).*

## F03 — Regroupement géographique des collectes — Jorys KANCEL

*Section en cours de rédaction (prévue pour la prochaine livraison).*

## F04 — Plus court itinéraire entre deux lieux — Sarah METREF

*Section en cours de rédaction (prévue pour la prochaine livraison).*

## F05 — Répartition des objets dans les véhicules — Salekha FALL

*Section en cours de rédaction (prévue pour la prochaine livraison).*

# Annexe : part de l'IA dans l'équipe {#annexe-part-ia}

Ce graphique synthétise la répartition de l'utilisation de l'intelligence artificielle par compétence au sein de l'équipe :

![](part-ia.svg){.araignee}
