package fr.miage.revive.socle.domain.model;

import static fr.miage.revive.socle.domain.model.Verifications.exiger;
import static fr.miage.revive.socle.domain.model.Verifications.obligatoire;
import static fr.miage.revive.socle.domain.model.Verifications.texteObligatoire;

import java.time.LocalDate;

/** Période pendant laquelle on organise un ensemble de collectes. */
public record Campagne(Long id, String reference, String nom, LocalDate dateDebut, LocalDate dateFin, StatutCampagne statut) {

    public Campagne {
        reference = texteObligatoire(reference, "la référence de la campagne");
        nom = texteObligatoire(nom, "le nom de la campagne");
        obligatoire(dateDebut, "la date de début");
        obligatoire(dateFin, "la date de fin");
        obligatoire(statut, "le statut de la campagne");
        exiger(!dateFin.isBefore(dateDebut), "la date de fin doit être postérieure ou égale à la date de début");
    }
}
