package fr.miage.revive.prevision.application.service;

import static fr.miage.revive.socle.domain.model.Verifications.exiger;

import fr.miage.revive.prevision.application.port.in.PrevoirDemande;
import fr.miage.revive.prevision.domain.algo.ConstructionSeries;
import fr.miage.revive.prevision.domain.algo.EvaluateurTemporel;
import fr.miage.revive.prevision.domain.algo.MoyenneMobile;
import fr.miage.revive.prevision.domain.algo.Previseur;
import fr.miage.revive.prevision.domain.algo.RegressionLineaire;
import fr.miage.revive.prevision.domain.model.Evaluation;
import fr.miage.revive.prevision.domain.model.MethodePrevision;
import fr.miage.revive.prevision.domain.model.Observation;
import fr.miage.revive.prevision.domain.model.PrevisionCategorie;
import fr.miage.revive.prevision.domain.model.SemainePrevue;
import fr.miage.revive.prevision.domain.model.SerieHebdomadaire;
import fr.miage.revive.socle.application.port.in.ConsulterReferentiel;
import fr.miage.revive.socle.application.port.in.GererAssociations;
import fr.miage.revive.socle.application.port.in.GererBesoins;
import fr.miage.revive.socle.domain.exception.RessourceIntrouvableException;
import fr.miage.revive.socle.domain.model.Association;
import fr.miage.revive.socle.domain.model.Besoin;
import java.time.Clock;
import java.time.LocalDate;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;
import java.util.TreeMap;
import java.util.stream.Collectors;

/**
 * Prévision de la demande d'une zone. Lit le socle UNIQUEMENT par ses ports d'entrée, construit les séries,
 * en ignorant la SEMAINE EN COURS (incomplète : la prévoir à partir de quelques jours fausserait la dernière
 * observation) et tout besoin daté dans le futur ; les séries s'arrêtent à la dernière semaine complète observée.
 * Puis il applique les RÈGLES DE CHOIX DE MÉTHODE de la fiche F01 :
 * <ol>
 *   <li>série d'au moins {@link #SEMAINES_MIN_REGRESSION} semaines → RÉGRESSION, évaluée contre la baseline ;</li>
 *   <li>série plus courte → BASELINE (moyenne mobile), sans évaluation (trop peu de semaines pour la découper) ;</li>
 *   <li>zone sans aucun historique → REPLI_AUTRES_ZONES : pour chaque catégorie, moyenne des prévisions des autres
 *       zones (obtenues avec les règles 1 et 2), sans évaluation.</li>
 * </ol>
 */
public class PrevisionService implements PrevoirDemande {

    /** En dessous, la régression (4 coefficients) risque d'apprendre le bruit : au moins 3 points par coefficient. */
    public static final int SEMAINES_MIN_REGRESSION = 12;

    private final GererBesoins besoins;
    private final GererAssociations associations;
    private final ConsulterReferentiel referentiel;
    private final Clock horloge;
    private final Previseur regression = new RegressionLineaire();
    private final Previseur baseline = new MoyenneMobile();

    /**
     * @param horloge donne « aujourd'hui » : l'heure réelle en production, une date fixe dans les tests
     *                (sans elle, le résultat dépendrait du jour où l'on lance les tests).
     */
    public PrevisionService(GererBesoins besoins, GererAssociations associations, ConsulterReferentiel referentiel,
            Clock horloge) {
        this.besoins = besoins;
        this.associations = associations;
        this.referentiel = referentiel;
        this.horloge = horloge;
    }

    @Override
    public List<PrevisionCategorie> prevoir(Long zoneId, int horizon) {
        exiger(horizon >= 1 && horizon <= HORIZON_MAX, "l'horizon doit être compris entre 1 et " + HORIZON_MAX + " semaines");
        boolean zoneConnue = referentiel.zones().stream().anyMatch(z -> z.id().equals(zoneId));
        if (!zoneConnue) {
            throw new RessourceIntrouvableException("Zone", zoneId);
        }

        LocalDate lundiCourant = ConstructionSeries.lundiDe(LocalDate.now(horloge));
        List<Observation> observations = observationsDesSemainesTerminees(lundiCourant);
        if (observations.isEmpty()) {
            return List.of();
        }
        LocalDate dernierLundi = observations.stream()
                .map(o -> ConstructionSeries.lundiDe(o.date()))
                .max(LocalDate::compareTo)
                .orElseThrow();
        Map<Long, Map<Long, SerieHebdomadaire>> series = ConstructionSeries.construire(observations, dernierLundi);

        Map<Long, SerieHebdomadaire> seriesDeLaZone = series.get(zoneId);
        if (seriesDeLaZone != null) {
            return seriesDeLaZone.values().stream().map(serie -> prevoirSerie(serie, horizon)).toList();
        }
        return repliSurLesAutresZones(series, dernierLundi, horizon);
    }

