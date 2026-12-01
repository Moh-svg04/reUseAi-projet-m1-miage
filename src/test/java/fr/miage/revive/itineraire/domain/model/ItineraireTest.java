package fr.miage.revive.itineraire.domain.model;

import static org.assertj.core.api.Assertions.assertThat;
import static org.assertj.core.api.Assertions.within;

import fr.miage.revive.itineraire.domain.algo.Algorithme;
import fr.miage.revive.itineraire.domain.algo.GrapheDeTest;
import fr.miage.revive.itineraire.domain.model.Lieu.TypeLieu;
import fr.miage.revive.socle.domain.model.Coordonnees;
import org.junit.jupiter.api.Test;

class ItineraireTest {

    @Test
    void lItineraireAjouteLesDeuxAccesAuCheminEtTraceDuLieuAuLieu() {
        GrapheRoutier graphe = GrapheDeTest.exemple().construire();
        Lieu depart = new Lieu("DEP-1", "Dépôt", TypeLieu.DEPOT, new Coordonnees(48.8505, 2.3400));   // ≈ 56 m de A
        Lieu arrivee = new Lieu("COL-1", "Collecte", TypeLieu.COLLECTE, new Coordonnees(48.8500, 2.3505)); // ≈ 37 m de C
        ResultatRecherche resultat = Algorithme.DIJKSTRA.implementation()
                .rechercher(graphe, GrapheDeTest.A, GrapheDeTest.C, Critere.DISTANCE);

        Itineraire itineraire = Itineraire.assembler(depart, arrivee, Critere.DISTANCE, Algorithme.DIJKSTRA, graphe, resultat);

        Chemin chemin = resultat.chemin().orElseThrow();
        assertThat(itineraire.trace()).hasSize(chemin.noeuds().size() + 2);
        assertThat(itineraire.trace().get(0)).isEqualTo(depart.position());
        assertThat(itineraire.trace().get(itineraire.trace().size() - 1)).isEqualTo(arrivee.position());
        assertThat(itineraire.accesDepartM()).isCloseTo(55.6, within(1.0));
        assertThat(itineraire.accesArriveeM()).isCloseTo(36.6, within(1.0));
        assertThat(itineraire.distanceM())
                .isCloseTo(itineraire.accesDepartM() + chemin.longueurM() + itineraire.accesArriveeM(), within(1e-9));
        assertThat(itineraire.dureeS()).isGreaterThan(chemin.dureeS());
        assertThat(itineraire.noeudsExplores()).isEqualTo(resultat.noeudsExplores());
    }
}
