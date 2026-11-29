package fr.miage.revive.socle.domain.model;

import static fr.miage.revive.socle.domain.model.Verifications.exiger;
import static fr.miage.revive.socle.domain.model.Verifications.obligatoire;
import static fr.miage.revive.socle.domain.model.Verifications.texteObligatoire;

/** Véhicule de collecte rattaché à un dépôt. Les émissions (g CO2/km) servent à F15. */
public record Vehicule(
        Long id,
        String reference,
        String nom,
        String immatriculation,
        Capacite capacite,
        int emissionCo2GKm,
        boolean disponible,
        Long depotId) {

    public Vehicule {
        reference = texteObligatoire(reference, "la référence du véhicule");
        nom = texteObligatoire(nom, "le nom du véhicule");
        immatriculation = texteObligatoire(immatriculation, "l'immatriculation");
        obligatoire(capacite, "la capacité");
        obligatoire(depotId, "le dépôt");
        exiger(emissionCo2GKm >= 0, "les émissions ne peuvent pas être négatives");
    }
}
