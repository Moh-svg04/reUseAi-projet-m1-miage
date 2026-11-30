package fr.miage.revive.appariement.domain.model;

import static org.assertj.core.api.Assertions.assertThat;
import static org.assertj.core.api.Assertions.assertThatThrownBy;
import static org.assertj.core.api.Assertions.within;

import fr.miage.revive.socle.domain.exception.ConflitException;
import fr.miage.revive.socle.domain.exception.DonneeInvalideException;
import java.time.LocalDateTime;
import java.util.List;
import org.junit.jupiter.api.Test;

/** Invariants du plan : « un pour un », un seul changement de statut, coûts entre 0 et 1. */
class AppariementTest {

    private static final LocalDateTime MAINTENANT = LocalDateTime.of(2026, 12, 1, 10, 0);
    private static final CoutAffectation COUT = new CoutAffectation(0.0, 0.5, 1.0, 10.0);

    @Test
    void unLotNePeutEtreAffecteDeuxFois() {
        List<Affectation> affectations = List.of(new Affectation(1L, 10L, COUT), new Affectation(1L, 11L, COUT));

        assertThatThrownBy(() -> Appariement.propose(MAINTENANT, affectations, List.of()))
                .isInstanceOf(DonneeInvalideException.class).hasMessageContaining("lot 1");
    }

    @Test
    void unBesoinNeRecoitQuUnLot() {
        List<Affectation> affectations = List.of(new Affectation(1L, 10L, COUT), new Affectation(2L, 10L, COUT));

        assertThatThrownBy(() -> Appariement.propose(MAINTENANT, affectations, List.of()))
                .isInstanceOf(DonneeInvalideException.class).hasMessageContaining("besoin 10");
    }

    @Test
    void unLotNePeutPasEtreAffecteEtNonAttribue() {
        List<Affectation> affectations = List.of(new Affectation(1L, 10L, COUT));

        assertThatThrownBy(() -> Appariement.propose(MAINTENANT, affectations, List.of(1L)))
                .isInstanceOf(DonneeInvalideException.class);
    }

    @Test
    void unPlanCalculeEstPropose_etSonCoutTotalEstLaSommeDesAffectations() {
        Appariement plan = Appariement.propose(MAINTENANT,
                List.of(new Affectation(1L, 10L, COUT), new Affectation(2L, 11L, COUT)), List.of(3L));

        assertThat(plan.statut()).isEqualTo(StatutAppariement.PROPOSE);
        assertThat(plan.coutTotal()).isCloseTo(2 * COUT.total(), within(1e-9));
    }

    @Test
    void unPlanProposePeutEtreValideOuAnnule_uneSeuleFois() {
        Appariement plan = Appariement.propose(MAINTENANT, List.of(), List.of());

        Appariement valide = plan.avecStatut(StatutAppariement.VALIDE);

        assertThat(valide.statut()).isEqualTo(StatutAppariement.VALIDE);
        assertThat(plan.avecStatut(StatutAppariement.ANNULE).statut()).isEqualTo(StatutAppariement.ANNULE);
        assertThatThrownBy(() -> valide.avecStatut(StatutAppariement.VALIDE)).isInstanceOf(ConflitException.class);
        assertThatThrownBy(() -> valide.avecStatut(StatutAppariement.ANNULE)).isInstanceOf(ConflitException.class);
    }

    @Test
    void onNeRevientJamaisAPropose() {
        Appariement plan = Appariement.propose(MAINTENANT, List.of(), List.of());

        assertThatThrownBy(() -> plan.avecStatut(StatutAppariement.PROPOSE)).isInstanceOf(DonneeInvalideException.class);
    }

    @Test
    void unCritereHorsDeZeroAUnEstRefuse() {
        assertThatThrownBy(() -> new CoutAffectation(1.5, 0, 0, 0)).isInstanceOf(DonneeInvalideException.class);
        assertThatThrownBy(() -> new CoutAffectation(0, -0.1, 0, 0)).isInstanceOf(DonneeInvalideException.class);
        assertThatThrownBy(() -> new CoutAffectation(0, 0, 0, -1)).isInstanceOf(DonneeInvalideException.class);
    }

    @Test
    void lesPoidsFontUn_doncLeCoutResteEntreZeroEtUn() {
        assertThat(new CoutAffectation(1, 1, 1, 50).total()).isLessThanOrEqualTo(1.0);
        assertThat(new CoutAffectation(0, 0, 0, 0).total()).isZero();
    }
}
