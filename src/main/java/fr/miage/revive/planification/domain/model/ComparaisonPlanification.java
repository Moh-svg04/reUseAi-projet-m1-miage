package fr.miage.revive.planification.domain.model;

import static fr.miage.revive.socle.domain.model.Verifications.obligatoire;

/** Les deux méthodes sur le même jour, côte à côte (rien n'est enregistré). */
public record ComparaisonPlanification(Planification glouton, Planification recherche) {

    public ComparaisonPlanification {
        obligatoire(glouton, "le planning du glouton");
        obligatoire(recherche, "le planning de la recherche");
    }
}
