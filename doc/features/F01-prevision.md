# F01 : Prévision de la demande par zone
 
| | |
|---|---|
| Version | v0.1.0 |
| Responsable | Mohamed GUEYE (`@Moh-svg04`) |
| Algorithme(s) | Régression linéaire multiple par moindres carrés (équations normales résolues par élimination de Gauss), comparée à une baseline « moyenne mobile » |
 
## Prise réservée dans le socle
 
| Élément | Valeur |
|---|---|
| Package Java | `fr.miage.revive.prevision` |
| Migrations Flyway | aucune pour la v0.1.0 (plage `V101…` réservée si une table devient nécessaire) |
| Données de démo | `src/main/resources/db/demo/R__donnees_demo_f01_prevision.sql` (nom choisi pour s'exécuter **après** `R__donnees_demo.sql`, Flyway triant les migrations répétables par ordre alphabétique) |
| Endpoint | `GET /api/v1/previsions` |
| Écran | `front/features/f01-prevision.js` |
| Branche Git | `feature/<n°-issue>-f01-prevision` |
 
**Données du socle utilisées** (uniquement par les ports d'entrée) :
 
- `GererBesoins` : tous les besoins, quel que soit leur statut (date, catégorie, quantité) ;
- `GererAssociations` : la zone de chaque association (un besoin n'a pas de zone : c'est son association qui en a une) ;
- `ConsulterReferentiel` : liste des zones et des catégories.
**Tables propres** : aucune. La « demande » d'une zone est, par définition, la somme des besoins exprimés par ses associations : F01 s'appuie donc directement sur le modèle du socle, sans dupliquer de données. Le socle n'est pas modifié.
 
## 1. Idéation
 
### Besoin
 
Revive doit décider **quelles catégories d'objets collecter en priorité, et où**. Sans prévision, les collectes sont organisées au fil de l'eau : on accumule des objets peu demandés (de la vaisselle, des livres) pendant que les associations manquent de ce dont elles ont réellement besoin (des vêtements chauds en hiver, des vélos au printemps). Anticiper la demande de chaque catégorie dans chaque zone permet de cibler les collectes, de limiter le stock inutile et de mieux servir les associations.
 
Ce n'est pas faisable « à la main » : il y a 10 catégories × 4 zones, soit 40 séries à suivre semaine après semaine, chacune mêlant une **tendance** (une demande qui augmente doucement), une **saisonnalité** (des pics à certaines périodes de l'année) et du **bruit** (des semaines exceptionnelles). Un humain ne distingue pas ces composantes à l'œil nu ; un modèle statistique le peut, et il peut surtout **mesurer** si sa prévision est meilleure qu'une règle simple.
 
### Scénarios d'usage
 
- *En tant que* responsable logistique, je consulte la prévision des 4 prochaines semaines pour la zone Paris Nord, catégorie par catégorie, **afin de** cibler les prochaines collectes sur les objets qui seront les plus demandés.
- *En tant que* responsable logistique, je consulte l'évaluation de chaque prévision (erreur du modèle comparée à celle d'une règle simple) **afin de** savoir si je peux m'y fier, ou si la règle simple fait aussi bien.
- *En tant que* responsable d'une nouvelle zone sans historique, j'obtiens tout de même une estimation fondée sur les autres zones **afin de** préparer les premières collectes.
### Modèle
 
Objets du domaine (Java pur, `prevision.domain.model`), tous immuables, avec leurs invariants vérifiés à la construction :
 
| Objet | Rôle | Invariants |
|---|---|---|
| `SerieHebdomadaire` | quantités demandées semaine par semaine pour une zone et une catégorie | semaines **consécutives** à partir d'un lundi ; quantités ≥ 0 ; au moins une semaine |
| `CoefficientsRegression` | les coefficients β du modèle entraîné | autant de coefficients que de variables explicatives ; valeurs finies |
| `PrevisionCategorie` | prévisions d'une catégorie sur l'horizon, méthode utilisée et évaluation | quantités prévues ≥ 0 ; exactement `horizon` semaines |
| `Evaluation` | MAE et RMSE du modèle et de la baseline sur la période de test | erreurs ≥ 0 ; RMSE ≥ MAE |
| `MethodePrevision` (énumération) | `REGRESSION`, `BASELINE` (historique insuffisant), `REPLI_AUTRES_ZONES` (zone sans historique) | — |
 
**Lien avec l'entité pivot.** La prévision porte sur les **catégories** de `lot_objet` : elle indique quels lots il faudra chercher en priorité. Elle n'utilise pas les lots eux-mêmes, mais la demande qui leur est adressée (les besoins).
 
