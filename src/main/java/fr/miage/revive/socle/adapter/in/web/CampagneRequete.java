package fr.miage.revive.socle.adapter.in.web;

import static fr.miage.revive.socle.domain.model.Verifications.valeurParmi;

import fr.miage.revive.socle.domain.model.Campagne;
import fr.miage.revive.socle.domain.model.StatutCampagne;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotNull;
import java.time.LocalDate;

public record CampagneRequete(@NotBlank String reference, @NotBlank String nom, @NotNull LocalDate dateDebut,
        @NotNull LocalDate dateFin, @NotBlank String statut) {

    Campagne versDomaine() {
        return new Campagne(null, reference, nom, dateDebut, dateFin, valeurParmi(StatutCampagne.class, statut, "statut"));
    }
}
