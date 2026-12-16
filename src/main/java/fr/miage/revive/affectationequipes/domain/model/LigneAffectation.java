package fr.miage.revive.affectationequipes.domain.model;

import static fr.miage.revive.socle.domain.model.Verifications.exiger;
import static fr.miage.revive.socle.domain.model.Verifications.obligatoire;

import java.util.Optional;

/** Décision pour une collecte : l'équipe retenue et son coût, ou aucune équipe et la raison. */
public record LigneAffectation(CollecteAAffecter collecte, Optional<EquipeCandidate> equipe, double coutEuros,
        String raison) {

    public LigneAffectation {
        obligatoire(collecte, "la collecte");
        equipe = equipe == null ? Optional.empty() : equipe;
        exiger(coutEuros >= 0, "le coût est positif");
        exiger(equipe.isPresent() || (raison != null && !raison.isBlank()), "une collecte non affectée a une raison");
    }

    public static LigneAffectation affectee(CollecteAAffecter collecte, EquipeCandidate equipe, double cout) {
        return new LigneAffectation(collecte, Optional.of(equipe), cout, null);
    }

    public static LigneAffectation nonAffectee(CollecteAAffecter collecte, String raison) {
        return new LigneAffectation(collecte, Optional.empty(), 0, raison);
    }

    public boolean estAffectee() {
        return equipe.isPresent();
    }
}
