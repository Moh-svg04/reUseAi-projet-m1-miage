---
title: "Revive — Socle commun"
subtitle: "Guide de reprise pour l'équipe : choix, base de données, conventions et branchement des 15 features"
author:
  - Préparé par Mohamed GUEYE pour Jorys KANCEL, SALEKHA FALL, SARAH METREF et CAMILIA SABA
date: 29 novembre 2026
---

<!-- Source de ce PDF : doc/socle/guide-socle.md — compilation : make -C doc socle -->

# Pourquoi un socle commun

Le template du prof fournit l'outillage : Spring Boot 4, architecture hexagonale, Flyway, ArchUnit, CI, dossier PDF. Il ne contient **aucun modèle métier**. Or nos 15 features manipulent toutes les mêmes objets : des collectes, des lots d'objets, des associations et leurs besoins, des véhicules, des tournées. Si chacun crée « sa » table `objet` ou « sa » classe `Vehicule`, on aura 15 modèles incompatibles et des conflits de migrations à chaque fusion.

Le socle commun règle ce problème **une fois pour toutes** : il fixe le modèle partagé (l'entité pivot et ce qui gravite autour), la base de données, l'API de lecture, les données de démonstration et un front qui affiche tout cela. Ensuite, **chaque feature ne fait qu'ajouter son module**, sans toucher aux fichiers des autres.

**Ce que le socle fait :**

- le modèle métier commun, en architecture hexagonale (module `fr.miage.revive.socle`) ;
- la base de données commune : migrations `V2` (schéma) et `V3` (référentiel) ;
- une API REST pour lire et créer les données communes, avec des erreurs au format `problem+json` ;
- un jeu de démonstration réaliste (18 collectes, 38 lots, 5 associations…) ;
- un front branché sur la vraie API, avec un emplacement prêt pour l'écran de chaque feature ;
- **une prise réservée par feature** : package Java, plage de numéros de migration, endpoint proposé, fichier front, fiche pré-remplie ;
- des tests : domaine, services avec faux adaptateurs, intégration de l'API et du jeu de démo, règle d'architecture.

**Ce que le socle ne fait pas, volontairement :** aucun algorithme des features n'est codé. Le `CLAUDE.md` du prof impose que **le cœur de chaque algorithme soit écrit par l'étudiant qui porte la feature**, et la note porte sur ce travail. Le socle n'est pas une feature non plus : c'est du modèle et du CRUD, que le prof ne compte pas comme une feature.

## Ce qui a changé par rapport à l'archive de départ

| Élément | Avant | Maintenant | Pourquoi |
|---|---|---|---|
| `api/DemoData.java`, `api/ReviveController.java` | résultats « d'algorithmes » codés en dur | **supprimés** | Le CLAUDE.md interdit de faire passer une simulation pour un algorithme. |
| `features/FeatureCatalog.java`, `domain/ReviveModels.java` | catalogue et modèles hors architecture hexagonale | **supprimés**, remplacés par le module `socle` | Respect de la structure `domain / application / adapter / config`. |
| `front/app.js` | données recopiées en dur dans le JavaScript | réécrit : tout vient de l'API | Le front ne doit connaître que l'API. |
| `front/style.css` | une parenthèse manquante dans `--shadow` annulait **toute** la feuille de style | corrigé | Bug du prototype. |
| `CorsConfiguration` | `PATCH` non autorisé | `PATCH` ajouté | Changement de statut par `PATCH`. |
| `application.properties` | — | `spring.flyway.out-of-order=true` | Voir la partie sur les migrations. |
| `doc/features/F01…F15/README.md` | dossiers vides de contenu | fiches `doc/features/Fnn-<module>.md` pré-remplies | Format du modèle du prof et prise réservée. |

Tout le reste du template (Gradle, workflows CI, `CLAUDE.md`, `CONTRIBUTING.md`, dossier, site) est conservé tel quel.

# Architecture

```
Front (HTML/CSS/JS natif)  --HTTP/JSON-->  API REST /api/v1  -->  Services (Java pur)  -->  Ports de sortie  -->  JPA  -->  BD
                                           adapter/in/web         application/service      application/port/out   adapter/out/persistence
```

Le code du back est découpé en **un module par domaine fonctionnel** : `socle` pour le commun, puis un module par feature (`regroupement` pour F03, `chargement` pour F05, etc.).

```
src/main/java/fr/miage/revive/
├── api/                      transverse : /api/v1/info + GestionnaireErreurs (exceptions -> problem+json)
├── config/                   transverse : CORS
├── socle/                    LE SOCLE COMMUN
│   ├── domain/model/         records immuables + invariants (LotObjet, Collecte, Tournee…)
│   ├── domain/exception/     DonneeInvalide (400), RessourceIntrouvable (404), Conflit (409)
│   ├── application/port/in/  ConsulterReferentiel, GererCollectes, GererLotsObjets, … (9 ports)
│   ├── application/port/out/ un Repository par agrégat (implémenté en JPA)
│   ├── application/service/  un service par port d'entrée, sans Spring
│   ├── adapter/in/web/       contrôleurs REST + DTO Requete / Reponse
│   ├── adapter/out/persistence/ entités JPA, dépôts Spring Data, adaptateurs
│   └── config/               SocleConfiguration : assemble les services en beans
├── prevision/                F01 (réservé, vide : package-info.java)
├── appariement/              F02
├── …                         F03 à F15 (voir le tableau des prises)
```

**La règle d'or : une feature ne parle au socle que par ses ports d'entrée.** Elle injecte par exemple `GererCollectes` ou `GererLotsObjets` et utilise les objets du domaine (`Collecte`, `LotObjet`, `Coordonnees`…). Elle n'utilise **jamais** les tables du socle en SQL, ni ses entités JPA, ni ses services, ni ses ports de sortie. Une règle ArchUnit ajoutée au test `ArchitectureHexagonaleTest` (`lesFeaturesPassentParLesPortsDuSocle`) **fait échouer le build** si cette règle est violée. Ainsi, si le socle change son stockage, aucune feature ne casse.

## Choix techniques et justifications

| Choix | Justification | Alternative écartée |
|---|---|---|
| Objets du domaine en `record` avec vérification dans le constructeur | Un objet invalide ne peut pas exister (*fail fast*), comme le demande le CLAUDE.md. Immuable, donc partageable sans risque entre features. | Classes avec setters : on peut créer un lot de poids négatif. |
| Services sans Spring, assemblés dans `SocleConfiguration` | Testables avec de faux adaptateurs en mémoire, sans base ni contexte Spring. Imposé par ArchUnit. | `@Service` dans `application` : interdit par la règle d'architecture. |
| Entités JPA séparées du domaine | Le domaine reste du Java pur ; JPA est un détail d'adaptateur. | Annoter les records du domaine en JPA : interdit, et JPA n'aime pas l'immuabilité. |
| Clés étrangères stockées en `Long` (pas de `@ManyToOne`) | Pas de chargement paresseux surprise (`open-in-view=false`), pas de graphe d'objets entre modules. Une feature lit ce dont elle a besoin par les ports. | Relations JPA : couplage fort et `LazyInitializationException`. |
| Statuts en `String` dans l'entité JPA, en `enum` dans le domaine | Évite les incompatibilités de type enum entre H2 et PostgreSQL au `ddl-auto=validate`. | `@Enumerated` : comportement différent selon le SGBD. |
| Une exception par cas HTTP, traduite dans `GestionnaireErreurs` | Erreurs RFC 9457 uniformes pour toute l'API, y compris les features. | `ResponseStatusException` dans chaque contrôleur. |

# Base de données

![Schéma du socle commun (source : `doc/socle/schema-bdd.dot`)](schema-bdd.svg){width=100%}

## Conventions de nommage

| Élément | Convention | Exemple |
|---|---|---|
| Table | `snake_case`, **singulier**, français | `lot_objet`, `etape_tournee` |
| Clé primaire | `id BIGINT GENERATED BY DEFAULT AS IDENTITY` | `id` |
| Référence métier | `reference VARCHAR(30)` unique, lisible, préfixée | `COL-001`, `LOT-012`, `VEH-02` |
| Clé étrangère | `<table>_id` | `collecte_id`, `categorie_id` |
| Contraintes | `uk_<table>_<col>`, `fk_<table>_<cible>`, `ck_<table>_<règle>`, `ix_<table>_<col>` | `ck_lot_objet_poids` |
| Unités dans le nom | quand ce n'est pas évident | `poids_kg`, `volume_m3`, `cout_estime_euros`, `emission_co2_g_km` |
| Statut | `VARCHAR(20)` + `CHECK (statut IN (…))`, valeurs en MAJUSCULES | `A_PLANIFIER`, `EN_STOCK` |
| Tables d'une feature | préfixe libre mais explicite, pas de nom générique | `affectation`, `troncon`, `seuil_reapprovisionnement` |

Pourquoi **deux identifiants** (`id` et `reference`) ? `id` sert aux jointures et aux URL de l'API. `reference` sert aux humains (affichage, données de démo, tests). Grâce à elle, les données de démo retrouvent les clés étrangères sans jamais écrire un `id` en dur.

## Les tables du socle

| Table | Rôle | Utilisée par |
|---|---|---|
| `categorie_objet` | nomenclature commune (10 catégories : `MOBILIER`, `INFORMATIQUE`…) | toutes |
| `zone` | découpage géographique (4 zones parisiennes) | F01, F03, statistiques |
| `depot` | départ et retour des tournées, stockage | F04, F06, F11 |
| `campagne` | période qui regroupe des collectes | toutes, pour filtrer |
| `collecte` | point de collecte : adresse, coordonnées, jour, créneau du donateur, durée de service, coût estimé | F03, F04, F06, F07, F08, F11, F14 |
| **`lot_objet`** | **entité pivot** : lot d'objets homogènes (même catégorie, même état) proposé lors d'une collecte | F02, F05, F09, F10, F12, F13, F14 |
| `association` | bénéficiaire, avec adresse géolocalisée | F02, F13 |
| `besoin` | besoin d'une association : catégorie, quantité, priorité 1 à 5, date limite | F01, F02, F09, F13 |
| `vehicule` | capacités poids et volume, émissions CO₂, disponibilité | F05, F06, F15 |
| `equipe` | effectif, disponibilité, dépôt | F07, F08 |
| `tournee` | plan de passage : dépôt, véhicule et équipe facultatifs, statut, origine | F06, F08, F11, F15 |
| `etape_tournee` | ordre de passage des collectes d'une tournée (1, 2, 3…) | F06, F08, F11, F15 |

## Les décisions de modélisation importantes

**L'entité pivot est le lot d'objets, pas l'objet unitaire.** Un particulier donne rarement *un* objet : il donne « 40 romans de poche » ou « 4 chaises ». Le lot regroupe des objets de même catégorie et de même état. Son poids et son volume sont **ceux du lot entier**, ce qui est directement ce dont F05 (chargement) a besoin. La quantité permet à F02 et F13 de raisonner en nombre d'objets. Le dossier de lancement parlait déjà du « lot d'objets » comme modèle commun.

**Cycle de vie d'un lot** : `A_COLLECTER` → `EN_STOCK` (après la collecte) → `AFFECTE` (F02 ou F13 l'a attribué à un besoin) → `REDISTRIBUE`. Un lot peut aussi être `ECARTE` (hors d'usage). Le stock de F09 se calcule simplement à partir des lots `EN_STOCK` d'une catégorie : il n'y a pas de table de stock à synchroniser.

**Montants en euros entiers** (`cout_estime_euros`, `valeur_estimee_euros`). Les sacs à dos de F10 et F14 se programment en O(n·B) avec un budget **entier** B. Stocker des entiers évite à chacun de discrétiser des décimaux à sa manière.

**Poids et volume en `DOUBLE PRECISION`.** Ce sont des mesures physiques. F05 les compare à des capacités : aucun besoin d'exactitude au centime.

**L'adresse est recopiée** (rue, code postal, ville, latitude, longitude, zone) dans `depot`, `collecte` et `association`, au lieu d'une table `adresse` séparée. Une collecte a une seule adresse, qui ne change pas. Une table de plus imposerait une jointure à chaque lecture pour aucun gain. En Java, c'est un objet valeur unique (`Adresse` + `Coordonnees`), donc pas de duplication de code.

**Coordonnées GPS obligatoires** (WGS 84, degrés décimaux). F03, F04, F06, F11 et F15 en ont besoin. `Coordonnees.distanceKm()` donne la distance à vol d'oiseau (formule de haversine) : c'est un outil partagé, pas l'algorithme d'une feature. Les distances routières viendront de F04.

**Les tournées sont dans le socle**, alors que ce sont des résultats de calcul. Quatre features les partagent : F06 en crée, F11 en modifie une copie, F08 les planifie, F15 les compare. Si F06 les définissait seule, les trois autres dépendraient de son module. La colonne `origine` dit qui l'a produite (`MANUELLE`, `F06`, `F11`…). Le départ et le retour au dépôt sont implicites : `etape_tournee` ne contient que les collectes, dans l'ordre.

**Les données propres à une feature restent dans la feature.** Compétences d'équipes (F07), graphe routier (F04), seuils de stock (F09), coûts de réparation (F10), affectations (F02)… Chaque feature ajoute ses tables dans sa propre migration. Le socle ne contient que ce qui est partagé par au moins deux features.

## Migrations Flyway : qui prend quel numéro

| Version | Contenu | Propriétaire |
|---|---|---|
| `V1__init.sql` | vide (template) | — |
| `V2__socle_commun.sql` | les 12 tables du socle | socle |
| `V3__referentiel_initial.sql` | 10 catégories et 4 zones | socle |
| `V4` à `V99` | évolutions futures du socle (une colonne commune, une catégorie…) | socle, **après accord de l'équipe** |
| `V101` à `V115` | première migration de la feature F01 à F15 (`V1nn` = feature Fnn) | la feature |
| `V1nn_1`, `V1nn_2`… | migrations suivantes de la même feature (Flyway lit `V103_1` comme 103.1) | la feature |
| `db/demo/R__donnees_demo.sql` | jeu de démo du socle (profil `demo`) | socle |
| `db/demo/R__demo_fnn_<module>.sql` | jeu de démo d'une feature | la feature |

Comme chaque feature a sa plage, **deux personnes ne peuvent jamais prendre le même numéro**. Les features seront fusionnées dans n'importe quel ordre : `spring.flyway.out-of-order=true` permet d'appliquer `V103` après `V105` sur une base PostgreSQL déjà migrée. Avec H2 (tests, profil `h2`), la base repart de zéro à chaque lancement, donc la question ne se pose pas.

**Règles inchangées du template** : une migration poussée n'est jamais modifiée (on en ajoute une), et les données de démo sont idempotentes (`INSERT … SELECT … WHERE NOT EXISTS`).

# API REST du socle

Toutes les routes sont sous `/api/v1` et sont visibles dans Swagger UI (`/swagger-ui.html`).

| Ressource | Routes | Filtres |
|---|---|---|
| Référentiel | `GET /categories`, `GET /zones`, `GET /depots`, `GET /depots/{id}` | — |
| Campagnes | `GET /campagnes`, `GET /campagnes/{id}`, `POST /campagnes` | — |
| Collectes | `GET /collectes`, `GET /collectes/{id}`, `GET /collectes/{id}/lots`, `POST /collectes`, `PATCH /collectes/{id}/statut` | `?statut=A_PLANIFIER` |
| Lots d'objets | `GET /lots`, `GET /lots/{id}`, `POST /lots`, `PATCH /lots/{id}/statut` | `?statut=EN_STOCK` |
| Associations | `GET /associations`, `GET /associations/{id}`, `GET /associations/{id}/besoins`, `POST /associations` | — |
| Besoins | `GET /besoins`, `GET /besoins/{id}`, `POST /besoins`, `PATCH /besoins/{id}/statut` | `?statut=OUVERT` |
| Véhicules | `GET /vehicules`, `GET /vehicules/{id}`, `POST /vehicules` | `?disponible=true` |
| Équipes | `GET /equipes`, `GET /equipes/{id}`, `POST /equipes` | — |
| Tournées | `GET /tournees`, `GET /tournees/{id}`, `POST /tournees`, `PATCH /tournees/{id}/statut` | — |

Codes de retour : `200` (lecture, changement de statut), `201` avec en-tête `Location` (création), `400` (DTO invalide, statut inconnu, invariant violé), `404` (ressource ou clé étrangère inexistante), `409` (référence déjà utilisée, contrainte de la base). Toutes les erreurs sont en `application/problem+json`, avec un `detail` lisible en français.

Il n'y a pas de suppression (`DELETE`) ni de modification complète (`PUT`) : aucune feature n'en a besoin pour l'instant. On les ajoutera dans le socle si le besoin apparaît.

# Jeu de démonstration

Chargé avec le profil `demo` (`--spring.profiles.active=h2,demo`). Toutes les données sont fictives, avec des adresses parisiennes réalistes et cohérentes avec leurs coordonnées GPS.

| Donnée | Contenu | Intérêt pour les features |
|---|---|---|
| 2 campagnes | hiver 2026 (en cours), printemps 2027 (préparée) | filtrage par campagne |
| 18 collectes | 4 zones, du 8 au 12 décembre 2026 ; 15 à planifier, 1 planifiée, 1 effectuée, 1 annulée | F03 : groupes et points isolés ; F08 : créneaux qui se chevauchent ; F11 : collecte annulée |
| 38 lots | 10 catégories ; 4 `EN_STOCK`, 9 `A_REPARER`, 1 `HORS_USAGE` | F02, F09 : stock ; F10 : lots à réparer ; F05 : poids de 1 à 65 kg |
| quasi-doublons | `LOT-001` / `LOT-011` (canapé gris 3 places), `LOT-010` / `LOT-037` (manteaux) | F12 : vrais positifs à détecter |
| 5 associations, 14 besoins | priorités 1 à 5, avec ou sans date limite ; 13 ouverts, 1 satisfait | F01, F02, F13 |
| 4 véhicules, 3 équipes, 2 dépôts | dont un vélo cargo **indisponible** et un véhicule électrique (0 g CO₂/km) | F05, F07, F15 : cas limites |
| 1 tournée | `TOUR-0001`, saisie à la main, 2 étapes | exemple de la structure pour F06, F11 et F15 |

Chaque feature peut ajouter ses propres données de démo dans `R__demo_fnn_<module>.sql`. Elle n'y insère que dans **ses** tables.

# Brancher une feature : la marche à suivre

La démarche du prof (idéation → back → tests → API → front) reste la même. Voici où chaque étape se branche dans le socle.

1. **Idéation.** Compléter la fiche `doc/features/Fnn-<module>.md`, déjà pré-remplie à partir de la proposition validée (besoin, algorithme, mesure, complexité, cas limites, prise réservée). La faire relire par un autre membre. Ouvrir l'issue.
2. **Branche.** `git switch develop && git pull && git switch -c feature/<issue>-fnn-<module>`.
3. **Migration.** Créer `src/main/resources/db/migration/V1nn__fnn_<nom>.sql`, avec uniquement **vos** tables. Vos clés étrangères peuvent pointer vers les tables du socle (`REFERENCES lot_objet (id)`).
4. **Domaine.** Dans `fr.miage.revive.<module>.domain` : votre modèle et **votre algorithme**, en Java pur. Vous pouvez réutiliser les records du socle (`LotObjet`, `Collecte`, `Coordonnees`…).
5. **Application.** Votre port d'entrée (`<module>.application.port.in`), votre service qui **reçoit les ports du socle par son constructeur**, par exemple :

    ```java
    public class RegroupementService implements RegrouperCollectes {
        private final GererCollectes collectes;          // port d'entrée du socle
        private final RegroupementRepository resultats;   // VOTRE port de sortie
        public RegroupementService(GererCollectes collectes, RegroupementRepository resultats) { … }
        // le service lit collectes.lister(StatutCollecte.A_PLANIFIER), appelle VOTRE algorithme du domaine,
        // puis enregistre le résultat par resultats.enregistrer(…)
    }
    ```

6. **Assemblage.** Une classe `<module>.config.<Module>Configuration` (`@Configuration`) qui déclare votre service en `@Bean`. Spring lui fournit automatiquement les ports du socle déjà déclarés dans `SocleConfiguration`.
7. **Persistance et API.** `adapter/out/persistence` pour vos tables, `adapter/in/web` pour vos endpoints sous le chemin proposé dans la fiche. Pour les erreurs, levez les exceptions du socle (`DonneeInvalideException`, `RessourceIntrouvableException`, `ConflitException`) : `GestionnaireErreurs` les traduit en `problem+json`.
8. **Tests.** Algorithme (cas limites, propriétés à graine fixe), service avec faux adaptateurs (inspirez-vous de `FauxAdaptateurs` dans les tests du socle), intégration MockMvc (modèle : `SocleApiIT`).
9. **Front.** Créer `front/features/fnn-<module>.js` qui exporte `afficher(conteneur)`. Ajouter vos appels dans le bloc « features » de `front/api.js`. Dans `front/features/registre.js`, renseigner votre nom et remplacer `ecran: null` par `ecran: () => import('./fnn-<module>.js')`. Votre écran apparaît alors dans « Fonctionnalités ».
10. **PR vers `develop`**, relue par un autre membre, avec la section « Usage de l'IA ».

**Fichiers partagés que chaque feature touche, et seulement d'une ligne ou d'un bloc :** `front/features/registre.js` (votre entrée), `front/api.js` (votre bloc), `README.md` (votre ligne dans le tableau des features). Les conflits Git y sont triviaux à résoudre. **Ne modifiez pas le socle dans votre PR de feature** : si vous avez besoin d'une colonne commune, proposez-la à l'équipe et faites une PR « socle » séparée, avec une migration `V4`, `V5`…

## Le tableau des prises

| Réf. | Feature | Package `fr.miage.revive.…` | 1re migration | Endpoint proposé | Ports du socle utiles |
|---|---|---|---|---|---|
| F01 | Prévision de la demande par zone | `prevision` | `V101` | `/previsions` | Besoins, Associations, Référentiel |
| F02 | Correspondance objets / demandes | `appariement` | `V102` | `/appariements` | LotsObjets, Besoins, Associations |
| F03 | Regroupement géographique | `regroupement` | `V103` | `/regroupements` | Collectes |
| F04 | Plus court itinéraire | `itineraire` | `V104` | `/itineraires` | Référentiel, Collectes, Associations |
| F05 | Répartition dans les véhicules | `chargement` | `V105` | `/chargements` | LotsObjets, Véhicules |
| F06 | Optimisation de tournée | `optimisationtournee` | `V106` | `/optimisations-tournee` | Collectes, Référentiel, Tournées |
| F07 | Affectation aux équipes | `affectationequipes` | `V107` | `/affectations-equipes` | Collectes, Équipes |
| F08 | Planification avec créneaux | `planification` | `V108` | `/planifications` | Collectes, Équipes, Tournées |
| F09 | Réapprovisionnement du stock | `reapprovisionnement` | `V109` | `/reapprovisionnements` | LotsObjets, Besoins |
| F10 | Priorisation des remises en état | `remiseenetat` | `V110` | `/remises-en-etat` | LotsObjets |
| F11 | Replanification après imprévu | `replanification` | `V111` | `/replanifications` | Tournées, Collectes |
| F12 | Détection des doublons | `doublons` | `V112` | `/doublons` | LotsObjets |
| F13 | Allocation équitable | `allocationequitable` | `V113` | `/allocations-equitables` | LotsObjets, Besoins, Associations |
| F14 | Sélection sous budget | `selectionbudget` | `V114` | `/selections-budget` | Collectes, LotsObjets |
| F15 | Comparaison de plans (Pareto) | `comparaisonplans` | `V115` | `/comparaisons-plans` | Tournées, Véhicules, Collectes |

Les endpoints sont des propositions (noms au pluriel, sans verbe, comme le demande le CLAUDE.md) : chacun reste libre de les ajuster dans sa fiche.

# Lancer, tester, vérifier

```bash
./gradlew build          # compile, lance tous les tests, mesure la couverture
./gradlew bootRun --args='--spring.profiles.active=h2,demo'
# raccourcis : LANCER-REVIVE.bat (Windows) ou ./outils/lancer-demo.sh (Linux/macOS)
```

Puis ouvrir <http://localhost:8080> (front embarqué) et <http://localhost:8080/swagger-ui.html> (API). Avec PostgreSQL : `docker compose up -d`, puis `--spring.profiles.active=demo`.

| Test | Type | Ce qu'il vérifie |
|---|---|---|
| `CoordonneesTest` | unitaire | distance Paris–Lyon, distance nulle, symétrie sur 200 points aléatoires (graine 42), bornes |
| `InvariantsDuDomaineTest` | unitaire | invariants de `LotObjet`, `Creneau`, `Besoin`, `Campagne`, `Tournee`, conversion des statuts |
| `CollecteEtLotServiceTest`, `TourneeServiceTest` | service + faux adaptateurs | clés étrangères inexistantes (404), références en double (409), filtres, ordre des étapes |
| `SocleApiIT` | intégration | migrations réelles, mapping JPA, 201 + `Location`, 400, 404, 409, parcours complet jusqu'à la tournée |
| `DonneesDemoIT` | intégration | le jeu de démo se charge sur le schéma et se relit par l'API (comptages exacts) |
| `ArchitectureHexagonaleTest` | architecture | règles du template et règle « les features passent par les ports du socle » |

**Ce qui a été vérifié pendant la préparation du socle :** les trois migrations et le jeu de démo ont été exécutés sur PostgreSQL, deux fois de suite pour vérifier l'idempotence. Toutes les colonnes des entités JPA ont été comparées une à une au schéma réel (noms et types : identiques). Le code Java a été compilé ; les tests unitaires et de services ont été exécutés (22 tests, tous verts ; ils ont d'ailleurs révélé un bug corrigé dans `Tournee`). Le front a été ouvert dans un navigateur sur les données de démo.

