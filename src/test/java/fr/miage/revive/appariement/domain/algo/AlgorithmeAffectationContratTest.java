package fr.miage.revive.appariement.domain.algo;

import static org.assertj.core.api.Assertions.assertThat;
import static org.assertj.core.api.Assertions.within;

import java.util.Arrays;
import java.util.Random;
import org.junit.jupiter.api.Test;

/**
 * Contrat commun à tout algorithme d'affectation : chaque implémentation hérite de ces tests.
 * Les propriétés aléatoires utilisent une graine fixe : un échec est donc toujours reproductible.
 */
abstract class AlgorithmeAffectationContratTest {

    private static final double TOLERANCE = 1e-9;

    protected abstract AlgorithmeAffectation algorithme();

    @Test
    void exempleDeLaFiche_trouveLOptimumA7_laOuLeGloutonDonne13() {
        double[][] couts = {
                {1, 2, 9},
                {2, 9, 9},
                {9, 9, 3}};

        int[] resultat = algorithme().resoudre(couts);

        assertThat(resultat).containsExactly(1, 0, 2); // L1→B2, L2→B1, L3→B3
        assertThat(coutTotal(couts, resultat)).isCloseTo(7.0, within(TOLERANCE));
    }

    @Test
    void tableauVide_donneUneAffectationVide() {
        assertThat(algorithme().resoudre(new double[0][0])).isEmpty();
    }

    @Test
    void uneSeuleCase() {
        assertThat(algorithme().resoudre(new double[][] {{4.2}})).containsExactly(0);
    }

    @Test
    void diagonaleDejaOptimale() {
        double[][] couts = {
                {0, 5, 5},
                {5, 0, 5},
                {5, 5, 0}};

        assertThat(algorithme().resoudre(couts)).containsExactly(0, 1, 2);
    }

    @Test
    void tousLesCoutsEgaux_donneQuandMemeUnePermutation() {
        double[][] couts = {
                {3, 3, 3, 3},
                {3, 3, 3, 3},
                {3, 3, 3, 3},
                {3, 3, 3, 3}};

        int[] resultat = algorithme().resoudre(couts);

        assertThat(estUnePermutation(resultat)).isTrue();
        assertThat(coutTotal(couts, resultat)).isCloseTo(12.0, within(TOLERANCE));
    }

    /** Comme dans F02 : des coûts entre 0 et 1, des cases fictives à 0 et des paires interdites très chères. */
    @Test
    void casesFictivesEtPairesInterdites_lInterditNestChoisiQueSiOnNePeutPasFaireAutrement() {
        double interdit = 4.0; // n + 1
        double[][] couts = {
                {0.25, interdit, 0.0},
                {interdit, interdit, 0.0},
                {0.75, 0.10, 0.0}};

        int[] resultat = algorithme().resoudre(couts);

        assertThat(resultat).containsExactly(0, 2, 1); // la ligne 1 n'a que la colonne fictive
        assertThat(coutTotal(couts, resultat)).isCloseTo(0.35, within(TOLERANCE));
    }

    @Test
    void neModifiePasLeTableauRecu() {
        double[][] couts = {
                {1, 2, 9},
                {2, 9, 9},
                {9, 9, 3}};
        double[][] copie = Arrays.stream(couts).map(double[]::clone).toArray(double[][]::new);

        algorithme().resoudre(couts);

        assertThat(couts).isDeepEqualTo(copie);
    }

    /** Propriété : sur 300 tableaux aléatoires (graine 42), même coût optimal que la recherche exhaustive. */
    @Test
    void propriete_memeCoutQueLaRechercheExhaustive_surDesTableauxAleatoires() {
        Random hasard = new Random(42);
        RechercheExhaustive reference = new RechercheExhaustive();
        for (int essai = 0; essai < 300; essai++) {
            int n = 1 + hasard.nextInt(7);
            double[][] couts = tableauAleatoire(hasard, n);

            int[] resultat = algorithme().resoudre(couts);

            assertThat(estUnePermutation(resultat)).as("essai %d : permutation", essai).isTrue();
            assertThat(coutTotal(couts, resultat))
                    .as("essai %d : coût optimal", essai)
                    .isCloseTo(coutTotal(couts, reference.resoudre(couts)), within(TOLERANCE));
        }
    }

    /** Coûts entre 0 et 1, avec parfois des zéros, des égalités et des paires interdites. */
    private static double[][] tableauAleatoire(Random hasard, int n) {
        double[][] couts = new double[n][n];
        for (int i = 0; i < n; i++) {
            for (int j = 0; j < n; j++) {
                int tirage = hasard.nextInt(10);
                couts[i][j] = switch (tirage) {
                    case 0 -> 0.0;
                    case 1 -> n + 1.0;
                    case 2 -> 0.5;
                    default -> hasard.nextDouble();
                };
            }
        }
        return couts;
    }

    static double coutTotal(double[][] couts, int[] colonneDeChaqueLigne) {
        double total = 0;
        for (int i = 0; i < colonneDeChaqueLigne.length; i++) {
            total += couts[i][colonneDeChaqueLigne[i]];
        }
        return total;
    }

    static boolean estUnePermutation(int[] colonnes) {
        boolean[] vue = new boolean[colonnes.length];
        for (int colonne : colonnes) {
            if (colonne < 0 || colonne >= colonnes.length || vue[colonne]) {
                return false;
            }
            vue[colonne] = true;
        }
        return true;
    }
}
