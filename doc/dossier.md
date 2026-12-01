---
title: "Revive"
subtitle: "Dossier de projet — M1 MIAGE Apprentissage — v0.1.0"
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

Des particuliers donnent des objets : un canapé, des vêtements, un vieil ordinateur. Des associations en ont besoin. Entre les deux, il faut tout organiser :

- aller chercher les objets chez les donateurs ;
- remplir les camions sans dépasser leur capacité ;
- donner chaque objet à l'association qui en a le plus besoin.

Aujourd'hui, cela se fait souvent à la main, avec des tableaux et des appels téléphoniques. On perd du temps, on fait des trajets inutiles, et on collecte parfois des objets dont personne n'a besoin.

## Ce que fait Revive

Revive est une application web qui aide une structure de réemploi à organiser ses collectes et à redistribuer les objets.

**Exemple.** Le responsable logistique ouvre Revive le lundi matin. Il voit les 18 collectes à faire dans Paris cette semaine. L'application lui indique que les vêtements vont être très demandés à Paris Nord dans les prochaines semaines. Il programme donc en priorité les collectes de vêtements dans cette zone.

## Ce qui est nouveau

- **Revive propose des solutions, pas seulement des listes.** Elle ne se contente pas d'enregistrer des objets et des adresses : elle calcule, par exemple, quelles catégories collecter en priorité ou comment remplir un camion.
- **Revive anticipe.** Elle estime les besoins futurs des associations à partir de leurs demandes passées.
- **Les fonctionnalités se complètent.** Regrouper les adresses proches aide à organiser les tournées ; connaître les besoins aide à répartir les objets.
- **Le projet est utile.** Mieux organiser le réemploi, c'est moins de gaspillage et plus d'objets qui servent.

## Les utilisateurs et ce qu'ils peuvent faire

| Utilisateur | Ce qu'il fait dans Revive |
|---|---|
| Responsable de collecte | enregistre les objets à récupérer et leurs adresses ; regroupe les adresses proches |
| Responsable logistique | prépare les chargements des camions ; organise les tournées ; compare plusieurs plans |
| Responsable d'association | indique les besoins de son association ; consulte l'estimation de ses besoins futurs |

# Les features

