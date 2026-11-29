# Revive

<!-- Remplacer ORG/REPO et SONAR_KEY une fois le dépôt créé -->
[![CI](https://github.com/ORG/REPO/actions/workflows/ci.yml/badge.svg?branch=main)](https://github.com/ORG/REPO/actions/workflows/ci.yml)
[![Release](https://img.shields.io/github/v/release/ORG/REPO?include_prereleases)](https://github.com/ORG/REPO/releases)
[![License](https://img.shields.io/badge/license-Apache%202.0-blue.svg)](LICENSE)
[![codecov](https://codecov.io/gh/ORG/REPO/graph/badge.svg)](https://codecov.io/gh/ORG/REPO)
[![Quality Gate](https://sonarcloud.io/api/project_badges/measure?project=SONAR_KEY&metric=alert_status)](https://sonarcloud.io/summary/new_code?id=SONAR_KEY)

Projet M1 MIAGE Apprentissage. **Page de projet : https://ORG.github.io/REPO/** · Le dossier de projet est dans [`doc/dossier.md`](doc/dossier.md), les règles de travail avec l'IA dans [`CLAUDE.md`](CLAUDE.md).

> **Équipe : avant de commencer une feature, lire le [guide du socle commun](doc/socle/guide-socle.pdf)** (source : [`doc/socle/guide-socle.md`](doc/socle/guide-socle.md)). Il explique le modèle partagé, la base de données, les conventions et la prise réservée à chacune des 15 features ([fiches](doc/features/README.md)).

## Lancer Revive (application et interface dans le JAR)

Sans Docker, avec le jeu de démonstration : `LANCER-REVIVE.bat` (Windows) ou `./outils/lancer-demo.sh`.

Avec PostgreSQL : démarrez-le via `docker compose up -d`, puis construisez le JAR :

```bash
./gradlew bootJar
java -jar build/libs/revive-back-0.1.0-SNAPSHOT.jar
```

Puis ouvrez **http://localhost:8080**. Le frontend est embarqué dans le JAR ; aucune commande de serveur web séparé n’est nécessaire. Le nom exact du JAR peut varier selon la version.

## Démarrage (dépôt modèle)

> **Guide complet : [`documentation.pdf`](documentation.pdf)** (source : `documentation.md`). Rien n'y est imposé : ni ce modèle, ni le `CLAUDE.md`, ni l'usage de l'IA.
>
> **Aperçu de la page de projet** générée par ce modèle (squelette à compléter) : https://pascalpoizat.github.io/template-projet-m1-miage/
>
> **Exemple complet** construit à partir de ce modèle (équipe fictive) : [premiere-impression-exemple](https://github.com/pascalpoizat/premiere-impression-exemple), avec son [dossier](https://github.com/pascalpoizat/premiere-impression-exemple/releases/tag/v0.1.0), sa [page de projet](https://pascalpoizat.github.io/premiere-impression-exemple/) et sa release v0.1.0.

Revive est une application de réemploi solidaire qui organise les collectes d’objets, leur logistique et leur redistribution aux associations. Le projet s’appuie sur le template MIAGE : back Java/Spring Boot en architecture hexagonale, API REST, base PostgreSQL, tests, CI et frontend web natif embarqué dans le JAR exécutable.

1. **Une personne de l'équipe** crée le dépôt GitHub à partir de ce modèle, puis invite les autres membres.
2. Chaque membre clone le dépôt et **configure son identité Git**, celle de son compte GitHub :
   `git config user.name "Prénom Nom"` et `git config user.email "email-du-compte-github"`.
3. **Initialiser une seule fois** (une personne, puis commit et push) :
   ```bash
   ./outils/initialiser.sh mon-projet "MonProjet"                       # garde le module exemple pour l'étudier
   ./outils/initialiser.sh mon-projet "MonProjet" --supprimer-exemple   # ou le retire directement
   ./gradlew build
   ```
4. Remplacer `ORG/REPO` et `SONAR_KEY` dans ce README, et renseigner `gradle.properties`.
5. Brancher les services (facultatif mais attendu pour les badges) : secrets `CODECOV_TOKEN` et `SONAR_TOKEN` dans *Settings → Secrets and variables → Actions*. Sans eux, la CI tourne quand même, sans ces deux étapes.
6. Activer GitHub Pages (*Settings → Pages → Source : GitHub Actions*), puis rédiger `doc/dossier.md` (`make -C doc`) et la page de projet `site/index.html`.
7. **Supprimer le module exemple avant la première feature**, si ce n'est pas déjà fait : la première migration de feature prendra le numéro `V2`.

## Architecture

Front → **API REST** → **Back** → **BD**

| Couche | Technologie |
|--------|-------------|
| Front | HTML/CSS/JavaScript natif, sans build (remplaçable : natif, CLI…) |
| API REST | Spring Boot 4 (Spring MVC), documentée par OpenAPI / Swagger UI |
| Back | Java 21, Spring Data JPA, Bean Validation, **architecture hexagonale** |
| BD | PostgreSQL 17, schéma versionné par Flyway (H2 pour les tests) |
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
└── <module de feature>/             un par feature, réservé : prevision (F01) … comparaisonplans (F15)
src/main/resources/db/migration/     V2 socle, V3 référentiel, V1nn = feature Fnn
src/main/resources/db/demo/          jeu de démonstration (profil demo)
front/                               client web (API uniquement) ; écrans des features dans front/features/
doc/                                 dossier, guide du socle (doc/socle/), fiches de features (doc/features/)
site/                                page de projet (GitHub Pages)
```

Une feature n'utilise le socle que par ses ports d'entrée (`socle.application.port.in`) : une règle ArchUnit le vérifie.
Les dépendances vont toujours vers le domaine : `ArchitectureHexagonaleTest` fait échouer le build sinon.

## Lancer

```bash
docker compose up -d                                              # PostgreSQL sur localhost:5432
./gradlew bootRun                                                 # ou, sans Docker :
./gradlew bootRun --args='--spring.profiles.active=h2,demo'       # H2 en mémoire + jeu de démonstration
python3 -m http.server 8000 -d front                              # front sur http://localhost:8000
```

- API : http://localhost:8080/api/v1/info
- Swagger UI : http://localhost:8080/swagger-ui.html
- Santé : http://localhost:8080/actuator/health

## Tester

```bash
./gradlew build          # compile, tests unitaires + intégration + architecture, couverture
open build/reports/jacoco/test/html/index.html
```

Conventions : `*Test` pour les tests unitaires (sans Spring), `*IT` pour les tests d'intégration.

## Dossier PDF

```bash
make -C doc              # pandoc + WeasyPrint (pip install weasyprint) ; mise en page dans doc/style.css
make -C doc documentation   # ce guide d'utilisation, à la racine
make -C doc socle           # guide du socle commun (doc/socle/guide-socle.pdf)
```

L'araignée « part IA / part humaine » est générée depuis `doc/part-ia.json` à chaque compilation.

## Livrer une version

Pousser un tag suffit : la CI construit l'application et la documentation, puis publie la release avec le jar et `dossier.pdf`.

```bash
git tag -a v0.1.0 -m "Livraison v0.1.0" && git push origin v0.1.0
```

## Features

| Version | Feature | Algorithmes | Fiche |
|---|---|---|---|
| à fixer | 15 features à répartir : voir [`doc/features/README.md`](doc/features/README.md) | | |

## Contribuer

Voir [CONTRIBUTING.md](CONTRIBUTING.md) et [CLAUDE.md](CLAUDE.md).

## Licence

[Apache 2.0](LICENSE)
