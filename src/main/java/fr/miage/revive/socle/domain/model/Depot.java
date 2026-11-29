package fr.miage.revive.socle.domain.model;

import static fr.miage.revive.socle.domain.model.Verifications.obligatoire;
import static fr.miage.revive.socle.domain.model.Verifications.texteObligatoire;

/** Lieu de départ et de retour des tournées, où sont stockés les objets collectés. */
public record Depot(Long id, String reference, String nom, Adresse adresse) {

    public Depot {
        reference = texteObligatoire(reference, "la référence du dépôt");
        nom = texteObligatoire(nom, "le nom du dépôt");
        obligatoire(adresse, "l'adresse du dépôt");
    }
}
