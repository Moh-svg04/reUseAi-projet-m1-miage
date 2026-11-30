package fr.miage.revive.prevision.application.service;

import static org.assertj.core.api.Assertions.assertThat;
import static org.assertj.core.api.Assertions.assertThatThrownBy;
import static org.assertj.core.api.Assertions.within;

import fr.miage.revive.prevision.domain.model.MethodePrevision;
import fr.miage.revive.prevision.domain.model.PrevisionCategorie;
import fr.miage.revive.prevision.domain.model.SemainePrevue;
import fr.miage.revive.socle.domain.exception.DonneeInvalideException;
import fr.miage.revive.socle.domain.exception.RessourceIntrouvableException;
import java.time.LocalDate;
import java.util.List;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;

/** Règles de choix de méthode de la fiche F01, testées avec un faux socle en mémoire. */
class PrevisionServiceTest {

    private static final LocalDate DEBUT = LocalDate.of(2026, 1, 5); // un lundi
    private static final Long VETEMENTS = 10L;
    private static final Long SPORT = 20L;

    private FauxSocle socle;

    @BeforeEach
    void preparer() {
        socle = new FauxSocle();
    }

    /** Une demande constante pendant n semaines pour une association. */
    private void demandeConstante(Long association, Long categorie, int semaines, int quantite) {
        for (int i = 0; i < semaines; i++) {
            socle.besoin(association, categorie, DEBUT.plusWeeks(i).plusDays(2), quantite);
        }
    }

    @Test
    void unHistoriqueLongEstPrevuParRegressionEtEvalue() {
        Long asso = socle.association(FauxSocle.NORD);
        demandeConstante(asso, VETEMENTS, 30, 5);

        List<PrevisionCategorie> previsions = socle.service().prevoir(FauxSocle.NORD, 4);

        assertThat(previsions).hasSize(1);
        PrevisionCategorie vetements = previsions.get(0);
        assertThat(vetements.methode()).isEqualTo(MethodePrevision.REGRESSION);
        assertThat(vetements.semaines()).hasSize(4);
        assertThat(vetements.evaluation()).isNotNull();
        assertThat(vetements.semaines().get(0).quantite()).isCloseTo(5.0, within(1e-6));
        // la première semaine prévue suit immédiatement la dernière semaine observée
        assertThat(vetements.semaines().get(0).lundi()).isEqualTo(DEBUT.plusWeeks(30));
    }

    @Test
    void unHistoriqueTropCourtEstPrevuParLaBaselineSansEvaluation() {
        Long asso = socle.association(FauxSocle.SUD);
        demandeConstante(asso, SPORT, 8, 2); // 8 semaines < 12

        PrevisionCategorie sport = socle.service().prevoir(FauxSocle.SUD, 3).get(0);

        assertThat(sport.methode()).isEqualTo(MethodePrevision.BASELINE);
        assertThat(sport.evaluation()).isNull();
        assertThat(sport.semaines()).hasSize(3);
    }

    @Test
    void uneZoneSansHistoriqueRecoitLaMoyenneDesAutresZones() {
        demandeConstante(socle.association(FauxSocle.NORD), VETEMENTS, 20, 4);
        demandeConstante(socle.association(FauxSocle.EST), VETEMENTS, 20, 8);

        List<PrevisionCategorie> previsions = socle.service().prevoir(FauxSocle.CENTRE, 2);

        assertThat(previsions).hasSize(1);
        PrevisionCategorie vetements = previsions.get(0);
        assertThat(vetements.methode()).isEqualTo(MethodePrevision.REPLI_AUTRES_ZONES);
        for (SemainePrevue semaine : vetements.semaines()) {
            assertThat(semaine.quantite()).isCloseTo(6.0, within(1e-6)); // (4 + 8) / 2
        }
        assertThat(vetements.semaines().get(0).lundi()).isEqualTo(DEBUT.plusWeeks(20));
    }

