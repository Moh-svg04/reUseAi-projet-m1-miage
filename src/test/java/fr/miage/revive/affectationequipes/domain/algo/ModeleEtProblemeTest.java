package fr.miage.revive.affectationequipes.domain.algo;

import static fr.miage.revive.affectationequipes.domain.algo.ProblemesDeTest.collecte;
import static fr.miage.revive.affectationequipes.domain.algo.ProblemesDeTest.equipe;
import static org.assertj.core.api.Assertions.assertThat;
import static org.assertj.core.api.Assertions.assertThatThrownBy;
import static org.assertj.core.api.Assertions.within;

import fr.miage.revive.affectationequipes.domain.model.ModeleCout;
import fr.miage.revive.affectationequipes.domain.model.ProblemeAffectation;
import fr.miage.revive.socle.domain.exception.DonneeInvalideException;
import java.util.List;
import org.junit.jupiter.api.Test;

class ModeleEtProblemeTest {

    @Test
    void leCoutAjouteLesKilometresAllerRetourEtLesHeuresDeLEquipe() {
        // 5 km aller → 10 km × 0,60 = 6 € ; 45 min × 3 personnes × 18 €/h = 40,50 €
        assertThat(ModeleCout.cout(5, 45, 3)).isCloseTo(46.5, within(1e-9));
    }

    @Test
    void uneEquipePeutFaireUneCollecteSiElleATouteSesCompetences() {
        assertThat(equipe("E", 1, "LOURD", "ELEC").peutFaire(collecte("C", "LOURD"))).isTrue();
        assertThat(equipe("E", 1, "LOURD").peutFaire(collecte("C", "LOURD", "ELEC"))).isFalse();
        assertThat(equipe("E", 1).peutFaire(collecte("C"))).isTrue();
    }

    @Test
    void lesDonneesIncoherentesSontRefusees() {
        assertThatThrownBy(() -> new ProblemeAffectation(List.of(collecte("C1"), collecte("C1")), List.of(equipe("E", 1)),
                new double[][] {{1}, {1}})).isInstanceOf(DonneeInvalideException.class);
        assertThatThrownBy(() -> new ProblemeAffectation(List.of(collecte("C1")), List.of(equipe("E", 1)),
                new double[][] {{-5}})).isInstanceOf(DonneeInvalideException.class);
        assertThatThrownBy(() -> new ProblemeAffectation(List.of(collecte("C1")), List.of(equipe("E", 1)),
                new double[][] {{1, 2}})).isInstanceOf(DonneeInvalideException.class);
        assertThatThrownBy(() -> equipe("E", -1)).isInstanceOf(DonneeInvalideException.class);
    }
}
