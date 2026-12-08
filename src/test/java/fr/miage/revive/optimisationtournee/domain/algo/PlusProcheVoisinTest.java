package fr.miage.revive.optimisationtournee.domain.algo;

import static fr.miage.revive.optimisationtournee.DonneesF06.plan;
import static fr.miage.revive.optimisationtournee.DonneesF06.planAleatoire;
import static org.assertj.core.api.Assertions.assertThat;

import fr.miage.revive.optimisationtournee.domain.model.MatriceTrajets;
import java.util.Random;
import java.util.stream.IntStream;
import org.junit.jupiter.api.Test;

/** Les tests du plus proche voisin de Camilia : ils échouent tant que {@link PlusProcheVoisin#construire} est vide. */
class PlusProcheVoisinTest {

    /**
     * Sur une ligne : dépôt en 0 km, collecte 1 en 5 km, collecte 2 en 1 km, collecte 3 en 3 km.
     * Depuis le dépôt, la plus proche est 2 (1 km) ; depuis 2, c'est 3 (2 km) ; il reste 1.
     */
    @Test
    void exempleSurUneLigne() {
        MatriceTrajets ligne = plan(new double[][] {{0, 0}, {5, 0}, {1, 0}, {3, 0}});

        assertThat(PlusProcheVoisin.construire(ligne)).containsExactly(2, 3, 1);
    }

    @Test
    void enCasDEgalite_laCollecteDePlusPetitNumeroGagne() {
        // collectes 1 et 2 à 2 km du dépôt, de part et d'autre
        MatriceTrajets egalite = plan(new double[][] {{0, 0}, {-2, 0}, {2, 0}});

        assertThat(PlusProcheVoisin.construire(egalite)[0]).isEqualTo(1);
    }

    /** On lit bien la distance « depuis le point actuel VERS le suivant » (sens uniques). */
    @Test
    void utiliseLeSensDuTrajet() {
        double[][] km = {
                {0, 9, 2},   // depuis le dépôt : vers 1 = 9 km, vers 2 = 2 km
                {1, 0, 4},
                {8, 3, 0}};

        assertThat(PlusProcheVoisin.construire(MatriceTrajets.depuisKm(km))).containsExactly(2, 1);
    }

    @Test
    void casLimites_aucuneOuUneCollecte() {
        assertThat(PlusProcheVoisin.construire(plan(new double[][] {{0, 0}}))).isEmpty();
        assertThat(PlusProcheVoisin.construire(plan(new double[][] {{0, 0}, {3, 4}}))).containsExactly(1);
    }

    /** Propriétés (graine 3) : chaque collecte une fois, et la première est la plus proche du dépôt. */
    @Test
    void proprietes_surDesTourneesAleatoires() {
        Random hasard = new Random(3);
        for (int essai = 0; essai < 200; essai++) {
            int n = 1 + hasard.nextInt(9);
            MatriceTrajets m = planAleatoire(hasard, n);

            int[] ordre = PlusProcheVoisin.construire(m);

            assertThat(ordre).as("essai %d", essai).containsExactlyInAnyOrder(IntStream.rangeClosed(1, n).toArray());
            int premier = ordre[0];
            assertThat(IntStream.rangeClosed(1, n).allMatch(c -> m.km(0, premier) <= m.km(0, c)))
                    .as("essai %d : la première collecte est la plus proche du dépôt", essai).isTrue();
        }
    }
}
