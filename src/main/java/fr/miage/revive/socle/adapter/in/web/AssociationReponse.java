package fr.miage.revive.socle.adapter.in.web;

import fr.miage.revive.socle.domain.model.Association;

public record AssociationReponse(Long id, String reference, String nom, AdresseDto adresse) {

    static AssociationReponse depuis(Association a) {
        return new AssociationReponse(a.id(), a.reference(), a.nom(), AdresseDto.depuis(a.adresse()));
    }
}
