package fr.miage.revive.chargement.adapter.in.web;

import jakarta.validation.constraints.*;
import java.util.List;

public record ChargementRequete(
        @NotEmpty List<@NotNull @Positive Long> lotIds,
        @NotEmpty List<@NotNull @Positive Long> vehiculeIds) {
}
