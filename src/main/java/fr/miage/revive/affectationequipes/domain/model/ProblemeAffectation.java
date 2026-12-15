package fr.miage.revive.affectationequipes.domain.model;

import static fr.miage.revive.socle.domain.model.Verifications.exiger;
import static fr.miage.revive.socle.domain.model.Verifications.obligatoire;

import java.util.HashSet;
import java.util.List;
import java.util.Set;

/**
 * Données d'une affectation : les collectes du jour, les équipes disponibles et le coût de chaque couple
 * (collecte i, équipe j). Le coût n'a de sens que si l'équipe a les compétences demandées.
 */
public final class ProblemeAffectation {

    private final List<CollecteAAffecter> collectes;
    private final List<EquipeCandidate> equipes;
    private final double[][] couts;

    public ProblemeAffectation(List<CollecteAAffecter> collectes, List<EquipeCandidate> equipes, double[][] couts) {
        obligatoire(collectes, "les collectes");
        obligatoire(equipes, "les équipes");
        obligatoire(couts, "les coûts");
        exiger(couts.length == collectes.size(), "une ligne de coûts par collecte");
        Set<String> references = new HashSet<>();
        collectes.forEach(c -> exiger(references.add(c.reference()), "collecte en double : " + c.reference()));
        equipes.forEach(e -> exiger(references.add(e.reference()), "équipe en double : " + e.reference()));
        for (int i = 0; i < collectes.size(); i++) {
            exiger(couts[i].length == equipes.size(), "une colonne de coûts par équipe");
            for (int j = 0; j < equipes.size(); j++) {
                if (equipes.get(j).peutFaire(collectes.get(i))) {
                    exiger(Double.isFinite(couts[i][j]) && couts[i][j] >= 0, "les coûts doivent être positifs");
                }
            }
        }
        this.collectes = List.copyOf(collectes);
        this.equipes = List.copyOf(equipes);
        this.couts = new double[couts.length][];
        for (int i = 0; i < couts.length; i++) {
            this.couts[i] = couts[i].clone();
        }
    }

    public List<CollecteAAffecter> collectes() {
        return collectes;
    }

    public List<EquipeCandidate> equipes() {
        return equipes;
    }

    public boolean compatible(int collecte, int equipe) {
        return equipes.get(equipe).peutFaire(collectes.get(collecte));
    }

    public double cout(int collecte, int equipe) {
        exiger(compatible(collecte, equipe), "cette équipe n'a pas les compétences demandées");
        return couts[collecte][equipe];
    }
}