    @Test
    void toutesLesCategoriesDeLaZoneSontPrevuesEtTrieesSansLesAutresZones() {
        Long nord = socle.association(FauxSocle.NORD);
        demandeConstante(nord, SPORT, 15, 1);
        demandeConstante(nord, VETEMENTS, 15, 3);
        demandeConstante(socle.association(FauxSocle.EST), 99L, 15, 7); // autre zone : ignorée

        List<PrevisionCategorie> previsions = socle.service().prevoir(FauxSocle.NORD, 1);

        assertThat(previsions.stream().map(PrevisionCategorie::categorieId).toList()).containsExactly(VETEMENTS, SPORT);
    }

    @Test
    void lesSeriesDeToutesLesZonesSArretentALaMemeSemaine() {
        // le Nord s'arrête 5 semaines avant l'Est : ses semaines manquantes comptent pour 0
        demandeConstante(socle.association(FauxSocle.NORD), VETEMENTS, 15, 3);
        demandeConstante(socle.association(FauxSocle.EST), VETEMENTS, 20, 3);

        PrevisionCategorie nord = socle.service().prevoir(FauxSocle.NORD, 1).get(0);

        assertThat(nord.semaines().get(0).lundi()).isEqualTo(DEBUT.plusWeeks(20));
    }

    @Test
    void laSemaineEnCoursEtLesBesoinsFutursSontIgnores() {
        Long asso = socle.association(FauxSocle.NORD);
        demandeConstante(asso, VETEMENTS, 20, 5);                          // semaines 0 à 19, terminées
        socle.besoin(asso, VETEMENTS, DEBUT.plusWeeks(20), 500);          // semaine 20 : en cours, incomplète
        socle.besoin(asso, VETEMENTS, DEBUT.plusWeeks(25), 500);          // dans le futur
        LocalDate mercrediDeLaSemaine20 = DEBUT.plusWeeks(20).plusDays(2);

        PrevisionCategorie vetements = socle.service(mercrediDeLaSemaine20).prevoir(FauxSocle.NORD, 2).get(0);

        // la série s'arrête à la semaine 19 : la première semaine prévue est la semaine en cours…
        assertThat(vetements.semaines().get(0).lundi()).isEqualTo(DEBUT.plusWeeks(20));
        // … et les 500 n'ont pas pesé : la série est restée constante à 5
        assertThat(vetements.semaines().get(0).quantite()).isCloseTo(5.0, within(1e-6));
    }

    @Test
    void desDonneesAnciennesNeSontPasCompleteesParDesSemainesVides() {
        // données jusqu'à la semaine 19, mais « aujourd'hui » est un an plus tard : pas 52 semaines de zéros ajoutées
        demandeConstante(socle.association(FauxSocle.NORD), VETEMENTS, 20, 5);

        PrevisionCategorie vetements = socle.service(DEBUT.plusWeeks(72)).prevoir(FauxSocle.NORD, 1).get(0);

        assertThat(vetements.semaines().get(0).lundi()).isEqualTo(DEBUT.plusWeeks(20));
        assertThat(vetements.semaines().get(0).quantite()).isCloseTo(5.0, within(1e-6));
    }

    @Test
    void aucunBesoinNulPartDonneUneListeVide() {
        socle.association(FauxSocle.NORD);
        assertThat(socle.service().prevoir(FauxSocle.NORD, 4).isEmpty()).isTrue();
    }

    @Test
    void uneZoneInconnueEstSignalee() {
        assertThatThrownBy(() -> socle.service().prevoir(999L, 4)).isInstanceOf(RessourceIntrouvableException.class);
    }

    @Test
    void unHorizonHorsBornesEstRefuse() {
        assertThatThrownBy(() -> socle.service().prevoir(FauxSocle.NORD, 0)).isInstanceOf(DonneeInvalideException.class);
        assertThatThrownBy(() -> socle.service().prevoir(FauxSocle.NORD, 13)).isInstanceOf(DonneeInvalideException.class);
    }
}
