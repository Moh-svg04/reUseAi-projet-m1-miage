package fr.miage.revive.socle.adapter.in.web;

import static fr.miage.revive.socle.domain.model.Verifications.valeurParmi;

import fr.miage.revive.socle.domain.model.Collecte;
import fr.miage.revive.socle.domain.model.Creneau;
import fr.miage.revive.socle.domain.model.StatutCollecte;
import jakarta.validation.Valid;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotNull;
import jakarta.validation.constraints.Positive;
import jakarta.validation.constraints.PositiveOrZero;
import java.time.LocalDate;
import java.time.LocalTime;

public record CollecteRequete(
        @NotBlank String reference,
        @NotNull Long campagneId,
        @NotNull @Valid AdresseDto adresse,
        @NotNull LocalDate dateCollecte,
        @NotNull LocalTime creneauDebut,
        @NotNull LocalTime creneauFin,
        @NotNull @Positive Integer dureeServiceMin,
        @NotNull @PositiveOrZero Integer coutEstimeEuros,
        String statut) {

    Collecte versDomaine() {
        StatutCollecte statutInitial = statut == null ? StatutCollecte.A_PLANIFIER : valeurParmi(StatutCollecte.class, statut, "statut");
        return new Collecte(null, reference, campagneId, adresse.versDomaine(), dateCollecte, new Creneau(creneauDebut, creneauFin),
                dureeServiceMin, coutEstimeEuros, statutInitial);
    }
}
