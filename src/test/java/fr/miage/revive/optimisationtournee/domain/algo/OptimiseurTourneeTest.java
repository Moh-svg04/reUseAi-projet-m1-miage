package fr.miage.revive.optimisationtournee.domain.algo;

import static fr.miage.revive.optimisationtournee.DonneesF06.plan;
import static fr.miage.revive.optimisationtournee.DonneesF06.planAleatoire;
import static fr.miage.revive.optimisationtournee.DonneesF06.sensUniquesAleatoire;
import static org.assertj.core.api.Assertions.assertThat;
import static org.assertj.core.api.Assertions.within;

import fr.miage.revive.optimisationtournee.domain.model.MatriceTrajets;
import fr.miage.revive.optimisationtournee.domain.model.MethodeDepart;
import fr.miage.revive.optimisationtournee.domain.model.ResultatOptimisation;
import java.util.Random;
import java.util.stream.IntStream;
import org.junit.jupiter.api.Test;

/** Décision 3 : l'ordre saisi et le plus proche voisin, chacun amélioré par 2-opt ; on garde le plus court. */
class OptimiseurTourneeTest {

    private static final double TOLERANCE = 1e-9;

    /** Le carré de la fiche, saisi dans l'ordre D → B → A → C → D (points 1 = B, 2 = A, 3 = C). */
    @Test
    void exempleDeLaFiche_19virgule3KmDevient16Km() {
        MatriceTrajets carreSaisiEnCroix = plan(new double[][] {{0, 0}, {4, 4}, {0, 4}, {4, 0}});

        ResultatOptimisation resultat = OptimiseurTournee.optimiser(carreSaisiEnCroix);

        assertThat(resultat.kmOrdreSaisi()).isCloseTo(8 + 8 * Math.sqrt(2), within(TOLERANCE));
        assertThat(resultat.kmApres()).isCloseTo(16.0, within(TOLERANCE));
        assertThat(resultat.ordreOptimise()).containsExactlyInAnyOrder(1, 2, 3);
    }

    /** À égalité, on garde l'ordre saisi : le moins de changement pour l'équipe. */
    @Test
    void aEgalite_lOrdreSaisiEstGarde() {
        MatriceTrajets dejaOptimal = plan(new double[][] {{0, 0}, {0, 4}, {4, 4}, {4, 0}});

        ResultatOptimisation resultat = OptimiseurTournee.optimiser(dejaOptimal);

        assertThat(resultat.methodeGagnante()).isEqualTo(MethodeDepart.ORDRE_SAISI);
        assertThat(resultat.ordreOptimise()).containsExactly(1, 2, 3);
    }

    @Test
    void laDureeDeConduiteEstCelleDeLaTourneeRetenue() {
        // 16 km à 20 km/h (vitesse de MatriceTrajets.depuisKm) = 48 minutes
        ResultatOptimisation resultat = OptimiseurTournee.optimiser(plan(new double[][] {{0, 0}, {0, 4}, {4, 4}, {4, 0}}));

        assertThat(resultat.minutesConduite()).isCloseTo(48.0, within(TOLERANCE));
    }

    /** Propriétés (graines 11 et 12) : toutes les collectes une fois, jamais plus long que l'ordre saisi. */
    @Test
    void proprietes_surDesTourneesAleatoires() {
        Random hasard = new Random(11);
        Random sensUniques = new Random(12);
        for (int essai = 0; essai < 150; essai++) {
            int n = 2 + hasard.nextInt(8);
            MatriceTrajets m = essai % 2 == 0 ? planAleatoire(hasard, n) : sensUniquesAleatoire(sensUniques, n);

            ResultatOptimisation resultat = OptimiseurTournee.optimiser(m);

            assertThat(resultat.ordreOptimise()).as("essai %d", essai)
                    .containsExactlyInAnyOrder(IntStream.rangeClosed(1, n).boxed().toArray(Integer[]::new));
            assertThat(resultat.kmApres()).as("essai %d", essai)
                    .isLessThanOrEqualTo(resultat.kmOrdreSaisi() + TOLERANCE);
            assertThat(resultat.kmApres()).as("essai %d : meilleur des deux", essai)
                    .isCloseTo(Math.min(resultat.kmSaisiDeuxOpt(), resultat.kmVoisinDeuxOpt()), within(TOLERANCE));
        }
    }
}