**Construction des séries.** Chaque besoin est rattaché à la zone de son association et à la semaine (lundi) de sa `date_besoin` ; les quantités sont sommées par (zone, catégorie, semaine). Une semaine sans aucun besoin, située entre la première et la dernière semaine observées, vaut **0** : l'absence de besoin exprimé signifie une demande nulle, et non une donnée manquante.
 
**Design pattern Strategy.** Les deux méthodes de prévision (régression et moyenne mobile) implémentent une même interface `Previseur` (`entrainer(serie)` puis `prevoir(horizon)`). Le service les utilise indifféremment, l'évaluation les compare avec le même code, et une troisième méthode (Holt-Winters, par exemple) pourrait être ajoutée sans modifier le reste. Les deux implémentations partagent une classe de tests abstraite commune.
 
### Algorithme
 
**Principe.** Pour chaque série (zone × catégorie), on cherche les coefficients β du modèle :
 
```
demande(t) ≈ β0 + β1·t + β2·sin(2π·s/52) + β3·cos(2π·s/52)
```
 
- `t` est le numéro de la semaine depuis le début de la série (0, 1, 2, …) : `β1` capte la **tendance** ;
- `s` est la semaine dans l'année (1 à 52) : le couple sinus/cosinus capte une **saisonnalité annuelle**, quel que soit le moment du pic (le pic peut tomber en hiver pour les vêtements, au printemps pour les vélos) ;
- `β0` est le niveau de base.
Les **moindres carrés** choisissent les β qui minimisent la somme des carrés des écarts entre demande réelle et demande prévue. En notant X la matrice des variables (une ligne par semaine : `[1, t, sin, cos]`) et y le vecteur des demandes, ces β sont la solution du système linéaire des **équations normales** :
 
```
(XᵀX) β = Xᵀy
```
 
résolu par **élimination de Gauss avec pivot partiel**. Si un pivot est quasi nul (série constante, variables colinéaires, système insoluble), on ajoute une régularisation légère λ·I à XᵀX (régression ridge, λ = 10⁻⁶) ; si le système reste insoluble, on revient à la baseline.
 
**Baseline.** Moyenne mobile : la prévision de chaque semaine future est la moyenne des **4 dernières semaines** observées.
 
**Évaluation (découpage temporel).** Les 80 % de semaines les plus anciennes servent à l'entraînement, les 20 % les plus récentes au test. Le modèle et la baseline sont entraînés **uniquement** sur la partie entraînement, puis prévoient toute la période de test depuis la fin de l'entraînement (comparaison équitable : aucune des deux méthodes ne voit les semaines de test). On calcule pour chacune :
 
```
MAE  = moyenne des |réel − prévu|
RMSE = racine de la moyenne des (réel − prévu)²
```
 
On ne mélange jamais les semaines aléatoirement : ce serait utiliser le futur pour prédire le passé, et l'erreur mesurée serait trompeusement faible.
 
**Prévision finale.** Le modèle est ensuite réentraîné sur **toute** la série, puis prévoit les `horizon` semaines qui suivent la dernière semaine observée. Les prévisions négatives sont ramenées à 0.
 
**Pseudo-code de l'entraînement.**
 
```
entrainer(serie):
    pour chaque semaine i de la série :
        x_i ← [1, t_i, sin(2π·s_i/52), cos(2π·s_i/52)]
    A ← XᵀX        (matrice 4×4)      // O(n·d²)
    b ← Xᵀy        (vecteur de taille 4)
    β ← resoudreGauss(A, b)           // O(d³), avec ridge si pivot quasi nul
    retourner β
 
prevoir(t, s):
    retourner max(0, β0 + β1·t + β2·sin(2π·s/52) + β3·cos(2π·s/52))   // O(d)
```
 
**Déroulé sur un petit exemple** (tendance seule, modèle `β0 + β1·t`). Série de 4 semaines : 10, 12, 14, 16, avec t = 0, 1, 2, 3.
 
```
X = [[1,0],[1,1],[1,2],[1,3]]        y = [10, 12, 14, 16]
XᵀX = [[1+1+1+1, 0+1+2+3], [0+1+2+3, 0+1+4+9]] = [[4, 6], [6, 14]]
Xᵀy = [10+12+14+16, 0·10+1·12+2·14+3·16]      = [52, 88]
 
Système :   4·β0 +  6·β1 = 52      (L1)
            6·β0 + 14·β1 = 88      (L2)
Gauss : L2 ← L2 − (6/4)·L1   →   (14 − 9)·β1 = 88 − 78   →   5·β1 = 10   →   β1 = 2
Remontée : 4·β0 = 52 − 6·2 = 40   →   β0 = 10
```
 
