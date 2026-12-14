package fr.miage.revive.planification.adapter.in.web;

import fr.miage.revive.planification.domain.model.Planification;
import fr.miage.revive.planification.domain.model.ResultatPlanification;
import java.time.LocalDate;
import java.time.LocalDateTime;
import java.util.List;

/**
 * Un planning. Les collectes et les équipes se lisent par l'API du socle à partir de leurs id.
 * {@code id} vaut null pour un planning de comparaison (non enregistré).
 */
public record PlanificationReponse(Long id, LocalDate jour, LocalDateTime dateCalcul, String statut, String methode,
        long dureeCalculMs, boolean complete, long noeudsExplores, int trajetTotalMin, int nombrePlanifiees,
        List<PassageReponse> passages, List<CollecteNonPlanifieeReponse> nonPlanifiees) {

    static PlanificationReponse depuis(Planification p) {
        ResultatPlanification r = p.resultat();
        return new PlanificationReponse(p.id(), p.jour(), p.dateCalcul(), p.statut().name(), p.methode().name(),
                p.dureeCalculMs(), r.complete(), r.noeudsExplores(), r.trajetTotalMin(), r.nombrePlanifiees(),
                r.passages().stream().map(PassageReponse::depuis).toList(),
                r.nonPlanifiees().stream().map(CollecteNonPlanifieeReponse::depuis).toList());
    }
}
