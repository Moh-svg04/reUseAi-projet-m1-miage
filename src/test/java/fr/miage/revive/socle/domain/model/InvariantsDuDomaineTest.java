package fr.miage.revive.socle.domain.model;

import static org.assertj.core.api.Assertions.assertThat;
import static org.assertj.core.api.Assertions.assertThatThrownBy;

import fr.miage.revive.socle.domain.exception.DonneeInvalideException;
import java.time.LocalDate;
import java.time.LocalTime;
import java.util.ArrayList;
import java.util.List;
import org.junit.jupiter.api.Test;

/** Les invariants sont vérifiés à la construction : un objet du domaine invalide ne peut pas exister. */
class InvariantsDuDomaineTest {

    @Test
    void unLotDoitAvoirUneQuantiteUnPoidsEtUnVolumePositifs() {
        LotObjet ok = Fabrique.lot("LOT-1", 1L, 1L);
        assertThatThrownBy(() -> new LotObjet(null, "LOT-1", 1L, 1L, "x", null, EtatObjet.BON, 0, 1, 1, 0, StatutLot.EN_STOCK))
                .isInstanceOf(DonneeInvalideException.class).hasMessageContaining("quantité");
        assertThatThrownBy(() -> new LotObjet(null, "LOT-1", 1L, 1L, "x", null, EtatObjet.BON, 1, 0, 1, 0, StatutLot.EN_STOCK))
                .isInstanceOf(DonneeInvalideException.class).hasMessageContaining("poids");
        assertThatThrownBy(() -> new LotObjet(null, "LOT-1", 1L, 1L, "x", null, EtatObjet.BON, 1, 1, -1, 0, StatutLot.EN_STOCK))
                .isInstanceOf(DonneeInvalideException.class).hasMessageContaining("volume");
        assertThat(ok.quantite()).isEqualTo(4);
    }

    @Test
    void changerLeStatutDUnLotNeModifiePasLOriginal() {
        LotObjet lot = Fabrique.lot("LOT-1", 1L, 1L);
        LotObjet enStock = lot.avecStatut(StatutLot.EN_STOCK);
        assertThat(lot.statut()).isEqualTo(StatutLot.A_COLLECTER);
        assertThat(enStock.statut()).isEqualTo(StatutLot.EN_STOCK);
        assertThat(enStock.reference()).isEqualTo(lot.reference());
    }

    @Test
    void lesTextesSontNettoyesEtObligatoires() {
        assertThat(new Zone(null, "  PARIS_NORD ", "Nord").code()).isEqualTo("PARIS_NORD");
        assertThatThrownBy(() -> new Zone(null, " ", "Nord")).isInstanceOf(DonneeInvalideException.class);
    }

    @Test
    void unCreneauDoitFinirApresAvoirCommence() {
        assertThat(new Creneau(LocalTime.of(9, 0), LocalTime.of(10, 30)).dureeMinutes()).isEqualTo(90L);
        assertThatThrownBy(() -> new Creneau(LocalTime.of(10, 0), LocalTime.of(10, 0))).isInstanceOf(DonneeInvalideException.class);
    }

    @Test
    void unBesoinAUnePrioriteEntreUnEtCinqEtUneDateLimiteCoherente() {
        LocalDate jour = Fabrique.JOUR;
        assertThatThrownBy(() -> new Besoin(null, 1L, 1L, 3, 0, jour, null, StatutBesoin.OUVERT))
                .isInstanceOf(DonneeInvalideException.class);
        assertThatThrownBy(() -> new Besoin(null, 1L, 1L, 3, 6, jour, null, StatutBesoin.OUVERT))
                .isInstanceOf(DonneeInvalideException.class);
        assertThatThrownBy(() -> new Besoin(null, 1L, 1L, 3, 2, jour, jour.minusDays(1), StatutBesoin.OUVERT))
                .isInstanceOf(DonneeInvalideException.class);
        assertThat(new Besoin(null, 1L, 1L, 3, 1, jour, null, StatutBesoin.OUVERT).dateLimite()).isNull();
    }

    @Test
    void uneCampagneNePeutPasFinirAvantDeCommencer() {
        LocalDate jour = Fabrique.JOUR;
        assertThatThrownBy(() -> new Campagne(null, "C", "C", jour, jour.minusDays(1), StatutCampagne.PREPAREE))
                .isInstanceOf(DonneeInvalideException.class);
    }

    @Test
    void uneTourneeRefuseUneCollecteEnDoubleEtProtegeSaListe() {
        assertThatThrownBy(() -> Fabrique.tournee("T", 1L, List.of(1L, 2L, 1L)))
                .isInstanceOf(DonneeInvalideException.class).hasMessageContaining("qu'une fois");
        assertThatThrownBy(() -> Fabrique.tournee("T", 1L, java.util.Arrays.asList(1L, null)))
                .isInstanceOf(DonneeInvalideException.class);
        List<Long> modifiable = new ArrayList<>(List.of(3L, 1L, 2L));
        Tournee tournee = Fabrique.tournee("T", 1L, modifiable);
        modifiable.add(4L);
        assertThat(tournee.collectesOrdonnees()).containsExactly(3L, 1L, 2L);
    }

    @Test
    void unStatutSaisiEnTexteEstConvertiOuRefuseAvecUnMessageClair() {
        assertThat(Verifications.valeurParmi(StatutLot.class, "en_stock", "statut")).isEqualTo(StatutLot.EN_STOCK);
        assertThatThrownBy(() -> Verifications.valeurParmi(StatutLot.class, "PERDU", "statut"))
                .isInstanceOf(DonneeInvalideException.class).hasMessageContaining("PERDU");
    }
}
