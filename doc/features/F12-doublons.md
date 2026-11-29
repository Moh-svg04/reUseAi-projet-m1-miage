# F12 : Détection des annonces d'objets en double

| | |
|---|---|
| Version | à fixer (v0.1.0 / v0.2.0 / v1.0.0) — renommer alors ce fichier `<version>-F12-doublons.md` |
| Responsable | Prénom NOM (`@compte-github`) |
| Algorithme(s) | TF-IDF + similarité cosinus |

## Prise réservée dans le socle

| Élément | Valeur réservée |
|---|---|
| Package Java | `fr.miage.revive.doublons` (voir `package-info.java`) |
| Migrations Flyway | `V112__f12_<nom>.sql`, puis `V112_1__…`, `V112_2__…` |
| Données de démo | `src/main/resources/db/demo/R__demo_f12_doublons.sql` |
| Endpoints (proposition) | `/api/v1/doublons` |
| Écran | `front/features/f12-doublons.js`, branché dans `front/features/registre.js` |
| Branche Git | `feature/<n°-issue>-f12-doublons` |

**Données du socle utilisées** (par les ports d'entrée, jamais par les tables ni les entités JPA) :

- `GererLotsObjets` (titre, description, catégorie). Le jeu de démo contient des quasi-doublons (LOT-001/LOT-011, LOT-010/LOT-037).

**Tables propres envisagées** (à confirmer à l'idéation) : paire_doublon (lot_a_id, lot_b_id, score, décision).

## 1. Idéation

### Besoin
Repérer les annonces qui décrivent probablement le même objet.
<!-- Compléter : pourquoi est-ce difficile à résoudre « à la main » ? -->

### Scénarios d'usage
- *En tant que …*, je … **afin de …**

### Modèle
<!-- Entités et objets valeur propres à la feature ; invariants ; lien avec l'entité pivot lot_objet. -->

### Algorithme
<!-- Principe, pseudo-code ou déroulé sur un petit exemple, alternatives écartées. -->
- Complexité annoncée dans la proposition : O(d) par comparaison ; O(n²d) en naïf.

### Impact sur les couches
- **BD** : migration `V112__f12_<nom>.sql`
- **Back** : module `doublons` (domain, application, adapters)
- **API** : `/api/v1/doublons` (codes de retour)
- **Front** : `front/features/f12-doublons.js`

### Critères d'acceptation
- Mesure prévue : Précision, rappel et F1 sur un jeu d'annonces annotées.
- [ ] <comportement observable et testable>
- [ ] <cas d'erreur>

### Limites connues
- Cas limites identifiés : Descriptions très courtes, fautes d'orthographe, objets similaires mais distincts.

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
