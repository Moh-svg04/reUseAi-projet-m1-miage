package fr.miage.revive.socle.adapter.in.web;

import static fr.miage.revive.socle.domain.model.Verifications.valeurParmi;

import fr.miage.revive.socle.domain.model.EtatObjet;
import fr.miage.revive.socle.domain.model.LotObjet;
import fr.miage.revive.socle.domain.model.StatutLot;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotNull;
import jakarta.validation.constraints.Positive;
import jakarta.validation.constraints.PositiveOrZero;
import jakarta.validation.constraints.Size;

public record LotObjetRequete(
        @NotBlank String reference,
        @NotNull Long collecteId,
        @NotNull Long categorieId,
        @NotBlank @Size(max = 120) String titre,
        @Size(max = 1000) String description,
        @NotBlank String etat,
        @NotNull @Positive Integer quantite,
        @NotNull @Positive Double poidsKg,
        @NotNull @Positive Double volumeM3,
        @NotNull @PositiveOrZero Integer valeurEstimeeEuros,
        String statut) {

    LotObjet versDomaine() {
        StatutLot statutInitial = statut == null ? StatutLot.A_COLLECTER : valeurParmi(StatutLot.class, statut, "statut");
        return new LotObjet(null, reference, collecteId, categorieId, titre, description, valeurParmi(EtatObjet.class, etat, "état"),
                quantite, poidsKg, volumeM3, valeurEstimeeEuros, statutInitial);
    }
}
