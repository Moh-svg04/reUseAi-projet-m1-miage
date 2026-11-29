# F14 : Sélection des collectes sous contraintes de budget

| | |
|---|---|
| Version | à fixer (v0.1.0 / v0.2.0 / v1.0.0) — renommer alors ce fichier `<version>-F14-selectionbudget.md` |
| Responsable | Prénom NOM (`@compte-github`) |
| Algorithme(s) | Sac à dos 0/1 / PLNE |

## Prise réservée dans le socle

| Élément | Valeur réservée |
|---|---|
| Package Java | `fr.miage.revive.selectionbudget` (voir `package-info.java`) |
| Migrations Flyway | `V114__f14_<nom>.sql`, puis `V114_1__…`, `V114_2__…` |
| Données de démo | `src/main/resources/db/demo/R__demo_f14_selectionbudget.sql` |
| Endpoints (proposition) | `/api/v1/selections-budget` |
| Écran | `front/features/f14-selectionbudget.js`, branché dans `front/features/registre.js` |
| Branche Git | `feature/<n°-issue>-f14-selectionbudget` |

**Données du socle utilisées** (par les ports d'entrée, jamais par les tables ni les entités JPA) :

- `GererCollectes` (coutEstimeEuros)
- `GererLotsObjets` (valeur = somme des valeurEstimeeEuros des lots de la collecte)

**Tables propres envisagées** (à confirmer à l'idéation) : selection_budget (budget, date) et ses collectes retenues.

## 1. Idéation

### Besoin
Choisir les collectes qui maximisent la valeur de réemploi sous un budget.
<!-- Compléter : pourquoi est-ce difficile à résoudre « à la main » ? -->

### Scénarios d'usage
- *En tant que …*, je … **afin de …**

### Modèle
<!-- Entités et objets valeur propres à la feature ; invariants ; lien avec l'entité pivot lot_objet. -->

### Algorithme
<!-- Principe, pseudo-code ou déroulé sur un petit exemple, alternatives écartées. -->
- Complexité annoncée dans la proposition : O(nB) pour le sac à dos à budget entier.

### Impact sur les couches
- **BD** : migration `V114__f14_<nom>.sql`
- **Back** : module `selectionbudget` (domain, application, adapters)
- **API** : `/api/v1/selections-budget` (codes de retour)
- **Front** : `front/features/f14-selectionbudget.js`

### Critères d'acceptation
- Mesure prévue : Valeur récupérée, coût total, taux d'utilisation du budget.
- [ ] <comportement observable et testable>
- [ ] <cas d'erreur>

### Limites connues
- Cas limites identifiés : Budget nul, collecte coûteuse à faible valeur, collecte obligatoire.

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
