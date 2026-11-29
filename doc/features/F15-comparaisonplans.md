# F15 : Comparaison de plans selon leur impact environnemental

| | |
|---|---|
| Version | à fixer (v0.1.0 / v0.2.0 / v1.0.0) — renommer alors ce fichier `<version>-F15-comparaisonplans.md` |
| Responsable | Prénom NOM (`@compte-github`) |
| Algorithme(s) | Front de Pareto |

## Prise réservée dans le socle

| Élément | Valeur réservée |
|---|---|
| Package Java | `fr.miage.revive.comparaisonplans` (voir `package-info.java`) |
| Migrations Flyway | `V115__f15_<nom>.sql`, puis `V115_1__…`, `V115_2__…` |
| Données de démo | `src/main/resources/db/demo/R__demo_f15_comparaisonplans.sql` |
| Endpoints (proposition) | `/api/v1/comparaisons-plans` |
| Écran | `front/features/f15-comparaisonplans.js`, branché dans `front/features/registre.js` |
| Branche Git | `feature/<n°-issue>-f15-comparaisonplans` |

**Données du socle utilisées** (par les ports d'entrée, jamais par les tables ni les entités JPA) :

- `GererTournees` (plans candidats)
- `GererVehicules` (emissionCo2GKm)
- `GererCollectes` (coordonnées → distances)

**Tables propres envisagées** (à confirmer à l'idéation) : comparaison et plan_compare (tournee_id, critères calculés, dominé ou non).

## 1. Idéation

### Besoin
Comparer des plans de collecte selon coût, distance, temps et émissions.
<!-- Compléter : pourquoi est-ce difficile à résoudre « à la main » ? -->

### Scénarios d'usage
- *En tant que …*, je … **afin de …**

### Modèle
<!-- Entités et objets valeur propres à la feature ; invariants ; lien avec l'entité pivot lot_objet. -->

### Algorithme
<!-- Principe, pseudo-code ou déroulé sur un petit exemple, alternatives écartées. -->
- Complexité annoncée dans la proposition : O(k²p) pour k plans et p critères.

### Impact sur les couches
- **BD** : migration `V115__f15_<nom>.sql`
- **Back** : module `comparaisonplans` (domain, application, adapters)
- **API** : `/api/v1/comparaisons-plans` (codes de retour)
- **Front** : `front/features/f15-comparaisonplans.js`

### Critères d'acceptation
- Mesure prévue : Solutions non dominées, émissions estimées, km, compromis coût-impact.
- [ ] <comportement observable et testable>
- [ ] <cas d'erreur>

### Limites connues
- Cas limites identifiés : Données d'émissions absentes, critères contradictoires, égalités.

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
