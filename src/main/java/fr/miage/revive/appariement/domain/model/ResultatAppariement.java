package fr.miage.revive.appariement.domain.model;

import java.util.List;

/** Ce que produit l'algorithme : les affectations retenues et les lots restés sans besoin. */
public record ResultatAppariement(List<Affectation> affectations, List<Long> lotsNonAttribues) {

    public ResultatAppariement {
        affectations = List.copyOf(affectations);
        lotsNonAttribues = List.copyOf(lotsNonAttribues);
    }
}
