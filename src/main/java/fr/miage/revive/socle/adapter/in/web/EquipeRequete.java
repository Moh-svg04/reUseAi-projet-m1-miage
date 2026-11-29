package fr.miage.revive.socle.adapter.in.web;

import fr.miage.revive.socle.domain.model.Equipe;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotNull;
import jakarta.validation.constraints.Positive;

public record EquipeRequete(@NotBlank String reference, @NotBlank String nom, @NotNull @Positive Integer effectif,
        @NotNull Boolean disponible, @NotNull Long depotId) {

    Equipe versDomaine() {
        return new Equipe(null, reference, nom, effectif, disponible, depotId);
    }
}
