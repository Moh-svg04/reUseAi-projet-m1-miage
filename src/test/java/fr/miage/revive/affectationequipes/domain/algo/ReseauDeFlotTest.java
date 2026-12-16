package fr.miage.revive.affectationequipes.domain.algo;

import static org.assertj.core.api.Assertions.assertThat;
import static org.assertj.core.api.Assertions.assertThatThrownBy;
import static org.assertj.core.api.Assertions.within;

import fr.miage.revive.socle.domain.exception.DonneeInvalideException;
import org.junit.jupiter.api.Test;

class ReseauDeFlotTest {

    @Test
    void leFlotPasseParLeCheminLeMoinsCherPuisParLeSuivant() {
        // s=0, t=3 ; 0→1 (2 places, 1 €), 0→2 (2 places, 5 €), 1→3 (1 place, 1 €), 2→3 (2 places, 1 €), 1→2 (1 place, 1 €)
        ReseauDeFlot reseau = new ReseauDeFlot(4);
        reseau.ajouterArc(0, 1, 2, 1);
        reseau.ajouterArc(0, 2, 2, 5);
        reseau.ajouterArc(1, 3, 1, 1);
        reseau.ajouterArc(2, 3, 2, 1);
        reseau.ajouterArc(1, 2, 1, 1);

        ReseauDeFlot.Solution solution = reseau.flotDeCoutMinimum(0, 3, 3);

        // 0→1→3 (2 €), 0→1→2→3 (3 €), 0→2→3 (6 €)
        assertThat(solution.flot()).isEqualTo(3);
        assertThat(solution.cout()).isCloseTo(11, within(1e-9));
        assertThat(solution.augmentations()).isEqualTo(3);
    }

    @Test
    void leFlotEstLimiteParLaCapaciteDuReseau() {
        ReseauDeFlot reseau = new ReseauDeFlot(3);
        reseau.ajouterArc(0, 1, 5, 1);
        reseau.ajouterArc(1, 2, 2, 1);

        assertThat(reseau.flotDeCoutMinimum(0, 2, 10).flot()).isEqualTo(2);
    }

    @Test
    void unArcInvalideEstRefuse() {
        ReseauDeFlot reseau = new ReseauDeFlot(3);
        assertThatThrownBy(() -> reseau.ajouterArc(0, 0, 1, 1)).isInstanceOf(DonneeInvalideException.class);
        assertThatThrownBy(() -> reseau.ajouterArc(0, 1, -1, 1)).isInstanceOf(DonneeInvalideException.class);
        assertThatThrownBy(() -> reseau.ajouterArc(0, 5, 1, 1)).isInstanceOf(DonneeInvalideException.class);
    }
}
