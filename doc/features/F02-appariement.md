# F02 : Correspondance entre objets disponibles et demandes

| | |
|---|---|
| Version | à fixer (v0.1.0 / v0.2.0 / v1.0.0) — renommer alors ce fichier `<version>-F02-appariement.md` |
| Responsable | Prénom NOM (`@compte-github`) |
| Algorithme(s) | Algorithme hongrois |

## Prise réservée dans le socle

| Élément | Valeur réservée |
|---|---|
| Package Java | `fr.miage.revive.appariement` (voir `package-info.java`) |
| Migrations Flyway | `V102__f02_<nom>.sql`, puis `V102_1__…`, `V102_2__…` |
| Données de démo | `src/main/resources/db/demo/R__demo_f02_appariement.sql` |
| Endpoints (proposition) | `/api/v1/appariements` |
| Écran | `front/features/f02-appariement.js`, branché dans `front/features/registre.js` |
| Branche Git | `feature/<n°-issue>-f02-appariement` |

**Données du socle utilisées** (par les ports d'entrée, jamais par les tables ni les entités JPA) :

- `GererLotsObjets` (lots EN_STOCK ; changerStatut → AFFECTE)
- `GererBesoins` (besoins OUVERT)
- `GererAssociations` (adresse → Coordonnees.distanceKm)

**Tables propres envisagées** (à confirmer à l'idéation) : affectation (lot_id, besoin_id, score, date).

## 1. Idéation

### Besoin
Attribuer les objets aux demandes en tenant compte de la catégorie, de l'état, de la quantité, de la distance et des préférences.
<!-- Compléter : pourquoi est-ce difficile à résoudre « à la main » ? -->

### Scénarios d'usage
- *En tant que …*, je … **afin de …**

### Modèle
<!-- Entités et objets valeur propres à la feature ; invariants ; lien avec l'entité pivot lot_objet. -->

### Algorithme
<!-- Principe, pseudo-code ou déroulé sur un petit exemple, alternatives écartées. -->
- Complexité annoncée dans la proposition : O(n³) pour une formulation carrée classique.

### Impact sur les couches
- **BD** : migration `V102__f02_<nom>.sql`
- **Back** : module `appariement` (domain, application, adapters)
- **API** : `/api/v1/appariements` (codes de retour)
- **Front** : `front/features/f02-appariement.js`

### Critères d'acceptation
- Mesure prévue : Nombre de demandes satisfaites, score total de compatibilité et distance moyenne.
- [ ] <comportement observable et testable>
- [ ] <cas d'erreur>

### Limites connues
- Cas limites identifiés : Aucun objet compatible, demandes concurrentes, quantités insuffisantes, égalités.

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
