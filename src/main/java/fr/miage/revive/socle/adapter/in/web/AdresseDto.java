package fr.miage.revive.socle.adapter.in.web;

import fr.miage.revive.socle.domain.model.Adresse;
import fr.miage.revive.socle.domain.model.Coordonnees;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotNull;

public record AdresseDto(
        @NotBlank String rue,
        @NotBlank String codePostal,
        @NotBlank String ville,
        @NotNull Double latitude,
        @NotNull Double longitude,
        @NotNull Long zoneId) {

    static AdresseDto depuis(Adresse a) {
        return new AdresseDto(a.rue(), a.codePostal(), a.ville(), a.coordonnees().latitude(), a.coordonnees().longitude(), a.zoneId());
    }

    Adresse versDomaine() {
        return new Adresse(rue, codePostal, ville, new Coordonnees(latitude, longitude), zoneId);
    }
}
