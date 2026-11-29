package fr.miage.revive.socle.domain.model;

import static fr.miage.revive.socle.domain.model.Verifications.exiger;
import static fr.miage.revive.socle.domain.model.Verifications.obligatoire;

import java.time.LocalDate;

/**
 * Besoin exprimé par une association : une quantité d'objets d'une catégorie.
 * Priorité de 1 (la plus urgente) à 5 (la moins urgente). La date limite est facultative.
 */
public record Besoin(
        Long id,
        Long associationId,
        Long categorieId,
        int quantite,
        int priorite,
        LocalDate dateBesoin,
        LocalDate dateLimite,
        StatutBesoin statut) {

    public static final int PRIORITE_MAX = 1;
    public static final int PRIORITE_MIN = 5;

    public Besoin {
        obligatoire(associationId, "l'association");
        obligatoire(categorieId, "la catégorie");
        obligatoire(dateBesoin, "la date du besoin");
        obligatoire(statut, "le statut du besoin");
        exiger(quantite > 0, "la quantité doit être strictement positive");
        exiger(priorite >= PRIORITE_MAX && priorite <= PRIORITE_MIN, "la priorité doit être comprise entre 1 et 5");
        exiger(dateLimite == null || !dateLimite.isBefore(dateBesoin), "la date limite doit être postérieure à la date du besoin");
    }

    public Besoin avecStatut(StatutBesoin nouveauStatut) {
        return new Besoin(id, associationId, categorieId, quantite, priorite, dateBesoin, dateLimite, nouveauStatut);
    }
}
