# F07 : Affectation des collectes aux équipes

| | |
|---|---|
| Version | à fixer (v0.1.0 / v0.2.0 / v1.0.0) — renommer alors ce fichier `<version>-F07-affectationequipes.md` |
| Responsable | Prénom NOM (`@compte-github`) |
| Algorithme(s) | Flot de coût minimum |

## Prise réservée dans le socle

| Élément | Valeur réservée |
|---|---|
| Package Java | `fr.miage.revive.affectationequipes` (voir `package-info.java`) |
| Migrations Flyway | `V107__f07_<nom>.sql`, puis `V107_1__…`, `V107_2__…` |
| Données de démo | `src/main/resources/db/demo/R__demo_f07_affectationequipes.sql` |
| Endpoints (proposition) | `/api/v1/affectations-equipes` |
| Écran | `front/features/f07-affectationequipes.js`, branché dans `front/features/registre.js` |
| Branche Git | `feature/<n°-issue>-f07-affectationequipes` |

**Données du socle utilisées** (par les ports d'entrée, jamais par les tables ni les entités JPA) :

- `GererCollectes`
- `GererEquipes` (effectif, disponibilité, dépôt)

**Tables propres envisagées** (à confirmer à l'idéation) : competence, equipe_competence, affectation_equipe (collecte_id, equipe_id, coût).

## 1. Idéation

### Besoin
Attribuer les missions aux équipes selon compétences, disponibilité et coût.
<!-- Compléter : pourquoi est-ce difficile à résoudre « à la main » ? -->

### Scénarios d'usage
- *En tant que …*, je … **afin de …**

### Modèle
<!-- Entités et objets valeur propres à la feature ; invariants ; lien avec l'entité pivot lot_objet. -->

### Algorithme
<!-- Principe, pseudo-code ou déroulé sur un petit exemple, alternatives écartées. -->
- Complexité annoncée dans la proposition : Dépend de l'algorithme de flot (plus courts chemins successifs…).

### Impact sur les couches
- **BD** : migration `V107__f07_<nom>.sql`
- **Back** : module `affectationequipes` (domain, application, adapters)
- **API** : `/api/v1/affectations-equipes` (codes de retour)
- **Front** : `front/features/f07-affectationequipes.js`

### Critères d'acceptation
- Mesure prévue : Coût total, missions couvertes, contraintes satisfaites.
- [ ] <comportement observable et testable>
- [ ] <cas d'erreur>

### Limites connues
- Cas limites identifiés : Aucune équipe disponible, compétences manquantes, capacité insuffisante.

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
