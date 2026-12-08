package fr.miage.revive.optimisationtournee.application.service;

import static fr.miage.revive.optimisationtournee.application.service.FauxSocleF06.JOUR;
import static fr.miage.revive.optimisationtournee.application.service.FauxSocleF06.collecte;
import static org.assertj.core.api.Assertions.assertThat;
import static org.assertj.core.api.Assertions.assertThatThrownBy;

import fr.miage.revive.optimisationtournee.application.service.FauxSocleF06.CarteNonChargee;
import fr.miage.revive.optimisationtournee.application.service.FauxSocleF06.FaussesCollectes;
import fr.miage.revive.optimisationtournee.application.service.FauxSocleF06.FaussesTournees;
import fr.miage.revive.optimisationtournee.application.service.FauxSocleF06.FauxHistorique;
import fr.miage.revive.optimisationtournee.application.service.FauxSocleF06.FauxReferentiel;
import fr.miage.revive.optimisationtournee.domain.model.Mesure;
import fr.miage.revive.optimisationtournee.domain.model.OptimisationTournee;
import fr.miage.revive.socle.domain.exception.ConflitException;
import fr.miage.revive.socle.domain.exception.RessourceIntrouvableException;
import fr.miage.revive.socle.domain.model.Coordonnees;
import fr.miage.revive.socle.domain.model.StatutCollecte;
import fr.miage.revive.socle.domain.model.StatutTournee;
import fr.miage.revive.socle.domain.model.Tournee;
import java.time.Clock;
import java.time.ZoneOffset;
import java.util.List;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;

/** Service F06 branché sur de faux adaptateurs en mémoire : ni base, ni Spring, ni carte routière. */
class OptimisationTourneeServiceTest {

    private static final Clock HORLOGE = Clock.fixed(JOUR.atStartOfDay().toInstant(ZoneOffset.UTC), ZoneOffset.UTC);
    /** 1 km de latitude ≈ 1/111,195 degré : les collectes forment un carré de 4 km au nord-est du dépôt (Paris). */
    private static final double KM = 1 / 111.195;

    private FaussesTournees tournees;
    private FaussesCollectes collectes;
    private FauxHistorique historique;
    private CarteNonChargee carte;
    private OptimisationTourneeService service;

    @BeforeEach
    void preparer() {
        tournees = new FaussesTournees();
        collectes = new FaussesCollectes().avec(
                collecte(10, pres(0, 4), StatutCollecte.A_PLANIFIER),
                collecte(11, pres(4, 4), StatutCollecte.A_PLANIFIER),
                collecte(12, pres(4, 0), StatutCollecte.A_PLANIFIER));
        historique = new FauxHistorique();
        carte = new CarteNonChargee();
        service = new OptimisationTourneeService(tournees, collectes, new FauxReferentiel(), historique, carte, HORLOGE);
    }

    /** Point à {@code nord} km au nord et {@code est} km à l'est du dépôt (approximation suffisante pour les tests). */
    private static Coordonnees pres(double nord, double est) {
        return new Coordonnees(FauxSocleF06.PARIS.latitude() + nord * KM,
                FauxSocleF06.PARIS.longitude() + est * KM / Math.cos(Math.toRadians(FauxSocleF06.PARIS.latitude())));
    }

    private Tournee tournee(StatutTournee statut, List<Long> collectesOrdonnees) {
        return tournees.creer(new Tournee(null, "TOUR-1", JOUR, 1L, null, null, statut, Tournee.ORIGINE_MANUELLE,
                collectesOrdonnees));
    }

    @Test
    void optimiser_creeUneTourneeF06_annuleLAncienne_etGardeLHistorique() {
        Tournee enCroix = tournee(StatutTournee.BROUILLON, List.of(11L, 10L, 12L)); // D → B → A → C → D

        OptimisationTournee o = service.optimiser(enCroix.id());

        Tournee optimisee = tournees.trouver(o.tourneeOptimiseeId());
        assertThat(optimisee.origine()).isEqualTo(OptimisationTourneeService.ORIGINE_F06);
        assertThat(optimisee.reference()).isEqualTo("F06-TOUR-1");
        assertThat(optimisee.statut()).isEqualTo(StatutTournee.BROUILLON);
        assertThat(optimisee.collectesOrdonnees()).containsExactlyInAnyOrder(10L, 11L, 12L);
        assertThat(tournees.trouver(enCroix.id()).statut()).isEqualTo(StatutTournee.ANNULEE);
        assertThat(o.kmApres()).isLessThan(o.kmOrdreSaisi());
        assertThat(o.dureeServiceMin()).isEqualTo(45);
        assertThat(historique.lister()).containsExactly(o);
    }

    @Test
    void carteNonChargee_toutAVolDOiseau_etLaRouteNEstJamaisDemandee() {
        OptimisationTournee o = service.optimiser(tournee(StatutTournee.VALIDEE, List.of(10L, 11L, 12L)).id());

        assertThat(o.mesure()).isEqualTo(Mesure.VOL_OISEAU);
        assertThat(o.trajetsVolOiseau()).isEqualTo(o.trajetsTotal()).isEqualTo(12);
        assertThat(carte.appels).isZero();
    }

