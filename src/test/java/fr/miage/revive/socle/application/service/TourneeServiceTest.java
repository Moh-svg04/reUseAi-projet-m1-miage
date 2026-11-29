package fr.miage.revive.socle.application.service;

import static org.assertj.core.api.Assertions.assertThat;
import static org.assertj.core.api.Assertions.assertThatThrownBy;

import fr.miage.revive.socle.application.service.FauxAdaptateurs.FaussesCampagnes;
import fr.miage.revive.socle.application.service.FauxAdaptateurs.FaussesCollectes;
import fr.miage.revive.socle.application.service.FauxAdaptateurs.FaussesEquipes;
import fr.miage.revive.socle.application.service.FauxAdaptateurs.FaussesTournees;
import fr.miage.revive.socle.application.service.FauxAdaptateurs.FauxReferentiel;
import fr.miage.revive.socle.application.service.FauxAdaptateurs.FauxVehicules;
import fr.miage.revive.socle.domain.exception.RessourceIntrouvableException;
import fr.miage.revive.socle.domain.model.Fabrique;
import fr.miage.revive.socle.domain.model.StatutTournee;
import fr.miage.revive.socle.domain.model.Tournee;
import java.util.List;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;

class TourneeServiceTest {

    private FaussesCollectes collectes;
    private TourneeService tournees;
    private Long c1;
    private Long c2;

    @BeforeEach
    void preparer() {
        FaussesCampagnes campagnes = new FaussesCampagnes();
        collectes = new FaussesCollectes();
        tournees = new TourneeService(new FaussesTournees(), collectes, new FauxVehicules(), new FaussesEquipes(), new FauxReferentiel());
        Long campagneId = campagnes.enregistrer(Fabrique.campagne("CAMP-1")).id();
        c1 = collectes.enregistrer(Fabrique.collecte("COL-1", campagneId)).id();
        c2 = collectes.enregistrer(Fabrique.collecte("COL-2", campagneId)).id();
    }

    @Test
    void uneTourneeConserveLOrdreDePassage() {
        Tournee creee = tournees.creer(Fabrique.tournee("T-1", FauxReferentiel.DEPOT, List.of(c2, c1)));
        assertThat(tournees.trouver(creee.id()).collectesOrdonnees()).containsExactly(c2, c1);
    }

    @Test
    void uneTourneeVersUneCollecteInconnueEstRefusee() {
        assertThatThrownBy(() -> tournees.creer(Fabrique.tournee("T-1", FauxReferentiel.DEPOT, List.of(c1, 99L))))
                .isInstanceOf(RessourceIntrouvableException.class).hasMessageContaining("99");
    }

    @Test
    void uneTourneeDoitPartirDUnDepotExistant() {
        assertThatThrownBy(() -> tournees.creer(Fabrique.tournee("T-1", 7L, List.of(c1))))
                .isInstanceOf(RessourceIntrouvableException.class).hasMessageContaining("Dépôt");
    }

    @Test
    void uneTourneeSansEtapeEstAdmiseEtSonStatutEvolue() {
        Tournee vide = tournees.creer(Fabrique.tournee("T-1", FauxReferentiel.DEPOT, List.of()));
        assertThat(tournees.changerStatut(vide.id(), StatutTournee.VALIDEE).statut()).isEqualTo(StatutTournee.VALIDEE);
    }
}
