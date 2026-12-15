---
title: "Revive"
subtitle: "Dossier de projet — M1 MIAGE Apprentissage — v0.2.0 (à jour du 14/12/2026)"
author:
  - Jorys KANCEL, SALEKHA FALL, SARAH METREF, CAMILIA SABA, MOHAMED GUEYE
date: 14 décembre 2026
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

<div style="break-before: page"></div>

# Ce que chacun a livré en v0.2.0 {#livraison-v020}

<!-- Même plan que pour la v0.1.0, pour chaque feature :
     En bref (::: enbref), le besoin (avec un exemple), ce que voit l'utilisateur, comment ça marche (avec un exemple chiffré),
     un schéma simple (::: lecture pour l'expliquer), la complexité (« En résumé » d'abord, puis le tableau),
     les résultats, les cas particuliers, les tests, les limites, la part de l'IA (la même que dans la fiche).
     Phrases courtes, exemples concrets. Remplacez le texte « À compléter » de votre section. -->

## F06 — Optimisation d'une tournée multi-étapes — Camilia SABA
 
::: enbref
F06 remet les collectes d'une tournée **dans le meilleur ordre de passage**, pour faire le moins de kilomètres. Sur la démonstration, trois tournées de 5 adresses gagnent **de 14 % à 36 %** de kilomètres (par exemple 23,9 km → 15,4 km), en distances réelles par la route. La nouvelle tournée remplace l'ancienne, qui est annulée.
:::
 
**Le besoin.** Un camion part du dépôt, passe chez plusieurs donateurs, puis revient. L'ordre de passage change tout. Avec 7 adresses, il existe déjà 5 040 ordres possibles. Deux trajets qui se croisent font perdre des kilomètres sans qu'on s'en rende compte. F06 répond à une question simple : **dans quel ordre passer pour faire le moins de kilomètres ?**
 
**Ce que voit l'utilisateur.** Il ouvre F06, choisit une tournée « brouillon » ou « validée » et clique sur **Optimiser**. Revive affiche :
 
- les kilomètres avant et après, le gain et la durée de conduite estimée ;
- les trois ordres comparés (ordre saisi, ordre saisi + 2-opt, plus proche voisin + 2-opt) et celui qui est retenu ;
- les alertes : plus de 5 h de conduite, plus de 250 km, trajets estimés à vol d'oiseau ;
- le nouvel ordre de passage, avec pour chaque adresse ses lots, sa durée sur place et sa distance ;
- une carte des trajets : une couleur par optimisation, l'avant en pointillés et l'après en trait plein.
 
Pour la démonstration, un bouton **Créer 3 tournées d'exemple** fabrique 3 tournées de 5 adresses mélangées.
 
**Comment ça marche, en quatre étapes.**
 
1. **On mesure tous les trajets une seule fois** : entre le dépôt et chaque collecte, et entre les collectes. Ils passent par la route grâce à F04 quand c'est possible ; sinon, ce trajet seulement est estimé à vol d'oiseau.
2. **Départ n° 1 : l'ordre saisi.** On l'améliore avec **2-opt**.
3. **Départ n° 2 : le plus proche voisin.** Depuis le dépôt, on va toujours à la collecte non visitée la plus proche. On améliore aussi cet ordre avec 2-opt.
4. **On garde le plus court des deux.** On crée la nouvelle tournée, d'origine « F06 », et on annule l'ancienne.
 
**Comment marche 2-opt.** Quand deux trajets se croisent, on retourne le morceau de tournée qui se trouve entre eux, et le croisement disparaît. À chaque tour, on essaie tous les retournements possibles et on applique celui qui fait gagner le plus. On s'arrête quand plus aucun ne fait gagner de kilomètres.
 
### Ce qui se passe quand l'utilisateur clique sur « Optimiser »
 