    @Test
    void uneTourneeEnCoursOuTerminee_conflit_etRienNEstModifie() {
        for (StatutTournee statut : List.of(StatutTournee.EN_COURS, StatutTournee.TERMINEE, StatutTournee.ANNULEE)) {
            Tournee t = tournee(statut, List.of(10L, 11L, 12L));
            int avant = tournees.lister().size();

            assertThatThrownBy(() -> service.optimiser(t.id())).as(statut.name()).isInstanceOf(ConflitException.class);

            assertThat(tournees.lister()).hasSize(avant);
            assertThat(tournees.trouver(t.id()).statut()).isEqualTo(statut);
        }
        assertThat(historique.lister()).isEmpty();
    }

    @Test
    void uneSeuleAdresse_rienAOptimiser_rienNEstCreeNiAnnule() {
        Tournee t = tournee(StatutTournee.BROUILLON, List.of(10L));

        assertThatThrownBy(() -> service.optimiser(t.id()))
                .isInstanceOf(ConflitException.class).hasMessageContaining("rien à optimiser");
        assertThat(tournees.lister()).hasSize(1);
        assertThat(tournees.trouver(t.id()).statut()).isEqualTo(StatutTournee.BROUILLON);
    }

    @Test
    void tourneeInconnue_introuvable() {
        assertThatThrownBy(() -> service.optimiser(999L)).isInstanceOf(RessourceIntrouvableException.class);
        assertThatThrownBy(() -> service.trouver(999L)).isInstanceOf(RessourceIntrouvableException.class);
    }

    @Test
    void auDelaDe250Km_alerteDistance() {
        collectes.avec(collecte(20, new Coordonnees(45.764, 4.8357), StatutCollecte.A_PLANIFIER)); // Lyon

        OptimisationTournee o = service.optimiser(tournee(StatutTournee.BROUILLON, List.of(10L, 20L)).id());

        assertThat(o.alerteDistance()).isTrue();
        assertThat(o.alerteDuree()).isTrue(); // plus de 750 km à 20 km/h : bien plus de 5 h
    }

    @Test
    void optimiserUneTourneeDejaOptimisee_referenceSansDoublePrefixe() {
        OptimisationTournee premiere = service.optimiser(tournee(StatutTournee.BROUILLON, List.of(11L, 10L, 12L)).id());

        OptimisationTournee seconde = service.optimiser(premiere.tourneeOptimiseeId());

        assertThat(tournees.trouver(seconde.tourneeOptimiseeId()).reference()).isEqualTo("F06-TOUR-1-2");
    }

    @Test
    void tourneesDExemple_brouillon_desCollectesAPlanifier_toujoursMelangeesDeLaMemeFacon() {
        Tournee premiere = service.creerTourneesExemple().getFirst();
        Tournee seconde = service.creerTourneesExemple().getFirst();

        assertThat(premiere.statut()).isEqualTo(StatutTournee.BROUILLON);
        assertThat(premiere.origine()).isEqualTo(OptimisationTourneeService.ORIGINE_EXEMPLE);
        assertThat(premiere.reference()).isEqualTo("EXEMPLE-F06");
        assertThat(seconde.reference()).isEqualTo("EXEMPLE-F06-2");
        assertThat(premiere.collectesOrdonnees()).containsExactlyInAnyOrder(10L, 11L, 12L)
                .containsExactlyElementsOf(seconde.collectesOrdonnees());
    }

    /** 15 collectes à planifier (et plus) : 3 tournées de 5 adresses, chaque collecte dans une seule tournée. */
    @Test
    void tourneesDExemple_troisTourneesDeCinqAdresses() {
        FaussesCollectes dixHuit = new FaussesCollectes();
        for (long id = 1; id <= 18; id++) {
            dixHuit.avec(collecte(id, pres(id % 5, id % 3), StatutCollecte.A_PLANIFIER));
        }
        OptimisationTourneeService avecDixHuit =
                new OptimisationTourneeService(tournees, dixHuit, new FauxReferentiel(), historique, carte, HORLOGE);

        List<Tournee> creees = avecDixHuit.creerTourneesExemple();

        assertThat(creees).hasSize(3).allSatisfy(t -> assertThat(t.collectesOrdonnees()).hasSize(5));
        assertThat(creees.stream().flatMap(t -> t.collectesOrdonnees().stream()).distinct()).hasSize(15);
        assertThat(creees).extracting(Tournee::reference).containsExactly("EXEMPLE-F06", "EXEMPLE-F06-2", "EXEMPLE-F06-3");
    }

    /** 11 collectes : 2 tournées de 5 ; la dernière collecte seule n'aurait rien à optimiser, elle est ignorée. */
    @Test
    void tourneesDExemple_unResteDUneSeuleAdresseEstIgnore() {
        FaussesCollectes onze = new FaussesCollectes();
        for (long id = 1; id <= 11; id++) {
            onze.avec(collecte(id, pres(id % 5, id % 3), StatutCollecte.A_PLANIFIER));
        }
        OptimisationTourneeService avecOnze =
                new OptimisationTourneeService(tournees, onze, new FauxReferentiel(), historique, carte, HORLOGE);

        assertThat(avecOnze.creerTourneesExemple()).hasSize(2);
    }

    @Test
    void tourneesDExemple_ilFautAuMoinsDeuxCollectesAPlanifier() {
        FaussesCollectes uneSeule = new FaussesCollectes().avec(collecte(10, pres(0, 4), StatutCollecte.A_PLANIFIER),
                collecte(11, pres(4, 4), StatutCollecte.EFFECTUEE));
        OptimisationTourneeService avecUneSeule =
                new OptimisationTourneeService(tournees, uneSeule, new FauxReferentiel(), historique, carte, HORLOGE);

        assertThatThrownBy(avecUneSeule::creerTourneesExemple).isInstanceOf(ConflitException.class);
    }
}
