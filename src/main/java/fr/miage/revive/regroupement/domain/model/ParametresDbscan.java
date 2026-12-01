package fr.miage.revive.regroupement.domain.model;

import static fr.miage.revive.socle.domain.model.Verifications.exiger;

public record ParametresDbscan(double rayonKm, int minPoints) {

    public ParametresDbscan {
        exiger(rayonKm > 0, "le rayon en km doit être strictement positif");
        exiger(minPoints >= 1, "minPoints doit être au moins égal à 1");
    }

    public static ParametresDbscan parDefaut() {
        return new ParametresDbscan(1.5, 2);
    }
}