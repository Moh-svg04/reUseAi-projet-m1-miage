package fr.miage.revive.itineraire.domain.model;

import static org.assertj.core.api.Assertions.assertThat;
import static org.assertj.core.api.Assertions.assertThatThrownBy;

import fr.miage.revive.itineraire.domain.algo.GrapheDeTest;
import fr.miage.revive.socle.domain.exception.DonneeInvalideException;
import fr.miage.revive.socle.domain.exception.RessourceIntrouvableException;
import fr.miage.revive.socle.domain.model.Coordonnees;
import java.util.List;
import org.junit.jupiter.api.Test;

class GrapheRoutierTest {

    private static final Noeud N1 = new Noeud(1, new Coordonnees(48.850, 2.340));
    private static final Noeud N2 = new Noeud(2, new Coordonnees(48.850, 2.350)); // ≈ 732 m à l'est de N1

    @Test
    void lesTronconsSortantsSontIndexesParNoeudDOrigine() {
        GrapheRoutier graphe = GrapheDeTest.exemple().construire();

        assertThat(graphe.nombreNoeuds()).isEqualTo(5);
        assertThat(graphe.nombreTroncons()).isEqualTo(7);
        assertThat(graphe.sortants(GrapheDeTest.A)).hasSize(2);
        assertThat(graphe.sortants(GrapheDeTest.D)).isEmpty(); // cul-de-sac au bout du sens unique
        assertThat(graphe.sortants(GrapheDeTest.E)).isEmpty(); // nœud isolé
    }

    @Test
    void unTronconVersUnNoeudInconnuEstRefuse() {
        assertThatThrownBy(() -> new GrapheRoutier(List.of(N1), List.of(new Troncon(1, 2, 800, 60))))
                .isInstanceOf(DonneeInvalideException.class)
                .hasMessageContaining("nœud inconnu");
    }

    @Test
    void unTronconPlusCourtQueLaLigneDroiteEstRefuse() {
        assertThatThrownBy(() -> new GrapheRoutier(List.of(N1, N2), List.of(new Troncon(1, 2, 500, 60))))
                .isInstanceOf(DonneeInvalideException.class)
                .hasMessageContaining("ligne droite");
    }

    @Test
    void unNoeudEnDoubleEstRefuse() {
        assertThatThrownBy(() -> new GrapheRoutier(List.of(N1, N1), List.of()))
                .isInstanceOf(DonneeInvalideException.class);
    }

    @Test
    void leNoeudLePlusProcheEstTrouvePourUnPointQuelconque() {
        GrapheRoutier graphe = new GrapheRoutier(List.of(N1, N2), List.of(new Troncon(1, 2, 800, 60)));

        assertThat(graphe.noeudLePlusProche(new Coordonnees(48.8501, 2.3410))).contains(N1);
        assertThat(graphe.noeudLePlusProche(new Coordonnees(48.8499, 2.3480))).contains(N2);
    }

    @Test
    void unGrapheVideNAAucunNoeudLePlusProche() {
        assertThat(GrapheRoutier.vide().estVide()).isTrue();
        assertThat(GrapheRoutier.vide().noeudLePlusProche(new Coordonnees(48.85, 2.35))).isEmpty();
    }

    @Test
    void demanderUnNoeudAbsentEstSignale() {
        assertThatThrownBy(() -> GrapheRoutier.vide().noeud(42)).isInstanceOf(RessourceIntrouvableException.class);
    }

    @Test
    void laVitesseMaximaleDuReseauEstCelleDuTronconLePlusRapide() {
        GrapheRoutier graphe = new GrapheRoutier(List.of(N1, N2),
                List.of(new Troncon(1, 2, 800, 80), new Troncon(2, 1, 800, 40)));

        assertThat(graphe.vitesseMaxMs()).isEqualTo(20.0);
    }

    @Test
    void unTronconInvalideEstRefuseDesSaConstruction() {
        assertThatThrownBy(() -> new Troncon(1, 1, 10, 1)).isInstanceOf(DonneeInvalideException.class);
        assertThatThrownBy(() -> new Troncon(1, 2, -5, 1)).isInstanceOf(DonneeInvalideException.class);
        assertThatThrownBy(() -> new Troncon(1, 2, 10, -1)).isInstanceOf(DonneeInvalideException.class);
        assertThatThrownBy(() -> new Troncon(1, 2, 10, 0)).isInstanceOf(DonneeInvalideException.class);
        assertThatThrownBy(() -> new Troncon(1, 2, Double.NaN, 1)).isInstanceOf(DonneeInvalideException.class);
    }

    @Test
    void desTronconsQuiNeSeSuiventPasNeFormentPasUnChemin() {
        assertThatThrownBy(() -> Chemin.depuisTroncons(1, List.of(new Troncon(2, 3, 10, 1))))
                .isInstanceOf(DonneeInvalideException.class);
    }
}
