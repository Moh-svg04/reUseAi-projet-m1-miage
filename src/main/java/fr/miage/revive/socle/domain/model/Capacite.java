package fr.miage.revive.socle.domain.model;

import static fr.miage.revive.socle.domain.model.Verifications.exiger;

/** Capacité de chargement d'un véhicule (utile à F05). */
public record Capacite(double poidsKg, double volumeM3) {

    public Capacite {
        exiger(poidsKg > 0, "la capacité en poids doit être strictement positive");
        exiger(volumeM3 > 0, "la capacité en volume doit être strictement positive");
    }
}