Le modèle est `demande = 10 + 2·t` : il retrouve exactement la série, et prévoit **18** pour la semaine suivante (t = 4). La baseline (moyenne des 4 dernières semaines) prévoit `(10+12+14+16)/4 = 13` : sur une série en croissance, elle prend du retard, ce que la régression évite.
 
**Complexité.** Avec n semaines et d variables (ici d = 4) :
 
- construction de XᵀX et Xᵀy : **O(n·d²)** ;
- élimination de Gauss : **O(d³)** ;
- une prévision : **O(d)** ;
- pour toutes les séries d'une zone (c catégories) : O(c·(n·d² + d³)).
Avec n ≈ 104, d = 4 et c = 10, cela représente quelques dizaines de milliers d'opérations : la prévision se calcule à la demande, sans besoin de la stocker.
 
**Alternatives écartées.**
 
| Alternative | Raison |
|---|---|
| Lissage exponentiel de Holt-Winters | très adapté aux séries saisonnières, mais demande d'estimer trois paramètres de lissage et au moins deux cycles complets pour initialiser la saisonnalité ; retenu comme **évolution possible** (une deuxième stratégie `Previseur`) |
| Bibliothèque de machine learning (`fit` / `predict`) | supprimerait la part algorithmique écrite par l'étudiant, qui est l'objet de la feature |
| Réseau de neurones / modèle ARIMA | disproportionné pour ~100 points par série, difficilement explicable, et sans gain démontrable sur des données synthétiques |
| Un seul modèle global (zone et catégorie en variables) | plus de variables, moins lisible ; un modèle par série est plus simple à expliquer et à tester |
 
### Données de démonstration
 
Les besoins de la démo du socle couvrent quelques jours seulement : insuffisant pour apprendre une tendance ou une saison. Le fichier `R__donnees_demo_f01_prevision.sql` ajoute **2 043 besoins historiques sur 105 semaines** (du 25 novembre 2024 au 23 novembre 2026), avec le statut `SATISFAIT` : ils ne perturbent donc pas F02, F09 et F13, qui travaillent sur les besoins `OUVERT`.
 
Ces données sont **synthétiques**, générées par un script à graine fixe (`outils/generer_demo_f01.py`, graine 2026) pour être reproductibles. Chaque catégorie suit une forme choisie :
 
| Catégorie | Forme de la demande |
|---|---|
| Vêtements | pic en hiver (décembre-janvier) |
| Vélos et mobilité | pic au printemps (avril-mai) |
| Jouets | pic en décembre |
| Mobilier | tendance croissante, peu saisonnière |
| Livres, vaisselle | stables, bruit seul |
| Autres | niveau faible, bruit |
 
S'y ajoutent du bruit aléatoire, environ 5 % de semaines sans besoin, et une série volontairement **courte** (8 semaines seulement) pour tester le cas « historique insuffisant ». La zone **Paris Centre** n'a aucune association dans la démo : elle illustre naturellement le cas « nouvelle zone ».
 
Ces données servent à **vérifier que l'algorithme fonctionne et à comparer les méthodes**, pas à revendiquer une précision réelle.
 
### Impact sur les couches
 
- **BD** : pas de nouvelle table ; données de démo `R__donnees_demo_f01_prevision.sql` (générées par `outils/generer_demo_f01.py`).
- **Back** : module `prevision` :
  - `domain/model` : `SerieHebdomadaire`, `Observation`, `PrevisionCategorie`, `SemainePrevue`, `Evaluation`, `MethodePrevision` ;
  - `domain/algo` : `Previseur`, `RegressionLineaire`, `MoyenneMobile`, `SystemeLineaire` (Gauss), `Metriques` (MAE, RMSE), `EvaluateurTemporel` (découpage 80/20), `ConstructionSeries` ;
  - `application` : port d'entrée `PrevoirDemande`, service `PrevisionService` qui lit le socle uniquement par `GererBesoins`, `GererAssociations` et `ConsulterReferentiel` ;
  - `config` : `PrevisionConfiguration` (assemblage Spring, horloge réelle).
- **API** : `GET /api/v1/previsions?zoneId={id}&horizon={1..12}` :
  - 200 : `{ zoneId, horizon, previsions: [ { categorieId, methode, semaines: [{lundi, quantite}], evaluation: {maeModele, rmseModele, maeBaseline, rmseBaseline, semainesTest, modeleMeilleurQueBaseline} | null } ] }` ;
  - 400 (`problem+json`) : paramètre absent, horizon inférieur à 1 ou supérieur à 12 ;
  - 404 (`problem+json`) : zone inconnue.