![Le trajet d'une demande d'optimisation, de l'écran jusqu'à l'enregistrement.](diagrammes/f06-parcours.svg){width=95%}
 
::: lecture
On suit les numéros. Le service est le chef d'orchestre. Il lit la tournée dans le socle (3), fait mesurer les trajets par F04 (4), donne ce tableau à l'algorithme (5 et 6), puis enregistre le résultat (7) et le renvoie à l'écran (8 et 9). L'algorithme ne connaît ni la base de données ni l'écran : on peut donc le tester seul.
:::
 
**Un exemple à la main.** Un dépôt D et 3 adresses A, B, C, aux coins d'un carré de 4 km de côté (une diagonale fait 5,7 km) :
 
![À gauche, l'ordre saisi : ses deux diagonales se croisent. À droite, après 2-opt.](diagrammes/f06-exemple-carre.svg){width=85%}
 
- La tournée saisie D → B → A → C → D fait 5,7 + 4 + 5,7 + 4 = **19,4 km**. Ses deux diagonales, D–B et A–C, se croisent.
- 2-opt retourne le morceau « B → A » : D → A → B → C → D fait 4 + 4 + 4 + 4 = **16 km**, soit 3,4 km de moins (−18 %).
 
**Les résultats sur nos données de démonstration.** Trois tournées d'exemple de 5 collectes, au départ du dépôt Revive Nord :
 
| Tournée | Ordre saisi | Après optimisation | Gain | Méthode retenue |
|---|---|---|---|---|
| EXEMPLE-F06 | 23,9 km | **15,4 km** | −36 % | ordre saisi + 2-opt |
| EXEMPLE-F06-2 | 25,3 km | **21,7 km** | −14 % | ordre saisi + 2-opt |
| EXEMPLE-F06-3 | 36,5 km | **28,4 km** | −22 % | plus proche voisin + 2-opt |
 
Tous les trajets ont été calculés par la route ; aucun n'a dû être estimé à vol d'oiseau, et il n'y a eu aucune alerte. Le gagnant change d'une tournée à l'autre : deux fois l'ordre saisi amélioré, une fois le plus proche voisin amélioré. Aucune des deux méthodes n'est toujours la meilleure : c'est pour cela qu'on essaie les deux.
 
![La carte des trajets dans l'application : une couleur par optimisation, l'avant en pointillés, l'après en trait plein.](diagrammes/f06-carte.png){width=75%}
 
::: lecture
Chaque couleur est une tournée. Les pointillés montrent l'ordre saisi au départ, le trait plein l'ordre optimisé, et les numéros l'ordre de passage. Le menu « Afficher » permet de n'en garder qu'une.
:::
 
**La complexité.** On note n le nombre de collectes.
 
**En résumé : la réponse est quasi instantanée.** Le plus long, c'est de mesurer les trajets par la route : 30 calculs de F04 pour 5 adresses et le dépôt. Ensuite, les deux 2-opt ne demandent que quelques centaines d'opérations.
 
| Méthode | Ce qu'elle fait | Complexité |
|---|---|---|
| `ConstructeurMatrice.construire` | mesure tous les trajets | n² trajets ; par la route, chacun est un calcul A\* de F04 |
| `PlusProcheVoisin.construire` (écrite par l'étudiante) | construit l'ordre de départ | O(n²) |
| `DeuxOpt.retourner` (écrite par l'étudiante) | retourne un morceau de tournée | O(n) |
| `DeuxOpt.ameliorer` (écrite par l'étudiante) | 2-opt, meilleur échange à chaque tour | O(n³) par passe, et plusieurs passes |
| `OptimiseurTournee.optimiser` | compare les deux départs et garde le meilleur | deux fois 2-opt |
 
Pourquoi O(n³) par passe : il y a O(n²) retournements à essayer, et chacun est mesuré en O(n). Par la route, l'aller et le retour n'ont pas toujours la même longueur, à cause des sens uniques. On recalcule donc la longueur entière de chaque candidat, au lieu d'utiliser la formule rapide qui suppose des distances symétriques.
 
**Les cas particuliers.**
 
- **Une tournée d'une seule adresse** : il n'y a rien à optimiser. Un message l'indique, et rien n'est créé ni annulé.
- **Une tournée en cours, terminée ou annulée** : un message d'erreur s'affiche et rien n'est modifié.
- **Plus de 5 h de conduite ou plus de 250 km** : l'optimisation se fait quand même, mais une alerte s'affiche.
- **La carte routière n'est pas chargée, ou un trajet est introuvable** : ce trajet est estimé à vol d'oiseau, et l'écran le signale.
- **Une égalité de kilomètres** : on garde l'ordre saisi, pour changer le moins de choses possible pour l'équipe.
 
**Les tests.** 41 tests automatiques vérifient F06 et couvrent 99 % de son code. Par exemple : l'exemple du carré passe bien de 19,4 à 16 km ; sur 400 tournées tirées au hasard, dont la moitié avec des sens uniques, 2-opt ne rallonge jamais la tournée, garde les mêmes collectes et s'arrête sur un optimum local ; une tournée en cours renvoie une erreur sans rien modifier ; le parcours complet fonctionne de bout en bout avec la vraie carte routière.
 
**Les limites.**
 
- 2-opt s'arrête sur un optimum local : il peut exister une tournée encore plus courte.
- Le vol d'oiseau sous-estime les distances : les trajets concernés sont signalés à l'écran.
- Chaque optimisation crée une nouvelle tournée, et le socle ne permet pas d'en supprimer.
- La carte trace des lignes droites entre les adresses, pas le chemin exact sur les rues.
- À vol d'oiseau, les durées reposent sur une vitesse supposée de 20 km/h.
 
**Part de l'IA.** Plusieurs axes dépassent le plafond de l'équipe : c'est déclaré honnêtement ici et détaillé dans la fiche de la feature. Contrairement à F02, l'algorithme (le plus proche voisin et le 2-opt) a été écrit par l'étudiante. Sur les 5 axes de haut niveau (idéation, conception, spécification, algorithmique, validation), sa part est d'au moins 50 %. L'IA a surtout produit le bas niveau : le code autour de l'algorithme, les tests et la rédaction.
 
| Compétence | Part IA | Plafond | Commentaire |
|--------------|---------|---------|----------------------------------------------------|
| Idéation | 35 % | 30 % | L'IA a formulé les options. J'ai tranché les 7 décisions sans recommandation et ajouté mes éléments : les limites de 5 h et de 250 km, l'affichage des lots, les 3 tournées d'exemple, la carte multicolore avec le menu « Afficher ». |
| Conception | 40 % | 30 % | Les choix de conception sont les miens. Le découpage en classes et la table ont été proposés par l'IA. |
| Spécification | 40 % | 40 % | J'ai écrit les critères d'acceptation, à partir de débuts de phrase de l'IA. |
| Algorithmique | 50 % | 30 % | J'ai déroulé l'exemple du carré à la main, puis écrit le plus proche voisin et le 2-opt à partir du pseudo-code de l'IA, avec ses corrections ligne à ligne. |
| Validation | 30 % | 20 % | La fiche a été validée par un membre de l'équipe. J'ai joué le scénario complet dans l'application, et ma PR a été relue et fusionnée. L'IA a fait les vérifications techniques (build, navigateur). |
| Code | 95 % | 70 % | J'ai écrit mes 3 méthodes (environ 40 lignes). Tout le reste est de l'IA. |
| Tests | 90 % | 60 % | Tests écrits par l'IA. Les cas limites et l'exemple viennent de moi. |
| CI/CD | 0 % | 80 % | Pas de changement. |
| Rédaction | 90 % | 70 % | La fiche et cette section ont été rédigées par l'IA à partir de mes décisions et de mes formulations. |
| Débogage | 75 % | 70 % | L'IA a diagnostiqué les erreurs de mon code ; je les ai corrigées et j'ai relancé les tests. |

## F07 — Affectation des collectes aux équipes — *responsable à indiquer*

*À compléter.*

## F08 — Planification des collectes avec créneaux horaires — Mohamed GUEYE

::: enbref
F08 décide, pour un jour donné, **quelle équipe fait quelle collecte, et à quelle heure**, en respectant le créneau imposé par chaque donateur. Elle utilise la **programmation par contraintes** : une recherche qui essaie les possibilités, en commençant par la collecte la plus difficile à placer. Sur notre journée de démonstration, elle place **une collecte de plus** qu'une méthode simple, avec **deux fois moins de trajet**.
:::

**Le besoin.** Chaque collecte a un créneau donné par le donateur (« entre 9 h et 11 h ») et une durée de service (« 45 minutes »). Chaque équipe a des horaires (« de 9 h à 13 h ») et ne peut faire qu'une collecte à la fois, en comptant le trajet entre deux adresses. À la main, on place les collectes dans l'ordre de leurs créneaux, à la première équipe libre. Ça marche tant que le planning est léger. Dès qu'il se remplit, un choix fait trop tôt bloque une collecte qui n'avait qu'une seule place possible. F08 répond à une question simple : **comment placer le plus de collectes possible dans la journée, sans faire attendre les donateurs ?**

**Ce que voit l'utilisateur.** Il choisit un jour (par exemple « mardi 15 décembre — 14 collectes ») et clique sur **Planifier**. Revive affiche :

- le nombre de collectes placées (11 sur 14) et le temps de trajet total (58 minutes) ;
- une **frise horaire par équipe** : les services en vert, le créneau du donateur en fond, les trajets et les attentes ;
- les collectes non placées, avec la raison et ce qu'il faut faire (« créneau trop court : rappeler le donateur ») ;
- un bouton **Comparer avec la méthode simple**, puis **Valider** (une tournée est créée pour chaque équipe) ou **Annuler**.

**Comment ça marche, en quatre étapes.**

1. **On lit les données du jour** : les collectes à planifier (position, créneau, durée) et les équipes disponibles (dépôt, horaires).
2. **On sait vérifier la journée d'une équipe.** Pour un ordre de passage donné, on part du dépôt, on roule jusqu'à la collecte (à vol d'oiseau, à 20 km/h), on attend l'ouverture du créneau si on est en avance, on fait le service, et on repart. Si un service finit après la fermeture de son créneau, ou si l'équipe rentre au dépôt trop tard, cet ordre est impossible.
3. **On cherche le meilleur planning.** Pour chaque collecte, on compte ses places possibles (quelle équipe, à quelle position dans la journée). On place d'abord **la plus contrainte**, celle qui a le moins de places. On essaie chacune de ses places, puis on passe à la suivante. Si un chemin mène à une impasse, on revient en arrière : c'est le **retour arrière**.
4. **On s'arrête intelligemment.** On garde le meilleur planning trouvé, et on abandonne toute piste qui ne peut plus faire mieux : c'est l'**élagage**. Si la recherche dure plus de 2 secondes, on rend le meilleur planning trouvé, et l'écran le signale.

Le « meilleur » planning est celui qui **place le plus de collectes**. À égalité, c'est celui qui **roule le moins**. La distance sert donc deux fois : comme contrainte (l'équipe a-t-elle le temps d'y aller ?) et pour départager deux plannings.

### Ce qui se passe quand l'utilisateur clique sur « Planifier »

![Le trajet d'une demande de planification, de l'écran à la base de données.](diagrammes/f08-parcours.svg){width=95%}

::: lecture
Les flèches pleines sont la demande ; les pointillés, la réponse. Le service lit les collectes du jour et les équipes dans le socle (étape 3), et les horaires des équipes dans la table propre à F08 (étape 4). L'algorithme calcule le planning (étapes 5 et 6). Le service l'enregistre comme « proposé » (étape 7) et le renvoie à l'écran, qui dessine la frise. L'algorithme ne connaît ni la base ni l'écran : on peut le tester seul.
:::

**Un exemple à la main.** Une équipe, deux collectes voisines (on ignore le trajet pour simplifier) :

![La méthode simple bloque B ; la recherche place B en premier, puis A.](diagrammes/f08-exemple.svg){width=85%}

| Collecte | Créneau | Durée | Marge (créneau − durée) |
|---|---|---|---|
| A | 9 h – 12 h | 60 min | 2 h |
| B | 9 h – 10 h | 60 min | **aucune** |

- **Méthode simple.** A et B ouvrent toutes les deux à 9 h ; elle prend A en premier. A occupe 9 h – 10 h. B devrait finir avant 10 h : impossible. **1 collecte sur 2.**
- **Recherche.** B n'a aucune marge : c'est la plus contrainte, elle passe d'abord. B de 9 h à 10 h, puis A de 10 h à 11 h. **2 collectes sur 2.**

La méthode simple échoue parce qu'elle ne revient jamais sur un choix.

**Les résultats sur nos données.** Nous avons ajouté une journée chargée à la démonstration : le mardi 15 décembre 2026, 14 collectes et 3 équipes (Nord de 8 h à 16 h, Est de 9 h à 13 h, Sud de 8 h à 17 h).

| Méthode | Collectes placées | Trajet total | Pistes examinées | Temps de calcul |
|---|---|---|---|---|
| Méthode simple | 10 / 14 | 116 min | 1 | 1 ms |
| Recherche | **11 / 14** | **58 min** | 343 | quelques ms |

La méthode simple envoie l'équipe Est, partie du dépôt Nord, faire une collecte rue de Tolbiac, au sud : elle traverse Paris et ne peut plus servir le nord-est. La recherche garde l'équipe Est au nord-est. Elle a examiné toutes les pistes utiles : **c'est le meilleur planning possible** pour ce jour. Les 3 collectes restantes ont chacune leur raison : un créneau trop court (rue Mouffetard : 30 minutes pour 45 minutes de service), une collecte à 18 h, quand aucune équipe ne travaille (rue de Vaugirard), et un conflit (avenue des Gobelins, faisable seule mais pas en même temps que ses voisines).

**La complexité.** On note n le nombre de collectes du jour et e le nombre d'équipes.

**En résumé : la réponse est quasi instantanée, grâce aux astuces de la recherche.** Sans elles, il faudrait essayer jusqu'à (n + e + 1)ⁿ plannings, soit environ 4 × 10¹⁷ pour notre journée de 14 collectes. En plaçant d'abord la collecte la plus contrainte et en abandonnant les pistes sans espoir, la recherche n'en examine que 343. La limite de 2 secondes garantit une réponse même un jour beaucoup plus chargé.

| Méthode | Ce qu'elle fait | Complexité |
|---|---|---|
| `TempsTrajet.minutes` | temps de trajet entre deux adresses | O(1) |
| `JourneeEquipe.calculer` | vérifie la journée d'une équipe et calcule les heures | O(k) pour k collectes |
| `PlanificateurGlouton.planifier` | méthode simple | O(n² · e) |
| `PlanificateurRecherche` (une étape) | compte les places de chaque collecte restante | O(n² · (n + e)) |
| `PlanificateurRecherche.planifier` | recherche complète | O((n + e + 1)ⁿ) au pire : exponentiel, d'où l'élagage et la limite de temps |

**Les cas particuliers.**

- **Un créneau plus court que la durée de service** : la collecte est non planifiée, avec la raison « créneau trop court ».
- **Une collecte en dehors des horaires de toutes les équipes** : non planifiée, raison « hors des horaires des équipes ».
- **Une équipe en avance** : elle attend l'ouverture du créneau (en pointillés orange sur la frise).
- **Un jour sans collecte** : planning vide, sans erreur.
- **Valider deux fois le même planning**, ou une collecte modifiée entre-temps : message d'erreur, et rien n'est modifié.

**Les données utilisées.** F08 lit les collectes, les équipes et les dépôts dans le socle commun. Elle ajoute ses propres tables (script `V108`) : les horaires des équipes (8 h – 17 h par défaut), les plannings calculés, les passages placés et les collectes non planifiées. À la validation, elle crée une tournée par équipe dans le socle, avec l'origine « F08 », et les collectes passent au statut « planifiée ».

**Les tests.** 44 tests automatiques vérifient F08. Exemples : l'exemple A/B donne bien 1 sur 2 pour la méthode simple et 2 sur 2 pour la recherche ; sur 300 petits cas tirés au hasard, la recherche trouve toujours le même résultat que l'essai de toutes les combinaisons ; sur 100 cas plus gros, elle ne fait jamais moins bien que la méthode simple ; chaque planning est revérifié par un contrôleur indépendant (créneaux, trajets, horaires) ; l'API renvoie les bons chiffres sur la journée du 15 décembre. Quand on casse volontairement l'élagage, 3 tests échouent aussitôt.

**Les limites.**

- Le trajet est calculé à vol d'oiseau, à vitesse constante. F04 pourra fournir la vraie durée par la route en v1.0.0.
- On ne tient pas compte de l'effectif ni des compétences des équipes (F07), ni de la place dans les véhicules (F05).
- Les horaires d'une équipe sont les mêmes tous les jours : pas de pause ni de congé.
- Au-delà de 2 secondes de calcul, le planning rendu est le meilleur trouvé, sans garantie d'être optimal.

**Part de l'IA.** F08 a été produite en grande partie avec une IA (Claude). Plusieurs compétences dépassent le plafond de l'équipe ; elles sont déclarées telles quelles, comme dans la fiche.

| Compétence | Part IA | Plafond | Commentaire |
|--------------|---------|---------|----------------------------------------------------|
| Idéation | 25 % | 30 % | L'idée vient de l'équipe. L'IA a proposé le périmètre (créneaux, horaires des équipes, trajets) et la comparaison avec une méthode simple ; je l'ai validé. |
| Conception | 25 % | 30 % ||Respect de l'architecture hexagonale proposé par le template du prof |
| Spécification | 85 % | 40 % | Fiche et critères d'acceptation rédigés par l'IA, relus par moi. |
| Algorithmique | 30 % | 30 % | Recherche avec retour arrière, heuristique de la plus contrainte et élagage écrits moi meme traduit en java et validé par l'ia. J'ai fait préciser le rôle de la distance. |
| Validation | 20 % | 20 % | Build complet et scénario joué sur ma machine, après intégration de F06. |
| Code | 70 % | 70 % |  |
| Tests | 60 % | 60 % |Les cas de test ont été définis par moi-même pour identifier les potentielles failles et les limites du code ; exécution et relecture assurées (avec appui de l'IA pour la rédaction/mise en forme) |
| CI/CD | 0 % | 80 % | Pas de changement. |
| Rédaction | 75 % | 70 % | l'IA a beaucoup aidé à la rédaction notamment de la java doc des commentaires de codes pour faciliter la relecture par mes collègues  |
| Débogage | 70 % | 70 % | Fichiers posés sur main par erreur, remis sur une branche ; conflit api.js avec F06 résolu avec l'aide de l'IA. |

## F09 — Réapprovisionnement intelligent du stock — *responsable à indiquer*

*À compléter.*

## F10 — Priorisation des objets à remettre en état — *responsable à indiquer*

*À compléter.*
