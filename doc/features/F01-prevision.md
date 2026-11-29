# F01 : Prévision de la demande par zone

| | |
|---|---|
| Version | à fixer (v0.1.0 / v0.2.0 / v1.0.0) — renommer alors ce fichier `<version>-F01-prevision.md` |
| Responsable | Prénom NOM (`@compte-github`) |
| Algorithme(s) | Régression / séries temporelles |

## Prise réservée dans le socle

| Élément | Valeur réservée |
|---|---|
| Package Java | `fr.miage.revive.prevision` (voir `package-info.java`) |
| Migrations Flyway | `V101__f01_<nom>.sql`, puis `V101_1__…`, `V101_2__…` |
| Données de démo | `src/main/resources/db/demo/R__demo_f01_prevision.sql` |
| Endpoints (proposition) | `/api/v1/previsions` |
| Écran | `front/features/f01-prevision.js`, branché dans `front/features/registre.js` |
| Branche Git | `feature/<n°-issue>-f01-prevision` |

**Données du socle utilisées** (par les ports d'entrée, jamais par les tables ni les entités JPA) :

- `GererBesoins` (historique : date_besoin, catégorie, quantité)
- `GererAssociations` (zone de chaque association)
- `ConsulterReferentiel` (zones, catégories)

**Tables propres envisagées** (à confirmer à l'idéation) : historique de demande agrégé (si le seul historique des besoins ne suffit pas), résultats de prévision.

## 1. Idéation

### Besoin
Anticiper les catégories d'objets qui seront demandées dans chaque zone.
<!-- Compléter : pourquoi est-ce difficile à résoudre « à la main » ? -->

### Scénarios d'usage
- *En tant que …*, je … **afin de …**

### Modèle
<!-- Entités et objets valeur propres à la feature ; invariants ; lien avec l'entité pivot lot_objet. -->

### Algorithme
<!-- Principe, pseudo-code ou déroulé sur un petit exemple, alternatives écartées. -->
- Complexité annoncée dans la proposition : Dépend du modèle ; régression linéaire : inférence O(d) pour d variables.

### Impact sur les couches
- **BD** : migration `V101__f01_<nom>.sql`
- **Back** : module `prevision` (domain, application, adapters)
- **API** : `/api/v1/previsions` (codes de retour)
- **Front** : `front/features/f01-prevision.js`

### Critères d'acceptation
- Mesure prévue : MAE ou RMSE sur un jeu de test temporel, comparé à une baseline simple.
- [ ] <comportement observable et testable>
- [ ] <cas d'erreur>

### Limites connues
- Cas limites identifiés : Historique insuffisant, nouvelles zones, demande saisonnière, données manquantes.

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
