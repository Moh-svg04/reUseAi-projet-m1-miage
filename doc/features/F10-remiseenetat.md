# F10 : Priorisation des objets à remettre en état

| | |
|---|---|
| Version | à fixer (v0.1.0 / v0.2.0 / v1.0.0) — renommer alors ce fichier `<version>-F10-remiseenetat.md` |
| Responsable | Prénom NOM (`@compte-github`) |
| Algorithme(s) | Sac à dos 0/1 (programmation dynamique) |

## Prise réservée dans le socle

| Élément | Valeur réservée |
|---|---|
| Package Java | `fr.miage.revive.remiseenetat` (voir `package-info.java`) |
| Migrations Flyway | `V110__f10_<nom>.sql`, puis `V110_1__…`, `V110_2__…` |
| Données de démo | `src/main/resources/db/demo/R__demo_f10_remiseenetat.sql` |
| Endpoints (proposition) | `/api/v1/remises-en-etat` |
| Écran | `front/features/f10-remiseenetat.js`, branché dans `front/features/registre.js` |
| Branche Git | `feature/<n°-issue>-f10-remiseenetat` |

**Données du socle utilisées** (par les ports d'entrée, jamais par les tables ni les entités JPA) :

- `GererLotsObjets` (lots A_REPARER, valeurEstimeeEuros)

**Tables propres envisagées** (à confirmer à l'idéation) : cout_reparation (lot_id, coût en euros entiers), selection_reparation.

## 1. Idéation

### Besoin
Choisir les objets à réparer en premier selon état, coût de remise en état et demande potentielle.
<!-- Compléter : pourquoi est-ce difficile à résoudre « à la main » ? -->

### Scénarios d'usage
- *En tant que …*, je … **afin de …**

### Modèle
<!-- Entités et objets valeur propres à la feature ; invariants ; lien avec l'entité pivot lot_objet. -->

### Algorithme
<!-- Principe, pseudo-code ou déroulé sur un petit exemple, alternatives écartées. -->
- Complexité annoncée dans la proposition : O(nB) pseudo-polynomial (budget entier B : d'où les euros entiers du socle).

### Impact sur les couches
- **BD** : migration `V110__f10_<nom>.sql`
- **Back** : module `remiseenetat` (domain, application, adapters)
- **API** : `/api/v1/remises-en-etat` (codes de retour)
- **Front** : `front/features/f10-remiseenetat.js`

### Critères d'acceptation
- Mesure prévue : Valeur récupérée, coût total, objets remis en circulation, respect du budget.
- [ ] <comportement observable et testable>
- [ ] <cas d'erreur>

### Limites connues
- Cas limites identifiés : Budget nul, réparation plus chère que la valeur, objets non réparables.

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
