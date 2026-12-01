package fr.miage.revive.appariement.domain.model;

import static fr.miage.revive.socle.domain.model.Verifications.obligatoire;

import fr.miage.revive.socle.domain.model.Besoin;
import fr.miage.revive.socle.domain.model.Coordonnees;

/** Un besoin du socle et la position de l'association qui l'a exprimé. */
public record BesoinCandidat(Besoin besoin, Coordonnees position) {

    public BesoinCandidat {
        obligatoire(besoin, "le besoin");
        obligatoire(position, "la position de l'association");
    }
}
