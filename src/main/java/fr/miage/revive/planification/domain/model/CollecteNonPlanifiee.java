package fr.miage.revive.planification.domain.model;

import static fr.miage.revive.socle.domain.model.Verifications.obligatoire;

/** Une collecte du jour qui n'a pas trouvé de place, avec la raison. */
public record CollecteNonPlanifiee(Long collecteId, RaisonNonPlanification raison) {

    public CollecteNonPlanifiee {
        obligatoire(collecteId, "la collecte");
        obligatoire(raison, "la raison");
    }
}
