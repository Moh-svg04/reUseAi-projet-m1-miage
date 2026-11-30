package fr.miage.revive.prevision.domain.algo;

import static org.assertj.core.api.Assertions.assertThat;
import static org.assertj.core.api.Assertions.assertThatThrownBy;
import static org.assertj.core.api.Assertions.within;

import fr.miage.revive.prevision.domain.model.Evaluation;
import fr.miage.revive.prevision.domain.model.MethodePrevision;
import fr.miage.revive.prevision.domain.model.SerieHebdomadaire;
import fr.miage.revive.socle.domain.exception.DonneeInvalideException;
import java.util.ArrayList;
import java.util.Collections;
import java.util.List;
import org.junit.jupiter.api.Test;

class EvaluateurTemporelTest {

    /** Faux prévisionniste : prévoit toujours la même valeur et retient ce qu'on lui a montré. */
    private static final class Espion implements Previseur {
        private final double valeur;
        private final List<SerieHebdomadaire> vues = new ArrayList<>();

        Espion(double valeur) {
            this.valeur = valeur;
        }

        @Override
        public List<Double> prevoir(SerieHebdomadaire historique, int horizon) {
            vues.add(historique);
            return Collections.nCopies(horizon, valeur);
        }

        @Override
        public MethodePrevision methode() {
            return MethodePrevision.BASELINE;
        }
    }

    @Test
    void decoupeQuatreVingtsVingtSansJamaisMontrerLesSemainesDeTest() {
        SerieHebdomadaire serie = Series.de(1.0, 2.0, 3.0, 4.0, 5.0, 6.0, 7.0, 8.0, 100.0, 200.0);
        Espion modele = new Espion(0);
        Espion baseline = new Espion(0);
        Evaluation evaluation = EvaluateurTemporel.evaluer(serie, modele, baseline, 0.8);

        assertThat(evaluation.semainesTest()).isEqualTo(2);
        // les deux méthodes n'ont vu QUE les 8 premières semaines
        assertThat(modele.vues).hasSize(1);
        assertThat(modele.vues.get(0).quantites()).containsExactly(1.0, 2.0, 3.0, 4.0, 5.0, 6.0, 7.0, 8.0);
        assertThat(baseline.vues.get(0).taille()).isEqualTo(8);
    }

    @Test
    void calculeLesErreursSurLesSemainesDeTest() {
        // test = [100, 200] ; modèle prévoit 150 partout ; baseline prévoit 0 partout
        SerieHebdomadaire serie = Series.de(1.0, 2.0, 3.0, 4.0, 5.0, 6.0, 7.0, 8.0, 100.0, 200.0);
        Evaluation evaluation = EvaluateurTemporel.evaluer(serie, new Espion(150), new Espion(0), 0.8);
        assertThat(evaluation.maeModele()).isCloseTo(50.0, within(1e-9));
        assertThat(evaluation.rmseModele()).isCloseTo(50.0, within(1e-9));
        assertThat(evaluation.maeBaseline()).isCloseTo(150.0, within(1e-9));
        assertThat(evaluation.rmseBaseline()).isCloseTo(Math.sqrt((100.0 * 100 + 200.0 * 200) / 2), within(1e-9));
        assertThat(evaluation.modeleMeilleurQueBaseline()).isTrue();
    }

    @Test
    void uneSerieTropCourtePourEtreDecoupeeEstRefusee() {
        // 1 semaine : impossible d'avoir à la fois une semaine d'entraînement et une semaine de test
        assertThatThrownBy(() -> EvaluateurTemporel.evaluer(Series.de(5.0), new Espion(0), new Espion(0), 0.8))
                .isInstanceOf(DonneeInvalideException.class);
    }

    @Test
    void unePartDEntrainementHorsBornesEstRefusee() {
        SerieHebdomadaire serie = Series.de(1.0, 2.0, 3.0);
        assertThatThrownBy(() -> EvaluateurTemporel.evaluer(serie, new Espion(0), new Espion(0), 1.0))
                .isInstanceOf(DonneeInvalideException.class);
    }
}
