---
title: "Revive"
subtitle: "Dossier de projet — M1 MIAGE Apprentissage — v0.2.1 (à jour du 15/12/2026)"
author:
  - Jorys KANCEL, SALEKHA FALL, SARAH METREF, CAMILIA SABA, MOHAMED GUEYE
date: 15 décembre 2026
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

## F07 — Affectation des collectes aux équipes — Sarah METREF

::: enbref
F07 décide, pour un jour donné, **quelle équipe fait chaque collecte**. Elle respecte les compétences demandées (meubles lourds, électroménager, objets fragiles) et le nombre de collectes que chaque équipe peut faire dans la journée, au moindre coût. Elle utilise un **flot de coût minimum**, un algorithme de graphe capable de **revenir sur un choix déjà fait**. Sur notre journée de démonstration, elle affecte **les 14 collectes**, alors qu'une méthode simple en laisse **une sans équipe**.
:::

**Le besoin.** Certaines collectes demandent un savoir-faire. Une armoire se porte à trois, un lave-linge se débranche et se sangle, un lot de vaisselle se manipule avec soin. Chaque équipe a ses compétences, un effectif, un dépôt de départ et un nombre maximal de collectes par jour. À la main, on donne chaque collecte à l'équipe compétente la moins chère. Mais une équipe polyvalente, remplie trop tôt par des collectes faciles, n'a plus de place pour celle qu'elle seule pouvait faire. F07 répond à une question simple : **à quelle équipe confier chaque collecte, pour en faire le plus possible, au moindre coût ?**

**Ce que voit l'utilisateur.** Il choisit un jour (par exemple « mardi 15 décembre — 14 collectes ») et clique sur **Affecter**. Revive affiche :

- le nombre de collectes affectées (14 sur 14) et le coût total ;
- une **carte** où chaque collecte prend la couleur de son équipe, avec un trait depuis le dépôt de l'équipe ;
- pour chaque équipe, une jauge de charge (« 5 / 5 collectes ») et ses compétences ;
- le détail par collecte : l'équipe, la distance, le coût, ou la raison si elle reste sans équipe (« les équipes compétentes sont déjà au complet ») ;
- un bouton **Comparer flot et glouton**, qui met les deux méthodes côte à côte.

**Comment ça marche, en quatre étapes.**

1. **On lit les données du jour** : les collectes à planifier et les compétences qu'elles demandent, les équipes disponibles, leurs compétences et le nombre de collectes qu'elles peuvent faire.
2. **On calcule le coût de chaque couple (collecte, équipe).** Le coût compte l'aller-retour depuis le dépôt de l'équipe, à 0,60 € le kilomètre, et le temps de travail, à 18 € de l'heure par personne. La distance est la **vraie distance routière, calculée par F04**. Une petite équipe coûte moins cher en heures ; une équipe éloignée coûte plus cher en kilomètres.
3. **On construit un réseau de flot** (schéma ci-dessous). Chaque collecte envoie une unité de flot, vers une équipe compétente ou vers une sortie de secours « sans équipe », très pénalisée. Chaque équipe ne laisse passer que son nombre de places.
4. **On cherche le flot le moins cher.** On fait passer les collectes une par une, chaque fois par le chemin le moins cher du réseau. Ce chemin peut **emprunter un trajet à l'envers**, ce qui revient à reprendre une collecte à une équipe pour la donner à une autre. Grâce à la pénalité, le flot affecte d'abord le plus de collectes possible, puis choisit l'affectation la moins chère.

### Ce qui se passe quand l'utilisateur clique sur « Affecter »

