package fr.miage.revive.planification.adapter.in.web;

import fr.miage.revive.planification.domain.model.CollecteNonPlanifiee;

/** Une collecte qui n'a pas trouvé de place : la raison en code (CONFLIT…) et en clair. */
public record CollecteNonPlanifieeReponse(Long collecteId, String raison, String libelle) {

    static CollecteNonPlanifieeReponse depuis(CollecteNonPlanifiee n) {
        return new CollecteNonPlanifieeReponse(n.collecteId(), n.raison().name(), n.raison().libelle());
    }
}
