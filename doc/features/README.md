# Fiches des features

Une fiche par feature, pré-remplie à partir de la proposition validée : besoin, algorithme, mesure, complexité, cas limites,
et surtout **la prise réservée dans le socle** (package, plage de migrations, endpoints, écran).
Modèle vierge : [`MODELE-feature.md`](MODELE-feature.md). Guide complet du socle : [`../socle/guide-socle.md`](../socle/guide-socle.md).

| Réf. | Feature | Algorithme | Package | Migrations | Endpoints |
|---|---|---|---|---|---|
| [F01](F01-prevision.md) | Prévision de la demande par zone | Régression / séries temporelles | `fr.miage.revive.prevision` | `V101__…` | `/api/v1/previsions` |
| [F02](v0.1.0-F02-appariement.md) | Correspondance entre objets disponibles et demandes | Algorithme hongrois | `fr.miage.revive.appariement` | `V102__…` | `/api/v1/appariements` |
| [F03](F03-regroupement.md) | Regroupement géographique des collectes | DBSCAN | `fr.miage.revive.regroupement` | `V103__…` | `/api/v1/regroupements` |
| [F04](v0.1.0-F04-itineraire.md) | Calcul du plus court itinéraire entre deux lieux | Dijkstra / A* | `fr.miage.revive.itineraire` | `V104__…` | `/api/v1/itineraires` |
| [F05](F05-chargement.md) | Répartition des objets dans les véhicules | First Fit Decreasing | `fr.miage.revive.chargement` | `V105__…` | `/api/v1/chargements` |
| [F06](v0.2.0-F06-optimisationtournee.md) | Optimisation d'une tournée multi-étapes | Heuristique + 2-opt | `fr.miage.revive.optimisationtournee` | `V106__…` | `/api/v1/optimisations-tournee` |
| [F07](F07-affectationequipes.md) | Affectation des collectes aux équipes | Flot de coût minimum | `fr.miage.revive.affectationequipes` | `V107__…` | `/api/v1/affectations-equipes` |
| [F08](v0.2.0-F08-planification.md) | Planification des collectes avec créneaux horaires | Programmation par contraintes | `fr.miage.revive.planification` | `V108__…` | `/api/v1/planifications` |
| [F09](F09-reapprovisionnement.md) | Réapprovisionnement intelligent du stock | Politique à seuil | `fr.miage.revive.reapprovisionnement` | `V109__…` | `/api/v1/reapprovisionnements` |
| [F10](F10-remiseenetat.md) | Priorisation des objets à remettre en état | Sac à dos 0/1 (programmation dynamique) | `fr.miage.revive.remiseenetat` | `V110__…` | `/api/v1/remises-en-etat` |
| [F11](F11-replanification.md) | Replanification après un imprévu | Insertion au moindre surcoût | `fr.miage.revive.replanification` | `V111__…` | `/api/v1/replanifications` |
| [F12](F12-doublons.md) | Détection des annonces d'objets en double | TF-IDF + similarité cosinus | `fr.miage.revive.doublons` | `V112__…` | `/api/v1/doublons` |
| [F13](F13-allocationequitable.md) | Allocation équitable des objets rares | Flot de coût minimum + équité | `fr.miage.revive.allocationequitable` | `V113__…` | `/api/v1/allocations-equitables` |
| [F14](F14-selectionbudget.md) | Sélection des collectes sous contraintes de budget | Sac à dos 0/1 / PLNE | `fr.miage.revive.selectionbudget` | `V114__…` | `/api/v1/selections-budget` |
| [F15](F15-comparaisonplans.md) | Comparaison de plans selon leur impact environnemental | Front de Pareto | `fr.miage.revive.comparaisonplans` | `V115__…` | `/api/v1/comparaisons-plans` |
