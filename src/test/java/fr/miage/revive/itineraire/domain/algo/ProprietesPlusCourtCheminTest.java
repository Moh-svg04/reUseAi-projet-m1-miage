package fr.miage.revive.itineraire.domain.algo;

import static org.assertj.core.api.Assertions.assertThat;
import static org.assertj.core.api.Assertions.within;

import fr.miage.revive.itineraire.domain.model.Chemin;
import fr.miage.revive.itineraire.domain.model.Critere;
import fr.miage.revive.itineraire.domain.model.GrapheRoutier;
import fr.miage.revive.itineraire.domain.model.ResultatRecherche;
import fr.miage.revive.itineraire.domain.model.Troncon;
import java.util.Arrays;
import java.util.Random;
import org.junit.jupiter.api.Test;

/**
 * Propriétés vérifiées sur des graphes aléatoires, avec des GRAINES FIXES pour qu'un échec soit reproductible.
 * Référence : Bellman-Ford, algorithme simple en O(V × E), lent mais facile à vérifier, écrit ici sans optimisation.
 */
class ProprietesPlusCourtCheminTest {

    private static final int NOEUDS = 40;

    /** Coût minimal de depart à chaque nœud (infini si inaccessible), par relâchements répétés V − 1 fois. */
    private static double[] bellmanFord(GrapheRoutier graphe, int n, int depart, Critere critere) {
        double[] cout = new double[n];
        Arrays.fill(cout, Double.POSITIVE_INFINITY);
        cout[depart] = 0;
        for (int tour = 0; tour < n - 1; tour++) {
            for (int u = 0; u < n; u++) {
                if (cout[u] == Double.POSITIVE_INFINITY) {
                    continue;
                }
                for (Troncon t : graphe.sortants(u)) {
                    cout[(int) t.destination()] = Math.min(cout[(int) t.destination()], cout[u] + critere.poids(t));
                }
            }
        }
        return cout;
    }

    private static double cout(Chemin chemin, Critere critere) {
        return critere == Critere.DISTANCE ? chemin.longueurM() : chemin.dureeS();
    }

    @Test
    void dijkstraEtAEtoileTrouventLeCoutOptimalDeBellmanFord() {
        Random hasard = new Random(42);
        for (int essai = 0; essai < 30; essai++) {
            GrapheRoutier graphe = GrapheDeTest.aleatoire(NOEUDS, hasard);
            for (Critere critere : Critere.values()) {
                int depart = hasard.nextInt(NOEUDS);
                double[] reference = bellmanFord(graphe, NOEUDS, depart, critere);
                for (int arrivee = 0; arrivee < NOEUDS; arrivee++) {
                    ResultatRecherche dijkstra = new Dijkstra().rechercher(graphe, depart, arrivee, critere);
                    ResultatRecherche aEtoile = new AEtoile().rechercher(graphe, depart, arrivee, critere);
                    boolean accessible = reference[arrivee] != Double.POSITIVE_INFINITY;

                    assertThat(dijkstra.existe()).isEqualTo(accessible);
                    assertThat(aEtoile.existe()).isEqualTo(accessible);
                    if (accessible) {
                        assertThat(cout(dijkstra.chemin().orElseThrow(), critere)).isCloseTo(reference[arrivee], within(1e-6));
                        assertThat(cout(aEtoile.chemin().orElseThrow(), critere)).isCloseTo(reference[arrivee], within(1e-6));
                    }
                }
            }
        }
    }

    @Test
    void chaqueCheminTrouveEstUneSuiteDeTronconsExistants() {
        Random hasard = new Random(7);
        GrapheRoutier graphe = GrapheDeTest.aleatoire(NOEUDS, hasard);
        for (int essai = 0; essai < 200; essai++) {
            int depart = hasard.nextInt(NOEUDS);
            int arrivee = hasard.nextInt(NOEUDS);
            new Dijkstra().rechercher(graphe, depart, arrivee, Critere.DISTANCE).chemin().ifPresent(chemin -> {
                assertThat(chemin.depart()).isEqualTo((long) depart);
                assertThat(chemin.arrivee()).isEqualTo((long) arrivee);
                for (int i = 0; i + 1 < chemin.noeuds().size(); i++) {
                    long u = chemin.noeuds().get(i);
                    long v = chemin.noeuds().get(i + 1);
                    assertThat(graphe.sortants(u).stream().anyMatch(t -> t.destination() == v)).isTrue();
                }
            });
        }
    }

    @Test
    void surDesRoutesADoubleSensLeCoutEstSymetrique() {
        Random hasard = new Random(3);
        GrapheRoutier grille = GrapheDeTest.grille(8, hasard);
        for (int essai = 0; essai < 50; essai++) {
            int u = hasard.nextInt(64);
            int v = hasard.nextInt(64);
            double aller = new Dijkstra().rechercher(grille, u, v, Critere.DISTANCE).chemin().orElseThrow().longueurM();
            double retour = new Dijkstra().rechercher(grille, v, u, Critere.DISTANCE).chemin().orElseThrow().longueurM();
            assertThat(aller).isCloseTo(retour, within(1e-6));
        }
    }

    @Test
    void aEtoileExploreMoinsDeNoeudsQueDijkstraPourLeMemeCout() {
        int cotes = 25;
        GrapheRoutier grille = GrapheDeTest.grille(cotes, new Random(11));
        long depart = 12L * cotes;            // milieu du bord gauche
        long arrivee = 12L * cotes + cotes - 1; // milieu du bord droit

        for (Critere critere : Critere.values()) {
            ResultatRecherche dijkstra = new Dijkstra().rechercher(grille, depart, arrivee, critere);
            ResultatRecherche aEtoile = new AEtoile().rechercher(grille, depart, arrivee, critere);

            assertThat(cout(aEtoile.chemin().orElseThrow(), critere))
                    .isCloseTo(cout(dijkstra.chemin().orElseThrow(), critere), within(1e-6));
            assertThat(aEtoile.noeudsExplores()).isLessThan(dijkstra.noeudsExplores());
        }
    }
}
