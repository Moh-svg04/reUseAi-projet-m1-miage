package fr.miage.revive.optimisationtournee.domain.model;

import static fr.miage.revive.socle.domain.model.Verifications.exiger;

/** Un trajet entre deux points : sa longueur, sa durée de conduite, et s'il est estimé à vol d'oiseau. */
public record Trajet(double km, double minutes, boolean volOiseau) {

    public Trajet {
        exiger(km >= 0, "la longueur d'un trajet ne peut pas être négative");
        exiger(minutes >= 0, "la durée d'un trajet ne peut pas être négative");
    }
}
