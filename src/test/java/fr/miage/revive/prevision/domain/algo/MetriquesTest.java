package fr.miage.revive.prevision.domain.algo;

import static org.assertj.core.api.Assertions.assertThat;
import static org.assertj.core.api.Assertions.assertThatThrownBy;
import static org.assertj.core.api.Assertions.within;

import fr.miage.revive.socle.domain.exception.DonneeInvalideException;
import java.util.ArrayList;
import java.util.List;
import java.util.Random;
import org.junit.jupiter.api.Test;

class MetriquesTest {

    @Test
    void desPrevisionsParfaitesOntUneErreurNulle() {
        assertThat(Metriques.mae(List.of(1.0, 2.0, 3.0), List.of(1.0, 2.0, 3.0))).isEqualTo(0.0);
        assertThat(Metriques.rmse(List.of(1.0, 2.0, 3.0), List.of(1.0, 2.0, 3.0))).isEqualTo(0.0);
    }

    @Test
    void calculeMaeEtRmseSurLExempleDeLaJavadoc() {
        assertThat(Metriques.mae(List.of(0.0, 0.0), List.of(1.0, 3.0))).isCloseTo(2.0, within(1e-12));
        assertThat(Metriques.rmse(List.of(0.0, 0.0), List.of(1.0, 3.0))).isCloseTo(Math.sqrt(5), within(1e-12));
    }

    @Test
    void lErreurNeDependPasDuSensDeLEcart() {
        assertThat(Metriques.mae(List.of(5.0), List.of(2.0))).isEqualTo(Metriques.mae(List.of(2.0), List.of(5.0)));
    }

    @Test
    void desListesVidesOuDeTaillesDifferentesSontRefusees() {
        assertThatThrownBy(() -> Metriques.mae(List.of(), List.of())).isInstanceOf(DonneeInvalideException.class);
        assertThatThrownBy(() -> Metriques.mae(List.of(1.0), List.of(1.0, 2.0))).isInstanceOf(DonneeInvalideException.class);
        assertThatThrownBy(() -> Metriques.rmse(List.of(1.0, 2.0), List.of(1.0))).isInstanceOf(DonneeInvalideException.class);
    }

    /** Propriété : RMSE ≥ MAE ≥ 0 sur des listes aléatoires (graine fixe). */
    @Test
    void laRmseEstToujoursSuperieureOuEgaleALaMae() {
        Random hasard = new Random(42);
        for (int essai = 0; essai < 300; essai++) {
            List<Double> reel = new ArrayList<>();
            List<Double> prevu = new ArrayList<>();
            int n = 1 + hasard.nextInt(50);
            for (int i = 0; i < n; i++) {
                reel.add(hasard.nextDouble() * 30);
                prevu.add(hasard.nextDouble() * 30);
            }
            double mae = Metriques.mae(reel, prevu);
            assertThat(mae).isGreaterThanOrEqualTo(0.0);
            assertThat(Metriques.rmse(reel, prevu) + 1e-12).isGreaterThanOrEqualTo(mae);
        }
    }
}
