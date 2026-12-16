package fr.miage.revive.affectationequipes.domain.model;

import static fr.miage.revive.socle.domain.model.Verifications.obligatoire;

import fr.miage.revive.affectationequipes.domain.algo.MethodeAffectation;
import java.util.List;

/**
 * Résultat d'une méthode d'affectation : une ligne par collecte, dans l'ordre du problème.
 *
 * @param iterations nombre de chemins augmentants trouvés par le flot (0 pour la méthode gloutonne)
 */
public record ResultatAffectation(MethodeAffectation methode, List<LigneAffectation> lignes, int iterations) {

    public ResultatAffectation {
        obligatoire(methode, "la méthode");
        obligatoire(lignes, "les lignes");
        lignes = List.copyOf(lignes);
    }

    public double coutTotal() {
        return lignes.stream().mapToDouble(LigneAffectation::coutEuros).sum();
    }

    public int nombreAffectees() {
        return (int) lignes.stream().filter(LigneAffectation::estAffectee).count();
    }

    public int nombreNonAffectees() {
        return lignes.size() - nombreAffectees();
    }

    /** Nombre de collectes confiées à l'équipe. */
    public int charge(EquipeCandidate equipe) {
        return (int) lignes.stream().filter(l -> l.equipe().filter(equipe::equals).isPresent()).count();
    }
}