![Le trajet d'une demande d'affectation, de l'écran aux données.](diagrammes/f07-parcours.svg){width=86%}

::: lecture
Les flèches pleines sont la demande qui part ; les flèches en pointillés sont la réponse qui revient. Le service lit les collectes et les équipes dans le socle (étape 3), puis leurs compétences et les capacités dans les tables de F07 (étape 4). Il demande ensuite à F04 la distance routière de chaque dépôt à chaque collecte (étape 5). Il calcule les coûts et confie le tout à l'algorithme (étapes 6 et 7). Rien n'est enregistré : on peut relancer le calcul autant de fois qu'on veut.
:::

**Un exemple à la main.** Deux collectes, deux équipes d'une seule place chacune :

| | Équipe Nord (meubles lourds) | Équipe Est |
|---|---|---|
| C1 (rien de particulier) | 40 € | 50 € |
| C2 (meubles lourds) | 60 € | — (pas la compétence) |

![Le réseau de flot de l'exemple. En vert, le flot final : C1 chez Est, C2 chez Nord.](diagrammes/f07-reseau.svg){width=82%}

- **La méthode simple (glouton)** donne C1 à Nord, parce que c'est moins cher (40 € contre 50 €). Il ne reste plus aucune équipe capable de porter des meubles lourds pour C2, qui reste sans équipe. **Résultat : 1 collecte, 40 €.**
- **Le flot** fait d'abord passer C1 par Nord (40 €), comme le glouton. Pour faire passer C2, le chemin le moins cher est source → C2 → Nord → C1 → Est → puits. Le passage « Nord → C1 » se fait à l'envers : il reprend C1 à Nord (−40 €) et la donne à Est (+50 €). Ce chemin coûte 60 − 40 + 50 = 70 €. **Résultat : 2 collectes, 110 €.**

La pénalité « sans équipe » (111 € ici) est plus grande que la somme des coûts les plus élevés de chaque collecte. Laisser une collecte de côté coûte donc toujours plus cher que de l'affecter.

**Les résultats sur nos données.** La journée de démonstration est celle de F08 : le 15 décembre, avec 14 collectes et 3 équipes.

- **Équipe Nord** (3 personnes, dépôt Nord) : meubles lourds et électroménager, 5 collectes par jour.
- **Équipe Est** (2 personnes, dépôt Nord) : électroménager et objets fragiles, 4 collectes par jour.
- **Équipe Sud** (3 personnes, dépôt Sud) : meubles lourds et objets fragiles, 5 collectes par jour.

Dix collectes demandent une compétence.

| Méthode | Collectes affectées | Sans équipe | Coût total | Calcul |
|---|---|---|---|---|
| Glouton | 13 / 14 | COL-F08-14 (électroménager, rue de Vaugirard) | 508,22 € | instantané |
| **Flot de coût minimum** | **14 / 14** | **aucune** | **552,39 €** | **14 chemins, < 1 ms** |

Le glouton donne COL-F08-06 (avenue Jean Jaurès, aucune exigence) à l'équipe Est, la moins chère, et COL-F08-09 à l'équipe Nord. Quand arrive la dernière collecte, de l'électroménager à l'autre bout de Paris, les deux équipes qui savent en faire sont pleines. Le flot reprend COL-F08-06 à l'équipe Est pour la donner à l'équipe Nord, et confie COL-F08-09 à l'équipe Sud. L'équipe Est a alors une place pour COL-F08-14. Le coût est plus élevé de 44 €, mais **une collecte de plus est faite** : un donateur n'est pas renvoyé à un autre jour.

**La complexité.** On note n le nombre de collectes du jour (14) et m le nombre d'équipes (3).

**En résumé : la réponse est instantanée.** Le réseau a n + m + 2 = 19 nœuds et 62 arcs (dont 31 couples collecte–équipe compatibles). Il faut au plus n = 14 chemins, chacun cherché en quelques centaines d'opérations. Le plus long, en réalité, est de demander à F04 les 28 distances routières (2 dépôts × 14 collectes) : quelques millisecondes chacune.

Le détail, pour les lecteurs qui connaissent la notation O(…) :

| Méthode | Ce qu'elle fait | Complexité |
|---|---|---|
| `AffectationEquipesService.affecter` | lit les données, calcule les n × m coûts (distances par F04) | O(n × m) appels à F04 |
| `AffectationParFlot.affecter` | construit le réseau : V = n + m + 2 nœuds, E ≤ n·m + 2n + m arcs | O(n × m) |
| `ReseauDeFlot.flotDeCoutMinimum` | au plus n chemins, chacun par Bellman-Ford | O(n × V × E) |
| `AffectationGloutonne.affecter` | pour chaque collecte, l'équipe la moins chère qui a de la place | O(n × m) |

Pourquoi Bellman-Ford, et pas Dijkstra comme dans F04 ? Les trajets « à l'envers » ont un coût négatif (reprendre une collecte fait gagner son coût), et Dijkstra ne fonctionne qu'avec des coûts positifs. Pourquoi pas la **méthode hongroise** ? Elle affecte une collecte à une seule équipe d'une seule place : il faudrait dupliquer chaque équipe autant de fois que ses places, et elle ne sait pas laisser une collecte de côté.

**Les cas particuliers.**

- **Aucune équipe n'a la compétence** : la collecte reste sans équipe, avec la raison (« aucune équipe disponible n'a les compétences demandées : électroménager »).
- **Les équipes compétentes sont pleines** : la collecte reste sans équipe, avec le nom de ces équipes.
- **Une équipe indisponible** ce jour-là n'est pas proposée.
- **Une équipe sans capacité enregistrée** peut faire 5 collectes par jour (valeur par défaut).
- **F04 ne peut pas calculer une distance** (réseau routier non importé, lieu hors zone) : la distance est estimée à vol d'oiseau + 30 %, et l'écran le signale.
- **Jour mal écrit ou méthode inconnue** : message d'erreur clair.

**Les données utilisées.** Les collectes, les équipes et les dépôts viennent du socle. La journée du 15 décembre est celle préparée pour F08. Les compétences et les capacités sont stockées dans quatre petites tables propres à F07. Les distances viennent du réseau routier OpenStreetMap de F04.

**Les tests.** 25 tests automatiques vérifient F07. Exemples :

- l'exemple à la main donne bien 2 collectes et 110 € avec le flot, contre 1 seule avec le glouton ;
- sur **300 problèmes tirés au hasard**, le flot trouve toujours le même résultat qu'une recherche exhaustive, qui essaie toutes les affectations possibles ;
- les compétences et les places des équipes sont toujours respectées ;
- le flot n'affecte jamais moins de collectes que le glouton ;
- sur la journée de démonstration, l'API renvoie bien 14 collectes sur 14 avec le flot et 13 avec le glouton.

Pour vérifier que les tests détectent vraiment les erreurs, on a volontairement empêché le flot d'emprunter les trajets à l'envers : 4 tests ont aussitôt échoué.

**Les limites.**

- L'affectation est recalculée à chaque fois : elle n'est ni enregistrée ni validée (prévu pour la v1.0.0).
- Les horaires ne sont pas vérifiés : c'est le rôle de F08. Ici, la capacité d'une équipe est un simple nombre de collectes par jour.
- Chaque collecte est comptée comme un aller-retour depuis le dépôt. L'enchaînement des collectes d'une même équipe relève de F06.
- Les tarifs (0,60 €/km, 18 €/h par personne) sont fixés dans le code.

**Ce qu'on a fait pour cette version.**

| Étape | Ce qui a été fait | État |
|---|---|---|
| 1. Idée | fiche complète : besoin, réseau de flot, exemple à la main, complexité, cas particuliers | faite |
| 2. Serveur | tables des compétences et capacités (migration V107), flot de coût minimum, glouton, coûts avec les distances de F04 | fait, compile |
| 3. Tests | 25 tests automatiques, dont la comparaison avec une recherche exhaustive | tous réussis |
| 4. API | `GET /api/v1/affectations-equipes`, comparaison, liste des jours | fonctionne |
| 5. Écran | choix du jour et de la méthode ; carte colorée par équipe ; charge des équipes ; comparaison | scénario joué de bout en bout |
| Livraison | branche `feature/f07-affectationequipes` poussée sur GitHub, intégrée dans la version v0.2.1 | en cours |

**Part de l'IA.** F07 a été produite avec une IA (Claude) le jour du rendu. Plusieurs compétences dépassent le plafond de l'équipe ; elles sont déclarées telles quelles, comme dans la fiche.

| Compétence | Part IA | Plafond | Commentaire |
|--------------|---------|---------|----------------------------------------------------|
| Idéation | 50 % | 30 % | Le sujet (flot de coût minimum, compétences, capacités) vient de la proposition de l'équipe. Brancher les coûts sur ma F04 et reprendre la journée de F08 sont des choix faits avec l'IA. |
| Conception | 85 % | 30 % | Architecture proposée par l'IA sur le modèle de F04, F06 et F08. |
| Spécification | 90 % | 40 % | Critères d'acceptation rédigés par l'IA, relus par moi. |
| Algorithmique | 95 % | 30 % | Réseau de flot et plus courts chemins successifs écrits par l'IA ; je sais dérouler l'exemple à la main. |
| Validation | 60 % | 20 % | Build complet et écran essayé sur ma machine. |
| Code | 100 % | 70 % | Écrit par l'IA. |
| Tests | 100 % | 60 % | Écrits par l'IA. |
| CI/CD | 0 % | 80 % | Pas de changement. |
| Rédaction | 95 % | 70 % | Fiche et dossier rédigés par l'IA, relus par moi. |
| Débogage | 85 % | 70 % | Corrections faites par l'IA pendant l'intégration. |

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

## F09 — Réapprovisionnement intelligent du stock — Jorys KANCEL

::: enbref
F09 indique, pour chaque catégorie d'objets, **quand déclencher une collecte et combien d'unités récupérer**, pour éviter les ruptures sans encombrer l'entrepôt. Elle applique une **politique à seuil** : dès que le stock disponible passe sous un seuil calculé à partir de la demande moyenne, des délais et de leurs variations, une collecte est proposée, avec une priorité. Sur notre jeu de démonstration, elle corrige les stocks négatifs, s'adapte aux demandes irrégulières et limite le surplus grâce à un plafond réglable.
:::

**Le besoin.** Dans une structure de réemploi, les stocks évoluent de façon imprévisible. Les dons arrivent par vagues, tandis que les associations demandent certains objets régulièrement (mobilier, petit électroménager) et d'autres de temps en temps (vélos, instruments de musique). À la main, le responsable logistique se fie à un coup d'œil dans l'entrepôt : il déclenche une collecte trop tard, quand le rayon est déjà vide, ou il accumule des objets peu demandés qui prennent de la place. F09 répond à une question simple : **quelles catégories faut-il collecter dès aujourd'hui, et en quelle quantité, pour éviter les ruptures sans créer de surplus ?**

**Ce que voit l'utilisateur.** Il ouvre F09 et voit un tableau de pilotage :

- deux réglages : le **niveau de service** souhaité (90 %, 95 % ou 99 %) et un **plafond anti-surplus** (« Stock Max ») par catégorie ;
- pour chaque catégorie : le stock physique (modifiable à l'écran), le stock net disponible, le stock de sécurité, le seuil, la décision (**À collecter** en rouge ou **Stock OK** en vert) et la quantité recommandée ;
- un **score de priorité** (de 0 % à 100 %) et un diagnostic : le mode de calcul utilisé (normal, démarrage à froid ou demande irrégulière) et les alertes (stock négatif corrigé, délai très variable, historique court) ;
- un bouton **Simuler 30 jours** par catégorie, qui affiche le taux de rupture, le stock moyen, les objets inutilisés en fin de période et le nombre de collectes déclenchées.

**Comment ça marche, en quatre étapes.**

1. **On nettoie les données et on calcule le stock net.** Un stock négatif (erreur de saisie) est ramené à 0, avec une alerte. Le stock net additionne le stock en entrepôt et les objets déjà en cours de collecte : *S_net = stock en entrepôt + stock en transit*.
2. **On calcule un stock de sécurité et un seuil.** On note D la demande moyenne par jour, L le délai moyen d'une collecte en jours, et σ_D, σ_L leurs variations. Le stock de sécurité couvre les deux incertitudes à la fois : *SS = Z × √(L · σ_D² + D² · σ_L²)*, où Z dépend du niveau de service (1,65 pour 95 %). Le seuil vaut *s = D · L + SS* : la demande pendant le délai, plus la sécurité.
3. **On décide et on plafonne la quantité.** Si le stock net est sous le seuil, on vise le seuil plus 3 jours de demande, sans dépasser le plafond : *cible = min(Stock Max, ⌈s + 3·D⌉)*, et la quantité à collecter vaut *Q = cible − S_net*.
4. **On classe par urgence.** Le score de priorité mesure de combien on est sous le seuil : *P = (s − S_net) / s*. Les catégories les plus proches de la rupture passent en tête du tableau.

### Ce qui se passe quand l'utilisateur clique sur « Recalculer » ou « Simuler 30 jours »

![Le trajet d'une évaluation ou d'une simulation F09, de l'écran jusqu'au moteur de calcul.](diagrammes/f09-parcours.svg){width=85%}

::: lecture
Les flèches pleines sont la demande ; les pointillés, la réponse. Le service lit et nettoie les stocks du socle commun (étape 3), puis confie le calcul au moteur de politique à seuil (étape 4). Ce moteur ne connaît ni la base de données ni l'écran : on peut le tester seul. Si le serveur refuse une requête (protection CSRF), l'écran dispose d'une copie locale du calcul et répond quand même.
:::

**Un exemple à la main.** Les quatre catégories de démonstration, avec un niveau de service de 95 % (Z = 1,65) et un plafond de 50 :

![Stock net (barres) et seuil (pointillés) pour chaque catégorie. Sous le seuil : collecte proposée.](diagrammes/f09-seuils.svg){width=95%}

| Catégorie | Stock net | Sécurité (SS) | Seuil (s) | Décision | À collecter | Priorité |
|---|---|---|---|---|---|---|
| Vélos et trottinettes | 0 (−2 corrigé) | 11,28 | 18,48 | À collecter | +24 | 100 % |
| Mobilier et chaises | 10 (8 + 2 en transit) | 5,05 | 18,55 | À collecter | +23 | 46 % |
| Instruments de musique | 3 (3 jours d'historique) | 0,00 | 5,00 | À collecter | +12 | 40 % |
| Petit électroménager | 30 (25 + 5 en transit) | 2,39 | 8,39 | Stock OK | — | 0 % |

Le calcul pour **Mobilier et chaises** (D = 4,5 ; σ_D = 1,2 ; L = 3 ; σ_L = 0,5) :

- SS = 1,65 × √(3 × 1,44 + 20,25 × 0,25) = **5,05** ;
- s = 4,5 × 3 + 5,05 = **18,55** ;
- le stock net (10) est sous le seuil : on vise ⌈18,55 + 3 × 4,5⌉ = 33, donc **33 − 10 = 23 unités** à collecter.

Si l'utilisateur abaisse le plafond à 3, seuls les vélos (stock net 0) restent à collecter (+3) ; les autres catégories passent à « Stock OK ».

**Les résultats sur nos données.** Le simulateur rejoue la politique jour par jour sur 30 jours, en tenant compte du délai avant l'arrivée des objets collectés. Exemple sur Mobilier et chaises (stock initial 15, demande de 4 unités par jour, délai de 2 jours) :

| Niveau de service | Taux de rupture | Stock moyen | Objets inutilisés (fin) | Collectes déclenchées |
|---|---|---|---|---|
| 90 % (Z = 1,28) | 0,0 % | 18,4 unités | 14 unités (11,1 %) | 4 |
| 95 % (Z = 1,65) | 0,0 % | 20,1 unités | 16 unités (12,3 %) | 4 |
| 99 % (Z = 2,33) | 0,0 % | 22,3 unités | 18 unités (13,4 %) | 4 |

Plus on demande de sécurité, plus le stock moyen et le surplus augmentent : c'est le compromis que le responsable règle avec le niveau de service.

**La complexité.** On note N le nombre de catégories et H le nombre de jours simulés.

**En résumé : la réponse est instantanée.** Évaluer une catégorie ne demande que quelques opérations de calcul, quel que soit le volume d'historique. Simuler 30 jours prend moins d'une milliseconde.

| Méthode | Ce qu'elle fait | Complexité |
|---|---|---|
| `StockSanitizer.nettoyer` | corrige les stocks négatifs, vérifie les réglages | O(1) |
| `ReapprovisionnementService.evaluerCategorie` | calcule SS, s, Q et la priorité d'une catégorie | O(1) |
| `ReapprovisionnementService.evaluerToutesCategories` | évalue N catégories et les trie par urgence | O(N log N) |
| `SimulateurEvaluationService.simulerSurHistorique` | simule les stocks et les arrivages jour par jour | O(H) |

**Les cas particuliers.**

- **Un stock physique négatif** : ramené à 0, avec l'alerte « stock négatif corrigé », pour ne pas fausser la quantité à collecter.
- **Un démarrage à froid** (moins de 7 jours d'historique) : on utilise un seuil fixe (s = 5) et une quantité forfaitaire (Q = 10), tant que les statistiques ne sont pas fiables.
- **Une demande irrégulière** (au moins un jour sur deux sans demande) : la variation est recalculée sur les seuls jours actifs, pour ne pas sous-estimer le stock de sécurité.
- **Un délai très variable** (σ_L > la moitié de L) : signalé par une alerte et pris en compte dans le stock de sécurité.

**Les données utilisées.** F09 lit les catégories, les lots disponibles, les collectes en cours et les besoins exprimés dans le socle commun, sans modifier aucune table partagée.

**Les tests.** 10 tests automatiques vérifient F09 :

- 7 tests du calcul : cas normal, stock suffisant, stock négatif, démarrage à froid, demande irrégulière avec délai variable, plafond, tri par priorité ;
- 3 tests de la simulation : simulation sur 30 jours, ruptures pendant le premier délai, stock moyen qui augmente avec le niveau de service ;
- les tests d'architecture du projet (ArchUnit) passent aussi.

**Les limites.**

- Le coefficient Z suppose une demande qui suit une loi normale : pour de très petites quantités, c'est une approximation.
- La quantité à collecter ne tient pas encore compte de la place dans les véhicules (F05) ni des créneaux des équipes (F08) : ce lien est prévu en v1.0.0.

**Part de l'IA.** F09 a été développée avec une IA générative pour la structure du code Java, l'écran interactif et la rédaction de la documentation.

| Compétence | Part IA | Plafond | Commentaire |
|--------------|---------|---------|----------------------------------------------------|
| Idéation et conception | 25 % | 30 % | Choix de la politique à seuil et définition des 4 cas limites métier. |
| Algorithmique | 30 % | 30 % | Formule du stock de sécurité combinant demande et délai, et recalcul pour la demande irrégulière. |
| Code et API | 65 % | 70 % | Génération des objets d'échange, du contrôleur REST /api/f09 et de l'écran interactif avec calcul local de secours. |
| Tests et validation | 55 % | 60 % | Définition des scénarios de recette et écriture des 10 tests, plus la vérification ArchUnit. |
| Rédaction et débogage | 65 % | 70 % | Résolution du blocage CSRF sur les requêtes POST et rédaction de la fiche technique. |

## F10 — Priorisation des objets à remettre en état — Salekha FALL

::: enbref
F10 aide le responsable logistique à **choisir les objets à réparer** en fonction du budget disponible et de leur valeur estimée. Elle utilise l'algorithme du **sac à dos 0/1**, basé sur la programmation dynamique. Le but : **récupérer le plus de valeur possible** avec les objets remis en état, sans dépasser le budget de réparation.
:::

**Le besoin.** Certains objets collectés par Revive doivent être réparés avant d'être redistribués. Le budget ne permet pas toujours de tout réparer. Choisir seulement les objets les moins chers à réparer, ou ceux qui ont la plus grande valeur, ne donne pas forcément le meilleur résultat. F10 répond à une question simple : **quels lots réparer pour récupérer le plus de valeur, sans dépasser le budget ?**

**Ce que voit l'utilisateur.** Le responsable logistique consulte les lots à réparer et choisit ceux à prendre en compte. Il indique leur coût de réparation et le budget disponible, puis clique sur **Générer la sélection**. L'écran affiche :

- les lots retenus ;
- le coût total et la valeur estimée récupérée ;
- le nombre de lots et le budget restant.

**Comment ça marche, en quatre étapes.**

1. **On récupère les données.** L'application lit les lots du socle commun, leur état et leur valeur estimée. L'utilisateur indique les coûts de réparation.
2. **On filtre.** Seuls les lots qui ont besoin d'une réparation sont candidats. Un lot dont la réparation coûte plus que sa valeur est écarté.
3. **On cherche la meilleure combinaison.** L'algorithme remplit un tableau : pour chaque lot et chaque montant de budget possible, il compare deux choix, prendre le lot ou ne pas le prendre, et garde le meilleur. C'est la **programmation dynamique**.
4. **On reconstruit la sélection.** L'algorithme relit le tableau pour retrouver les lots de la meilleure combinaison. La sélection est enregistrée et affichée. Chaque lot est entier et ne peut être choisi qu'une fois : c'est le principe du **sac à dos 0/1**.

### Ce qui se passe quand l'utilisateur clique sur « Générer la sélection »

![Le trajet d'une demande de sélection, de l'écran à la base de données.](diagrammes/f10-parcours.svg){width=85%}

::: lecture
Les flèches pleines sont la demande ; les pointillés, la réponse. Le service lit les lots à réparer dans le socle (étape 3), les donne à l'algorithme du sac à dos (étapes 4 et 5), enregistre la sélection dans les tables propres à F10 (étape 6), puis la renvoie à l'écran. L'algorithme ne connaît ni la base ni l'écran : on peut le tester seul.
:::

**Un exemple à la main.** Le responsable dispose de 100 € et hésite entre quatre lots :

| Lot | Coût de réparation | Valeur estimée |
|---|---|---|
| A — Chaises | 60 € | 150 € |
| B — Table | 40 € | 100 € |
| C — Lampe | 20 € | 60 € |
| D — Ordinateur | 80 € | 180 € |

![Avec le même budget, le sac à dos récupère plus de valeur que la méthode simple.](diagrammes/f10-exemple.svg){width=95%}

- **Méthode simple** (la plus grande valeur d'abord) : elle prend D (80 €), puis C, le seul lot qui rentre encore (20 €). Valeur : **240 €**.
- **Sac à dos 0/1** : il essaie toutes les combinaisons utiles et trouve A + B (60 € + 40 €). Valeur : **250 €**, soit 10 € de plus pour le même budget (+4,17 %).

La méthode simple se trompe parce qu'en prenant d'abord le lot le plus précieux, elle n'a plus assez de budget pour une meilleure combinaison.

**Les résultats sur nos données.** La fonctionnalité a été testée avec six lots et un budget de 100 € :

| Lot | Coût | Valeur | Retenu |
|---|---|---|---|
| Lave-linge 7 kg | 50 € | 60 € | non |
| Ordinateurs portables | 60 € | 150 € | **oui** |
| Vélo adulte | 50 € | 50 € | non |
| Poussette | 30 € | 35 € | **oui** |
| Réfrigérateur table top | 10 € | 30 € | **oui** |
| Aspirateur | 100 € | 20 € | non (coût supérieur à la valeur) |

Résultat : **3 lots retenus**, pour un coût total de 100 € et une valeur récupérée de **215 €**. Il ne reste rien du budget. L'aspirateur est écarté d'office : sa réparation coûte plus qu'il ne vaut. Aucune autre combinaison ne fait mieux avec ces données.

**La complexité.** On note n le nombre de lots candidats et B le budget en euros.

**En résumé : la réponse est rapide, tant que le budget reste raisonnable.** Le tableau a n × B cases : pour 6 lots et 100 €, cela fait 600 cases. Essayer toutes les combinaisons demanderait jusqu'à 2ⁿ essais, ce qui devient vite impossible quand le nombre de lots grandit.

| Opération | Complexité |
|---|---|
| Filtrage des lots | O(n) |
| Construction du tableau | O(n × B) |
| Reconstruction de la sélection | O(n) |
| Temps total et mémoire | O(n × B) |

La complexité dépend de la **valeur** du budget, et pas seulement du nombre de lots : on dit qu'elle est *pseudo-polynomiale*. Une limite de cinq millions de cases protège la mémoire si le budget est très grand.

**Les cas particuliers.**

- **Un budget nul** : seuls les lots gratuits à réparer, avec une valeur positive, peuvent être retenus.
- **Aucun lot** : la sélection est vide.
- **Un coût supérieur à la valeur** : le lot est écarté.
- **Un coût supérieur au budget** : le lot n'est pas retenu.
- **Un lot en double, non éligible, ou un montant négatif** : la demande est refusée.

**Les données utilisées.** F10 lit les identifiants, les états et les valeurs estimées des lots dans le socle commun. Sa migration `V110` ajoute trois tables, sans modifier le socle :

| Table | Rôle |
|---|---|
| `cout_reparation` | le coût de réparation de chaque lot |
| `selection_reparation` | le budget et la date de chaque sélection |
| `ligne_selection_reparation` | les lots retenus, avec leurs coûts et leurs valeurs |

**Les tests.** Six tests unitaires vérifient que la valeur est bien maximale, que le budget est respecté, et les cas du budget nul, de la liste vide, des réparations gratuites et de la sélection unique de chaque lot. Le scénario a été joué dans l'application, sur l'ordinateur d'un autre membre du groupe : affichage, saisie et génération de la sélection.

**Les limites.**

- La demande réelle des associations n'est pas prise en compte : c'est la valeur estimée qui sert de critère.
- Les coûts de réparation sont saisis à la main, et les lots ne peuvent pas être découpés.
- Le temps de réparation et la disponibilité des réparateurs ne sont pas pris en compte.
- Un budget très élevé augmente le temps de calcul et la mémoire utilisée.
- La sélection ne confirme pas que la réparation a vraiment été faite.

**Part de l'IA.** ChatGPT a aidé à la conception, à l'explication et à l'écriture de l'algorithme, au code Java, à la migration, à l'API, à l'écran et aux tests, ainsi qu'à la correction des erreurs.

*Tableau détaillé de la part de l'IA, compétence par compétence : à compléter par Salekha FALL, comme dans la fiche de la feature.*