- **Front** : `front/features/f01-prevision.js` : choix de la zone et de l'horizon ; barres « à collecter en priorité » (demande totale prévue par catégorie, triée) ; détail par semaine avec la méthode utilisée ; colonne « Fiabilité » (modèle plus précis / règle simple aussi précise, avec les deux MAE) ; note explicative pour une zone sans historique.
  
### Critères d'acceptation
 
- Mesure : MAE et RMSE du modèle et de la baseline sur les 20 % de semaines les plus récentes de chaque série.
- [x] Pour une zone avec historique (Paris Nord) et un horizon de 4, l'API renvoie 200 et, pour chaque catégorie ayant un historique, exactement 4 semaines de prévision. — `PrevisionApiIT.uneZoneAvecHistoriqueRecoitUnePrevisionParCategorieSurToutLHorizon`
- [x] Sur une série parfaitement linéaire, la régression retrouve les coefficients exacts et prolonge la droite (y = 10 + 2t sur 60 semaines → β = [10, 2, 0, 0], 130 à la semaine 60). — `RegressionLineaireTest.uneSerieParfaitementLineaireEstRetrouveeExactement` ; l'exemple 10, 12, 14, 16 de la fiche est résolu par `SystemeLineaireTest.resoutLExempleDeLaFiche`
- [x] Sur des séries générées avec des coefficients connus et sans bruit (graine fixe), la régression retrouve ces coefficients à 10⁻⁶ près. — `RegressionLineaireTest.retrouveDesCoefficientsConnusSurDesSeriesSansBruit` (50 séries)
- [x] Sur une catégorie saisonnière, la MAE du modèle est inférieure à celle de la baseline. — sur la démo (vêtements, Paris Nord) : `PrevisionApiIT.surUneCategorieSaisonniereLeModeleBatLaBaseline` ; sur une saison synthétique (erreur au moins 10 fois plus faible) : `RegressionLineaireTest.captureUneSaisonnaliteQueLaMoyenneMobileRate`
- [x] Une série de moins de 12 semaines est prévue par la baseline (méthode `BASELINE`), sans erreur. — `PrevisionServiceTest.unHistoriqueTropCourtEstPrevuParLaBaselineSansEvaluation`, `PrevisionApiIT.uneSerieTropCourteEstPrevueParLaBaseline` (sport, Paris Sud)
- [x] Une zone sans historique (Paris Centre) reçoit une prévision par catégorie égale à la moyenne des prévisions des autres zones (méthode `REPLI_AUTRES_ZONES`). — `PrevisionServiceTest.uneZoneSansHistoriqueRecoitLaMoyenneDesAutresZones`, `PrevisionApiIT.uneZoneSansAssociationRecoitLeRepliSurLesAutresZones`
- [x] Aucune quantité prévue n'est négative (propriété vérifiée sur 200 séries aléatoires à graine fixe, pour chaque stratégie). — `PreviseurContratTest.lesPrevisionsSontToujoursFiniesEtPositives`, `RegressionLineaireTest.uneTendanceDecroissanteNeDonneJamaisDePrevisionNegative`
- [x] Un système singulier ne provoque pas d'erreur : la régularisation ridge s'applique. — `RegressionLineaireTest.uneSerieTropCourtePourQuatreCoefficientsNeProvoquePasDErreur` (2 semaines pour 4 coefficients), `SystemeLineaireTest.unSystemeSingulierEstSignale`
- [x] Aucune semaine de la période de test n'est utilisée pour l'entraînement de l'évaluation. — `EvaluateurTemporelTest.decoupeQuatreVingtsVingtSansJamaisMontrerLesSemainesDeTest` (prévisionnistes « espions »)
- [x] La semaine en cours (incomplète) et les besoins futurs sont ignorés. — `PrevisionServiceTest.laSemaineEnCoursEtLesBesoinsFutursSontIgnores`
- [x] Zone inconnue : 404 ; horizon 0, 13 ou absent : 400, au format `problem+json`. — `PrevisionApiIT.uneZoneInconnueRenvoie404`, `PrevisionApiIT.unHorizonHorsBornesOuAbsentRenvoie400`, `PrevisionServiceTest.unHorizonHorsBornesEstRefuse`
      
### Limites connues
 
