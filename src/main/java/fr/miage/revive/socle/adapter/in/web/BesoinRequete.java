package fr.miage.revive.socle.adapter.in.web;

import static fr.miage.revive.socle.domain.model.Verifications.valeurParmi;

import fr.miage.revive.socle.domain.model.Besoin;
import fr.miage.revive.socle.domain.model.StatutBesoin;
import jakarta.validation.constraints.Max;
import jakarta.validation.constraints.Min;
import jakarta.validation.constraints.NotNull;
import jakarta.validation.constraints.Positive;
import java.time.LocalDate;

public record BesoinRequete(
        @NotNull Long associationId,
        @NotNull Long categorieId,
        @NotNull @Positive Integer quantite,
        @NotNull @Min(1) @Max(5) Integer priorite,
        @NotNull LocalDate dateBesoin,
        LocalDate dateLimite,
        String statut) {

    Besoin versDomaine() {
        StatutBesoin statutInitial = statut == null ? StatutBesoin.OUVERT : valeurParmi(StatutBesoin.class, statut, "statut");
        return new Besoin(null, associationId, categorieId, quantite, priorite, dateBesoin, dateLimite, statutInitial);
    }
}
