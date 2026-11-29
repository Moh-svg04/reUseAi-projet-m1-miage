package fr.miage.revive.socle.application.service;

import static org.assertj.core.api.Assertions.assertThat;
import static org.assertj.core.api.Assertions.assertThatThrownBy;

import fr.miage.revive.socle.application.service.FauxAdaptateurs.FaussesCampagnes;
import fr.miage.revive.socle.application.service.FauxAdaptateurs.FaussesCollectes;
import fr.miage.revive.socle.application.service.FauxAdaptateurs.FauxLots;
import fr.miage.revive.socle.application.service.FauxAdaptateurs.FauxReferentiel;
import fr.miage.revive.socle.domain.exception.ConflitException;
import fr.miage.revive.socle.domain.exception.RessourceIntrouvableException;
import fr.miage.revive.socle.domain.model.Collecte;
import fr.miage.revive.socle.domain.model.Fabrique;
import fr.miage.revive.socle.domain.model.LotObjet;
import fr.miage.revive.socle.domain.model.StatutCollecte;
import fr.miage.revive.socle.domain.model.StatutLot;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;

class CollecteEtLotServiceTest {

    private FaussesCampagnes campagnes;
    private CollecteService collectes;
    private LotObjetService lots;
    private Long campagneId;

    @BeforeEach
    void preparer() {
        campagnes = new FaussesCampagnes();
        FaussesCollectes stockageCollectes = new FaussesCollectes();
        FauxReferentiel referentiel = new FauxReferentiel();
        collectes = new CollecteService(stockageCollectes, campagnes, referentiel);
        lots = new LotObjetService(new FauxLots(), stockageCollectes, referentiel);
        campagneId = campagnes.enregistrer(Fabrique.campagne("CAMP-1")).id();
    }

    @Test
    void creerUneCollecteLuiAttribueUnIdEtLaRendLisible() {
        Collecte creee = collectes.creer(Fabrique.collecte("COL-1", campagneId));
        assertThat(creee.id()).isNotNull();
        assertThat(collectes.trouver(creee.id()).reference()).isEqualTo("COL-1");
    }

    @Test
    void uneCollecteDUneCampagneInconnueEstRefusee() {
        assertThatThrownBy(() -> collectes.creer(Fabrique.collecte("COL-1", 999L)))
                .isInstanceOf(RessourceIntrouvableException.class).hasMessageContaining("Campagne");
    }

    @Test
    void uneReferenceDeCollecteNePeutPasEtreReutilisee() {
        collectes.creer(Fabrique.collecte("COL-1", campagneId));
        assertThatThrownBy(() -> collectes.creer(Fabrique.collecte("COL-1", campagneId))).isInstanceOf(ConflitException.class);
    }

    @Test
    void leFiltreParStatutNeRenvoieQueLesCollectesConcernees() {
        Collecte a = collectes.creer(Fabrique.collecte("COL-1", campagneId));
        collectes.creer(Fabrique.collecte("COL-2", campagneId));
        collectes.changerStatut(a.id(), StatutCollecte.PLANIFIEE);
        assertThat(collectes.lister(StatutCollecte.PLANIFIEE)).hasSize(1);
        assertThat(collectes.lister(null)).hasSize(2);
    }

    @Test
    void unLotEstRattacheAUneCollecteEtUneCategorieExistantes() {
        Long collecteId = collectes.creer(Fabrique.collecte("COL-1", campagneId)).id();
        LotObjet lot = lots.creer(Fabrique.lot("LOT-1", collecteId, FauxReferentiel.CATEGORIE));
        assertThat(lots.listerParCollecte(collecteId)).containsExactly(lot);
        assertThatThrownBy(() -> lots.creer(Fabrique.lot("LOT-2", collecteId, 42L)))
                .isInstanceOf(RessourceIntrouvableException.class).hasMessageContaining("Catégorie");
        assertThatThrownBy(() -> lots.creer(Fabrique.lot("LOT-3", 42L, FauxReferentiel.CATEGORIE)))
                .isInstanceOf(RessourceIntrouvableException.class).hasMessageContaining("Collecte");
    }

    @Test
    void changerLeStatutDUnLotLePersiste() {
        Long collecteId = collectes.creer(Fabrique.collecte("COL-1", campagneId)).id();
        Long lotId = lots.creer(Fabrique.lot("LOT-1", collecteId, FauxReferentiel.CATEGORIE)).id();
        lots.changerStatut(lotId, StatutLot.EN_STOCK);
        assertThat(lots.lister(StatutLot.EN_STOCK)).hasSize(1);
        assertThatThrownBy(() -> lots.changerStatut(404L, StatutLot.EN_STOCK)).isInstanceOf(RessourceIntrouvableException.class);
    }
}
