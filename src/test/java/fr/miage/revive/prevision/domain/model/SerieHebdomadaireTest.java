package fr.miage.revive.prevision.domain.model;

import static org.assertj.core.api.Assertions.assertThat;
import static org.assertj.core.api.Assertions.assertThatThrownBy;

import fr.miage.revive.socle.domain.exception.DonneeInvalideException;
import java.time.LocalDate;
import java.util.List;
import org.junit.jupiter.api.Test;

class SerieHebdomadaireTest {

    private static final LocalDate LUNDI = LocalDate.of(2026, 1, 5);

    @Test
    void lesSemainesSontConsecutivesAPartirDuPremierLundi() {
        SerieHebdomadaire serie = new SerieHebdomadaire(1L, 1L, LUNDI, List.of(3.0, 0.0, 5.0));
        assertThat(serie.taille()).isEqualTo(3);
        assertThat(serie.lundi(2)).isEqualTo(LocalDate.of(2026, 1, 19));
        assertThat(serie.dernierLundi()).isEqualTo(LocalDate.of(2026, 1, 19));
        assertThat(serie.lundi(5)).isEqualTo(LocalDate.of(2026, 2, 9)); // semaine future
    }

    @Test
    void uneSerieRespecteSesInvariants() {
        assertThatThrownBy(() -> new SerieHebdomadaire(1L, 1L, LocalDate.of(2026, 1, 6), List.of(1.0)))
                .isInstanceOf(DonneeInvalideException.class).hasMessageContaining("lundi");
        assertThatThrownBy(() -> new SerieHebdomadaire(1L, 1L, LUNDI, List.of()))
                .isInstanceOf(DonneeInvalideException.class);
        assertThatThrownBy(() -> new SerieHebdomadaire(1L, 1L, LUNDI, List.of(1.0, -2.0)))
                .isInstanceOf(DonneeInvalideException.class);
        assertThatThrownBy(() -> new SerieHebdomadaire(1L, 1L, LUNDI, List.of(Double.NaN)))
                .isInstanceOf(DonneeInvalideException.class);
    }

    @Test
    void uneSousSerieGardeLesBonnesDates() {
        SerieHebdomadaire serie = new SerieHebdomadaire(1L, 1L, LUNDI, List.of(1.0, 2.0, 3.0, 4.0));
        SerieHebdomadaire fin = serie.sousSerie(2, 4);
        assertThat(fin.quantites()).containsExactly(3.0, 4.0);
        assertThat(fin.premierLundi()).isEqualTo(LocalDate.of(2026, 1, 19));
        assertThatThrownBy(() -> serie.sousSerie(3, 3)).isInstanceOf(DonneeInvalideException.class);
    }

    @Test
    void laSemaineDeLAnneeVaDeUnACinquanteDeux() {
        assertThat(SerieHebdomadaire.semaineDeLAnnee(LocalDate.of(2026, 1, 1))).isEqualTo(1);
        assertThat(SerieHebdomadaire.semaineDeLAnnee(LocalDate.of(2026, 1, 8))).isEqualTo(2);
        assertThat(SerieHebdomadaire.semaineDeLAnnee(LocalDate.of(2026, 12, 31))).isEqualTo(52);
        assertThat(SerieHebdomadaire.semaineDeLAnnee(LocalDate.of(2028, 12, 31))).isEqualTo(52); // année bissextile
    }
}
