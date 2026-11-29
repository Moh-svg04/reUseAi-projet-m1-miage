package fr.miage.revive.socle.adapter.in.web;

import fr.miage.revive.socle.domain.model.Capacite;
import fr.miage.revive.socle.domain.model.Vehicule;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotNull;
import jakarta.validation.constraints.Positive;
import jakarta.validation.constraints.PositiveOrZero;

public record VehiculeRequete(
        @NotBlank String reference,
        @NotBlank String nom,
        @NotBlank String immatriculation,
        @NotNull @Positive Double capacitePoidsKg,
        @NotNull @Positive Double capaciteVolumeM3,
        @NotNull @PositiveOrZero Integer emissionCo2GKm,
        @NotNull Boolean disponible,
        @NotNull Long depotId) {

    Vehicule versDomaine() {
        return new Vehicule(null, reference, nom, immatriculation, new Capacite(capacitePoidsKg, capaciteVolumeM3), emissionCo2GKm,
                disponible, depotId);
    }
}
