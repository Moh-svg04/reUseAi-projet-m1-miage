package fr.miage.revive.affectationequipes.domain.algo;

import fr.miage.revive.affectationequipes.domain.model.CollecteAAffecter;
import fr.miage.revive.affectationequipes.domain.model.EquipeCandidate;
import fr.miage.revive.affectationequipes.domain.model.ProblemeAffectation;
import java.util.List;
import java.util.TreeSet;
import java.util.stream.Collectors;
import java.util.stream.IntStream;

/** Explique pourquoi une collecte reste sans équipe (message affiché à l'utilisateur). */
final class Raisons {

    private Raisons() {
    }

    static String pourquoiNonAffectee(ProblemeAffectation probleme, int i) {
        CollecteAAffecter collecte = probleme.collectes().get(i);
        List<EquipeCandidate> compatibles = IntStream.range(0, probleme.equipes().size())
                .filter(j -> probleme.compatible(i, j)).mapToObj(probleme.equipes()::get).toList();
        if (compatibles.isEmpty()) {
            return "aucune équipe disponible n'a les compétences demandées ("
                    + String.join(", ", new TreeSet<>(collecte.competencesRequises())) + ")";
        }
        return "les équipes compétentes sont déjà au complet ("
                + compatibles.stream().map(EquipeCandidate::reference).collect(Collectors.joining(", ")) + ")";
    }
}