- **Données synthétiques** : on peut affirmer que l'algorithme retrouve des tendances et des saisons connues, et qu'il bat la baseline sur ces données ; on ne peut pas affirmer une précision sur la demande réelle de Revive.
- **Demande exprimée ≠ demande réelle** : on prévoit les besoins déclarés par les associations, pas les besoins non exprimés.
- **Une zone = ses associations** : la zone d'un besoin est celle de l'association ; une zone avec peu d'associations a des séries plus irrégulières.
- **Saisonnalité simple** : un seul couple sinus/cosinus représente un seul pic annuel ; une catégorie à deux pics (printemps et automne) serait mal captée. Deux ans de données ne donnent que deux cycles pour apprendre la saison.
- **Pas de variables extérieures** (météo, événements, vacances scolaires) ni de corrélation entre zones ou catégories.
- **Seuil de 12 semaines** : choisi pour avoir au moins trois fois plus de points que de coefficients ; en dessous, la régression risque de suraprendre le bruit.
- **Évolution prévue** : stratégie Holt-Winters, alimentation par les besoins réels au fil du temps, stockage des prévisions pour comparer a posteriori prévision et réalité.
## 2. Bilan (à compléter en fin de feature)
 
**64 tests exécutés** pour F01 (59 méthodes de test ; les 5 tests du contrat `Previseur` s'exécutent pour chacune des 2 stratégies), tous verts, `./gradlew build` vert (ArchUnit compris).
 
| Type | Nombre | Classes |
|---|---|---|
| Unitaires du domaine (sans Spring) | 48 | `SerieHebdomadaireTest`, `MetriquesTest`, `MoyenneMobileTest`, `RegressionLineaireTest` (+ contrat commun `PreviseurContratTest`), `SystemeLineaireTest`, `EvaluateurTemporelTest`, `ConstructionSeriesTest` |
| Service, avec un faux socle en mémoire | 10 | `PrevisionServiceTest` (`FauxSocle`) |
| Intégration de l'API (MockMvc, H2, Flyway, démo) | 6 | `PrevisionApiIT` |
 
- **Propriétés sur données aléatoires, graine fixe (42)** : prévisions finies et ≥ 0 (200 séries, pour chaque stratégie) ; Gauss retrouve une solution connue (300 systèmes, tailles 1 à 8) ; coefficients connus retrouvés à 10⁻⁶ (50 séries) ; RMSE ≥ MAE ≥ 0 (300 listes).
- **Plusieurs implémentations d'un même contrat** : classe abstraite `PreviseurContratTest`, héritée par `MoyenneMobileTest` et `RegressionLineaireTest`.
- **Les tests détectent les erreurs** : trois bugs volontaires (pivot partiel supprimé, prévisions négatives non ramenées à 0, moyenne sur les premières semaines au lieu des dernières) font chacun échouer au moins un test.
- **Couverture du module `prevision`** : XX % des lignes, XX % des branches (rapport JaCoCo : `build/reports/jacoco/test/html/index.html`, package `fr.miage.revive.prevision`).
### Part IA / part humaine

| Compétence | Part IA | Plafond | Commentaire |
|---|---|---|---|
| Idéation | 30 % | 30 % | L'idée, l'approche (régression comparée à une baseline), la mesure et les cas limites viennent de la proposition de l'équipe. J'ai décidé d'utiliser les besoins du socle comme historique. L'IA a proposé la modélisation de la saison par sinus et cosinus. |
| Conception | 25 %  | 30 % |Respect de l'architecture hexagonale proposé par le template du prof. L'IA m'a proposé plusieurs design patterns avec les pour et les contre et j'ai choisi le pattern Strategy.  |
| Spécification | 40 %  | 40 % | Critères d'acceptation rédigés avec l'aide de l'IA, puis relus, ajustés et validés selon les règles et cas limites de F01. |
| Algorithmique | 25% | 30 % | Ce sont des algorithme que j'ai eu a mettre en place lors de ma licence en informatique l'IA a  surtout servi a passer de pseudo code / python -> java  |
| Validation | 30 % | 20 % | iantScénario joué de bout en bout et vérifications effectuées ; l'IA a aidé à structurer les jeux de test et contrôles. |
| Code | 75 %  | 70 % |  |
| Tests | 55 %  | 60 % | Les cas de test ont été définis par moi-même pour identifier les potentielles failles et les limites du code ; exécution et relecture assurées (avec appui de l'IA pour la rédaction/mise en forme)  |
| CI/CD | 0 % | 80 % | pas de changement |
| Rédaction | 70 % | 70 % | l'IA a beaucoup aidé à la rédaction notamment de la java doc des commentaires de codes pour faciliter la relecture par mes collègues  |
| Débogage | 60 % | 70 % | import manquant signalé par l'IA ; builds, échecs et lancement diagnostiqués par moi même  |
