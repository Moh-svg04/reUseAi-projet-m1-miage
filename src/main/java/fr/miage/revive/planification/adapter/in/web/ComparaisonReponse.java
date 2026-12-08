package fr.miage.revive.planification.adapter.in.web;

import fr.miage.revive.planification.domain.model.ComparaisonPlanification;

/** Glouton et recherche sur le même jour, côte à côte. */
public record ComparaisonReponse(PlanificationReponse glouton, PlanificationReponse recherche) {

    static ComparaisonReponse depuis(ComparaisonPlanification c) {
        return new ComparaisonReponse(PlanificationReponse.depuis(c.glouton()), PlanificationReponse.depuis(c.recherche()));
    }
}
