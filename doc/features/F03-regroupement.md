# F03 : Regroupement géographique des collectes

| | |
|---|---|
| Version | à fixer (v0.1.0 / v0.2.0 / v1.0.0) — renommer alors ce fichier `<version>-F03-regroupement.md` |
| Responsable | Prénom NOM (`@compte-github`) |
| Algorithme(s) | DBSCAN |

## Prise réservée dans le socle

| Élément | Valeur réservée |
|---|---|
| Package Java | `fr.miage.revive.regroupement` (voir `package-info.java`) |
| Migrations Flyway | `V103__f03_<nom>.sql`, puis `V103_1__…`, `V103_2__…` |
| Données de démo | `src/main/resources/db/demo/R__demo_f03_regroupement.sql` |
| Endpoints (proposition) | `/api/v1/regroupements` |
| Écran | `front/features/f03-regroupement.js`, branché dans `front/features/registre.js` |
| Branche Git | `feature/<n°-issue>-f03-regroupement` |

**Données du socle utilisées** (par les ports d'entrée, jamais par les tables ni les entités JPA) :

- `GererCollectes` (collectes A_PLANIFIER, adresse.coordonnees)
- `Coordonnees.distanceKm` (distance à vol d'oiseau)

**Tables propres envisagées** (à confirmer à l'idéation) : regroupement (paramètres eps / minPts, date) et membre_regroupement (collecte_id, numéro de groupe).

## 1. Idéation

### Besoin
Regrouper les points de collecte proches pour faciliter la préparation des tournées.
<!-- Compléter : pourquoi est-ce difficile à résoudre « à la main » ? -->

### Scénarios d'usage
- *En tant que …*, je … **afin de …**

### Modèle
<!-- Entités et objets valeur propres à la feature ; invariants ; lien avec l'entité pivot lot_objet. -->

### Algorithme
<!-- Principe, pseudo-code ou déroulé sur un petit exemple, alternatives écartées. -->
- Complexité annoncée dans la proposition : O(n log n) avec index spatial ; O(n²) dans le pire cas.

### Impact sur les couches
- **BD** : migration `V103__f03_<nom>.sql`
- **Back** : module `regroupement` (domain, application, adapters)
- **API** : `/api/v1/regroupements` (codes de retour)
- **Front** : `front/features/f03-regroupement.js`

### Critères d'acceptation
- Mesure prévue : Nombre de groupes, proportion de points isolés, distance moyenne au sein des groupes.
- [ ] <comportement observable et testable>
- [ ] <cas d'erreur>

### Limites connues
- Cas limites identifiés : Points isolés, densités très différentes, choix du rayon de voisinage.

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
