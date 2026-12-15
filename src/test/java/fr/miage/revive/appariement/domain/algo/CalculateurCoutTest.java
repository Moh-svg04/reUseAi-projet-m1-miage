package fr.miage.revive.appariement.domain.algo;

import static fr.miage.revive.appariement.DonneesF02.AUJOURDHUI;
import static fr.miage.revive.appariement.DonneesF02.MOBILIER;
import static fr.miage.revive.appariement.DonneesF02.besoin;
import static fr.miage.revive.appariement.DonneesF02.candidat;
import static fr.miage.revive.appariement.DonneesF02.lot;
import static org.assertj.core.api.Assertions.assertThat;
import static org.assertj.core.api.Assertions.within;

import fr.miage.revive.appariement.domain.model.BesoinCandidat;
import fr.miage.revive.appariement.domain.model.CoutAffectation;
import java.util.List;
import org.junit.jupiter.api.Test;

/** Règles de coût de la fiche F02 : priorité, distance (référence 20 km), délai relatif au calcul. */
class CalculateurCoutTest {

    private static final double TOLERANCE = 1e-6;

    @Test
    void priorite_1DonneZero_3DonneUnDemi_5DonneUn() {
        assertThat(CalculateurCout.criterePriorite(besoin(1, MOBILIER, 1, null))).isZero();
        assertThat(CalculateurCout.criterePriorite(besoin(1, MOBILIER, 3, null))).isEqualTo(0.5);
        assertThat(CalculateurCout.criterePriorite(besoin(1, MOBILIER, 5, null))).isEqualTo(1.0);
    }

    @Test
    void distance_rapporteeA20Km_etPlafonneeA1() {
        assertThat(CalculateurCout.critereDistance(0)).isZero();
        assertThat(CalculateurCout.critereDistance(10)).isEqualTo(0.5);
        assertThat(CalculateurCout.critereDistance(20)).isEqualTo(1.0);
        assertThat(CalculateurCout.critereDistance(35)).isEqualTo(1.0);
    }

    @Test
    void delai_relatifALaDateLaPlusLointaine() {
        CalculateurCout calculateur = new CalculateurCout(AUJOURDHUI, 20);

        assertThat(calculateur.critereDelai(besoin(1, MOBILIER, 1, AUJOURDHUI))).isZero();
        assertThat(calculateur.critereDelai(besoin(1, MOBILIER, 1, AUJOURDHUI.plusDays(10)))).isEqualTo(0.5);
        assertThat(calculateur.critereDelai(besoin(1, MOBILIER, 1, AUJOURDHUI.plusDays(20)))).isEqualTo(1.0);
    }

    @Test
    void delai_sansDateLimite_pasUrgent() {
        assertThat(new CalculateurCout(AUJOURDHUI, 20).critereDelai(besoin(1, MOBILIER, 1, null))).isEqualTo(1.0);
    }

    @Test
    void delai_toutesLesDatesTombentAujourdhui_toutEstUrgent_sansDivisionParZero() {
        assertThat(new CalculateurCout(AUJOURDHUI, 0).critereDelai(besoin(1, MOBILIER, 1, AUJOURDHUI))).isZero();
    }

    @Test
    void pour_prendLaDateLimiteLaPlusLointaineDesBesoins_etIgnoreCeuxSansDate() {
        List<BesoinCandidat> besoins = List.of(
                candidat(besoin(1, MOBILIER, 1, AUJOURDHUI.plusDays(10)), 0),
                candidat(besoin(2, MOBILIER, 1, AUJOURDHUI.plusDays(40)), 0),
                candidat(besoin(3, MOBILIER, 1, null), 0));

        CalculateurCout calculateur = CalculateurCout.pour(AUJOURDHUI, besoins);

        assertThat(calculateur.critereDelai(besoins.get(0).besoin())).isEqualTo(0.25);
    }

    @Test
    void coutTotal_sommePondereeDesTroisCriteres() {
        CalculateurCout calculateur = new CalculateurCout(AUJOURDHUI, 20);

        // priorité 1 → 0 ; 10 km → 0,5 ; date dans 10 jours sur 20 → 0,5
        CoutAffectation cout = calculateur.cout(candidat(lot(1, MOBILIER), 0),
                candidat(besoin(1, MOBILIER, 1, AUJOURDHUI.plusDays(10)), 10));

        assertThat(cout.distanceKm()).isCloseTo(10.0, within(TOLERANCE));
        assertThat(cout.total()).isCloseTo(0.5 * 0 + 0.3 * 0.5 + 0.2 * 0.5, within(TOLERANCE));
    }
}
