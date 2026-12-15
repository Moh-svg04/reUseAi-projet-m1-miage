package fr.miage.revive.affectationequipes.domain.model;

import static fr.miage.revive.socle.domain.model.Verifications.obligatoire;

import java.time.LocalDate;
import java.util.List;
import java.util.Map;

/**
 * Affectation calculée pour un jour : le résultat de la méthode choisie, les équipes candidates, les distances
 * aller dépôt → collecte (clé « COL-…|EQ-… », en km) et les libellés des compétences.
 *
 * @param distancesEstimees vrai si au moins une distance n'a pas pu être calculée par F04 et a été estimée
 */
public record AffectationDuJour(LocalDate jour, ResultatAffectation resultat, List<EquipeCandidate> equipes,
        Map<String, Double> distancesKm, Map<String, String> libellesCompetences, boolean distancesEstimees) {

    public AffectationDuJour {
        obligatoire(jour, "le jour");
        obligatoire(resultat, "le résultat");
        equipes = List.copyOf(equipes);
        distancesKm = Map.copyOf(distancesKm);
        libellesCompetences = Map.copyOf(libellesCompetences);
    }

    public static String cle(CollecteAAffecter collecte, EquipeCandidate equipe) {
        return collecte.reference() + "|" + equipe.reference();
    }

    public double distanceKm(CollecteAAffecter collecte, EquipeCandidate equipe) {
        return distancesKm.getOrDefault(cle(collecte, equipe), 0.0);
    }
}
