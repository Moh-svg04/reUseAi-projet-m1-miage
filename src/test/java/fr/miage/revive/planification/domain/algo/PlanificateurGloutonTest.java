package fr.miage.revive.planification.domain.algo;

import static fr.miage.revive.planification.domain.algo.DonneesF08.SANS_TRAJET;
import static fr.miage.revive.planification.domain.algo.DonneesF08.collecte;
import static fr.miage.revive.planification.domain.algo.DonneesF08.equipe;
import static fr.miage.revive.planification.domain.algo.DonneesF08.h;
import static org.assertj.core.api.Assertions.assertThat;

import fr.miage.revive.planification.domain.model.CollecteAPlanifier;
import fr.miage.revive.planification.domain.model.CollecteNonPlanifiee;
import fr.miage.revive.planification.domain.model.EquipeDisponible;
import fr.miage.revive.planification.domain.model.RaisonNonPlanification;
import fr.miage.revive.planification.domain.model.ResultatPlanification;
import java.util.List;
import org.junit.jupiter.api.Test;

class PlanificateurGloutonTest {

    private final PlanificateurGlouton glouton = new PlanificateurGlouton(SANS_TRAJET);
    private final List<EquipeDisponible> uneEquipe = List.of(equipe(1, "08:00", "17:00"));

    /** L'exemple de la fiche : le glouton prend A d'abord et bloque B, qui n'avait qu'une place. */
    @Test
    void exempleDeLaFiche_unSurDeux() {
        CollecteAPlanifier a = collecte(1, "A", "09:00", "12:00", 60);
        CollecteAPlanifier b = collecte(2, "B", "09:00", "10:00", 60);

        ResultatPlanification resultat = glouton.planifier(List.of(a, b), uneEquipe);

        assertThat(resultat.nombrePlanifiees()).isEqualTo(1);
        assertThat(resultat.passages().get(0).collecteId()).isEqualTo(1L);
        assertThat(resultat.passages().get(0).debut()).isEqualTo(h("09:00"));
        assertThat(resultat.nonPlanifiees()).containsExactly(new CollecteNonPlanifiee(2L, RaisonNonPlanification.CONFLIT));
    }

    @Test
    void onPrendLesCollectesDansLOrdreDOuvertureDesCreneaux() {
        CollecteAPlanifier apresMidi = collecte(1, "A", "14:00", "16:00", 30);
        CollecteAPlanifier matin = collecte(2, "B", "09:00", "11:00", 30);

        ResultatPlanification resultat = glouton.planifier(List.of(apresMidi, matin), uneEquipe);

        assertThat(resultat.passages().get(0).collecteId()).isEqualTo(2L);
        assertThat(resultat.passages().get(1).collecteId()).isEqualTo(1L);
    }

    @Test
    void quandLaPremiereEquipeEstPriseOnEssaieLaSuivante() {
        CollecteAPlanifier a = collecte(1, "A", "09:00", "10:00", 60);
        CollecteAPlanifier b = collecte(2, "B", "09:00", "10:00", 60);

        ResultatPlanification resultat = glouton.planifier(List.of(a, b),
                List.of(equipe(1, "08:00", "17:00"), equipe(2, "08:00", "17:00")));

        assertThat(resultat.nombrePlanifiees()).isEqualTo(2);
        assertThat(resultat.passages().get(0).equipeId()).isEqualTo(1L);
        assertThat(resultat.passages().get(1).equipeId()).isEqualTo(2L);
    }

    @Test
    void creneauTropCourtEtHorsHorairesOntLeurRaison() {
        CollecteAPlanifier tropCourte = collecte(1, "A", "09:00", "09:30", 45);
        CollecteAPlanifier tropTot = collecte(2, "B", "06:00", "07:00", 30);

        ResultatPlanification resultat = glouton.planifier(List.of(tropCourte, tropTot), uneEquipe);

        assertThat(resultat.nonPlanifiees()).containsExactly(
                new CollecteNonPlanifiee(1L, RaisonNonPlanification.CRENEAU_TROP_COURT),
                new CollecteNonPlanifiee(2L, RaisonNonPlanification.HORS_HORAIRES_EQUIPES));
    }

    @Test
    void unJourSansCollecteDonneUnPlanningVide() {
        ResultatPlanification resultat = glouton.planifier(List.of(), uneEquipe);

        assertThat(resultat.passages()).isEmpty();
        assertThat(resultat.nonPlanifiees()).isEmpty();
        assertThat(resultat.trajetTotalMin()).isEqualTo(0);
    }

    @Test
    void sansEquipeToutEstHorsHoraires() {
        ResultatPlanification resultat = glouton.planifier(List.of(collecte(1, "A", "09:00", "10:00", 30)), List.of());

        assertThat(resultat.nonPlanifiees())
                .containsExactly(new CollecteNonPlanifiee(1L, RaisonNonPlanification.HORS_HORAIRES_EQUIPES));
    }
}
