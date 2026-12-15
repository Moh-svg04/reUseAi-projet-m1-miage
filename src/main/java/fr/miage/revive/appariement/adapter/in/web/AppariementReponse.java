package fr.miage.revive.appariement.adapter.in.web;

import fr.miage.revive.appariement.domain.model.Appariement;
import java.time.LocalDateTime;
import java.util.List;

/** Un plan d'appariement. Les lots, besoins et associations se lisent par l'API du socle à partir de leurs id. */
public record AppariementReponse(Long id, LocalDateTime dateCalcul, String statut, double coutTotal,
        List<AffectationReponse> affectations, List<Long> lotsNonAttribues) {

    static AppariementReponse depuis(Appariement appariement) {
        return new AppariementReponse(appariement.id(), appariement.dateCalcul(), appariement.statut().name(),
                appariement.coutTotal(), appariement.affectations().stream().map(AffectationReponse::depuis).toList(),
                appariement.lotsNonAttribues());
    }
}
