package fr.miage.revive.itineraire.application.service;

import static org.assertj.core.api.Assertions.assertThat;
import static org.assertj.core.api.Assertions.assertThatThrownBy;
import static org.assertj.core.api.Assertions.within;

import fr.miage.revive.itineraire.domain.algo.Algorithme;
import fr.miage.revive.itineraire.domain.algo.GrapheDeTest;
import fr.miage.revive.itineraire.domain.exception.ItineraireIntrouvableException;
import fr.miage.revive.itineraire.domain.model.Critere;
import fr.miage.revive.itineraire.domain.model.Itineraire;
import fr.miage.revive.itineraire.domain.model.Lieu;
import fr.miage.revive.itineraire.domain.model.Lieu.TypeLieu;
import fr.miage.revive.socle.domain.exception.ConflitException;
import fr.miage.revive.socle.domain.exception.DonneeInvalideException;
import fr.miage.revive.socle.domain.exception.RessourceIntrouvableException;
import org.junit.jupiter.api.Test;

/** ItineraireService avec de faux adaptateurs, sur le graphe « papier » de la fiche (A, B, C, D, E). */
class ItineraireServiceTest {

    /** Dépôt près de A, collecte près de C, association près de D (au bout du sens unique), collecte très loin. */
    private final FauxSocleItineraire socle = new FauxSocleItineraire()
            .depot("DEP-A", 48.8502, 2.3401)
            .collecte("COL-C", 48.8501, 2.3502)
            .collecte("COL-LOIN", 48.9500, 2.5000)
            .association("ASSO-D", 48.8459, 2.3501)
            .reseau(GrapheDeTest.exemple().construire());

    @Test
    void relieUnDepotAUneCollecteEnPassantParLeCarrefourIntermediaire() {
        Itineraire itineraire = socle.service().entreLieux("DEP-A", "COL-C", Critere.DISTANCE, Algorithme.DIJKSTRA);

        assertThat(itineraire.chemin().noeuds()).containsExactly(GrapheDeTest.A, GrapheDeTest.B, GrapheDeTest.C);
        assertThat(itineraire.depart().type()).isEqualTo(TypeLieu.DEPOT);
        assertThat(itineraire.arrivee().type()).isEqualTo(TypeLieu.COLLECTE);
        assertThat(itineraire.trace()).hasSize(5);
        assertThat(itineraire.distanceM()).isGreaterThan(itineraire.chemin().longueurM());
    }

    @Test
    void dijkstraEtAEtoileDonnentLaMemeDistance() {
        ItineraireService service = socle.service();
        double dijkstra = service.entreLieux("DEP-A", "ASSO-D", Critere.DUREE, Algorithme.DIJKSTRA).dureeS();
        double aEtoile = service.entreLieux("DEP-A", "ASSO-D", Critere.DUREE, Algorithme.A_ETOILE).dureeS();

        assertThat(aEtoile).isCloseTo(dijkstra, within(1e-6));
    }

    @Test
    void laReferenceEstInsensibleALaCasse() {
        assertThat(socle.service().entreLieux("dep-a", "col-c", Critere.DISTANCE, Algorithme.A_ETOILE).depart().reference())
                .isEqualTo("DEP-A");
    }

    @Test
    void uneReferenceInconnueEstSignalee() {
        assertThatThrownBy(() -> socle.service().entreLieux("DEP-A", "COL-999", Critere.DISTANCE, Algorithme.DIJKSTRA))
                .isInstanceOf(RessourceIntrouvableException.class)
                .hasMessageContaining("COL-999");
    }

    @Test
    void unLieuTropLoinDuReseauEstHorsZone() {
        assertThatThrownBy(() -> socle.service().entreLieux("DEP-A", "COL-LOIN", Critere.DISTANCE, Algorithme.DIJKSTRA))
                .isInstanceOf(DonneeInvalideException.class)
                .hasMessageContaining("hors de la zone couverte");
    }

    @Test
    void sansCheminLeServiceLeSignale() {
        // ASSO-D est rattachée à D, qui n'a aucun tronçon sortant (bout du sens unique)
        assertThatThrownBy(() -> socle.service().entreLieux("ASSO-D", "DEP-A", Critere.DISTANCE, Algorithme.DIJKSTRA))
                .isInstanceOf(ItineraireIntrouvableException.class)
                .isInstanceOf(RessourceIntrouvableException.class);
    }

    @Test
    void unReseauVideEstSignaleEtUnImportUlterieurEstPrisEnCompte() {
        FauxSocleItineraire sansReseau = new FauxSocleItineraire().depot("DEP-A", 48.8502, 2.3401).collecte("COL-C", 48.8501, 2.3502);
        ItineraireService service = sansReseau.service();

        assertThatThrownBy(() -> service.entreLieux("DEP-A", "COL-C", Critere.DISTANCE, Algorithme.DIJKSTRA))
                .isInstanceOf(ConflitException.class);
        assertThat(service.etatReseau().charge()).isFalse();

        sansReseau.reseau(GrapheDeTest.exemple().construire());
        assertThat(service.entreLieux("DEP-A", "COL-C", Critere.DISTANCE, Algorithme.DIJKSTRA).chemin().noeuds()).hasSize(3);
    }

    @Test
    void leReseauNEstChargeQuUneFois() {
        ItineraireService service = socle.service();
        service.entreLieux("DEP-A", "COL-C", Critere.DISTANCE, Algorithme.DIJKSTRA);
        service.entreLieux("COL-C", "DEP-A", Critere.DUREE, Algorithme.A_ETOILE);
        service.etatReseau();

        assertThat(socle.chargementsDuReseau()).isEqualTo(1);
    }

    @Test
    void lesLieuxSontTriesParTypePuisParReference() {
        assertThat(socle.service().lieux()).extracting(Lieu::reference)
                .containsExactly("DEP-A", "COL-C", "COL-LOIN", "ASSO-D");
    }

    @Test
    void lEtatDuReseauDonneSaTaille() {
        assertThat(socle.service().etatReseau().nombreNoeuds()).isEqualTo(5);
        assertThat(socle.service().etatReseau().nombreTroncons()).isEqualTo(7);
    }
}
