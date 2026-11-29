package fr.miage.revive.socle.adapter.in.web;

import fr.miage.revive.socle.domain.model.Association;
import jakarta.validation.Valid;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotNull;

public record AssociationRequete(@NotBlank String reference, @NotBlank String nom, @NotNull @Valid AdresseDto adresse) {

    Association versDomaine() {
        return new Association(null, reference, nom, adresse.versDomaine());
    }
}
