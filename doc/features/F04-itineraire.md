# F04 : Calcul du plus court itinéraire entre deux lieux

| | |
|---|---|
| Version | à fixer (v0.1.0 / v0.2.0 / v1.0.0) — renommer alors ce fichier `<version>-F04-itineraire.md` |
| Responsable | Prénom NOM (`@compte-github`) |
| Algorithme(s) | Dijkstra / A* |

## Prise réservée dans le socle

| Élément | Valeur réservée |
|---|---|
| Package Java | `fr.miage.revive.itineraire` (voir `package-info.java`) |
| Migrations Flyway | `V104__f04_<nom>.sql`, puis `V104_1__…`, `V104_2__…` |
| Données de démo | `src/main/resources/db/demo/R__demo_f04_itineraire.sql` |
| Endpoints (proposition) | `/api/v1/itineraires` |
| Écran | `front/features/f04-itineraire.js`, branché dans `front/features/registre.js` |
| Branche Git | `feature/<n°-issue>-f04-itineraire` |

**Données du socle utilisées** (par les ports d'entrée, jamais par les tables ni les entités JPA) :

- `ConsulterReferentiel` (dépôts)
- `GererCollectes,` GererAssociations (lieux à relier)

**Tables propres envisagées** (à confirmer à l'idéation) : graphe routier : noeud et troncon (origine, destination, distance, durée).

## 1. Idéation

### Besoin
Calculer un trajet entre un dépôt, un point de collecte et une destination.
<!-- Compléter : pourquoi est-ce difficile à résoudre « à la main » ? -->

### Scénarios d'usage
- *En tant que …*, je … **afin de …**

### Modèle
<!-- Entités et objets valeur propres à la feature ; invariants ; lien avec l'entité pivot lot_objet. -->

### Algorithme
<!-- Principe, pseudo-code ou déroulé sur un petit exemple, alternatives écartées. -->
- Complexité annoncée dans la proposition : O((V+E) log V) avec une file de priorité.

### Impact sur les couches
- **BD** : migration `V104__f04_<nom>.sql`
- **Back** : module `itineraire` (domain, application, adapters)
- **API** : `/api/v1/itineraires` (codes de retour)
- **Front** : `front/features/f04-itineraire.js`

### Critères d'acceptation
- Mesure prévue : Coût du chemin retourné, comparaison à des chemins de référence.
- [ ] <comportement observable et testable>
- [ ] <cas d'erreur>

### Limites connues
- Cas limites identifiés : Destination inaccessible, graphe vide, sommets inexistants, poids négatifs.

## 2. Bilan (à compléter en fin de feature)

### Tests
<!-- Nombre de tests par type, propriétés vérifiées, couverture du module. -->

### Part IA / part humaine

| Compétence | Part IA | Plafond |
|---|---|---|
| Idéation | % | 30 % |
| Conception | % | 30 % |
| Spécification | % | 40 % |
| Algorithmique | % | 30 % |
| Validation | % | 20 % |
| Code | % | 70 % |
| Tests | % | 60 % |
| CI/CD | % | 80 % |
| Rédaction | % | 70 % |
| Débogage | % | 70 % |
