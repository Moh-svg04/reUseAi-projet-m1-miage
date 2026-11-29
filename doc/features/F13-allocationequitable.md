# F13 : Allocation équitable des objets rares

| | |
|---|---|
| Version | à fixer (v0.1.0 / v0.2.0 / v1.0.0) — renommer alors ce fichier `<version>-F13-allocationequitable.md` |
| Responsable | Prénom NOM (`@compte-github`) |
| Algorithme(s) | Flot de coût minimum + équité |

## Prise réservée dans le socle

| Élément | Valeur réservée |
|---|---|
| Package Java | `fr.miage.revive.allocationequitable` (voir `package-info.java`) |
| Migrations Flyway | `V113__f13_<nom>.sql`, puis `V113_1__…`, `V113_2__…` |
| Données de démo | `src/main/resources/db/demo/R__demo_f13_allocationequitable.sql` |
| Endpoints (proposition) | `/api/v1/allocations-equitables` |
| Écran | `front/features/f13-allocationequitable.js`, branché dans `front/features/registre.js` |
| Branche Git | `feature/<n°-issue>-f13-allocationequitable` |

**Données du socle utilisées** (par les ports d'entrée, jamais par les tables ni les entités JPA) :

- `GererLotsObjets`
- `GererBesoins` (priorite 1 à 5)
- `GererAssociations`

**Tables propres envisagées** (à confirmer à l'idéation) : historique_allocation (association_id, categorie_id, quantité) pour mesurer l'équité dans le temps.

## 1. Idéation

### Besoin
Répartir un stock limité entre bénéficiaires sans en défavoriser systématiquement.
<!-- Compléter : pourquoi est-ce difficile à résoudre « à la main » ? -->

### Scénarios d'usage
- *En tant que …*, je … **afin de …**

### Modèle
<!-- Entités et objets valeur propres à la feature ; invariants ; lien avec l'entité pivot lot_objet. -->

### Algorithme
<!-- Principe, pseudo-code ou déroulé sur un petit exemple, alternatives écartées. -->
- Complexité annoncée dans la proposition : Dépend du réseau et de l'algorithme de flot.

### Impact sur les couches
- **BD** : migration `V113__f13_<nom>.sql`
- **Back** : module `allocationequitable` (domain, application, adapters)
- **API** : `/api/v1/allocations-equitables` (codes de retour)
- **Front** : `front/features/f13-allocationequitable.js`

### Critères d'acceptation
- Mesure prévue : Demandes satisfaites, écart entre bénéficiaires, priorités, coût de transport.
- [ ] <comportement observable et testable>
- [ ] <cas d'erreur>

### Limites connues
- Cas limites identifiés : Stock insuffisant, priorités contradictoires, besoins très différents.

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
