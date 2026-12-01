package fr.miage.revive.prevision.domain.algo;

import static org.assertj.core.api.Assertions.assertThat;
import static org.assertj.core.api.Assertions.assertThatThrownBy;

import fr.miage.revive.prevision.domain.model.MethodePrevision;
import fr.miage.revive.socle.domain.exception.DonneeInvalideException;
import org.junit.jupiter.api.Test;

class MoyenneMobileTest extends PreviseurContratTest {

    @Override
    Previseur previseur() {
        return new MoyenneMobile();
    }

    @Test
    void prevoitLaMoyenneDesQuatreDernieresSemaines() {
        assertThat(new MoyenneMobile(4).prevoir(Series.de(1.0, 2.0, 3.0, 4.0, 5.0, 6.0), 2)).containsExactly(4.5, 4.5);
    }

    @Test
    void uneSeriePlusCourteQueLaFenetreUtiliseToutesSesSemaines() {
        assertThat(new MoyenneMobile(4).prevoir(Series.de(2.0, 4.0), 3)).containsExactly(3.0, 3.0, 3.0);
    }

    @Test
    void uneFenetreDeUnRepeteLaDerniereSemaine() {
        assertThat(new MoyenneMobile(1).prevoir(Series.de(9.0, 1.0, 8.0), 2)).containsExactly(8.0, 8.0);
    }

    @Test
    void uneFenetreNulleEstRefusee() {
        assertThatThrownBy(() -> new MoyenneMobile(0)).isInstanceOf(DonneeInvalideException.class);
    }

    @Test
    void saMethodeEstLaBaseline() {
        assertThat(previseur().methode()).isEqualTo(MethodePrevision.BASELINE);
    }
}
