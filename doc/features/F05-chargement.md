# F05 : Répartition des objets dans les véhicules

| | |
|---|---|
| Version | à fixer (v0.1.0 / v0.2.0 / v1.0.0) — renommer alors ce fichier `<version>-F05-chargement.md` |
| Responsable | Prénom NOM (`@compte-github`) |
| Algorithme(s) | First Fit Decreasing |

## Prise réservée dans le socle

| Élément | Valeur réservée |
|---|---|
| Package Java | `fr.miage.revive.chargement` (voir `package-info.java`) |
| Migrations Flyway | `V105__f05_<nom>.sql`, puis `V105_1__…`, `V105_2__…` |
| Données de démo | `src/main/resources/db/demo/R__demo_f05_chargement.sql` |
| Endpoints (proposition) | `/api/v1/chargements` |
| Écran | `front/features/f05-chargement.js`, branché dans `front/features/registre.js` |
| Branche Git | `feature/<n°-issue>-f05-chargement` |

**Données du socle utilisées** (par les ports d'entrée, jamais par les tables ni les entités JPA) :

- `GererLotsObjets` (poidsKg, volumeM3 du lot entier)
- `GererVehicules` (véhicules disponibles, Capacite)

**Tables propres envisagées** (à confirmer à l'idéation) : plan_chargement et ligne_chargement (vehicule_id, lot_id).

## 1. Idéation

### Besoin
Charger les objets dans les véhicules sans dépasser leur capacité.
<!-- Compléter : pourquoi est-ce difficile à résoudre « à la main » ? -->

### Scénarios d'usage
- *En tant que …*, je … **afin de …**

### Modèle
<!-- Entités et objets valeur propres à la feature ; invariants ; lien avec l'entité pivot lot_objet. -->

### Algorithme
<!-- Principe, pseudo-code ou déroulé sur un petit exemple, alternatives écartées. -->
- Complexité annoncée dans la proposition : O(n log n + nm) pour n objets et m véhicules.

### Impact sur les couches
- **BD** : migration `V105__f05_<nom>.sql`
- **Back** : module `chargement` (domain, application, adapters)
- **API** : `/api/v1/chargements` (codes de retour)
- **Front** : `front/features/f05-chargement.js`

### Critères d'acceptation
- Mesure prévue : Nombre de véhicules utilisés, taux de remplissage, contraintes respectées.
- [ ] <comportement observable et testable>
- [ ] <cas d'erreur>

### Limites connues
- Cas limites identifiés : Objet trop volumineux pour tout véhicule, capacité nulle, tailles très différentes.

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
