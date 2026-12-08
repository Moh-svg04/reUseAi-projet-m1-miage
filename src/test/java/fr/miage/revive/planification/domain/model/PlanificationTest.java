package fr.miage.revive.planification.domain.model;

import static org.assertj.core.api.Assertions.assertThat;
import static org.assertj.core.api.Assertions.assertThatThrownBy;

import fr.miage.revive.socle.domain.exception.ConflitException;
import fr.miage.revive.socle.domain.exception.DonneeInvalideException;
import fr.miage.revive.socle.domain.model.Coordonnees;
import java.time.LocalDate;
import java.time.LocalDateTime;
import java.time.LocalTime;
import java.util.List;
import org.junit.jupiter.api.Test;

class PlanificationTest {

    private static final LocalDate JOUR = LocalDate.of(2026, 12, 15);
    private static final LocalDateTime CALCUL = LocalDateTime.of(2026, 12, 4, 14, 0);

    private static Passage passage(long collecteId) {
        return new Passage(collecteId, 1L, 1, LocalTime.of(9, 0), LocalTime.of(9, 0), LocalTime.of(9, 30));
    }

    private static Planification propose(ResultatPlanification resultat) {
        return Planification.propose(JOUR, CALCUL, MethodePlanification.RECHERCHE, 12, resultat);
    }

    @Test
    void unPlanningProposePeutEtreValideUneSeuleFois() {
        Planification planning = propose(new ResultatPlanification(List.of(passage(1)), List.of(), 10, true, 3));

        Planification valide = planning.avecStatut(StatutPlanification.VALIDE);

        assertThat(valide.statut()).isEqualTo(StatutPlanification.VALIDE);
        assertThatThrownBy(() -> valide.avecStatut(StatutPlanification.ANNULE)).isInstanceOf(ConflitException.class);
    }

    @Test
    void onNeRevientPasAPropose() {
        Planification planning = propose(new ResultatPlanification(List.of(), List.of(), 0, true, 1));

        assertThatThrownBy(() -> planning.avecStatut(StatutPlanification.PROPOSE))
                .isInstanceOf(DonneeInvalideException.class);
    }

    @Test
    void uneCollecteNeRevientPasDeuxFois() {
        ResultatPlanification doublon = new ResultatPlanification(List.of(passage(1)),
                List.of(new CollecteNonPlanifiee(1L, RaisonNonPlanification.CONFLIT)), 0, true, 1);

        assertThatThrownBy(() -> propose(doublon)).isInstanceOf(DonneeInvalideException.class);
    }

    @Test
    void uneCollecteDontLeServiceNeTientPasDansLeCreneauEstReperee() {
        CollecteAPlanifier tropCourte = new CollecteAPlanifier(1L, "A", new Coordonnees(48.85, 2.35),
                LocalTime.of(9, 0), LocalTime.of(9, 30), 45);

        assertThat(tropCourte.creneauTropCourt()).isTrue();
    }

    @Test
    void unPassageNeCommencePasAvantLArrivee() {
        assertThatThrownBy(() -> new Passage(1L, 1L, 1, LocalTime.of(9, 10), LocalTime.of(9, 0), LocalTime.of(9, 30)))
                .isInstanceOf(DonneeInvalideException.class);
    }
}
