# F06 : Optimisation d'une tournée multi-étapes

| | |
|---|---|
| Version | à fixer (v0.1.0 / v0.2.0 / v1.0.0) — renommer alors ce fichier `<version>-F06-optimisationtournee.md` |
| Responsable | Prénom NOM (`@compte-github`) |
| Algorithme(s) | Heuristique + 2-opt |

## Prise réservée dans le socle

| Élément | Valeur réservée |
|---|---|
| Package Java | `fr.miage.revive.optimisationtournee` (voir `package-info.java`) |
| Migrations Flyway | `V106__f06_<nom>.sql`, puis `V106_1__…`, `V106_2__…` |
| Données de démo | `src/main/resources/db/demo/R__demo_f06_optimisationtournee.sql` |
| Endpoints (proposition) | `/api/v1/optimisations-tournee` |
| Écran | `front/features/f06-optimisationtournee.js`, branché dans `front/features/registre.js` |
| Branche Git | `feature/<n°-issue>-f06-optimisationtournee` |

**Données du socle utilisées** (par les ports d'entrée, jamais par les tables ni les entités JPA) :

- `GererCollectes,` ConsulterReferentiel (coordonnées des collectes et du dépôt)
- `GererTournees.creer` (origine « F06 »)

**Tables propres envisagées** (à confirmer à l'idéation) : éventuellement l'historique des optimisations (km avant / après).

## 1. Idéation

### Besoin
Choisir l'ordre de visite de plusieurs points de collecte.
<!-- Compléter : pourquoi est-ce difficile à résoudre « à la main » ? -->

### Scénarios d'usage
- *En tant que …*, je … **afin de …**

### Modèle
<!-- Entités et objets valeur propres à la feature ; invariants ; lien avec l'entité pivot lot_objet. -->

### Algorithme
<!-- Principe, pseudo-code ou déroulé sur un petit exemple, alternatives écartées. -->
- Complexité annoncée dans la proposition : Une passe 2-opt examine O(n²) paires ; plusieurs passes possibles.

### Impact sur les couches
- **BD** : migration `V106__f06_<nom>.sql`
- **Back** : module `optimisationtournee` (domain, application, adapters)
- **API** : `/api/v1/optimisations-tournee` (codes de retour)
- **Front** : `front/features/f06-optimisationtournee.js`

### Critères d'acceptation
- Mesure prévue : Kilomètres avant/après amélioration, durée estimée, contraintes respectées.
- [ ] <comportement observable et testable>
- [ ] <cas d'erreur>

### Limites connues
- Cas limites identifiés : Tournée vide, un seul point, retour au dépôt, optimum local.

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
