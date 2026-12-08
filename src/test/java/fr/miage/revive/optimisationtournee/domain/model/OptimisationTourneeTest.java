package fr.miage.revive.optimisationtournee.domain.model;

import static org.assertj.core.api.Assertions.assertThat;
import static org.assertj.core.api.Assertions.assertThatThrownBy;

import fr.miage.revive.socle.domain.exception.DonneeInvalideException;
import java.time.LocalDateTime;
import java.util.List;
import org.junit.jupiter.api.Test;

/** Les alertes de la décision 6 (5 h de conduite, 250 km) et les invariants de l'historique. */
class OptimisationTourneeTest {

    private static final LocalDateTime MAINTENANT = LocalDateTime.of(2026, 12, 8, 10, 0);
    private static final MatriceTrajets DEUX_POINTS = MatriceTrajets.depuisKm(new double[][] {{0, 1}, {1, 0}});

    private static ResultatOptimisation resultat(double km, double minutes) {
        return new ResultatOptimisation(List.of(1), km, km, km, MethodeDepart.ORDRE_SAISI, minutes);
    }

    @Test
    void sousLesLimites_aucuneAlerte() {
        OptimisationTournee o = OptimisationTournee.calculee(1L, 2L, MAINTENANT, resultat(250, 300), DEUX_POINTS, 90);

        assertThat(o.alerteDuree()).isFalse();
        assertThat(o.alerteDistance()).isFalse();
    }

    @Test
    void auDelaDe5HeuresDeConduite_alerteDuree() {
        assertThat(OptimisationTournee.calculee(1L, 2L, MAINTENANT, resultat(40, 301), DEUX_POINTS, 90).alerteDuree())
                .isTrue();
    }

    @Test
    void auDelaDe250Km_alerteDistance() {
        assertThat(OptimisationTournee.calculee(1L, 2L, MAINTENANT, resultat(250.5, 60), DEUX_POINTS, 90).alerteDistance())
                .isTrue();
    }

    @Test
    void lesKmGagnesSontLaDifferenceAvantApres() {
        ResultatOptimisation r = new ResultatOptimisation(List.of(1), 19.3, 16, 17, MethodeDepart.ORDRE_SAISI, 48);

        OptimisationTournee o = OptimisationTournee.calculee(1L, 2L, MAINTENANT, r, DEUX_POINTS, 30);

        assertThat(o.kmApres()).isEqualTo(16);
        assertThat(o.kmGagnes()).isCloseTo(3.3, org.assertj.core.api.Assertions.within(1e-9));
    }

    @Test
    void uneOptimisationNePeutPasAllongerLaTournee() {
        assertThatThrownBy(() -> new ResultatOptimisation(List.of(1), 10, 12, 12, MethodeDepart.ORDRE_SAISI, 30))
                .isInstanceOf(DonneeInvalideException.class);
    }
}
