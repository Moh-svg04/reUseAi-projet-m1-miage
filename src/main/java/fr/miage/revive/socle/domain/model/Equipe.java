package fr.miage.revive.socle.domain.model;

import static fr.miage.revive.socle.domain.model.Verifications.exiger;
import static fr.miage.revive.socle.domain.model.Verifications.obligatoire;
import static fr.miage.revive.socle.domain.model.Verifications.texteObligatoire;

/**
 * Équipe de collecteurs rattachée à un dépôt.
 * Les compétences et disponibilités détaillées sont propres à F07/F08, qui ajoutent leurs tables.
 */
public record Equipe(Long id, String reference, String nom, int effectif, boolean disponible, Long depotId) {

    public Equipe {
        reference = texteObligatoire(reference, "la référence de l'équipe");
        nom = texteObligatoire(nom, "le nom de l'équipe");
        obligatoire(depotId, "le dépôt");
        exiger(effectif > 0, "l'effectif doit être strictement positif");
    }
}
