package fr.miage.revive.prevision.domain.algo;

import static org.assertj.core.api.Assertions.assertThat;
import static org.assertj.core.api.Assertions.assertThatThrownBy;
import static org.assertj.core.api.Assertions.within;

import fr.miage.revive.prevision.domain.model.SerieHebdomadaire;
import fr.miage.revive.socle.domain.exception.DonneeInvalideException;
import java.util.List;
import java.util.Random;
import org.junit.jupiter.api.Test;

/**
 * Contrat commun à TOUTES les stratégies de prévision (pattern Strategy) : chaque implémentation hérite de ces tests.
 * Ajouter une nouvelle stratégie = écrire une sous-classe qui fournit previseur().
 */
abstract class PreviseurContratTest {

    abstract Previseur previseur();

    @Test
    void renvoieExactementHorizonValeurs() {
        SerieHebdomadaire serie = Series.generee(30, i -> 5 + i % 3);
        assertThat(previseur().prevoir(serie, 1)).hasSize(1);
        assertThat(previseur().prevoir(serie, 12)).hasSize(12);
    }

    @Test
    void unHorizonInferieurAUnEstRefuse() {
        SerieHebdomadaire serie = Series.generee(30, i -> 5);
        assertThatThrownBy(() -> previseur().prevoir(serie, 0)).isInstanceOf(DonneeInvalideException.class);
    }

    @Test
    void uneSerieConstanteEstPrevueConstante() {
        SerieHebdomadaire serie = Series.generee(60, i -> 7);
        for (double prevu : previseur().prevoir(serie, 8)) {
            assertThat(prevu).isCloseTo(7.0, within(1e-6));
        }
    }

    @Test
    void uneSerieNulleEstPrevueNulle() {
        SerieHebdomadaire serie = Series.generee(20, i -> 0);
        for (double prevu : previseur().prevoir(serie, 4)) {
            assertThat(prevu).isCloseTo(0.0, within(1e-6));
        }
    }

    /** Propriété : sur des séries aléatoires (graine fixe → échec reproductible), les prévisions sont finies et ≥ 0. */
    @Test
    void lesPrevisionsSontToujoursFiniesEtPositives() {
        Random hasard = new Random(42);
        for (int essai = 0; essai < 200; essai++) {
            int taille = 1 + hasard.nextInt(120);
            SerieHebdomadaire serie = Series.generee(taille, i -> hasard.nextDouble() < 0.1 ? 0 : hasard.nextDouble() * 20);
            List<Double> prevu = previseur().prevoir(serie, 1 + hasard.nextInt(12));
            for (double valeur : prevu) {
                assertThat(Double.isFinite(valeur)).isTrue();
                assertThat(valeur).isGreaterThanOrEqualTo(0.0);
            }
        }
    }
}
