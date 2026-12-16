# Revive — réemploi solidaire

[![CI](https://github.com/Moh-svg04/reUseAi-projet-m1-miage/actions/workflows/ci.yml/badge.svg?branch=main)](https://github.com/Moh-svg04/reUseAi-projet-m1-miage/actions/workflows/ci.yml)
[![Release](https://img.shields.io/github/v/release/Moh-svg04/reUseAi-projet-m1-miage?include_prereleases)](https://github.com/Moh-svg04/reUseAi-projet-m1-miage/releases)
[![License](https://img.shields.io/badge/license-Apache%202.0-blue.svg)](LICENSE)
<!-- Badges couverture et qualité : décommenter une fois CODECOV_TOKEN et SONAR_TOKEN configurés
     (Settings → Secrets and variables → Actions) et SONAR_KEY remplacé par la clé du projet SonarCloud.
[![codecov](https://codecov.io/gh/Moh-svg04/reUseAi-projet-m1-miage/graph/badge.svg)](https://codecov.io/gh/Moh-svg04/reUseAi-projet-m1-miage)
[![Quality Gate](https://sonarcloud.io/api/project_badges/measure?project=SONAR_KEY&metric=alert_status)](https://sonarcloud.io/summary/new_code?id=SONAR_KEY)
-->

**Revive organise la collecte d'objets donnés par des particuliers et leur redistribution aux associations qui en ont besoin.** Au-delà de la simple gestion, l'application propose des solutions calculées : regrouper les collectes proches, optimiser les tournées, charger les véhicules sans dépasser leur capacité, répartir équitablement les objets selon les besoins.

Projet M1 MIAGE Apprentissage · **[Page de projet](https://moh-svg04.github.io/reUseAi-projet-m1-miage/)** · [Dossier](doc/dossier.md) · [Releases](https://github.com/Moh-svg04/reUseAi-projet-m1-miage/releases)

> **Nouveau dans l'équipe ? Commencez par le [guide du socle commun](doc/socle/guide-socle.pdf)**, puis la fiche de votre feature dans [`doc/features/`](doc/features/README.md).

## Équipe

| Membre | GitHub |
|---|---|
| Jorys KANCEL | [@Sinie-Kun](https://github.com/Sinie-Kun) |
| Salekha FALL | [@salekhaf](https://github.com/salekhaf) |
| Sarah METREF | [@SarahMETREF](https://github.com/SarahMETREF) |
| Camilia SABA | [@fromwonderland](https://github.com/fromwonderland) |
| Mohamed GUEYE | [@Moh-svg04](https://github.com/Moh-svg04) |

## Lancer Revive en 2 minutes

Prérequis : **Java 21** ([Temurin](https://adoptium.net)). Ni Docker ni base de données à installer.

```bash
./gradlew bootRun --args='--spring.profiles.active=h2,demo'
```

Raccourcis : `LANCER-REVIVE.bat` (Windows) ou `./outils/lancer-demo.sh` (Linux/macOS).

| Adresse | Contenu |
|---|---|
| http://localhost:8080 | l'application, avec un jeu de démonstration (18 collectes, 38 lots, 5 associations…) |
| http://localhost:8080/swagger-ui.html | l'API REST, testable route par route |
| http://localhost:8080/h2-console | la base (JDBC URL `jdbc:h2:mem:revive`, utilisateur `sa`, sans mot de passe) |

**Avec PostgreSQL :** `docker compose up -d`, puis `./gradlew bootRun --args='--spring.profiles.active=demo'`.

**Depuis une release :** téléchargez le JAR dans [Releases](https://github.com/Moh-svg04/reUseAi-projet-m1-miage/releases), puis `java -jar revive-back-<version>.jar --spring.profiles.active=h2,demo`.

## Fonctionnalités

Chaque feature repose sur un algorithme identifié et touche les quatre couches (BD, back, API, front).

| Réf. | Feature | Algorithme | Responsable | Version | État |
|---|---|---|---|---|---|
| F01 | Prévision de la demande par zone | Régression / séries temporelles | | | à faire |
| F02 | Correspondance objets / demandes | Algorithme hongrois | Camilia SABA | v0.1.0 | livrée ([fiche](doc/features/v0.1.0-F02-appariement.md)) |
| F03 | Regroupement géographique des collectes | DBSCAN | | | à faire |
| F04 | Plus court itinéraire entre deux lieux | Dijkstra / A* | Sarah METREF | v0.1.0 | livrée |
| F05 | Répartition des objets dans les véhicules | First Fit Decreasing | | | à faire |
| F06 | Optimisation d'une tournée multi-étapes | Heuristique + 2-opt | Camilia SABA | v0.2.0 | livrée ([fiche](doc/features/v0.2.0-F06-optimisationtournee.md)) |
| F07 | Affectation des collectes aux équipes | Flot de coût minimum | Sarah METREF | v0.2.0 | livrée |
| F08 | Planification avec créneaux horaires | Programmation par contraintes | | | à faire |
| F09 | Réapprovisionnement intelligent du stock | Politique à seuil | | | à faire |
| F10 | Priorisation des objets à remettre en état | Sac à dos 0/1 (PD) | | | à faire |
| F11 | Replanification après un imprévu | Insertion au moindre surcoût | | | à faire |
| F12 | Détection des annonces en double | TF-IDF + similarité cosinus | | | à faire |
| F13 | Allocation équitable des objets rares | Flot de coût minimum + équité | | | à faire |
| F14 | Sélection des collectes sous budget | Sac à dos 0/1 / PLNE | | | à faire |
| F15 | Comparaison de plans (impact environnemental) | Front de Pareto | | | à faire |

Fiches détaillées : [`doc/features/`](doc/features/README.md). Quand vous livrez une feature, complétez sa ligne (responsable, version, lien vers la fiche) et passez l'état à « livrée ».

## Architecture

Front → **API REST** → **Back** → **BD**

| Couche | Technologie |
|--------|-------------|
| Front | HTML/CSS/JavaScript natif, embarqué dans le JAR |
| API REST | Spring Boot 4 (Spring MVC), OpenAPI / Swagger UI, erreurs RFC 9457 |
| Back | Java 21, Spring Data JPA, Bean Validation, **architecture hexagonale** |
| BD | PostgreSQL 17, schéma versionné par Flyway (H2 pour les tests et la démo) |
| Qualité | JUnit 5, AssertJ, ArchUnit, JaCoCo, Codecov, SonarCloud, GitHub Actions |

```
src/main/java/fr/miage/revive/
├── api/                             transverse : /api/v1/info, GestionnaireErreurs (problem+json)
├── config/                          configuration transverse (CORS)
├── socle/                           SOCLE COMMUN : modèle partagé (entité pivot : lot d'objets)
│   ├── domain/                      Java pur : model/ (records + invariants), exception/
│   ├── application/                 port/in (utilisés par les features), port/out, service/
│   ├── adapter/                     in/web (REST /api/v1/...), out/persistence (JPA)
│   └── config/                      assemblage Spring
└── <module de feature>/             un par feature : prevision (F01) … comparaisonplans (F15)
src/main/resources/db/migration/     V2 socle, V3 référentiel, V1nn = feature Fnn
src/main/resources/db/demo/          jeu de démonstration (profil demo)
front/                               client web (API uniquement) ; écrans des features dans front/features/
doc/                                 dossier, guide du socle (doc/socle/), fiches de features (doc/features/)
site/                                page de projet (GitHub Pages)
```

Les dépendances vont toujours vers le domaine, et une feature n'utilise le socle que par ses ports d'entrée : `ArchitectureHexagonaleTest` fait échouer le build sinon.

## Tester

```bash
./gradlew build          # compile, tests unitaires + intégration + architecture, couverture
```

Rapports : `build/reports/tests/test/index.html` (tests) et `build/reports/jacoco/test/html/index.html` (couverture).
Conventions : `*Test` pour les tests unitaires (sans Spring), `*IT` pour les tests d'intégration.

## Documentation

```bash
make -C doc              # dossier de projet (pandoc + WeasyPrint)
make -C doc socle        # guide du socle commun
```

L'araignée « part IA / part humaine » est générée depuis `doc/part-ia.json` à chaque compilation.
Guide d'utilisation du template du cours : [`documentation.pdf`](documentation.pdf).

## Livrer une version

Pousser un tag suffit : la CI construit l'application et la documentation, puis publie la release avec le JAR et `dossier.pdf`.

```bash
git switch main && git pull
git tag -a v0.1.0 -m "Livraison v0.1.0" && git push origin v0.1.0
```

| Date | Livraison |
|---|---|
| 24 novembre | v0.1.0 : une feature par étudiant, CI, badges |
| 8 décembre | v0.2.0 : une feature par étudiant, conteneurisation |
| 19 janvier | v1.0.0 et soutenance |

## Contribuer

Une branche par feature (`feature/<issue>-fnn-<nom>`) depuis `develop`, et une PR relue par un autre membre. Détails dans [CONTRIBUTING.md](CONTRIBUTING.md) ; règles d'usage de l'IA dans [CLAUDE.md](CLAUDE.md).

## Licence

[Apache 2.0](LICENSE)
