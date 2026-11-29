package fr.miage.revive.socle.domain.model;

import static fr.miage.revive.socle.domain.model.Verifications.exiger;
import static fr.miage.revive.socle.domain.model.Verifications.obligatoire;
import static fr.miage.revive.socle.domain.model.Verifications.texteObligatoire;

import java.time.LocalDate;

/**
 * Point de collecte : une adresse, un jour et un créneau où l'on va chercher un ou plusieurs lots d'objets.
 * Le coût estimé (euros entiers) sert à F14 ; la durée de service à F08 et F11.
 */
public record Collecte(
        Long id,
        String reference,
        Long campagneId,
        Adresse adresse,
        LocalDate dateCollecte,
        Creneau creneau,
        int dureeServiceMin,
        int coutEstimeEuros,
        StatutCollecte statut) {

    public Collecte {
        reference = texteObligatoire(reference, "la référence de la collecte");
        obligatoire(campagneId, "la campagne");
        obligatoire(adresse, "l'adresse");
        obligatoire(dateCollecte, "la date de collecte");
        obligatoire(creneau, "le créneau");
        obligatoire(statut, "le statut de la collecte");
        exiger(dureeServiceMin > 0, "la durée de service doit être strictement positive");
        exiger(coutEstimeEuros >= 0, "le coût estimé ne peut pas être négatif");
    }

    public Collecte avecStatut(StatutCollecte nouveauStatut) {
        return new Collecte(id, reference, campagneId, adresse, dateCollecte, creneau, dureeServiceMin, coutEstimeEuros, nouveauStatut);
    }
}
