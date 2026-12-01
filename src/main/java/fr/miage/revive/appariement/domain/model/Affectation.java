package fr.miage.revive.appariement.domain.model;

import static fr.miage.revive.socle.domain.model.Verifications.obligatoire;

/** Un lot entier attribué à un besoin, dans un plan d'appariement. */
public record Affectation(Long lotId, Long besoinId, CoutAffectation cout) {

    public Affectation {
        obligatoire(lotId, "le lot");
        obligatoire(besoinId, "le besoin");
        obligatoire(cout, "le coût");
    }
}