Une **feature** est une fonctionnalité complète. Elle touche les quatre parties de l'application : la base de données, le serveur (le « back »), l'API (la porte d'entrée du serveur) et l'écran (le « front »). Chaque feature est faite par **une seule personne** et repose sur **un algorithme identifié**.

| Version | Jorys KANCEL | Salekha FALL | Sarah METREF | Camilia SABA | Mohamed GUEYE |
|---|---|---|---|---|---|
| **v0.1.0** (24/11) | **F03** Regroupement géographique des collectes — *DBSCAN* | **F05** Répartition des objets dans les véhicules — *First Fit Decreasing* | **F04** Plus court itinéraire entre deux lieux — *Dijkstra / A\** | **F02** Correspondance entre objets et demandes — *algorithme hongrois* | **F01** Prévision de la demande par zone — *régression linéaire* |
| **v0.2.0** (08/12) | | | | | |
| **v1.0.0** (19/01) | | | | | |

Chaque feature a sa fiche détaillée dans [`doc/features/`](https://github.com/Moh-svg04/reUseAi-projet-m1-miage/tree/main/doc/features).

# Comment l'application est construite

```text
  Écran (navigateur)  ──►  API  ──►  Serveur  ──►  Base de données
     HTML, JavaScript      /api/v1    Java 21        PostgreSQL
```

- **L'écran** affiche les données et envoie les demandes de l'utilisateur.
- **L'API** reçoit ces demandes. Par exemple, `GET /api/v1/previsions?zoneId=1&horizon=4` demande la prévision de la zone 1 pour 4 semaines.
- **Le serveur** fait les calculs (les algorithmes).
- **La base de données** garde les informations : collectes, objets, associations, besoins…

| Partie | Technologie |
|---|---|
| Écran | HTML, CSS, JavaScript, sans outil supplémentaire |
| API | Spring Boot 4, documentée dans Swagger (une page web pour tester chaque route) |
| Serveur | Java 21, organisé en « architecture hexagonale » : les calculs sont séparés de la base de données et de l'API, ce qui permet de les tester seuls |
| Base de données | PostgreSQL ; chaque changement de structure est un script numéroté (Flyway) |
| Qualité | tests automatiques (JUnit), vérifiés à chaque envoi de code (intégration continue GitHub) |

## Le socle commun

Avant de coder les features, nous avons construit un **socle commun** : la partie de l'application que toutes les features partagent.

**Pourquoi ?** Sans socle, chacun aurait créé sa propre table « objets » ou sa propre classe « véhicule ». Les features n'auraient pas pu fonctionner ensemble.

**Ce qu'il contient.** L'élément central est le **lot d'objets** : un groupe d'objets identiques, par exemple « 4 chaises en bois en bon état, 16 kg ». Autour de lui :

- les **collectes** : où et quand aller chercher les lots (« 12 rue Ordener, lundi 8 décembre, entre 9 h et 11 h ») ;
- les **associations** et leurs **besoins** (« La Maison Solidaire a besoin de 5 meubles, urgent ») ;
- les **véhicules** (« fourgon de 12 m³, 1 200 kg maximum ») et les **équipes** ;
- les **tournées** : l'ordre de passage chez les donateurs.

![La base de données du socle commun (tables principales). En vert : les tables lues par F01.](diagrammes/base-de-donnees.svg){width=100%}

::: lecture
Chaque boîte est une table. Les lignes indiquent les liens, avec leur nombre : « 1 — n » entre `zone` et `association` veut dire qu'une zone contient plusieurs associations, et qu'une association appartient à une seule zone. Par exemple, l'association « La Maison Solidaire » est dans la zone Paris Nord et exprime plusieurs besoins (« 5 meubles », « 30 couverts »…). Le lot d'objets, au centre, est l'élément que toutes les features partagent.
:::

**Les règles pour brancher une feature.** Chaque feature a son propre dossier de code, ses propres tables et son propre écran. Elle lit les données communes, mais ne modifie pas la structure du socle. Un test automatique vérifie cette règle. Ainsi, cinq personnes peuvent travailler en même temps sans se gêner.

# Comment nous travaillons

Chaque feature suit cinq étapes, dans cet ordre :

| Étape | Ce qu'on fait | C'est fini quand… |
|---|---|---|
| 1. Idée | on décrit le besoin, l'algorithme et les résultats attendus dans une fiche | un autre membre a relu et validé la fiche |
| 2. Serveur | on code l'algorithme et le lien avec les données | le code compile |
| 3. Tests | on vérifie automatiquement chaque règle et chaque cas particulier | tous les tests passent |
| 4. API | on rend la feature accessible par une adresse web | elle fonctionne dans Swagger |
| 5. Écran | on construit l'écran pour l'utilisateur | on peut jouer le scénario du début à la fin |

Chaque feature est développée sur sa propre branche Git, puis relue par un autre membre avant d'être intégrée.

# Notre usage de l'IA

**Notre règle : l'IA aide, mais c'est nous les auteurs.** Tout ce que nous livrons doit être compris par son auteur, qui doit pouvoir l'expliquer et le refaire.

| Activité | Ce que fait l'IA | Ce que fait l'étudiant |
|---|---|---|
| Idée et organisation du code | critique, propose des options | choisit, justifie, écrit la fiche |
| Algorithme | explique, relit, signale les oublis | écrit le cœur de l'algorithme |
| Code technique | peut écrire un premier jet | relit chaque ligne, l'adapte |
| Tests | suggère des cas | choisit les cas particuliers, vérifie que les tests détectent les erreurs |
| Documentation | aide à rédiger | vérifie que tout est exact |

Pour chaque feature, nous mesurons honnêtement la part de l'IA (voir la section suivante et l'annexe).

# Ce que chacun a livré en v0.1.0 {#livraison}

<!-- Chaque membre remplit SA partie avec le même plan :
     le besoin (avec un exemple), ce que voit l'utilisateur, comment ça marche (avec un exemple chiffré),
     la complexité, est-ce que ça marche (résultats), les cas particuliers, les tests, les limites, la part de l'IA.
     Phrases courtes, exemples concrets. La part de l'IA doit être la même que dans la fiche. -->

## Le socle commun — Mohamed GUEYE

J'ai mis en place la base sur laquelle se branchent toutes les features : le modèle commun, la base de données, l'API de lecture des données, un jeu de données de démonstration, l'écran de consultation et une place réservée pour chaque feature. J'ai aussi écrit un guide pour que l'équipe puisse reprendre ce travail.

**Part de l'IA.** Le socle a été **très majoritairement écrit par l'IA**, à partir de nos documents (dossier de lancement, liste des features). Mon rôle : définir le besoin, relire, tout compiler et tester sur ma machine, et organiser l'intégration sur GitHub. Le socle n'est pas une feature : il ne compte pas comme « ma feature ».

## F01 — Prévision de la demande par zone — Mohamed GUEYE

**Le besoin.** Les associations ne demandent pas les mêmes objets toute l'année. En hiver, elles veulent des vêtements chauds. Au printemps, des vélos. Si on ne le prévoit pas, on collecte de la vaisselle alors que tout le monde attend des manteaux. F01 répond à une question simple : **quelles catégories d'objets seront demandées dans une zone ces prochaines semaines ?**

**Ce que voit l'utilisateur.** Il choisit une zone (par exemple Paris Nord) et un nombre de semaines (par exemple 4). Revive affiche :

- un classement des catégories à collecter en priorité, avec la demande totale prévue (mobilier : 33 objets, vêtements : 29…) ;
- le détail semaine par semaine (vêtements : 6,8 puis 7,1 puis 7,3 puis 7,5 objets) ;
- pour chaque catégorie, si la prévision est fiable ou non.

**Comment ça marche, en quatre étapes.**

1. **On reconstitue l'historique.** On reprend toutes les demandes passées des associations de la zone et on les additionne semaine par semaine. Exemple : « Paris Nord, vêtements : 5 objets la semaine du 2 novembre, 6 la semaine suivante… ».
2. **On cherche la tendance et la saison.** L'algorithme trouve la formule qui colle le mieux à l'historique : un niveau de base, plus une tendance (la demande monte ou baisse doucement), plus une saison (un pic chaque année au même moment). C'est une **régression linéaire** : on cherche les nombres qui rendent les erreurs les plus petites possible.
3. **On calcule ces nombres.** Cela revient à résoudre un petit système de 4 équations à 4 inconnues, avec la méthode du **pivot de Gauss** (celle qu'on apprend au lycée, programmée).
4. **On prolonge la formule** sur les semaines à venir. Une prévision négative est remplacée par 0.

**Ce qui se passe quand l'utilisateur clique sur « Prévoir ».**

![Le trajet d'une demande de prévision, de l'écran à la base de données.](diagrammes/f01-parcours.svg){width=70%}

::: lecture
Les flèches pleines sont la demande qui part ; les flèches en pointillés sont la réponse qui revient. Le service est le chef d'orchestre : il récupère les demandes passées dans le socle (étapes 3 et 4), les donne à l'algorithme (étape 5) et renvoie le résultat à l'écran (étapes 7 et 8). L'algorithme ne connaît ni la base de données ni l'écran : on peut donc le tester seul.
:::

**Les classes du code : l'algorithme.**

![Diagramme de classes UML de F01 : les classes de l'algorithme.](diagrammes/f01-classes.svg){width=85%}

::: lecture
Chaque boîte est une classe Java, avec ses méthodes principales. Les flèches pleines veulent dire « utilise » : le service utilise l'évaluateur, qui utilise les métriques. La flèche en pointillés à triangle blanc veut dire « implémente » : `RegressionLineaire` et `MoyenneMobile` sont deux façons différentes de répondre à la même question, définie par l'interface `Previseur` (« donne-moi une prévision »). Le service peut donc les utiliser et les comparer de la même manière : c'est le **patron de conception Stratégie**. Pour ajouter une troisième méthode de prévision, il suffirait d'ajouter une classe, sans modifier le reste.
:::

**Les classes du code : les données.**

![Diagramme de classes UML de F01 : les données manipulées.](diagrammes/f01-donnees.svg){width=60%}

::: lecture
Une série (les demandes d'une catégorie, semaine par semaine) sert à calculer une prévision. Le losange noir veut dire « est composé de » : une prévision contient de 1 à 12 semaines prévues et, quand c'est possible, une évaluation de sa fiabilité. La méthode utilisée est l'une des trois valeurs de l'énumération : régression, règle simple, ou moyenne des autres zones.
:::

**Un exemple à la main.** Un historique de 4 semaines : 10, 12, 14, 16 objets. La demande augmente de 2 chaque semaine. L'algorithme trouve la formule « 10 + 2 × numéro de semaine » et prévoit donc **18** pour la semaine suivante. Une règle simple, « la moyenne des 4 dernières semaines », aurait prévu 13 : elle prend du retard dès que la demande change.

**Comment savoir si la prévision est fiable ?** On fait un test honnête. On cache les semaines les plus récentes (20 % de l'historique). On fait prévoir l'algorithme sans les voir. Puis on compare sa prévision à ce qui s'est vraiment passé. On fait la même chose avec la règle simple. L'erreur moyenne s'appelle la **MAE** : une MAE de 0,5 veut dire « on se trompe en moyenne d'un demi-objet par semaine ».

**Les résultats sur nos données (Paris Nord).**

| Catégorie | Erreur de l'algorithme | Erreur de la règle simple | Conclusion |
|---|---|---|---|
| Vêtements | **0,50** | 2,07 | l'algorithme est 4 fois plus précis : il a vu venir la hausse de l'hiver |
| Linge de maison | **1,28** | 2,43 | l'algorithme gagne |
| Vaisselle | 0,82 | **0,75** | la règle simple suffit : la demande ne change pas, il n'y a rien à prévoir |

C'est le résultat attendu : l'algorithme est utile quand il y a une saison ou une tendance, et inutile quand la demande est stable. L'écran l'indique clairement à l'utilisateur.

**La complexité.** La complexité dit comment le temps de calcul grandit quand les données grandissent. On note n le nombre de semaines d'historique (environ 105), d le nombre d'inconnues de la formule (4), h le nombre de semaines à prévoir, k la taille de la fenêtre de la règle simple (4).

| Méthode (écrite par l'étudiant) | Ce qu'elle fait | Complexité |
|---|---|---|
| `Metriques.mae` | erreur moyenne | O(n) : une boucle sur les semaines |
| `Metriques.rmse` | erreur quadratique moyenne | O(n) |
| `MoyenneMobile.prevoir` | règle simple | O(k) : on ne lit que les 4 dernières semaines |
| `SystemeLineaire.resoudre` | pivot de Gauss | O(d³) : trois boucles imbriquées sur les 4 inconnues |
| `RegressionLineaire.coefficients` | trouve la formule | O(n·d²) pour additionner les données, puis O(d³) pour résoudre |
| `RegressionLineaire.prevoir` | prolonge la formule | O(n·d² + d³) pour apprendre, puis O(d) par semaine prévue |
| `EvaluateurTemporel.evaluer` | test sur les semaines cachées | O(n·d² + d³) : une régression, une règle simple, puis les erreurs |

**En chiffres** : pour une catégorie, apprendre la formule demande environ 105 × 4² ≈ 1 700 opérations, plus 4³ = 64 pour le pivot de Gauss. Pour une zone de 5 catégories, cela fait moins de 10 000 opérations : la réponse est instantanée. C'est pour cela que la prévision est recalculée à chaque demande, sans être enregistrée.

**Les cas particuliers.**

- **Une zone sans historique** (Paris Centre n'a aucune association) : on prend la moyenne des prévisions des autres zones.
- **Un historique trop court** (moins de 12 semaines, comme le sport à Paris Sud) : on utilise la règle simple, car 12 semaines ne suffisent pas à reconnaître une saison.
- **La semaine en cours** : on l'ignore, car elle n'est pas finie. Le lundi, elle ne contient qu'une journée de demandes, ce qui fausserait le calcul.

**Les données utilisées.** Nos données de démonstration ne couvraient que quelques jours : impossible d'y voir une saison. Nous avons donc **fabriqué deux ans d'historique** (2 043 demandes), avec des saisons réalistes : plus de vêtements en hiver, plus de vélos au printemps. Ces données sont **inventées** : elles prouvent que l'algorithme marche, pas qu'il prévoit la vraie demande.

**Les tests.** 64 tests automatiques vérifient F01. Exemples : la série 10, 12, 14, 16 donne bien 18 ; une prévision n'est jamais négative, même sur 200 séries tirées au hasard ; une zone inconnue renvoie une erreur claire ; les semaines cachées ne sont jamais montrées à l'algorithme pendant l'apprentissage.

**Les limites.**

- Les données sont inventées : on ne peut pas annoncer de précision réelle.
- La formule ne connaît qu'un pic par an : une catégorie avec deux pics (printemps et automne) serait mal prévue.
- On prévoit les demandes exprimées par les associations, pas les besoins qu'elles n'ont pas déclarés.

**Part de l'IA.** J'ai écrit moi-même les 7 méthodes du cœur de l'algorithme, après avoir fait le calcul du pivot de Gauss à la main. L'IA a rédigé la fiche, écrit les tests, le lien avec les données, l'API et l'écran ; j'ai tout relu, lancé et vérifié dans l'application.

| Compétence | Part de l'IA | Plafond | En une phrase |
|---|---|---|---|
| Idée | 40 % ⚠️ | 30 % | l'idée venait de la liste de l'équipe ; j'ai choisi d'utiliser les demandes passées des associations ; l'IA a précisé la saison et le découpage par semaine |
| Organisation du code | 60 % ⚠️ | 30 % | l'IA a proposé les classes ; j'ai décidé de ne pas modifier le socle et d'ignorer la semaine en cours |
| Règles précises | 60 % ⚠️ | 40 % | l'IA a rédigé les règles ; je les ai vérifiées dans l'application |
| Algorithme | 35 % ⚠️ | 30 % | j'ai écrit les 7 méthodes ; l'IA m'a donné les étapes |
| Vérification | 60 % ⚠️ | 20 % | j'ai joué le scénario et interprété les résultats ; l'IA a préparé les vérifications |
| Code | 85 % ⚠️ | 70 % | environ 120 lignes écrites par moi, 1 500 par l'IA |
| Tests | 95 % ⚠️ | 60 % | les tests ont été écrits par l'IA ; je les ai utilisés pour valider mon code |
| Intégration continue | 0 % | 80 % | rien de modifié |
| Rédaction | 90 % ⚠️ | 70 % | fiche rédigée par l'IA, relue par moi |
| Débogage | 50 % | 70 % | problèmes résolus à deux |

**Pour la prochaine feature**, j'écrirai la fiche et la liste des tests moi-même, avant de demander de l'aide à l'IA.

## F02 — Correspondance entre objets et demandes — Camilia SABA

*Même plan à compléter, avec un petit exemple de 3 lots et 3 besoins résolu par l'algorithme hongrois.*

## F03 — Regroupement géographique des collectes — Jorys KANCEL

*Même plan à compléter : le besoin, ce que voit l'utilisateur, comment ça marche (avec un exemple chiffré du DBSCAN et un schéma), la complexité, les résultats, les cas particuliers, les tests, les limites, la part de l'IA.*

Déjà réalisé : l'écran **« Carte »**, qui affiche les collectes et les dépôts sur une carte de Paris.

## F04 — Plus court itinéraire entre deux lieux — Sarah METREF

*Même plan à compléter, avec un exemple de trajet entre un dépôt et une collecte, et un schéma du graphe.*

## F05 — Répartition des objets dans les véhicules — Salekha FALL

**Le besoin.** *à compléter, avec un exemple (« 12 lots à charger, 2 camionnettes de 700 kg… »)*

*Conseil : ajouter un schéma simple (le parcours d'une demande et le diagramme de classes), comme pour F01, dans `doc/diagrammes/`.*

**Ce que voit l'utilisateur.** *à compléter*

**Comment ça marche.** *à compléter, avec un exemple chiffré du First Fit Decreasing*

**La complexité.** *à compléter, avec les chiffres de nos données*

**Est-ce que ça marche ?** *à compléter : résultats sur les données de démonstration*

**État.** *À préciser : la génération du plan de chargement présente encore une erreur.*

**Tests, limites, part de l'IA.** *à compléter (même tableau que dans la fiche)*

# Annexe : part de l'IA dans l'équipe {#annexe-part-ia}

![](part-ia.svg){.araignee}

Ce graphique résume la part de l'IA pour toute l'équipe, compétence par compétence. Les valeurs sont dans `doc/part-ia.json` et sont mises à jour à chaque livraison.

**Ce que nous avons appris en v0.1.0.** Pour livrer le socle et F01 à temps, nous avons dépassé nos plafonds sur plusieurs compétences, surtout l'idée, les tests et la rédaction. Pour la v0.2.0, chaque auteur écrira sa fiche et sa liste de tests avant toute aide de l'IA, et écrira son algorithme à partir du seul principe.
