package fr.miage.revive.appariement.adapter.in.web;

import fr.miage.revive.appariement.domain.model.Affectation;
import fr.miage.revive.appariement.domain.model.CoutAffectation;

/** Une affectation lot → besoin, avec le détail du coût (chaque critère entre 0 = idéal et 1 = pire). */
public record AffectationReponse(Long lotId, Long besoinId, double cout, double criterePriorite,
        double critereDistance, double critereDelai, double distanceKm) {

    static AffectationReponse depuis(Affectation affectation) {
        CoutAffectation c = affectation.cout();
        return new AffectationReponse(affectation.lotId(), affectation.besoinId(), c.total(), c.criterePriorite(),
                c.critereDistance(), c.critereDelai(), c.distanceKm());
    }
}
