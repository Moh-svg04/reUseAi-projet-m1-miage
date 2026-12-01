package fr.miage.revive.appariement.domain.model;

import static fr.miage.revive.socle.domain.model.Verifications.obligatoire;

import fr.miage.revive.socle.domain.model.Coordonnees;
import fr.miage.revive.socle.domain.model.LotObjet;

/** Un lot du socle et sa position (celle de la collecte où il a été donné). */
public record LotCandidat(LotObjet lot, Coordonnees position) {

    public LotCandidat {
        obligatoire(lot, "le lot");
        obligatoire(position, "la position du lot");
    }
}
