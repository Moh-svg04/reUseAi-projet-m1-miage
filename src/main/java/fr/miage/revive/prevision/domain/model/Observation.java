package fr.miage.revive.prevision.domain.model;

import static fr.miage.revive.socle.domain.model.Verifications.exiger;
import static fr.miage.revive.socle.domain.model.Verifications.obligatoire;

import java.time.LocalDate;

/** Une demande observée : un besoin, ramené à sa zone (celle de l'association), sa catégorie, sa date et sa quantité. */
public record Observation(Long zoneId, Long categorieId, LocalDate date, int quantite) {

    public Observation {
        obligatoire(zoneId, "la zone");
        obligatoire(categorieId, "la catégorie");
        obligatoire(date, "la date");
        exiger(quantite > 0, "une quantité observée est strictement positive");
    }
}
