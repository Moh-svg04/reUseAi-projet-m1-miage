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
| **v0.2.0** (08/12) | | | | **F06** Optimisation d'une tournée multi-étapes — *plus proche voisin + 2-opt* | |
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


# Ce que chacun a livré en v0.1.0 {#livraison}

<!-- Chaque membre remplit SA partie avec le même plan :
     le besoin (avec un exemple), ce que voit l'utilisateur, comment ça marche (avec un exemple chiffré),
     la complexité, est-ce que ça marche (résultats), les cas particuliers, les tests, les limites, la part de l'IA.
     Phrases courtes, exemples concrets. La part de l'IA doit être la même que dans la fiche. -->

## Le socle commun 

On a mis en place la base sur laquelle se branchent toutes les features : le modèle commun, la base de données, l'API de lecture des données, un jeu de données de démonstration, l'écran de consultation et une place réservée pour chaque feature. J'ai aussi écrit un guide pour que l'équipe puisse reprendre ce travail.

## F01 — Prévision de la demande par zone — Mohamed GUEYE

::: enbref
F01 prévoit, pour une zone de Paris, **quels objets les associations vont demander** dans les prochaines semaines. Elle s'appuie sur deux ans de demandes passées et repère la tendance et les saisons (plus de manteaux en hiver). Sur nos données, elle se trompe **4 fois moins** qu'une simple moyenne quand la demande varie avec la saison.
:::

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

### Ce qui se passe quand l'utilisateur clique sur « Prévoir »

![Le trajet d'une demande de prévision, de l'écran à la base de données.](diagrammes/f01-parcours.svg){width=80%}

::: lecture
Les flèches pleines sont la demande qui part ; les flèches en pointillés sont la réponse qui revient. Le service est le chef d'orchestre : il récupère les demandes passées dans le socle (étapes 3 et 4), les donne à l'algorithme (étape 5) et renvoie le résultat à l'écran (étapes 7 et 8). L'algorithme ne connaît ni la base de données ni l'écran : on peut donc le tester seul.
:::

### Les pièces de l'algorithme

![Qui fait quoi dans F01. En petit : le nom de la classe Java correspondante.](diagrammes/f01-pieces.svg){width=90%}

::: lecture
On lit de haut en bas. Le chef d'orchestre fait travailler trois pièces, dans l'ordre : il reconstitue l'historique, fait la prévision, puis juge si elle est fiable. La règle simple (en orange) sert deux fois : elle remplace l'algorithme quand l'historique est trop court, et elle sert de point de comparaison pour juger la fiabilité. Chaque pièce fait une seule chose, ce qui permet de la tester seule.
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

**En résumé : la réponse est instantanée.** Pour une catégorie, apprendre la formule demande environ 105 × 4² ≈ 1 700 opérations, plus 4³ = 64 pour le pivot de Gauss. Pour une zone de 5 catégories, cela fait moins de 10 000 opérations. C'est pour cela que la prévision est recalculée à chaque demande, sans être enregistrée.

Le détail, méthode par méthode, pour les lecteurs qui connaissent la notation O(…) :

