# F08 : Planification des collectes avec créneaux horaires

| | |
|---|---|
| Version | à fixer (v0.1.0 / v0.2.0 / v1.0.0) — renommer alors ce fichier `<version>-F08-planification.md` |
| Responsable | Prénom NOM (`@compte-github`) |
| Algorithme(s) | Programmation par contraintes |

## Prise réservée dans le socle

| Élément | Valeur réservée |
|---|---|
| Package Java | `fr.miage.revive.planification` (voir `package-info.java`) |
| Migrations Flyway | `V108__f08_<nom>.sql`, puis `V108_1__…`, `V108_2__…` |
| Données de démo | `src/main/resources/db/demo/R__demo_f08_planification.sql` |
| Endpoints (proposition) | `/api/v1/planifications` |
| Écran | `front/features/f08-planification.js`, branché dans `front/features/registre.js` |
| Branche Git | `feature/<n°-issue>-f08-planification` |

**Données du socle utilisées** (par les ports d'entrée, jamais par les tables ni les entités JPA) :

- `GererCollectes` (creneau, dureeServiceMin ; changerStatut → PLANIFIEE)
- `GererEquipes`
- `GererTournees`

**Tables propres envisagées** (à confirmer à l'idéation) : creneau_planifie (collecte_id, equipe_id, heure_debut prévue).

## 1. Idéation

### Besoin
Placer les collectes dans des créneaux en respectant horaires des donateurs, durées de service et disponibilités.
<!-- Compléter : pourquoi est-ce difficile à résoudre « à la main » ? -->

### Scénarios d'usage
- *En tant que …*, je … **afin de …**

### Modèle
<!-- Entités et objets valeur propres à la feature ; invariants ; lien avec l'entité pivot lot_objet. -->

### Algorithme
<!-- Principe, pseudo-code ou déroulé sur un petit exemple, alternatives écartées. -->
- Complexité annoncée dans la proposition : Combinatoire ; recherche exhaustive exponentielle dans le pire cas.

### Impact sur les couches
- **BD** : migration `V108__f08_<nom>.sql`
- **Back** : module `planification` (domain, application, adapters)
- **API** : `/api/v1/planifications` (codes de retour)
- **Front** : `front/features/f08-planification.js`

### Critères d'acceptation
- Mesure prévue : Collectes planifiées, retards, conflits, temps de calcul.
- [ ] <comportement observable et testable>
- [ ] <cas d'erreur>

### Limites connues
- Cas limites identifiés : Créneaux incompatibles, mission trop longue, conflit de ressources, aucune solution.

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
