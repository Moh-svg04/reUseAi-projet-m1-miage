package fr.miage.revive.itineraire.domain.algo;

import static fr.miage.revive.itineraire.domain.algo.GrapheDeTest.A;
import static fr.miage.revive.itineraire.domain.algo.GrapheDeTest.B;
import static fr.miage.revive.itineraire.domain.algo.GrapheDeTest.C;
import static fr.miage.revive.itineraire.domain.algo.GrapheDeTest.D;
import static fr.miage.revive.itineraire.domain.algo.GrapheDeTest.E;
import static org.assertj.core.api.Assertions.assertThat;
import static org.assertj.core.api.Assertions.assertThatThrownBy;
import static org.assertj.core.api.Assertions.within;

import fr.miage.revive.itineraire.domain.model.Chemin;
import fr.miage.revive.itineraire.domain.model.Critere;
import fr.miage.revive.itineraire.domain.model.GrapheRoutier;
import fr.miage.revive.itineraire.domain.model.ResultatRecherche;
import fr.miage.revive.socle.domain.exception.RessourceIntrouvableException;
import org.junit.jupiter.api.Test;

/**
 * Contrat commun à tout algorithme de plus court chemin, déroulé sur le graphe « papier » de la fiche
 * ({@link GrapheDeTest#exemple()}). Chaque algorithme hérite de ces tests (voir DijkstraTest et AEtoileTest).
 */
abstract class PlusCourtCheminContratTest {

    abstract PlusCourtChemin algorithme();

    private final GrapheDeTest papier = GrapheDeTest.exemple();
    private final GrapheRoutier graphe = papier.construire();

    private Chemin chemin(long depart, long arrivee, Critere critere) {
        ResultatRecherche resultat = algorithme().rechercher(graphe, depart, arrivee, critere);
        assertThat(resultat.existe()).isTrue();
        return resultat.chemin().orElseThrow();
    }

    @Test
    void enDistanceOnPasseParLeCarrefourIntermediaireQuandLaRouteDirecteFaitUnDetour() {
        Chemin chemin = chemin(A, C, Critere.DISTANCE);

        assertThat(chemin.noeuds()).containsExactly(A, B, C);
        double attendu = (papier.ligneDroiteM(A, B) + papier.ligneDroiteM(B, C)) * 1.05;
        assertThat(chemin.longueurM()).isCloseTo(attendu, within(1e-6));
    }

    @Test
    void enDureeOnPrendLeGrandAxeQuiEstPlusLongMaisPlusRapide() {
        Chemin chemin = chemin(A, C, Critere.DUREE);

        assertThat(chemin.noeuds()).containsExactly(A, C);
        assertThat(chemin.longueurM()).isCloseTo(papier.ligneDroiteM(A, C) * 1.40, within(1e-6));
    }

    @Test
    void departEgalArriveeDonneUnCheminVide() {
        Chemin chemin = chemin(B, B, Critere.DISTANCE);

        assertThat(chemin.noeuds()).containsExactly(B);
        assertThat(chemin.longueurM()).isEqualTo(0.0);
        assertThat(chemin.dureeS()).isEqualTo(0.0);
    }

    @Test
    void unSensUniqueSeParcourtDansSonSens() {
        assertThat(chemin(A, D, Critere.DISTANCE).noeuds()).containsExactly(A, B, C, D);
    }

    @Test
    void unSensUniqueNeSeParcourtPasALEnvers() {
        ResultatRecherche resultat = algorithme().rechercher(graphe, D, A, Critere.DISTANCE);

        assertThat(resultat.existe()).isFalse();
        assertThat(resultat.noeudsExplores()).isEqualTo(1); // D n'a aucun tronçon sortant
    }

    @Test
    void unNoeudIsoleEstInaccessible() {
        assertThat(algorithme().rechercher(graphe, A, E, Critere.DISTANCE).existe()).isFalse();
    }

    @Test
    void unNoeudInexistantEstSignale() {
        assertThatThrownBy(() -> algorithme().rechercher(graphe, A, 999, Critere.DISTANCE))
                .isInstanceOf(RessourceIntrouvableException.class);
        assertThatThrownBy(() -> algorithme().rechercher(graphe, 999, A, Critere.DISTANCE))
                .isInstanceOf(RessourceIntrouvableException.class);
    }

    @Test
    void laLongueurEtLaDureeDuCheminSontLesSommesDeSesTroncons() {
        Chemin chemin = chemin(A, D, Critere.DUREE);

        double longueur = 0;
        double duree = 0;
        for (int i = 0; i + 1 < chemin.noeuds().size(); i++) {
            long u = chemin.noeuds().get(i);
            long v = chemin.noeuds().get(i + 1);
            var troncon = graphe.sortants(u).stream().filter(t -> t.destination() == v).findFirst().orElseThrow();
            longueur += troncon.longueurM();
            duree += troncon.dureeS();
        }
        assertThat(chemin.longueurM()).isCloseTo(longueur, within(1e-9));
        assertThat(chemin.dureeS()).isCloseTo(duree, within(1e-9));
    }
}
