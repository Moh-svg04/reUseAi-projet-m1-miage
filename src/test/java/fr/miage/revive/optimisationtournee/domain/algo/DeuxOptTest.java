package fr.miage.revive.optimisationtournee.domain.algo;

import static fr.miage.revive.optimisationtournee.DonneesF06.carreDeLaFiche;
import static fr.miage.revive.optimisationtournee.DonneesF06.plan;
import static fr.miage.revive.optimisationtournee.DonneesF06.planAleatoire;
import static fr.miage.revive.optimisationtournee.DonneesF06.sensUniquesAleatoire;
import static org.assertj.core.api.Assertions.assertThat;
import static org.assertj.core.api.Assertions.within;

import fr.miage.revive.optimisationtournee.domain.model.MatriceTrajets;
import java.util.Arrays;
import java.util.Random;
import java.util.stream.IntStream;
import org.junit.jupiter.api.Test;

/**
 * Les tests du 2-opt de Camilia : ils échouent tant que {@link DeuxOpt#ameliorer} et {@link DeuxOpt#retourner}
 * ne sont pas écrits. Les propriétés aléatoires utilisent des graines fixes : un échec est toujours reproductible.
 */
class DeuxOptTest {

    private static final double TOLERANCE = 1e-9;

    // ---------- retourner ----------

    @Test
    void retourner_unMorceauAuMilieu() {
        assertThat(DeuxOpt.retourner(new int[] {1, 2, 3, 4}, 1, 2)).containsExactly(1, 3, 2, 4);
    }

    @Test
    void retourner_toutLeTableau() {
        assertThat(DeuxOpt.retourner(new int[] {1, 2, 3, 4}, 0, 3)).containsExactly(4, 3, 2, 1);
    }

    @Test
    void retourner_neModifiePasLeTableauRecu() {
        int[] ordre = {1, 2, 3, 4};

        DeuxOpt.retourner(ordre, 0, 2);

        assertThat(ordre).containsExactly(1, 2, 3, 4);
    }

    // ---------- ameliorer ----------

    /** L'exemple déroulé à la main dans la fiche : D → B → A → C → D (19,4 km) devient un tour du carré (16 km). */
    @Test
    void exempleDeLaFiche_leCroisementDisparait_19virgule4KmDevient16Km() {
        MatriceTrajets carre = carreDeLaFiche();
        int[] saisi = {2, 1, 3}; // D → B → A → C → D

        int[] ameliore = DeuxOpt.ameliorer(saisi, carre);

        assertThat(LongueurCircuit.km(saisi, carre)).isCloseTo(8 + 2 * 4 * Math.sqrt(2), within(TOLERANCE)); // 19,3 km
        assertThat(LongueurCircuit.km(ameliore, carre)).isCloseTo(16.0, within(TOLERANCE));
    }

    @Test
    void uneTourneeDejaOptimale_resteLaMeme() {
        int[] tourDuCarre = {1, 2, 3}; // D → A → B → C → D

        assertThat(DeuxOpt.ameliorer(tourDuCarre, carreDeLaFiche())).containsExactly(1, 2, 3);
    }

    @Test
    void casLimites_aucuneUneOuDeuxCollectes() {
        assertThat(DeuxOpt.ameliorer(new int[] {}, plan(new double[][] {{0, 0}}))).isEmpty();
        assertThat(DeuxOpt.ameliorer(new int[] {1}, plan(new double[][] {{0, 0}, {3, 0}}))).containsExactly(1);
        assertThat(DeuxOpt.ameliorer(new int[] {2, 1}, plan(new double[][] {{0, 0}, {3, 0}, {0, 5}})))
                .containsExactlyInAnyOrder(1, 2);
    }

    @Test
    void neModifiePasLeTableauRecu() {
        int[] saisi = {2, 1, 3};

        DeuxOpt.ameliorer(saisi, carreDeLaFiche());

        assertThat(saisi).containsExactly(2, 1, 3);
    }

    /** Propriétés (graine 42) : même collectes, jamais plus long, et plus aucun retournement ne fait gagner. */
    @Test
    void proprietes_surDesTourneesAleatoires_aVolDOiseau() {
        verifierProprietes(new Random(42), false);
    }

    /**
     * Mêmes propriétés avec des sens uniques (graine 7) : l'aller et le retour n'ont pas la même longueur.
     * Ce test échoue si le calcul du gain suppose que les distances sont symétriques.
     */
    @Test
    void proprietes_surDesTourneesAleatoires_avecSensUniques() {
        verifierProprietes(new Random(7), true);
    }

    private static void verifierProprietes(Random hasard, boolean sensUniques) {
        for (int essai = 0; essai < 200; essai++) {
            int n = 3 + hasard.nextInt(7);
            MatriceTrajets m = sensUniques ? sensUniquesAleatoire(hasard, n) : planAleatoire(hasard, n);
            int[] depart = melange(hasard, n);

            int[] ameliore = DeuxOpt.ameliorer(depart, m);

            assertThat(ameliore).as("essai %d : mêmes collectes", essai).containsExactlyInAnyOrder(depart);
            assertThat(LongueurCircuit.km(ameliore, m)).as("essai %d : jamais plus long", essai)
                    .isLessThanOrEqualTo(LongueurCircuit.km(depart, m) + TOLERANCE);
            assertThat(aucunRetournementNeFaitGagner(ameliore, m)).as("essai %d : optimum local", essai).isTrue();
        }
    }

    private static boolean aucunRetournementNeFaitGagner(int[] ordre, MatriceTrajets m) {
        double longueur = LongueurCircuit.km(ordre, m);
        for (int i = 0; i < ordre.length; i++) {
            for (int j = i + 1; j < ordre.length; j++) {
                int[] retourne = ordre.clone();
                for (int a = i, b = j; a < b; a++, b--) {
                    int tmp = retourne[a];
                    retourne[a] = retourne[b];
                    retourne[b] = tmp;
                }
                if (LongueurCircuit.km(retourne, m) < longueur - 1e-6) {
                    return false;
                }
            }
        }
        return true;
    }

    private static int[] melange(Random hasard, int n) {
        int[] ordre = IntStream.rangeClosed(1, n).toArray();
        for (int i = n - 1; i > 0; i--) {
            int k = hasard.nextInt(i + 1);
            int tmp = ordre[i];
            ordre[i] = ordre[k];
            ordre[k] = tmp;
        }
        return Arrays.copyOf(ordre, n);
    }
}
