package fr.miage.revive.affectationequipes.domain.algo;

import static fr.miage.revive.affectationequipes.domain.algo.ProblemesDeTest.collecte;
import static fr.miage.revive.affectationequipes.domain.algo.ProblemesDeTest.equipe;
import static org.assertj.core.api.Assertions.assertThat;
import static org.assertj.core.api.Assertions.within;

import fr.miage.revive.affectationequipes.domain.model.EquipeCandidate;
import fr.miage.revive.affectationequipes.domain.model.LigneAffectation;
import fr.miage.revive.affectationequipes.domain.model.ProblemeAffectation;
import fr.miage.revive.affectationequipes.domain.model.ResultatAffectation;
import java.util.List;
import java.util.Random;
import org.junit.jupiter.api.Test;

class AffectationParFlotTest {

    private final AffectationParFlot flot = new AffectationParFlot();
    private final AffectationGloutonne glouton = new AffectationGloutonne();

    private static String equipeDe(ResultatAffectation r, int i) {
        return r.lignes().get(i).equipe().map(EquipeCandidate::reference).orElse("-");
    }

    @Test
    void surLExempleDeLaFicheLeFlotCorrigeLeChoixDuGlouton() {
        ResultatAffectation parFlot = flot.affecter(ProblemesDeTest.exemple());
        ResultatAffectation parGlouton = glouton.affecter(ProblemesDeTest.exemple());

        assertThat(equipeDe(parFlot, 0)).isEqualTo("EST");
        assertThat(equipeDe(parFlot, 1)).isEqualTo("NORD");
        assertThat(parFlot.nombreAffectees()).isEqualTo(2);
        assertThat(parFlot.coutTotal()).isCloseTo(110, within(1e-9));

        assertThat(equipeDe(parGlouton, 0)).isEqualTo("NORD");
        assertThat(parGlouton.nombreAffectees()).isEqualTo(1);
        assertThat(parGlouton.lignes().get(1).raison()).contains("au complet");
    }

    @Test
    void sansEquipeCompetenteLaCollecteResteSansEquipeAvecLaRaison() {
        ProblemeAffectation probleme = new ProblemeAffectation(List.of(collecte("C1", "FRAGILE", "LOURD")),
                List.of(equipe("E1", 3, "LOURD")), new double[][] {{30}});

        LigneAffectation ligne = flot.affecter(probleme).lignes().get(0);

        assertThat(ligne.estAffectee()).isFalse();
        assertThat(ligne.raison()).contains("FRAGILE, LOURD");
    }

    @Test
    void uneEquipeDeCapaciteNulleNeRecoitRien() {
        ProblemeAffectation probleme = new ProblemeAffectation(List.of(collecte("C1")),
                List.of(equipe("E1", 0)), new double[][] {{30}});

        assertThat(flot.affecter(probleme).nombreAffectees()).isEqualTo(0);
    }

    @Test
    void aNombreEgalDeCollectesLeFlotChoisitLeMoinsCher() {
        // deux collectes, deux équipes d'une place : 10 + 10 vaut mieux que 1 + 100
        ProblemeAffectation probleme = new ProblemeAffectation(List.of(collecte("C1"), collecte("C2")),
                List.of(equipe("E1", 1), equipe("E2", 1)), new double[][] {{1, 10}, {10, 100}});

        ResultatAffectation r = flot.affecter(probleme);

        assertThat(r.coutTotal()).isCloseTo(20, within(1e-9));
        assertThat(equipeDe(r, 0)).isEqualTo("E2");
    }

    @Test
    void sansCollecteLeResultatEstVide() {
        ProblemeAffectation vide = new ProblemeAffectation(List.of(), List.of(equipe("E1", 2)), new double[0][]);

        assertThat(flot.affecter(vide).lignes()).isEmpty();
    }

    /**
     * Référence : on essaie TOUTES les affectations possibles (chaque collecte va à une équipe compétente non pleine,
     * ou à personne) et on garde la meilleure : le plus de collectes, puis le moins cher. (m + 1)^n essais.
     */
    private static double[] meilleurParRechercheExhaustive(ProblemeAffectation p) {
        int n = p.collectes().size();
        int m = p.equipes().size();
        double[] meilleur = {-1, Double.POSITIVE_INFINITY};
        int[] choix = new int[n];
        int total = (int) Math.pow(m + 1, n);
        for (int code = 0; code < total; code++) {
            int c = code;
            for (int i = 0; i < n; i++) {
                choix[i] = c % (m + 1) - 1; // -1 = personne
                c /= m + 1;
            }
            int[] charge = new int[m];
            boolean valide = true;
            int affectees = 0;
            double cout = 0;
            for (int i = 0; i < n && valide; i++) {
                int j = choix[i];
                if (j < 0) {
                    continue;
                }
                valide = p.compatible(i, j) && ++charge[j] <= p.equipes().get(j).capacite();
                if (valide) {
                    affectees++;
                    cout += p.cout(i, j);
                }
            }
            if (valide && (affectees > meilleur[0] || affectees == meilleur[0] && cout < meilleur[1])) {
                meilleur[0] = affectees;
                meilleur[1] = cout;
            }
        }
        return meilleur;
    }

    @Test
    void leFlotTrouveToujoursLaMeilleureAffectationDeLaRechercheExhaustive() {
        Random hasard = new Random(42);
        for (int essai = 0; essai < 300; essai++) {
            ProblemeAffectation p = ProblemesDeTest.aleatoire(1 + hasard.nextInt(6), 1 + hasard.nextInt(3), hasard);
            double[] reference = meilleurParRechercheExhaustive(p);

            ResultatAffectation r = flot.affecter(p);

            assertThat((double) r.nombreAffectees()).isEqualTo(reference[0]);
            assertThat(r.coutTotal()).isCloseTo(reference[1], within(1e-6));
        }
    }

    @Test
    void lesAffectationsRespectentToujoursCompetencesEtCapacites() {
        Random hasard = new Random(7);
        for (int essai = 0; essai < 200; essai++) {
            ProblemeAffectation p = ProblemesDeTest.aleatoire(1 + hasard.nextInt(12), 1 + hasard.nextInt(4), hasard);
            for (ResultatAffectation r : List.of(flot.affecter(p), glouton.affecter(p))) {
                assertThat(r.lignes()).hasSize(p.collectes().size());
                for (LigneAffectation l : r.lignes()) {
                    l.equipe().ifPresent(e -> assertThat(e.peutFaire(l.collecte())).isTrue());
                }
                for (EquipeCandidate e : p.equipes()) {
                    assertThat(r.charge(e)).isLessThanOrEqualTo(e.capacite());
                }
            }
        }
    }

    @Test
    void leFlotNAffecteJamaisMoinsDeCollectesQueLeGlouton() {
        Random hasard = new Random(3);
        for (int essai = 0; essai < 300; essai++) {
            ProblemeAffectation p = ProblemesDeTest.aleatoire(1 + hasard.nextInt(12), 1 + hasard.nextInt(4), hasard);
            ResultatAffectation f = flot.affecter(p);
            ResultatAffectation g = glouton.affecter(p);

            assertThat(f.nombreAffectees()).isGreaterThanOrEqualTo(g.nombreAffectees());
            if (f.nombreAffectees() == g.nombreAffectees()) {
                assertThat(f.coutTotal()).isLessThanOrEqualTo(g.coutTotal() + 1e-6);
            }
        }
    }
}
