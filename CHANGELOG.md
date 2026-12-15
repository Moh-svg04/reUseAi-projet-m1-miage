# Changelog

Toutes les évolutions notables de Revive sont listées ici.
Format : [Keep a Changelog](https://keepachangelog.com/fr/1.1.0/), versions : [SemVer](https://semver.org/lang/fr/).

## [0.2.0] - 2026-12-15

### Ajouté

- **F06 — Optimisation d'une tournée multi-étapes** (Camilia SABA) : plus proche voisin et 2-opt sur les distances routières de F04, comparaison de trois ordres, nouvelle tournée « F06 », carte des trajets avant/après, alertes de durée et de distance.
- **F08 — Planification des collectes avec créneaux horaires** (Mohamed GUEYE) : programmation par contraintes (recherche avec retour arrière, la collecte la plus contrainte d'abord, élagage, limite de 2 s) comparée à une méthode simple (glouton) ; horaires des équipes, planning proposé puis validé (une tournée « F08 » par équipe) ou annulé ; API `/api/v1/planifications` ; écran avec frise horaire par équipe ; journée de démonstration du 15 décembre 2026.
- **F09 — Réapprovisionnement intelligent du stock** (Jorys KANCEL) : politique à seuil (stock de sécurité, seuil, quantité plafonnée, score de priorité), cas du démarrage à froid et de la demande irrégulière, simulation sur 30 jours.
- **F10 — Priorisation des objets à remettre en état** (Salekha FALL) : sac à dos 0/1 par programmation dynamique pour choisir les lots à réparer dans le budget, tables `cout_reparation` et `selection_reparation`.
- **Dossier de projet** : version v0.2.0 (à jour du 14/12/2026), une section par feature de l'itération 2 avec schémas, exemples et part de l'IA.

### Corrigé

- `front/api.js` : marqueurs de conflit de merge restés après l'intégration de F02, qui empêchaient le chargement des écrans (présents dans la v0.1.0).

### À venir

- **F07 — Affectation des collectes aux équipes** (Sarah METREF) : en cours d'intégration, prévue ce soir (15/12) vers 21 h, dans une version v0.2.1.

## [0.1.0] - 2026-12-01

### Ajouté

- **Socle commun**  : modèle partagé (lots, collectes, associations, besoins, véhicules, équipes, tournées), base de données, API de consultation, données de démonstration, écrans de consultation et registre des 15 features.
- **F01 — Prévision de la demande par zone** (Mohamed GUEYE) : régression linéaire (tendance + saison) comparée à une moyenne mobile, évaluation sur les semaines les plus récentes (MAE, RMSE), API `GET /api/v1/previsions`, écran de prévision.
- **F02 — Correspondance entre objets et demandes** (Camilia SABA) : algorithme hongrois avec un coût combinant priorité, distance et délai, tableau et carte des attributions, validation ou annulation du plan.
- **F03 — Regroupement géographique des collectes** (Jorys KANCEL) : DBSCAN sur les collectes à planifier, API `GET /api/v1/regroupements`, carte interactive avec zones colorées et points isolés.
- **F04 — Plus court itinéraire entre deux lieux** (Sarah METREF) : Dijkstra et A* sur le réseau routier, API `/api/v1/itineraires`, écran d'itinéraire.
- **F05 — Répartition des objets dans les véhicules** (Salekha FALL) : First Fit Decreasing en respectant poids et volume, tables `plan_chargement` et `ligne_chargement`, écran de sélection des lots et des véhicules.
- **Dossier de projet** : mise en page lisible, schémas simples par feature, part de l'IA par membre.

### Problèmes connus

- F05 : la génération du plan de chargement renvoie encore une erreur ; la sélection fonctionne.