| Méthode (écrite par l'étudiant) | Ce qu'elle fait | Complexité |
|---|---|---|
| `Metriques.mae` | erreur moyenne | O(n) : une boucle sur les semaines |
| `Metriques.rmse` | erreur quadratique moyenne | O(n) |
| `MoyenneMobile.prevoir` | règle simple | O(k) : on ne lit que les 4 dernières semaines |
| `SystemeLineaire.resoudre` | pivot de Gauss | O(d³) : trois boucles imbriquées sur les 4 inconnues |
| `RegressionLineaire.coefficients` | trouve la formule | O(n·d²) pour additionner les données, puis O(d³) pour résoudre |
| `RegressionLineaire.prevoir` | prolonge la formule | O(n·d² + d³) pour apprendre, puis O(d) par semaine prévue |
| `EvaluateurTemporel.evaluer` | test sur les semaines cachées | O(n·d² + d³) : une régression, une règle simple, puis les erreurs |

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

**Part de l'IA.** 

| Compétence | Part IA | Plafond | Commentaire |
|--------------|---------|---------|----------------------------------------------------|
| Idéation | 30 % | 30 % | L'idée, l'approche (régression comparée à une baseline), la mesure et les cas limites viennent de la proposition de l'équipe. J'ai décidé d'utiliser les besoins du socle comme historique. L'IA a proposé la modélisation de la saison par sinus et cosinus. |
| Conception | 25 %  | 30 % |Respect de l'architecture hexagonale proposé par le template du prof. L'IA m'a proposé plusieurs design patterns avec les pour et les contre et j'ai choisi le pattern Strategy.  |
| Spécification | 40 %  | 40 % | Critères d'acceptation rédigés avec l'aide de l'IA, puis relus, ajustés et validés selon les règles et cas limites de F01. |
| Algorithmique | 25% | 30 % | Ce sont des algorithme que j'ai eu a mettre en place lors de ma licence en informatique l'IA a  surtout servi a passer de pseudo code / python -> java  |
| Validation | 30 % | 20 % | Scénario joué de bout en bout et vérifications effectuées ; l'IA a aidé à structurer les jeux de test et contrôles. |
| Code | 75 %  | 70 % |  |
| Tests | 55 %  | 60 % | Les cas de test ont été définis par moi-même pour identifier les potentielles failles et les limites du code ; exécution et relecture assurées (avec appui de l'IA pour la rédaction/mise en forme)  |
| CI/CD | 0 % | 80 % | pas de changement |
| Rédaction | 70 % | 70 % | l'IA a beaucoup aidé à la rédaction notamment de la java doc des commentaires de codes pour faciliter la relecture par mes collègues  |
| Débogage | 60 % | 70 % | import manquant signalé par l'IA ; builds, échecs et lancement diagnostiqués par moi même  |

## F02 — Correspondance entre objets et demandes — Camilia SABA

::: enbref
F02 décide **à quelle association donner chaque lot d'objets** en stock. Parmi toutes les combinaisons possibles, elle choisit celle qui sert le mieux l'ensemble des associations : d'abord les plus urgentes, puis les plus proches. Le responsable voit le plan dans un tableau et sur une carte, puis il le valide ou l'annule.
:::

**Le besoin.** Revive a des lots en stock (14 pulls, une table basse, 18 verres…). Des associations expriment des besoins (« 40 vêtements avant le 15 décembre », « 5 meubles »…). À la main, on donne chaque lot à l'association qui semble la meilleure sur le moment. Mais quand plusieurs lots visent les mêmes associations, un bon choix pour un lot peut en bloquer un bien meilleur pour un autre. F02 répond à une question simple : **quel lot donner à quelle association pour servir au mieux tout le monde ?**

**Ce que voit l'utilisateur.** Il ouvre F02 et clique sur **Calculer un plan**. Revive affiche :

- le tableau des attributions : lot, association, besoin, distance, coût et son détail ;
- les lots qui n'ont trouvé aucune association, en gris ;
- une carte, avec un trait de chaque lot vers son association ;
- deux boutons : **Valider** (les lots passent au statut « affecté ») et **Annuler** (rien ne change).

**Comment ça marche, en trois étapes.**

1. **On garde ce qui peut être donné.** Ce sont les lots en stock, sauf ceux à réparer ou hors d'usage, et les besoins ouverts dont la date limite n'est pas passée. Un lot va en entier à un seul besoin, de la même catégorie.
2. **On donne un coût à chaque paire (lot, besoin)**, entre 0 (idéal) et 1 (mauvais). Il mélange trois critères : 50 % pour la priorité du besoin, 30 % pour la distance (rapportée à 20 km), 20 % pour le délai avant la date limite.
3. **On cherche la meilleure combinaison** avec l'**algorithme hongrois**. Parmi toutes les façons de donner chaque lot à un besoin différent, il trouve celle dont le coût total est le plus petit, sans avoir à les essayer toutes.

**Un exemple chiffré (calcul du 30 novembre 2026).** Les 14 pulls ont été donnés rue du Commerce (15e). Deux associations veulent des vêtements :

| Association | Priorité | Distance | Date limite | Coût |
|---|---|---|---|---|
| Les Petits Pas | 1, urgent → 0 | 4,7 km → 0,23 | dans 15 jours → 0,24 | 0,5 × 0 + 0,3 × 0,23 + 0,2 × 0,24 = **0,12** |
| Seconde Chance | 2 → 0,25 | 8,1 km → 0,40 | aucune → 1 | 0,5 × 0,25 + 0,3 × 0,40 + 0,2 × 1 = 0,45 |

Les pulls vont donc aux Petits Pas : l'association est plus urgente, plus proche, et sa date limite approche.

**Pourquoi pas une méthode plus simple ?** Trois lots, trois besoins, avec ces coûts :

|  | B1 | B2 | B3 |
|---|---|---|---|
| **L1** | 1 | 2 | 9 |
| **L2** | 2 | 9 | 9 |
| **L3** | 9 | 9 | 3 |

La méthode simple, « chaque lot prend à son tour le besoin libre le moins cher », donne L1→B1 (1), L2→B2 (9), L3→B3 (3) : total **13**. L'algorithme hongrois trouve L1→B2, L2→B1, L3→B3 : total **7**. L1 avait une bonne solution de repli (B2), alors que L2 n'avait que B1. Prendre B1 tout de suite était une erreur que la méthode simple ne voit pas.

**Comment fonctionne l'algorithme hongrois.**

1. On range les coûts dans un tableau carré : une ligne par lot, une colonne par besoin. On complète par des cases à 0. Une paire interdite (catégories différentes) reçoit un coût très élevé.
2. On soustrait le plus petit nombre de chaque ligne, puis de chaque colonne. Des zéros apparaissent. La meilleure combinaison ne change pas, car chaque combinaison prend une case par ligne : toutes baissent d'autant.
3. On cherche un zéro par ligne et par colonne. S'il en manque, on ajuste le tableau avec le plus petit nombre non couvert, et on recommence.
4. Les zéros retenus donnent la meilleure combinaison.

**Les résultats sur nos données de démonstration.** Les 4 lots en stock trouvent tous une association :

| Lot | Association | Distance | Coût |
|---|---|---|---|
| Tablettes tactiles (×2) | Connexions Pour Tous | 6,5 km | 0,30 |
| Pulls en laine (×14) | Les Petits Pas | 4,7 km | 0,12 |
| Table basse (×1) | Toit Partagé | 4,5 km | 0,20 |
| Verres à eau (×18) | La Maison Solidaire | 7,0 km | 0,56 |

Après validation, les 4 lots passent « affecté ». Aucun besoin n'est entièrement couvert, car les lots sont plus petits que les demandes : les besoins restent ouverts pour un prochain calcul. Dans la démonstration, chaque lot est seul dans sa catégorie, donc la méthode simple ferait aussi bien. La concurrence entre lots est démontrée par les tests ; une démonstration avec 3 lots de mobilier est prévue.

**La complexité.** On note n le plus grand des deux nombres : nombre de lots ou nombre de besoins.

**En résumé : la réponse est instantanée.** Sur la démonstration, n = 13 (4 lots, 13 besoins), soit au pire environ 13⁴ ≈ 28 600 opérations. Essayer toutes les combinaisons demanderait 13! ≈ 6 milliards de cas.

| Méthode | Ce qu'elle fait | Complexité |
|---|---|---|
| `CalculateurCout.cout` | coût d'une paire (lot, besoin) | O(1) |
| `Apparieur.apparier` | filtre, construit le tableau des coûts, traduit le résultat | O(lots × besoins), plus l'algorithme |
| `AlgorithmeHongrois.reduire` | soustrait les minimums des lignes et des colonnes | O(n²) |
| `AlgorithmeHongrois.resoudre` | algorithme hongrois, méthode par étapes | O(n⁴) dans cette version simple ; O(n³) en version optimisée |

**Les cas particuliers.**

- **Un lot sans besoin de sa catégorie** : il apparaît « non attribué », en gris.
- **Un lot à réparer ou hors d'usage** : il n'est jamais proposé (la réparation relève de F10).
- **Un besoin dont la date limite est passée** : il est ignoré. Un besoin sans date limite compte comme « pas urgent ».
- **Rien à attribuer** : le plan est vide, sans erreur.
- **Valider un plan déjà validé**, ou dont un lot n'est plus en stock : un message d'erreur s'affiche et rien n'est modifié.
- **Une égalité de coût** : on départage par numéro, pour que le résultat soit toujours le même.

**Les tests.** 55 tests automatiques vérifient F02 et couvrent 99 % de son code. Exemples : l'exemple à la main donne bien 7 ; sur 300 tableaux tirés au hasard, l'algorithme trouve toujours le même coût que l'essai de toutes les combinaisons ; un lot à réparer n'apparaît jamais ; valider deux fois le même plan renvoie une erreur. Un test échoue bien quand on casse volontairement l'algorithme, et le scénario complet a été joué dans l'application.

**Les limites.**

- Un besoin reçoit au plus un lot par plan : un gros besoin (40 vêtements) peut demander plusieurs calculs.
- La distance est à vol d'oiseau, pas par la route. F04 pourrait fournir la distance routière.
- Une catégorie ne peut pas en remplacer une autre (du linge pour des vêtements) : piste d'amélioration.
- La taille du lot n'entre pas dans le coût : un petit lot peut aller à une grosse demande.

**Part de l'IA.** 

| Compétence | Part IA | Plafond | Commentaire |
|--------------|---------|---------|----------------------------------------------------|
| Idéation | 50 %  | 30 % | L'IA a posé les questions et proposé des options ; j'ai choisi. Mes idées : catégories substituables (gardées pour plus tard), retirer l'écart de quantité, ajouter la date limite, afficher les lots non attribués. |
| Conception | 50 %  | 30 % | Mes premières décisions ont souvent suivi l'IA. Les suivantes sont mes choix : table des lots non attribués, distance fixe de 20 km, délai relatif, méthode par étapes, tableau et carte. Les classes ont été dessinées par l'IA. |
| Spécification | 45 %  | 40 % | J'ai écrit les critères d'acceptation, corrigés à la marge, et choisi le comportement dans les cas limites. |
| Algorithmique | 75 %  | 30 % | J'ai déroulé à la main la méthode simple et l'optimale (13 contre 7), choisi la méthode par étapes et écrit l'étape 1. L'IA a écrit les étapes suivantes et l'assemblage, à ma demande. |
| Validation | 30 %  | 20 % | Fiche validée par un membre de l'équipe ; scénario joué dans l'application. |
| Code | 95 %  | 70 % | Premier jet de l'IA (base de données, serveur, API, écran, carte), relu par moi. |
| Tests | 80 %  | 60 % | Tests écrits par l'IA. Les cas limites et l'exemple 3×3 viennent de moi ; j'ai vérifié qu'un test échoue quand on casse l'algorithme. |
| CI/CD | 0 % | 80 % | pas de changement |
| Rédaction | 85 %  | 70 % | Fiche et section rédigées par l'IA à partir de mes décisions et formulations. |
| Débogage | 80 %  | 70 % | L'IA a corrigé mon premier essai de l'étape 1, puis j'ai écrit la partie sur les colonnes. |

## F03 — Regroupement géographique des collectes — Jorys KANCEL

::: enbref
F03 **regroupe automatiquement les collectes proches les unes des autres**. Les adresses voisines forment des zones colorées sur une carte ; les adresses trop isolées sont signalées à part. Elle utilise l'algorithme **DBSCAN**, qui forme des groupes là où les points sont serrés.
:::

**Le besoin.** Chaque semaine, des particuliers proposent des dons à différentes adresses dans Paris. Si l'on planifie les passages dans l'ordre d'enregistrement, un camion risque de traverser plusieurs fois la ville pour des collectes pourtant voisines. F03 répond à une question simple : **quelles collectes sont assez proches pour être faites ensemble, et lesquelles sont isolées ?** Elle prépare le terrain avant le calcul des itinéraires (F04) et le chargement des camions (F05).

**Ce que voit l'utilisateur.** Le responsable de collecte ouvre l'écran F03 :

1. **À l'ouverture**, une carte affiche toutes les collectes à planifier, en vert. Un clic sur un point montre son adresse.
2. **En cliquant sur « Activer le regroupement »**, les collectes d'une même zone prennent la même couleur (Zone n° 1, Zone n° 2…). Les points isolés apparaissent en gris. Sous la carte, une liste détaille chaque zone, avec ses collectes triées par jour puis par créneau.
3. **En cliquant sur « Revenir aux points bruts »**, la carte revient à l'affichage de départ, sans nouveau calcul.

**Comment ça marche, en quatre étapes.**

1. **On récupère les collectes à planifier**, chacune avec sa position GPS (latitude, longitude).
2. **On repère les points « noyaux ».** Pour chaque collecte, on calcule la distance à vol d'oiseau vers les autres. Si une collecte a au moins 2 voisines à moins de 1,5 km, c'est un **point noyau** : elle ouvre une zone.
3. **On étend chaque zone de proche en proche.** Les voisins d'un point noyau rejoignent sa zone. Si un voisin est lui-même un point noyau, ses propres voisins rejoignent aussi la zone, et ainsi de suite.
4. **On met à part les points isolés.** Une collecte qui n'est proche d'aucun point noyau est classée « isolée ».

### Ce qui se passe quand l'utilisateur clique sur « Activer le regroupement »

![Le trajet d'une demande de regroupement, de l'écran aux données du socle.](diagrammes/f03-parcours.svg){width=75%}

::: lecture
Les flèches pleines sont la demande ; les pointillés, la réponse. Le service lit les collectes à planifier dans le socle (étape 3), les donne à DBSCAN (étapes 4 et 5), puis renvoie les zones à l'écran, qui colorie la carte. L'algorithme ne connaît ni la base ni l'écran : on peut le tester seul.
:::

### Les pièces de l'algorithme

![Qui fait quoi dans F03. En petit : le nom de la classe Java correspondante.](diagrammes/f03-pieces.svg){width=80%}

::: lecture
Le chef d'orchestre applique les réglages (rayon de 1,5 km, au moins 2 points) et lance l'algorithme, qui produit le résultat : des zones numérotées et une liste de points isolés. L'algorithme ne modifie jamais les collectes du socle : il tient à part sa propre liste de « déjà vu ».
:::

**Un exemple à la main.** Quatre collectes, avec les réglages par défaut (1,5 km, 2 points) :

| Collecte | Quartier | Distance de Châtelet | Distance d'Hôtel de Ville | Résultat |
|---|---|---|---|---|
| COL-01 | Châtelet | 0 km | 0,43 km | Zone n° 1 (point noyau) |
| COL-02 | Hôtel de Ville | 0,43 km | 0 km | Zone n° 1 (point noyau) |
| COL-03 | Bastille | 1,72 km | 1,29 km | Zone n° 1 (rattachée par Hôtel de Ville) |
| COL-04 | La Défense | 8,80 km | 9,15 km | isolée |

Bastille est à 1,72 km de Châtelet : seule avec Châtelet, elle serait trop loin. Mais elle est à 1,29 km d'Hôtel de Ville, déjà dans la zone n° 1 : DBSCAN l'ajoute à la zone. La Défense n'a aucun voisin à moins de 1,5 km : elle reste isolée.

**Comment juger le résultat ?** On regarde quatre indicateurs simples :

| Indicateur | Ce qu'il mesure | Sur l'exemple |
|---|---|---|
| Zones formées | nombre de groupes de collectes proches | 1 |
| Collectes regroupées / isolées | combien sont dans une zone, combien à part | 3 / 1 |
| Taux de regroupement | part des collectes dans une zone | 75 % |
| Règle de voisinage respectée | chaque point d'une zone est à 1,5 km au plus d'un autre point de la zone | 3 / 3 |

**La complexité.** On note n le nombre de collectes à regrouper.

**En résumé : le calcul est instantané.** Sur une semaine typique (20 à 200 collectes), l'algorithme compare au plus n² paires de points, soit entre 400 et 40 000 calculs de distance : moins d'une milliseconde. C'est pour cela que le regroupement est calculé à la demande, sans être enregistré.

| Méthode | Ce qu'elle fait | Complexité |
|---|---|---|
| `Coordonnees.distanceKm` | distance entre deux points GPS | O(1) |
| `AlgorithmeDbscan.trouverVoisins` | collectes à moins de 1,5 km | O(n) |
| `AlgorithmeDbscan.etendreGroupe` | étend une zone de proche en proche | O(n²) au pire |
| `AlgorithmeDbscan.regrouper` | regroupement complet | temps O(n²), mémoire O(n) |
| `comparerParDateEtHeure` (écran) | trie les collectes d'une zone | O(k log k) pour une zone de k collectes |

**Les cas particuliers.**

- **Aucune collecte à planifier** : zéro zone, zéro point isolé, sans erreur.
- **Toutes les collectes éloignées** : aucune zone ; toutes apparaissent dans « Points isolés ».
- **Un point de bord examiné avant son noyau** : il est d'abord classé isolé, puis rattaché à la zone quand le noyau voisin l'atteint.
- **Réglages incorrects** (rayon nul ou négatif, moins d'1 point) : refusés immédiatement avec un message d'erreur.
- **Collectes déjà planifiées ou terminées** : ignorées.

**Les données utilisées.** F03 n'ajoute aucune table : elle lit les collectes, leurs adresses, leurs positions GPS et leurs créneaux dans le socle commun. Elle réutilise le calcul de distance du socle. Elle ne modifie rien en base : le responsable reste libre de planifier ses tournées.

**Les tests.** Sept scénarios automatiques vérifient F03. Exemples : des collectes proches et un point éloigné donnent une zone et un point isolé ; un point relais rattache un point indirect à la même zone ; deux quartiers éloignés donnent deux zones ; une liste vide ne provoque pas d'erreur ; des réglages incorrects sont refusés ; seules les collectes à planifier sont prises en compte. Un test global vérifie aussi que l'algorithme ne dépend ni de Spring ni de la base.

**Les limites.**

- La distance est à vol d'oiseau : un fleuve ou un sens unique peut allonger le trajet réel (F04 pourra compléter).
- Le regroupement est seulement géographique : il ne tient compte ni du poids des lots (F05) ni des créneaux horaires.
- L'écran utilise les réglages par défaut (1,5 km, 2 points) ; l'API accepte d'autres valeurs, mais il n'y a pas encore de curseur.
- Au-delà de quelques milliers de collectes, la comparaison de toutes les paires deviendrait lente ; il faudrait un index géographique.

**Part de l'IA.** L'IA a aidé à organiser le code en couches, à écrire les classes Java et JavaScript, et à corriger les erreurs de compilation et de configuration.

| Compétence | Part IA | Plafond | Commentaire |
|--------------|---------|---------|----------------------------------------------------|
| Idéation | 20 % | 30 % | Choix du regroupement par densité (DBSCAN), de la bascule sur la carte et du tri des zones par date. |
| Conception | 25 % | 30 % | Découpage en couches dans `regroupement/`, réutilisation des données du socle, réponses séparées. |
| Spécification | 30 % | 40 % | Contrat de l'API `/api/v1/regroupements`, cas limites, fiche technique. |
| Algorithmique | 25 % | 30 % | DBSCAN avec une file d'attente, gestion des points de bord, distance du socle. |
| Validation | 15 % | 20 % | Exécution locale, essais sur la carte, vérification du build. |
| Code | 65 % | 70 % | Aide importante pour les classes Java, l'API et la carte en JavaScript. |
| Tests | 55 % | 60 % | Cas de test unitaires, cas normaux et cas limites. |
| CI/CD | 10 % | 80 % | Vérification des règles d'architecture et commandes Git. |
| Rédaction | 60 % | 70 % | Structure de la documentation et mise en forme du bilan. |
| Débogage | 60 % | 70 % | Nom de fichier Java, format JSON entre écran et serveur, déclaration du service Spring. |

## F04 — Plus court itinéraire entre deux lieux — Sarah METREF

::: enbref
F04 calcule **le vrai trajet en voiture entre deux lieux** de Revive : un dépôt, un point de collecte ou une association. Elle utilise les rues réelles de Paris (OpenStreetMap) et l'algorithme de **Dijkstra**, ou sa variante **A\***. Entre nos deux dépôts, la route fait 9,1 km contre 7,1 km à vol d'oiseau, et A\* trouve le même trajet que Dijkstra en explorant 6 fois moins de carrefours.
:::

**Le besoin.** Le socle connaît la position GPS de chaque lieu : il sait calculer une distance à vol d'oiseau. Mais un camion suit les rues, respecte les sens uniques et va plus vite sur les grands boulevards. À Paris, la route réelle est souvent 30 % plus longue que la ligne droite. F04 répond à une question simple : **quel est le trajet le plus court, ou le plus rapide, d'un lieu à un autre, et combien de kilomètres et de minutes faut-il ?** C'est aussi la base des distances pour F06 (tournée), F11 (replanification) et F15 (comparaison de plans).

**Ce que voit l'utilisateur.** Il choisit un départ (Dépôt Nord), une arrivée (Dépôt Sud), un critère (« plus court » ou « plus rapide ») et un algorithme (Dijkstra ou A\*). Revive affiche :

- le trajet en rouge sur une carte de Paris ;
- la distance (9,12 km), la durée estimée (18,2 min) et le nombre de tronçons de rue parcourus ;
- le nombre de carrefours que l'algorithme a dû explorer ;
- avec le bouton **Comparer**, Dijkstra et A\* côte à côte sur le même trajet.

**Comment ça marche, en quatre étapes.**

1. **On récupère les rues de Paris, une seule fois, à l'avance.** Un petit programme télécharge les grandes rues depuis OpenStreetMap, la carte libre. Il garde les **carrefours** et les **tronçons** (les morceaux de rue entre deux carrefours), avec leur longueur, leur sens de circulation et leur vitesse autorisée. Résultat : 6 949 carrefours et 10 726 tronçons.
2. **On raccroche chaque lieu au réseau.** Un dépôt n'est pas exactement sur un carrefour : on le relie au carrefour le plus proche. Un lieu à plus de 1 km de toute route est refusé.
3. **On cherche le plus court chemin avec Dijkstra.** On part du départ et on avance « en cercle », toujours vers le carrefour le plus proche pas encore visité, en notant par où on est arrivé. Dès que l'arrivée est atteinte, on est sûr d'avoir le chemin le plus court. Une **file de priorité** donne toujours le carrefour le plus proche sans tout parcourir.
4. **On assemble l'itinéraire** : l'accès du lieu au premier carrefour, le chemin trouvé, puis l'accès du dernier carrefour à l'arrivée. On en déduit la distance, la durée et le tracé.

**Et A\* ?** A\* est un Dijkstra « qui sait où il va ». Au lieu d'avancer en cercle dans toutes les directions, il avance d'abord vers l'arrivée, en se guidant sur la distance à vol d'oiseau. Aucune route n'étant plus courte que la ligne droite, ce guide ne se trompe jamais par excès : A\* trouve exactement le même trajet que Dijkstra, mais plus vite.

### Ce qui se passe quand l'utilisateur clique sur « Calculer »

![Le trajet d'une demande d'itinéraire, de l'écran à la base de données.](diagrammes/f04-parcours.svg){width=80%}

::: lecture
Les flèches pleines sont la demande ; les pointillés, la réponse. Le service récupère la position des deux lieux dans le socle (étape 3) et le réseau routier (étape 4), qui n'est lu qu'une fois puis gardé en mémoire. L'algorithme reçoit les deux carrefours et renvoie le chemin (étapes 5 et 6). Il ne connaît ni la base ni l'écran : on peut le tester seul.
:::

**Les pièces de l'algorithme.** `ItineraireService` est le chef d'orchestre : il retrouve les deux lieux, les raccroche au réseau (`GrapheRoutier`), cherche le chemin (`Dijkstra` ou `AEtoile`), puis assemble le résultat (`Itineraire`). Dijkstra et A\* partagent le même squelette, la file de priorité (`RechercheParFilePriorite`) : seule change la façon de choisir le prochain carrefour.

**Un exemple à la main.** Ce petit réseau sert aussi dans les tests automatiques.

![Le réseau de l'exemple : 5 carrefours. La route A–C est un grand axe rapide, mais plus long.](diagrammes/f04-exemple.svg){width=60%}

On cherche le chemin le plus court de A à C :

| Étape | Carrefour visité | Ce qu'on découvre | Meilleure distance connue |
|---|---|---|---|
| 1 | A (0 m) | B à 450 m, C à 1 024 m par le grand axe | B : 450 · C : 1 024 |
| 2 | B (450 m) | C à 450 + 450 = 900 m, mieux que 1 024 : on corrige | C : 900 |
| 3 | C (900 m) | c'est l'arrivée : on s'arrête | — |

Résultat : A → B → C, **900 m**. Pour le trajet le plus rapide, le grand axe gagne : A → C en 53 secondes, contre 162 en passant par B. De D à A, il n'existe aucun chemin : D est au bout d'un sens unique.

**Les résultats sur le vrai réseau de Paris.** Du Dépôt Nord (rue de l'Ourcq) au Dépôt Sud (rue de Tolbiac), 7,12 km à vol d'oiseau :

| Critère | Algorithme | Distance | Durée | Carrefours explorés | Temps de calcul |
|---|---|---|---|---|---|
| Plus court | Dijkstra | 9,12 km | 18,2 min | 4 672 | 11 ms |
| Plus court | A\* | 9,12 km | 18,2 min | **722** | 3 ms |
| Plus rapide | Dijkstra | 12,44 km | 17,3 min | 5 194 | 12 ms |
| Plus rapide | A\* | 12,44 km | 17,3 min | **3 294** | 9 ms |

Trois constats. La route réelle est 28 % plus longue que la ligne droite : c'est pour cela que F04 est utile. Le trajet le plus rapide fait 3 km de plus, mais fait gagner une minute grâce aux grands axes. A\* explore 6 fois moins de carrefours que Dijkstra pour le même résultat. Les 20 lieux de démonstration sont tous à moins de 260 m d'une route, et les 400 trajets possibles entre eux existent tous.

**La complexité.** On note V le nombre de carrefours (6 949) et E le nombre de tronçons (10 726).

**En résumé : la réponse est instantanée.** Dijkstra visite chaque carrefour et chaque tronçon au plus une fois ; la file de priorité coûte environ log V ≈ 13 opérations à chaque passage. Cela fait au pire (6 949 + 10 726) × 13 ≈ 230 000 opérations, soit quelques millisecondes. Sans file de priorité, il en faudrait 6 949² ≈ 48 millions.

| Méthode | Ce qu'elle fait | Complexité |
|---|---|---|
| `GrapheRoutier` (construction) | range les tronçons par carrefour de départ | O(V + E) |
| `GrapheRoutier.noeudLePlusProche` | raccroche un lieu au réseau | O(V) |
| `Dijkstra.rechercher` | plus court chemin | O((V + E) log V) |
| `AEtoile.rechercher` | idem, guidé vers l'arrivée | O((V + E) log V) au pire, bien moins en pratique |
| `Itineraire.assembler` | distance, durée, tracé | O(longueur du chemin) |

**Pourquoi pas d'autres algorithmes ?** Bellman-Ford (O(V × E)) ne sert que si des distances peuvent être négatives, ce qui est impossible pour une route : il sert seulement de référence dans les tests. Floyd-Warshall (O(V³)) calcule toutes les paires d'un coup : 335 milliards d'opérations pour Paris, beaucoup trop.

**Les cas particuliers.**

- **Les sens uniques** : une rue à sens unique ne se parcourt que dans un sens (le réseau est un graphe orienté).
- **Départ = arrivée** : chemin vide, distance 0.
- **Aucun chemin possible** (carrefour isolé, bout de sens unique) : « itinéraire introuvable ».
- **Un lieu à plus de 1 km de toute route** : refusé, car hors de la zone couverte.
- **Un lieu ou un critère inconnu** : message d'erreur clair.
- **Les bouts de rue coupés du reste** au bord de la carte : supprimés dès l'import.

**Les données utilisées.** Le réseau routier est réel : il vient d'OpenStreetMap (© contributeurs OpenStreetMap, licence ODbL) et couvre les grands axes autour des lieux de démonstration. Il est stocké dans des tables propres à F04 (script `V104`). Les durées utilisent les vitesses autorisées (30 km/h dans la plupart des rues, 50 km/h sur les grands axes), sans la circulation.

**Les tests.** 50 tests automatiques vérifient F04 et passent tous. Exemples : le petit réseau donne bien A → B → C et 900 m, et le grand axe en mode « plus rapide » ; un sens unique n'est jamais pris à l'envers ; sur 30 réseaux tirés au hasard, Dijkstra et A\* trouvent toujours la même distance que Bellman-Ford ; A\* explore moins de carrefours que Dijkstra ; l'API répond correctement dans chaque cas. Quand on casse volontairement A\*, 3 tests échouent aussitôt.

**Les limites.**

- Sur la carte, le trait relie les carrefours en ligne droite : il ne suit pas la courbe exacte des rues.
- Pas de circulation, de feux, d'interdictions de tourner, ni de restrictions pour les camions (hauteur, poids).
- Seuls les grands axes sont importés : l'accès entre un lieu et son carrefour est compté en ligne droite.
- On ne peut pas taper une adresse libre : départ et arrivée sont choisis parmi les lieux de l'application.

**Part de l'IA.** La version v0.1.0 de F04 a été produite avec une IA (Claude) le jour du rendu. Les valeurs sont donc au-dessus des plafonds sur presque toutes les compétences ; elles sont déclarées telles quelles, comme dans la fiche.

| Compétence | Part IA | Plafond | Commentaire |
|--------------|---------|---------|----------------------------------------------------|
| Idéation | 40 %  | 30 % | Le choix d'OpenStreetMap et la reprise de mon projet de licence (graphe, rattachement au plus proche) viennent de moi. L'IA a signalé le piège d'un graphe où tous les lieux sont reliés entre eux. |
| Conception | 85 %  | 30 % | Architecture proposée par l'IA sur le modèle du socle et de F01. |
| Spécification | 90 %  | 40 % | Critères d'acceptation rédigés par l'IA, relus par moi. |
| Algorithmique | 95 %  | 30 % | Dijkstra et A\* écrits par l'IA, à partir du principe de mon Dijkstra de licence, avec la file de priorité en plus. |
| Validation | 60 %  | 20 % | Build, import réel et scénario joué de bout en bout sur ma machine. |
| Code | 100 %  | 70 % | Écrit par l'IA. |
| Tests | 100 %  | 60 % | Écrits par l'IA. |
| CI/CD | 0 % | 80 % | Pas de changement. |
| Rédaction | 95 %  | 70 % | Fiche et dossier rédigés par l'IA, relus par moi. |
| Débogage | 90 %  | 70 % | Patch qui ne s'appliquait plus et serveur OpenStreetMap surchargé : diagnostiqués et corrigés par l'IA. |

## F05 — Répartition des objets dans les véhicules — Salekha FALL

::: enbref
F05 aide le responsable logistique à **répartir les lots dans les véhicules** sans dépasser leur capacité en poids ni en volume. Elle utilise **First Fit Decreasing** : on place d'abord les lots les plus lourds, chacun dans le premier véhicule où il rentre. **État en v0.1.0** : la sélection fonctionne, la génération du plan reste à corriger.
:::

**Le besoin.** Les objets collectés n'ont pas tous le même poids ni le même volume. Un camion peut avoir encore de la place mais avoir atteint sa limite de poids. À l'inverse, il peut être léger mais plein. À la main, la répartition devient vite compliquée quand il y a beaucoup de lots et de véhicules. F05 répond à une question simple : **comment répartir les lots dans les véhicules disponibles en respectant leur capacité ?** Elle signale aussi les lots qui ne rentrent dans aucun véhicule.

**Ce que voit l'utilisateur.** Il ouvre F05, voit les lots et les véhicules disponibles, en sélectionne certains, puis clique sur **Générer**. Le résultat attendu montre quel lot va dans quel véhicule, le poids et le volume utilisés, le taux de remplissage de chaque véhicule et les lots non affectés. *Dans la version actuelle, la consultation et la sélection fonctionnent ; la génération reste à corriger.*

**Comment ça marche, en quatre étapes.**

1. **On récupère les données.** Chaque lot a un poids et un volume ; chaque véhicule a une capacité maximale en poids et en volume.
2. **On trie les lots** du plus lourd au plus léger.
3. **On cherche un véhicule.** Pour chaque lot, on prend le premier véhicule dont le poids **et** le volume restants suffisent, puis on met à jour la place restante.
4. **On construit le plan.** Un lot qui ne rentre dans aucun véhicule est noté « non affecté ». Le plan est enregistré pour être consulté plus tard.

![Le principe de First Fit Decreasing, lot par lot.](diagrammes/f05-principe.svg){width=75%}

::: lecture
On lit de haut en bas. La boucle en pointillés se répète pour chaque lot. Un lot n'est « non affecté » que si aucun véhicule ne convient. Les deux limites, poids et volume, sont vérifiées en même temps.
:::

### Ce qui se passe quand l'utilisateur clique sur « Générer »

![Le trajet d'une demande de chargement, de l'écran aux tables de F05.](diagrammes/f05-parcours.svg){width=75%}

::: lecture
L'écran envoie les lots et véhicules choisis. Le service lit leurs poids, volumes et capacités dans le socle (étape 3), les donne à l'algorithme (étapes 4 et 5), enregistre le plan dans les deux tables propres à F05 (étape 6), puis renvoie le résultat à l'écran. Ces deux tables, `plan_chargement` et `ligne_chargement`, sont créées par le script `V105__f05_chargement.sql`, sans toucher aux tables du socle.
:::

**Les pièces de l'algorithme.** `FirstFitDecreasing` organise le calcul. `ChargementVehicule` vérifie et met à jour la place restante d'un véhicule. `PlanChargement` regroupe le résultat, fait de plusieurs `LigneChargement` (une par lot).

**Un exemple à la main.** Deux véhicules de 100 kg et 5 m³ chacun, et trois lots :

| Lot | Poids | Volume | Où il va |
|---|---|---|---|
| Canapé | 60 kg | 3 m³ | véhicule 1 (il reste 40 kg et 2 m³) |
| Armoire | 40 kg | 3 m³ | véhicule 2 : le poids rentrerait dans le véhicule 1, mais pas le volume |
| Table | 30 kg | 2 m³ | véhicule 1 (il reste 10 kg et 0 m³) |

Résultat : le véhicule 1 est rempli à 90 % en poids et 100 % en volume ; le véhicule 2 à 40 % et 60 %. Cet exemple montre pourquoi il faut vérifier le poids **et** le volume : en ne regardant que le poids, on aurait mis l'armoire dans le véhicule 1, qui aurait débordé.

**Comment juger le résultat ?**

| Indicateur | Ce qu'il mesure | Sur l'exemple |
|---|---|---|
| Véhicules utilisés | véhicules qui contiennent au moins un lot | 2 |
| Lots affectés / non affectés | lots chargés, lots qui ne rentrent nulle part | 3 / 0 |
| Remplissage en poids | poids chargé ÷ poids maximal | 65 % |
| Remplissage en volume | volume chargé ÷ volume maximal | 80 % |
| Limites respectées | poids et volume de chaque véhicule | 4 / 4 |

Ces résultats sont calculés à la main, pas par l'application.

**La complexité.** On note n le nombre de lots et m le nombre de véhicules.

**En résumé : la réponse est instantanée.** Trier les lots coûte n log n opérations. Pour chaque lot, on peut parcourir tous les véhicules : n × m vérifications. Avec 50 lots et 10 véhicules, cela fait environ 800 opérations.

| Opération | Complexité |
|---|---|
| Trier les lots | O(n log n) |
| Garder les véhicules disponibles | O(m) |
| Trier les véhicules (pour un ordre toujours identique) | O(m log m) |
| Vérifier si un lot rentre | O(1) |
| Chercher un véhicule pour chaque lot | O(n × m) |
| Construire les lignes du plan | O(n) |

Au total : O(n log n + m log m + n × m) en temps, O(n + m) en mémoire. First Fit Decreasing est une méthode simple qui évite d'essayer toutes les répartitions possibles.

**Les cas particuliers.**

- **Un lot trop lourd ou trop volumineux** pour tous les véhicules : il reste « non affecté ».
- **Un véhicule indisponible** : il est exclu.
- **Un véhicule plein** : on continue avec le suivant.
- **Une capacité incorrecte** : elle est refusée.
- **Un lot** ne peut pas être coupé en deux ni affecté deux fois.
- **Une capacité atteinte exactement** est acceptée, si l'autre limite est aussi respectée.

**Les données utilisées.** F05 lit les poids et volumes des lots, ainsi que la disponibilité et les capacités des véhicules, dans le socle commun. Le calcul ne change pas le statut des lots et ne réserve pas les véhicules : il propose une organisation du chargement.

**Les tests.** Des tests unitaires vérifient l'algorithme : un lot qui rentre est affecté ; plusieurs lots ne dépassent pas les capacités cumulées ; un lot trop lourd est non affecté ; un véhicule indisponible est exclu ; une capacité atteinte exactement est acceptée ; le premier véhicule compatible est choisi ; aucun lot n'est affecté deux fois. Le build complet passe. *Une erreur subsiste à la génération du plan ; les tests de l'API restent à compléter, et le nombre exact de tests est à confirmer.*

**Les limites.**

- First Fit Decreasing ne garantit pas la meilleure répartition possible.
- Le tri se fait par poids : le volume n'est pas pris en compte pour l'ordre des lots.
- Les dimensions réelles, la fragilité, l'empilement, les distances et les émissions de CO₂ ne sont pas pris en compte.
- La génération du plan de bout en bout reste à corriger.

**Bilan v0.1.0.**

| Élément | État |
|---|---|
| Fiche technique, script de base de données, classes du domaine | réalisés |
| Algorithme, service, enregistrement, API | réalisés |
| Écran : consultation et sélection | fonctionnels |
| Build global | réussi |
| Génération du plan de bout en bout | à corriger |

**Part de l'IA.** ChatGPT et GitHub Copilot ont aidé à structurer la fiche, organiser le code, l'écrire et le déboguer.

| Compétence | Part IA | Plafond | Commentaire |
|--------------|---------|---------|----------------------------------------------------|
| Idéation | à évaluer | 30 % | Règles discutées avec l'IA et validées par l'étudiante. |
| Conception | à évaluer | 30 % | Organisation des classes, des tables et des couches. |
| Spécification | à évaluer | 40 % | Fiche technique et critères d'acceptation. |
| Algorithmique | à évaluer | 30 % | Structure de First Fit Decreasing et aide à la correction. |
| Validation | à évaluer | 20 % | Commandes et vérifications manuelles, avec aide. |
| Code | à évaluer | 70 % | Aide importante : Java, SQL, JavaScript et CSS. |
| Tests | à évaluer | 60 % | Aide à la définition et à l'écriture des tests. |
| CI/CD | à évaluer | 80 % | Aide pour Git et l'environnement existant. |
| Rédaction | à évaluer | 70 % | Aide importante pour la documentation. |
| Débogage | à évaluer | 70 % | Analyse et propositions de corrections. |

# Ce que chacun a livré en v0.2.0 {#livraison-v020}

## F06 — Optimisation d'une tournée multi-étapes — Camilia SABA

::: enbref
F06 remet les collectes d'une tournée **dans le meilleur ordre de passage**, pour faire le moins de kilomètres. Sur la démonstration, trois tournées de 5 adresses gagnent **de 14 % à 36 % de kilomètres** (par exemple 23,9 km → 15,4 km), en distances réelles par la route. La nouvelle tournée remplace l'ancienne, qui est annulée. L'écran prévient si la journée dépasse 5 h de conduite ou 250 km.
:::

**Le besoin.** Un camion part du dépôt, passe chez plusieurs donateurs, puis revient. L'ordre de passage change tout. Avec 7 adresses, il existe déjà 5 040 ordres possibles, et deux trajets qui se croisent font perdre des kilomètres sans qu'on s'en rende compte. F06 répond à une question simple : **dans quel ordre passer pour faire le moins de kilomètres ?**

**Ce que voit l'utilisateur.** Dans « Fonctionnalités », il ouvre F06, choisit une tournée « brouillon » ou « validée » et clique sur **Optimiser**. Revive affiche :

- les kilomètres avant et après, le gain et la durée de conduite estimée ;
- les trois ordres comparés (ordre saisi, ordre saisi + 2-opt, plus proche voisin + 2-opt) et celui qui est retenu ;
- les alertes : plus de 5 h de conduite, plus de 250 km, trajets estimés à vol d'oiseau ;
- le nouvel ordre de passage, avec pour chaque adresse ses lots, sa durée sur place et sa distance ;
- une carte des trajets : une couleur par optimisation, l'avant en pointillés et l'après en trait plein. Un menu **Afficher**, au-dessus de la carte, permet de voir tous les trajets ou un seul.

Pour la démonstration, un bouton **Créer 3 tournées d'exemple** fabrique 3 tournées de 5 adresses mélangées.

**Comment ça marche, en quatre étapes.**

1. **On mesure tous les trajets une seule fois**, entre le dépôt et chaque collecte et entre les collectes. Ils passent par la route grâce à F04 quand c'est possible ; sinon, ce trajet seulement est estimé à vol d'oiseau.
2. **Départ n° 1 : l'ordre saisi.** On l'améliore avec **2-opt**.
3. **Départ n° 2 : le plus proche voisin.** Depuis le dépôt, on va toujours à la collecte non visitée la plus proche. On améliore aussi cet ordre avec 2-opt.
4. **On garde le plus court des deux.** On crée la nouvelle tournée, d'origine « F06 », et on annule l'ancienne.

**Comment marche 2-opt.** Quand deux trajets se croisent, on retourne le morceau de tournée qui se trouve entre eux, et le croisement disparaît. À chaque tour, on essaie tous les retournements possibles et on applique celui qui fait gagner le plus. On s'arrête quand plus aucun ne fait gagner de kilomètres.

### Ce qui se passe quand l'utilisateur clique sur « Optimiser »

![Le trajet d'une demande d'optimisation, de l'écran jusqu'à l'enregistrement.](features/v0.2.0-F06-parcours.svg){width=80%}

*Comment lire ce schéma :* on suit les numéros. Le service est le chef d'orchestre. Il lit la tournée dans le socle (4), fait mesurer les trajets par F04 (5), donne ce tableau à l'algorithme (6), puis enregistre le résultat (7) et le renvoie à l'écran (8). L'algorithme ne connaît ni la base de données ni l'écran : on peut donc le tester seul.

**Un exemple à la main.** Un dépôt D et 3 adresses A, B, C, aux coins d'un carré de 4 km de côté (une diagonale fait 5,7 km) :

- La tournée saisie **D → B → A → C → D** fait 5,7 + 4 + 5,7 + 4 = **19,4 km**. Ses deux diagonales, D–B et A–C, se croisent.
- 2-opt retourne le morceau « B → A » : **D → A → B → C → D** fait 4 + 4 + 4 + 4 = **16 km**, soit 3,4 km de moins (−18 %).

**Les résultats sur nos données de démonstration.** Trois tournées d'exemple de 5 collectes, au départ du dépôt Revive Nord :

| Tournée | Ordre saisi | Après optimisation | Gain | Méthode retenue |
|---|---|---|---|---|
| EXEMPLE-F06 | 23,9 km | **15,4 km** | −36 % | ordre saisi + 2-opt |
| EXEMPLE-F06-2 | 25,3 km | **21,7 km** | −14 % | ordre saisi + 2-opt |
| EXEMPLE-F06-3 | 36,5 km | **28,4 km** | −22 % | plus proche voisin + 2-opt |

- **Mesure :** tous les trajets ont été calculés par la route ; aucun n'a dû être estimé à vol d'oiseau. Aucune alerte.
- **Le gagnant change d'une tournée à l'autre :** deux fois l'ordre saisi amélioré, une fois le plus proche voisin amélioré. Aucune des deux méthodes n'est toujours la meilleure : c'est pour cela qu'on essaie les deux.

![La carte des trajets dans l'application : une couleur par optimisation, l'avant en pointillés, l'après en trait plein.](features/v0.2.0-F06-carte.png){width=90%}

*Comment lire cette carte :* chaque couleur est une tournée. Les pointillés montrent l'ordre saisi au départ, le trait plein l'ordre optimisé, et les numéros l'ordre de passage. Le menu « Afficher » permet de n'en garder qu'une.

**La complexité.** On note n le nombre de collectes.

**En résumé : la réponse est quasi instantanée.** Le plus long, c'est de mesurer les trajets par la route : 30 calculs de F04 pour 5 adresses et le dépôt. Ensuite, les deux 2-opt ne demandent que quelques centaines d'opérations.

| Méthode | Ce qu'elle fait | Complexité |
|---|---|---|
| `ConstructeurMatrice.construire` | mesure tous les trajets | n² trajets ; par la route, chacun est un calcul A* de F04 |
| `PlusProcheVoisin.construire` (écrite par l'étudiante) | construit l'ordre de départ | O(n²) |
| `DeuxOpt.retourner` (écrite par l'étudiante) | retourne un morceau de tournée | O(n) |
| `DeuxOpt.ameliorer` (écrite par l'étudiante) | 2-opt, meilleur échange à chaque tour | O(n³) par passe, et plusieurs passes |
| `OptimiseurTournee.optimiser` | compare les deux départs et garde le meilleur | deux fois 2-opt |

*Pourquoi O(n³) par passe :* il y a O(n²) retournements à essayer, et chacun est mesuré en O(n). Par la route, l'aller et le retour n'ont pas toujours la même longueur, à cause des sens uniques. On recalcule donc la longueur entière de chaque candidat, au lieu d'utiliser la formule rapide qui suppose des distances symétriques.

**Les cas particuliers.**

- **Une tournée d'une seule adresse :** il n'y a rien à optimiser. Un message l'indique, et rien n'est créé ni annulé.
- **Une tournée en cours, terminée ou annulée :** un message d'erreur s'affiche et rien n'est modifié.
- **Plus de 5 h de conduite ou plus de 250 km :** l'optimisation se fait quand même, mais une alerte s'affiche.
- **La carte routière n'est pas chargée, ou un trajet est introuvable :** ce trajet est estimé à vol d'oiseau, et l'écran le signale.
- **Une égalité de kilomètres :** on garde l'ordre saisi, pour changer le moins de choses possible pour l'équipe.

**Les tests.** 41 tests automatiques vérifient F06, et couvrent 99 % de son code. Par exemple :

- l'exemple du carré passe bien de 19,4 à 16 km ;
- sur 400 tournées tirées au hasard, dont la moitié avec des sens uniques, 2-opt ne rallonge jamais la tournée, garde les mêmes collectes, et s'arrête sur un optimum local ;
- une tournée en cours renvoie une erreur sans rien modifier ;
- le parcours complet fonctionne de bout en bout avec la vraie carte routière.

**Les limites.**

- **2-opt s'arrête sur un optimum local :** il peut exister une tournée encore plus courte.
- **Le vol d'oiseau sous-estime les distances :** les trajets concernés sont signalés à l'écran.
- **Chaque optimisation crée une nouvelle tournée,** et le socle ne permet pas d'en supprimer.
- **La carte trace des lignes droites entre les adresses,** pas le chemin exact sur les rues.
- **À vol d'oiseau, les durées reposent sur une vitesse supposée** de 20 km/h.

**Part de l'IA.** Plusieurs axes dépassent le plafond de l'équipe. C'est déclaré honnêtement ici et détaillé dans la fiche de la feature. Contrairement à F02, l'algorithme (le plus proche voisin et le 2-opt) a été écrit par l'étudiante.

**Sur les 5 axes de haut niveau (idéation, conception, spécification, algorithmique, validation), ma part est d'au moins 50 % : 65 %, 60 %, 60 %, 50 % et 70 %.** L'IA a surtout produit le bas niveau : le code autour de l'algorithme, les tests et la rédaction.

![Part IA de F06 par compétence : surface violette = part IA, pointillés verts = plafond de l'équipe.](features/v0.2.0-F06-part-ia.svg){.araignee}

| Compétence | Part IA | Plafond | Commentaire |
|---|---|---|---|
| Idéation | 35 % | 30 % | L'IA a formulé les options. J'ai tranché les 7 décisions sans recommandation et ajouté mes éléments : les limites de 5 h et de 250 km, l'affichage des lots, les 3 tournées d'exemple, la carte multicolore avec le menu « Afficher ». |
| Conception | 40 % | 30 % | Les choix de conception sont les miens. Le découpage en classes et la table ont été proposés par l'IA. |
| Spécification | 40 % | 40 % | J'ai écrit les critères d'acceptation, à partir de débuts de phrase de l'IA. |
| Algorithmique | 50 % | 30 % | J'ai déroulé l'exemple du carré à la main, puis écrit le plus proche voisin et le 2-opt à partir du pseudo-code de l'IA, avec ses corrections ligne à ligne. |
| Validation | 30 % | 20 % | La fiche a été validée par un membre de l'équipe. J'ai joué le scénario complet dans l'application, et ma PR a été relue et fusionnée. L'IA a fait les vérifications techniques (build, navigateur). |
| Code | 95 % | 70 % | J'ai écrit mes 3 méthodes (environ 40 lignes). Tout le reste est de l'IA. |
| Tests | 90 % | 60 % | Tests écrits par l'IA. Les cas limites et l'exemple viennent de moi. |
| CI/CD | 0 % | 80 % | pas de changement |
| Rédaction | 90 % | 70 % | La fiche et cette section ont été rédigées par l'IA à partir de mes décisions et de mes formulations. |
| Débogage | 75 % | 70 % | L'IA a diagnostiqué les erreurs de mon code ; je les ai corrigées et j'ai relancé les tests. |
