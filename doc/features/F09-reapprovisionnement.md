# F09 : Réapprovisionnement intelligent du stock

| | |
|---|---|
| Version | à fixer (v0.1.0 / v0.2.0 / v1.0.0) — renommer alors ce fichier `<version>-F09-reapprovisionnement.md` |
| Responsable | Prénom NOM (`@compte-github`) |
| Algorithme(s) | Politique à seuil |

## Prise réservée dans le socle

| Élément | Valeur réservée |
|---|---|
| Package Java | `fr.miage.revive.reapprovisionnement` (voir `package-info.java`) |
| Migrations Flyway | `V109__f09_<nom>.sql`, puis `V109_1__…`, `V109_2__…` |
| Données de démo | `src/main/resources/db/demo/R__demo_f09_reapprovisionnement.sql` |
| Endpoints (proposition) | `/api/v1/reapprovisionnements` |
| Écran | `front/features/f09-reapprovisionnement.js`, branché dans `front/features/registre.js` |
| Branche Git | `feature/<n°-issue>-f09-reapprovisionnement` |

**Données du socle utilisées** (par les ports d'entrée, jamais par les tables ni les entités JPA) :

- `GererLotsObjets` (stock = lots EN_STOCK par catégorie)
- `GererBesoins` (demande ouverte)

**Tables propres envisagées** (à confirmer à l'idéation) : seuil_reapprovisionnement (categorie_id, stock_securite, délai).

## 1. Idéation

### Besoin
Décider quand une catégorie doit être collectée en priorité pour éviter ruptures et surplus.
<!-- Compléter : pourquoi est-ce difficile à résoudre « à la main » ? -->

### Scénarios d'usage
- *En tant que …*, je … **afin de …**

### Modèle
<!-- Entités et objets valeur propres à la feature ; invariants ; lien avec l'entité pivot lot_objet. -->

### Algorithme
<!-- Principe, pseudo-code ou déroulé sur un petit exemple, alternatives écartées. -->
- Complexité annoncée dans la proposition : O(1) par catégorie ; O(c) pour c catégories.

### Impact sur les couches
- **BD** : migration `V109__f09_<nom>.sql`
- **Back** : module `reapprovisionnement` (domain, application, adapters)
- **API** : `/api/v1/reapprovisionnements` (codes de retour)
- **Front** : `front/features/f09-reapprovisionnement.js`

### Critères d'acceptation
- Mesure prévue : Taux de rupture, stock moyen, objets inutilisés, collectes déclenchées.
- [ ] <comportement observable et testable>
- [ ] <cas d'erreur>

### Limites connues
- Cas limites identifiés : Délai variable, demande intermittente, stock négatif, absence d'historique.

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
