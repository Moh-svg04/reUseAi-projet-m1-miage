package fr.miage.revive.affectationequipes.domain.model;

import static fr.miage.revive.socle.domain.model.Verifications.exiger;
import static fr.miage.revive.socle.domain.model.Verifications.obligatoire;
import static fr.miage.revive.socle.domain.model.Verifications.texteObligatoire;

import fr.miage.revive.socle.domain.model.Coordonnees;
import java.util.Set;

/**
 * Collecte du jour à confier à une équipe, avec les compétences qu'elle exige
 * (par exemple PORTAGE_LOURD pour une armoire, ELECTROMENAGER pour un lave-linge).
 */
public record CollecteAAffecter(long id, String reference, String adresse, Coordonnees position,
        Set<String> competencesRequises, int dureeServiceMin) {

    public CollecteAAffecter {
        reference = texteObligatoire(reference, "la référence de la collecte");
        adresse = texteObligatoire(adresse, "l'adresse de la collecte");
        obligatoire(position, "la position de la collecte");
        obligatoire(competencesRequises, "les compétences requises");
        exiger(dureeServiceMin > 0, "la durée de service doit être strictement positive");
        competencesRequises = Set.copyOf(competencesRequises);
    }
}