**Ce qui reste à vérifier chez vous avant le premier commit :** l'environnement de préparation n'avait pas accès à Maven Central. `./gradlew build` complet, les tests d'intégration Spring (`*IT`) sur H2 et le démarrage du JAR n'ont donc pas pu être exécutés. C'est la première chose à faire (voir la dernière partie).

# Organisation Git et mise en place

Le socle est livré comme **un seul commit de base** sur le dépôt, que tout le monde récupère avant de commencer sa feature :

```bash
git clone https://github.com/Moh-svg04/reUseAi-projet-m1-miage.git && cd reUseAi-projet-m1-miage
git switch -c socle-commun
# remplacer le contenu du dépôt par celui de l'archive (en gardant le dossier .git)
./gradlew build                      # DOIT passer avant de commiter
git add -A && git commit -m "feat(socle): modèle commun, migrations V2-V3, API, front et prises des 15 features"
git push -u origin socle-commun      # puis PR socle-commun -> develop (créer develop depuis main si besoin)
```

Après la fusion, chaque membre part de `develop` à jour pour créer sa branche de feature. Rappels du `CONTRIBUTING.md` : identité Git configurée avec l'e-mail de son compte GitHub, une branche et une PR par feature, relue par un autre membre, `main` réservée aux versions taguées.

## Décisions à valider en équipe

Ces points sont des choix raisonnables, mais l'équipe doit les confirmer rapidement, avant que les features s'appuient dessus :

- **Répartition des 15 features** entre les membres et par version (v0.1.0, v0.2.0, v1.0.0) : à reporter dans chaque fiche et dans `front/features/registre.js`.
- **Le lot comme entité pivot** et son cycle de vie (`A_COLLECTER` → `EN_STOCK` → `AFFECTE` → `REDISTRIBUE`).
- **Les annotations du prof** (PDF « M1 PRJ 2627 REVIVE lecture 2 ») : je ne les avais pas pour préparer le socle. Si elles demandent une autre modélisation, mieux vaut le savoir avant les premières features.
- **Les noms de packages et d'endpoints** proposés pour chaque feature.
- **La place de F01 (ML)** : le socle fournit l'historique des besoins, mais une vraie prévision demandera probablement un historique plus riche, à générer par la feature elle-même. Comme le note le dossier, des données synthétiques suffisent pour tester l'algorithme, pas pour revendiquer une précision réelle.
