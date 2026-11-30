package fr.miage.revive.prevision.domain.algo;

import static org.assertj.core.api.Assertions.assertThat;
import static org.assertj.core.api.Assertions.assertThatThrownBy;
import static org.assertj.core.api.Assertions.within;

import fr.miage.revive.prevision.domain.exception.SystemeSingulierException;
import fr.miage.revive.socle.domain.exception.DonneeInvalideException;
import java.util.Random;
import org.junit.jupiter.api.Test;

class SystemeLineaireTest {

    @Test
    void resoutLExempleDeLaFiche() {
        // 4·β0 + 6·β1 = 52 ; 6·β0 + 14·β1 = 88  →  β0 = 10, β1 = 2
        double[] x = SystemeLineaire.resoudre(new double[][] {{4, 6}, {6, 14}}, new double[] {52, 88});
        assertThat(x[0]).isCloseTo(10.0, within(1e-9));
        assertThat(x[1]).isCloseTo(2.0, within(1e-9));
    }

    @Test
    void echangeLesLignesQuandLePremierPivotEstNul() {
        // 0·x + 1·y = 3 ; 1·x + 0·y = 4 : sans pivot partiel, on diviserait par 0
        double[] x = SystemeLineaire.resoudre(new double[][] {{0, 1}, {1, 0}}, new double[] {3, 4});
        assertThat(x[0]).isCloseTo(4.0, within(1e-9));
        assertThat(x[1]).isCloseTo(3.0, within(1e-9));
    }

    @Test
    void resoutUnSystemeTroisParTrois() {
        // 2x + y - z = 8 ; -3x - y + 2z = -11 ; -2x + y + 2z = -3  →  x = 2, y = 3, z = -1
        double[] x = SystemeLineaire.resoudre(new double[][] {{2, 1, -1}, {-3, -1, 2}, {-2, 1, 2}}, new double[] {8, -11, -3});
        assertThat(x[0]).isCloseTo(2.0, within(1e-9));
        assertThat(x[1]).isCloseTo(3.0, within(1e-9));
        assertThat(x[2]).isCloseTo(-1.0, within(1e-9));
    }

    @Test
    void unSystemeSingulierEstSignale() {
        // la deuxième ligne vaut deux fois la première : infinité de solutions
        assertThatThrownBy(() -> SystemeLineaire.resoudre(new double[][] {{1, 2}, {2, 4}}, new double[] {3, 6}))
                .isInstanceOf(SystemeSingulierException.class);
    }

    @Test
    void desDimensionsIncoherentesSontRefusees() {
        assertThatThrownBy(() -> SystemeLineaire.resoudre(new double[][] {{1, 2}}, new double[] {3}))
                .isInstanceOf(DonneeInvalideException.class);
        assertThatThrownBy(() -> SystemeLineaire.resoudre(new double[][] {{1, 0}, {0, 1}}, new double[] {1, 2, 3}))
                .isInstanceOf(DonneeInvalideException.class);
    }

    @Test
    void neModifiePasLesTableauxRecus() {
        double[][] a = {{4, 6}, {6, 14}};
        double[] b = {52, 88};
        SystemeLineaire.resoudre(a, b);
        assertThat(a[1][0]).isEqualTo(6.0);
        assertThat(a[1][1]).isEqualTo(14.0);
        assertThat(b[1]).isEqualTo(88.0);
    }

    /**
     * Propriété : on choisit une solution x au hasard, on calcule b = A·x, et resoudre(A, b) doit retrouver x.
     * Matrices à diagonale dominante (toujours inversibles), tailles 1 à 8, graine fixe.
     */
    @Test
    void retrouveUneSolutionConnueSurDesSystemesAleatoires() {
        Random hasard = new Random(42);
        for (int essai = 0; essai < 300; essai++) {
            int n = 1 + hasard.nextInt(8);
            double[][] a = new double[n][n];
            double[] attendu = new double[n];
            for (int i = 0; i < n; i++) {
                attendu[i] = hasard.nextDouble() * 20 - 10;
                for (int j = 0; j < n; j++) {
                    a[i][j] = hasard.nextDouble() * 2 - 1;
                }
                a[i][i] += n * (hasard.nextBoolean() ? 2 : -2);
            }
            double[] b = new double[n];
            for (int i = 0; i < n; i++) {
                for (int j = 0; j < n; j++) {
                    b[i] += a[i][j] * attendu[j];
                }
            }
            double[] x = SystemeLineaire.resoudre(a, b);
            for (int i = 0; i < n; i++) {
                assertThat(x[i]).isCloseTo(attendu[i], within(1e-9));
            }
        }
    }
}
