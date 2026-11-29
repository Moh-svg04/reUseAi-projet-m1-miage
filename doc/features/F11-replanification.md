# F11 : Replanification après un imprévu

| | |
|---|---|
| Version | à fixer (v0.1.0 / v0.2.0 / v1.0.0) — renommer alors ce fichier `<version>-F11-replanification.md` |
| Responsable | Prénom NOM (`@compte-github`) |
| Algorithme(s) | Insertion au moindre surcoût |

## Prise réservée dans le socle

| Élément | Valeur réservée |
|---|---|
| Package Java | `fr.miage.revive.replanification` (voir `package-info.java`) |
| Migrations Flyway | `V111__f11_<nom>.sql`, puis `V111_1__…`, `V111_2__…` |
| Données de démo | `src/main/resources/db/demo/R__demo_f11_replanification.sql` |
| Endpoints (proposition) | `/api/v1/replanifications` |
| Écran | `front/features/f11-replanification.js`, branché dans `front/features/registre.js` |
| Branche Git | `feature/<n°-issue>-f11-replanification` |

**Données du socle utilisées** (par les ports d'entrée, jamais par les tables ni les entités JPA) :

- `GererTournees` (tournée existante ; creer une nouvelle version, origine « F11 »)
- `GererCollectes`

**Tables propres envisagées** (à confirmer à l'idéation) : evenement_imprevu (type, date, tournee_id).

## 1. Idéation

### Besoin
Recalculer le plan quand une collecte est annulée, un véhicule indisponible ou une demande urgente arrive.
<!-- Compléter : pourquoi est-ce difficile à résoudre « à la main » ? -->

### Scénarios d'usage
- *En tant que …*, je … **afin de …**

### Modèle
<!-- Entités et objets valeur propres à la feature ; invariants ; lien avec l'entité pivot lot_objet. -->

### Algorithme
<!-- Principe, pseudo-code ou déroulé sur un petit exemple, alternatives écartées. -->
- Complexité annoncée dans la proposition : O(n²) pour la recherche du meilleur emplacement d'insertion.

### Impact sur les couches
- **BD** : migration `V111__f11_<nom>.sql`
- **Back** : module `replanification` (domain, application, adapters)
- **API** : `/api/v1/replanifications` (codes de retour)
- **Front** : `front/features/f11-replanification.js`

### Critères d'acceptation
- Mesure prévue : Délai de recalcul, surcoût kilométrique, missions conservées.
- [ ] <comportement observable et testable>
- [ ] <cas d'erreur>

### Limites connues
- Cas limites identifiés : Mission impossible à insérer, véhicule indisponible, arrêt déjà effectué.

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
