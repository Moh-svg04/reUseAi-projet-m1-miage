package fr.miage.revive.prevision.domain.algo;

import static org.assertj.core.api.Assertions.assertThat;
import static org.assertj.core.api.Assertions.assertThatThrownBy;
import static org.assertj.core.api.Assertions.within;

import fr.miage.revive.prevision.domain.model.MethodePrevision;
import fr.miage.revive.prevision.domain.model.SerieHebdomadaire;
import fr.miage.revive.socle.domain.exception.DonneeInvalideException;
import java.util.List;
import java.util.Random;
import org.junit.jupiter.api.Test;

class RegressionLineaireTest extends PreviseurContratTest {

    private final RegressionLineaire regression = new RegressionLineaire();

    @Override
    Previseur previseur() {
        return new RegressionLineaire();
    }

    @Test
    void lesVariablesSontUnTSinusEtCosinus() {
        double[] x = RegressionLineaire.variables(5, Series.DEBUT);
        assertThat(x.length).isEqualTo(RegressionLineaire.NB_VARIABLES);
        assertThat(x[0]).isEqualTo(1.0);
        assertThat(x[1]).isEqualTo(5.0);
        assertThat(x[2] * x[2] + x[3] * x[3]).isCloseTo(1.0, within(1e-12));
    }

    @Test
    void uneSerieParfaitementLineaireEstRetrouveeExactement() {
        // y = 10 + 2t sur 60 semaines : β = [10, 2, 0, 0], et la semaine 60 vaut 130
        SerieHebdomadaire serie = Series.generee(60, t -> 10 + 2.0 * t);
        double[] beta = regression.coefficients(serie);
        assertThat(beta[0]).isCloseTo(10.0, within(1e-6));
        assertThat(beta[1]).isCloseTo(2.0, within(1e-6));
        assertThat(beta[2]).isCloseTo(0.0, within(1e-6));
        assertThat(beta[3]).isCloseTo(0.0, within(1e-6));
        assertThat(regression.prevoir(serie, 1).get(0)).isCloseTo(130.0, within(1e-6));
    }

    /** Propriété : des données générées SANS bruit à partir de β connus redonnent ces β (graine fixe). */
    @Test
    void retrouveDesCoefficientsConnusSurDesSeriesSansBruit() {
        Random hasard = new Random(42);
        for (int essai = 0; essai < 50; essai++) {
            double[] attendu = {20 + hasard.nextDouble() * 10, hasard.nextDouble() * 0.2 - 0.1,
                hasard.nextDouble() * 6 - 3, hasard.nextDouble() * 6 - 3};
            SerieHebdomadaire serie = Series.generee(52 + hasard.nextInt(60), t -> {
                double[] x = RegressionLineaire.variables(t, Series.DEBUT.plusWeeks(t));
                return attendu[0] * x[0] + attendu[1] * x[1] + attendu[2] * x[2] + attendu[3] * x[3];
            });
            double[] beta = regression.coefficients(serie);
            for (int j = 0; j < RegressionLineaire.NB_VARIABLES; j++) {
                assertThat(beta[j]).isCloseTo(attendu[j], within(1e-6));
            }
        }
    }

    @Test
    void captureUneSaisonnaliteQueLaMoyenneMobileRate() {
        // pic annuel marqué : la régression doit se tromper beaucoup moins que la moyenne mobile sur l'année suivante
        SerieHebdomadaire serie = Series.generee(156, t -> {
            double[] x = RegressionLineaire.variables(t, Series.DEBUT.plusWeeks(t));
            return 10 + 6 * x[3];
        });
        SerieHebdomadaire entrainement = serie.sousSerie(0, 104);
        List<Double> reel = serie.sousSerie(104, 156).quantites();
        double erreurRegression = Metriques.mae(reel, regression.prevoir(entrainement, 52));
        double erreurBaseline = Metriques.mae(reel, new MoyenneMobile().prevoir(entrainement, 52));
        assertThat(erreurRegression).isLessThan(erreurBaseline / 10);
    }

    @Test
    void uneTendanceDecroissanteNeDonneJamaisDePrevisionNegative() {
        // 20, 18, … , 2 : la droite prolongée passe sous zéro, la prévision doit être ramenée à 0
        SerieHebdomadaire serie = Series.generee(10, t -> 20 - 2.0 * t);
        for (double prevu : regression.prevoir(serie, 10)) {
            assertThat(prevu).isGreaterThanOrEqualTo(0.0);
        }
        assertThat(regression.prevoir(serie, 10).get(9)).isEqualTo(0.0);
    }

    @Test
    void uneSerieTropCourtePourQuatreCoefficientsNeProvoquePasDErreur() {
        // 2 semaines pour 4 coefficients : XᵀX est singulière, la régularisation ridge doit prendre le relais
        List<Double> prevu = regression.prevoir(Series.de(3.0, 5.0), 3);
        assertThat(prevu).hasSize(3);
        for (double valeur : prevu) {
            assertThat(Double.isFinite(valeur)).isTrue();
        }
    }

    @Test
    void unHorizonNulEstRefuseAvantToutCalcul() {
        assertThatThrownBy(() -> regression.prevoir(Series.de(1.0), 0)).isInstanceOf(DonneeInvalideException.class);
    }

    @Test
    void saMethodeEstLaRegression() {
        assertThat(previseur().methode()).isEqualTo(MethodePrevision.REGRESSION);
    }
}
