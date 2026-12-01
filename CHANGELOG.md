# Changelog

Toutes les évolutions notables de Revive sont listées ici.
Format : [Keep a Changelog](https://keepachangelog.com/fr/1.1.0/), versions : [SemVer](https://semver.org/lang/fr/).

## [0.1.0] - 2026-12-01

### Ajouté

- **Socle commun** (Mohamed GUEYE) : modèle partagé (lots, collectes, associations, besoins, véhicules, équipes, tournées), base de données, API de consultation, données de démonstration, écrans de consultation et registre des 15 features.
- **F01 — Prévision de la demande par zone** (Mohamed GUEYE) : régression linéaire (tendance + saison) comparée à une moyenne mobile, évaluation sur les semaines les plus récentes (MAE, RMSE), API `GET /api/v1/previsions`, écran de prévision.
- **F02 — Correspondance entre objets et demandes** (Camilia SABA) : algorithme hongrois avec un coût combinant priorité, distance et délai, tableau et carte des attributions, validation ou annulation du plan.
- **F03 — Regroupement géographique des collectes** (Jorys KANCEL) : DBSCAN sur les collectes à planifier, API `GET /api/v1/regroupements`, carte interactive avec zones colorées et points isolés.
- **F04 — Plus court itinéraire entre deux lieux** (Sarah METREF) : Dijkstra et A* sur le réseau routier, API `/api/v1/itineraires`, écran d'itinéraire.
- **F05 — Répartition des objets dans les véhicules** (Salekha FALL) : First Fit Decreasing en respectant poids et volume, tables `plan_chargement` et `ligne_chargement`, écran de sélection des lots et des véhicules.
- **Dossier de projet** : mise en page lisible, schémas simples par feature, part de l'IA par membre.

### Problèmes connus

- F05 : la génération du plan de chargement renvoie encore une erreur ; la sélection fonctionne.