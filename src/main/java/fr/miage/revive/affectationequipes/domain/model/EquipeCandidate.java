package fr.miage.revive.affectationequipes.domain.model;

import static fr.miage.revive.socle.domain.model.Verifications.exiger;
import static fr.miage.revive.socle.domain.model.Verifications.obligatoire;
import static fr.miage.revive.socle.domain.model.Verifications.texteObligatoire;

import fr.miage.revive.socle.domain.model.Coordonnees;
import java.util.Set;

/**
 * Équipe disponible ce jour-là : son effectif, le nombre maximal de collectes qu'elle peut faire dans la journée
 * (sa capacité), ses compétences et la position de son dépôt (point de départ de chaque collecte).
 */
public record EquipeCandidate(long id, String reference, String nom, int effectif, int capacite,
        Set<String> competences, Coordonnees depot) {

    public EquipeCandidate {
        reference = texteObligatoire(reference, "la référence de l'équipe");
        nom = texteObligatoire(nom, "le nom de l'équipe");
        exiger(effectif > 0, "l'effectif doit être strictement positif");
        exiger(capacite >= 0, "la capacité d'une équipe ne peut pas être négative");
        obligatoire(competences, "les compétences de l'équipe");
        obligatoire(depot, "la position du dépôt");
        competences = Set.copyOf(competences);
    }

    /** L'équipe peut faire la collecte si elle a TOUTES les compétences demandées. */
    public boolean peutFaire(CollecteAAffecter collecte) {
        return competences.containsAll(collecte.competencesRequises());
    }
}
