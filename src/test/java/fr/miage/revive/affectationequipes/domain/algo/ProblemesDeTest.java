package fr.miage.revive.affectationequipes.domain.algo;

import fr.miage.revive.affectationequipes.domain.model.CollecteAAffecter;
import fr.miage.revive.affectationequipes.domain.model.EquipeCandidate;
import fr.miage.revive.affectationequipes.domain.model.ProblemeAffectation;
import fr.miage.revive.socle.domain.model.Coordonnees;
import java.util.ArrayList;
import java.util.List;
import java.util.Random;
import java.util.Set;

/** Petits problèmes d'affectation pour les tests, dont l'exemple à la main de la fiche. */
public final class ProblemesDeTest {

    static final Coordonnees PARIS = new Coordonnees(48.85, 2.35);

    private ProblemesDeTest() {
    }

    public static CollecteAAffecter collecte(String reference, String... competences) {
        return new CollecteAAffecter(reference.hashCode(), reference, "1 rue " + reference, PARIS, Set.of(competences), 30);
    }

    public static EquipeCandidate equipe(String reference, int capacite, String... competences) {
        return new EquipeCandidate(reference.hashCode(), reference, "Équipe " + reference, 2, capacite, Set.of(competences), PARIS);
    }

    /**
     * L'exemple à la main de la fiche :
     * <pre>
     *               Équipe Nord (1 place, LOURD)   Équipe Est (1 place)
     *   C1 (rien)            40 €                         50 €
     *   C2 (LOURD)           60 €                         —  (pas la compétence)
     * </pre>
     * Le glouton donne C1 à Nord (moins cher) et C2 reste sans équipe.
     * Le flot donne C1 à Est et C2 à Nord : 2 collectes pour 110 €.
     */
    public static ProblemeAffectation exemple() {
        return new ProblemeAffectation(
                List.of(collecte("C1"), collecte("C2", "LOURD")),
                List.of(equipe("NORD", 1, "LOURD"), equipe("EST", 1)),
                new double[][] {{40, 50}, {60, Double.NaN}});
    }

    static final String[] COMPETENCES = {"LOURD", "ELEC", "FRAGILE"};

    /** Problème aléatoire : n collectes, m équipes, compétences et capacités tirées au hasard. */
    public static ProblemeAffectation aleatoire(int n, int m, Random hasard) {
        List<CollecteAAffecter> collectes = new ArrayList<>();
        for (int i = 0; i < n; i++) {
            List<String> requises = new ArrayList<>();
            for (String c : COMPETENCES) {
                if (hasard.nextInt(4) == 0) {
                    requises.add(c);
                }
            }
            collectes.add(collecte("C" + i, requises.toArray(String[]::new)));
        }
        List<EquipeCandidate> equipes = new ArrayList<>();
        for (int j = 0; j < m; j++) {
            List<String> competences = new ArrayList<>();
            for (String c : COMPETENCES) {
                if (hasard.nextInt(2) == 0) {
                    competences.add(c);
                }
            }
            equipes.add(equipe("E" + j, hasard.nextInt(4), competences.toArray(String[]::new)));
        }
        double[][] couts = new double[n][m];
        for (int i = 0; i < n; i++) {
            for (int j = 0; j < m; j++) {
                couts[i][j] = 10 + hasard.nextInt(90);
            }
        }
        return new ProblemeAffectation(collectes, equipes, couts);
    }
}