    /**
     * Tous les besoins (quel que soit leur statut) des semaines TERMINÉES, rattachés à la zone de leur association.
     * Les besoins de la semaine en cours, ou datés dans le futur, sont écartés.
     */
    private List<Observation> observationsDesSemainesTerminees(LocalDate lundiCourant) {
        Map<Long, Long> zoneParAssociation = associations.lister().stream()
                .collect(Collectors.toMap(Association::id, a -> a.adresse().zoneId()));
        List<Observation> observations = new ArrayList<>();
        for (Besoin besoin : besoins.lister(null)) {
            Long zone = zoneParAssociation.get(besoin.associationId());
            boolean semaineTerminee = ConstructionSeries.lundiDe(besoin.dateBesoin()).isBefore(lundiCourant);
            if (zone != null && semaineTerminee) {
                observations.add(new Observation(zone, besoin.categorieId(), besoin.dateBesoin(), besoin.quantite()));
            }
        }
        return observations;
    }

    /** Règles 1 et 2 : régression évaluée si l'historique est assez long, baseline sinon. */
    private PrevisionCategorie prevoirSerie(SerieHebdomadaire serie, int horizon) {
        if (serie.taille() >= SEMAINES_MIN_REGRESSION) {
            Evaluation evaluation = EvaluateurTemporel.evaluer(serie, regression, baseline,
                    EvaluateurTemporel.PART_ENTRAINEMENT_PAR_DEFAUT);
            return resultat(serie.categorieId(), MethodePrevision.REGRESSION, serie, regression.prevoir(serie, horizon), evaluation);
        }
        return resultat(serie.categorieId(), MethodePrevision.BASELINE, serie, baseline.prevoir(serie, horizon), null);
    }

    /** Règle 3 : pour chaque catégorie connue ailleurs, moyenne semaine par semaine des prévisions des autres zones. */
    private List<PrevisionCategorie> repliSurLesAutresZones(Map<Long, Map<Long, SerieHebdomadaire>> series,
            LocalDate dernierLundi, int horizon) {
        Map<Long, List<List<Double>>> previsionsParCategorie = new TreeMap<>();
        series.values().forEach(parCategorie -> parCategorie.forEach((categorieId, serie) -> {
            List<Double> quantites = prevoirSerie(serie, horizon).semaines().stream().map(SemainePrevue::quantite).toList();
            previsionsParCategorie.computeIfAbsent(categorieId, c -> new ArrayList<>()).add(quantites);
        }));

        List<PrevisionCategorie> resultats = new ArrayList<>();
        previsionsParCategorie.forEach((categorieId, previsions) -> {
            List<SemainePrevue> semaines = new ArrayList<>();
            for (int h = 0; h < horizon; h++) {
                final int semaine = h;
                double moyenne = previsions.stream().mapToDouble(p -> p.get(semaine)).average().orElse(0);
                semaines.add(new SemainePrevue(dernierLundi.plusWeeks(h + 1L), moyenne));
            }
            resultats.add(new PrevisionCategorie(categorieId, MethodePrevision.REPLI_AUTRES_ZONES, semaines, null));
        });
        return resultats;
    }

    private static PrevisionCategorie resultat(Long categorieId, MethodePrevision methode, SerieHebdomadaire serie,
            List<Double> quantites, Evaluation evaluation) {
        List<SemainePrevue> semaines = new ArrayList<>();
        for (int h = 0; h < quantites.size(); h++) {
            semaines.add(new SemainePrevue(serie.lundi(serie.taille() + h), quantites.get(h)));
        }
        return new PrevisionCategorie(categorieId, methode, semaines, evaluation);
    }
}
